Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649240;
	b=JQ3WvGrob+7n1igASAYDT2+rhVL+X0tw+jNcGl64Z+qLApNRZgR8d1S/H1OlMdAfojLr
	 qUutZ+0mNnfp9YFdZaHJFULyAA7yxAlD995R3PtZjhKGF7wj0Ugq0pqvStwEvqCyuHs1L
	 qZd8qxpncOwIh/eMzEXFr5F6gxTEo5LCi4cSXaS7V2OsoJHHWE6KVTDuHuJ4Xe6fPB+cj
	 8umII4rw5Gi3jvN08fp1CJRLx1cjlSbKgmt1xmF18WmKJgsGRl1s0ynR4tTJvUEMSRacO
	 rrS5x5yhhvz6h0EZSUP63wuWGqTO8+yqoCYSQiL6ErXbDLdAeCZyBAoI16VI+xZnXDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aShVDij7jBC1WXyjzS0/BEI2COGG2nYSIgUJz75nn44=;
	b=vAcq7QF96BAGR55OfTg33oLRCqgUKSFVV8XMPSSyU5Vco24vER1rTW90AdH/m20b6HZ/
	 upcOUljGgnI4YwwPh36hC0E3qApBHLLsS4m7LaXDQvI/3dmj1zqFjRObcXFt+8kpDPFzw
	 76T0HxNlG8aWJWJ2Fu8RN6LxgEJsQ80qBTzM5/OW8OVuERB80Ota35hmrgomkCB3EFQZ/
	 txWUacEDLS5FB5JBeIH225JzYqWKkhy2HasttzFIa8bZBEQbFmHXyBB0npx/Mw11qm+Tj
	 l1Yol5alMcO9iMNaJ65omxrafiJd6tb/qud3KoNsT5siBkb9fco2Nv5CvQKvRl6+MNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f3MRGcTk;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97463606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97463606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f3MRGcTk
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2503956f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796649238; x=1797254038; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aShVDij7jBC1WXyjzS0/BEI2COGG2nYSIgUJz75nn44=;
        b=f3MRGcTkDEJWj+hxYwZzD3LieUzeawR2sAyZz5tAg9plwIqoFZ9s955ltJ4++IBYzs
         +ytQWK7VtE56tGbLot/uhWSoJmSZ/7WdGDJaxA+yyNgoUY1PmGu04lOuQvq1keaHaYUM
         Y4x53IuNYd1SXbuOUPdq1KT1UXpgi+3Jyt+bta2g9qASpvu374YZEwBAhQMCG6WEQzMX
         VaZWlbeMHkscH/iW2NwdJp3hyggsKNBEVz32MG2UZXnrFQNRg6Rlj8HMAaroRzzGlJg0
         tujl3wgeNCkpzML69v4Wcho2LK0kamoeovTlJKmLLK1vL9Avf2flRNvR5MisVUX/Rm+v
         0uoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649238; x=1797254038;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aShVDij7jBC1WXyjzS0/BEI2COGG2nYSIgUJz75nn44=;
        b=UFD2JIirpQnrbLNZpzvDAio9IwPGclXzE3U1IsEI6luKWpYOdvtbKs8m7HD73dBDZA
         WXAsFOhsTSk/3a3Gsc1xHyf72spXHMMeaROWKUpg0aXWHIcYodpI3sjxp2J8XSiV3fhp
         CUhFaHkepm9aUw/qfhICIbBandKiSoUohE3AJ0pU/pDD7rzCx3Y9WGFQYFeEB5GUDukV
         OmWKCvvrmc49gb6OAqF4oy6bbNUfQ84ad/UzQSWRrN9aJAzZZSYkqrdhnccvjua1YyAq
         2UwQqNG3UjByWRHxOh/MnFA0i4k8wtTNhk7wGI9DHRRHjmWC11RaM9/fWBFANop0rvTQ
         h5mw==
X-Forwarded-Encrypted: i=1; AL+hErGBEhTqOO0T/trghwLlEDTWCPnrjVjoWnTstJ4fxy+Y2j+jlhAGdBdb/hyVWeDwnzfpeEA/aFu8kM4iMOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe7KCnJud7oFloia3DK+4JpoF2dNiRgjF/0iDz0Kc4/U3URqjv
	3El7khvtZ5MlVSVC9+8V/tWK7/oOjWSqUW3HlPQ5Yhn2HsfdIjvsRGi+gmSQTgEfXJ8=
X-Gm-Gg: AZFdTZczMn78G8EV9TR5hC6aI79AJ5kWg/YcKn7oMJMv/CtBxWsM4i3YnekyHwXPg17
	rqdhAsW/YuIAzxnVBPuYIhByAg+FvhiUuKZtFJ+B5IMK+h6uLjsPiOBszZMkE3HpWQFVZ8jhv1b
	Fm2Ll+wAGj+6+L+hsshIX06oEhU/+bVbx+prjaSAiiOpgjkD0SkzVPE/dQdw1bGiBFM4d3kAbc+
	smkDJNK/c9eAaJOgsRZx4B/97d/vjPfbWBTsEtQiK6RJhvzGTHTan31w7UC7wUhOZj0v+DL7+V7
	/EfawU1po5RZq2oiVbvk6MeDGoR/eN3iouC1/EaXjk+1ml61Jhq5NJr94vHjr237W2fHf6zoWeq
	riFhNPsQNiIwxvNWvi3vDO/qsMaDorMfttN6WLADXzEFGSk/rHHZGyAu+52cuZGF+L6oteWP3hm
	Ta8GD4ZbCQBB0wP+wkQZkV8qvpz5Gbhin+xdjr8Gop+4TdanEDF6eSf/sUYvqcO7cwlfIPBqP7x
	ly6HajQIlY5Wtn/7t1hcuwYUdKJbY1gEUVjA1rUzxqgBDIRHhL6nxiOWOQI/WwSohaI2ZaVt3pC
	kWK7rB27EOfiDZkBoZjmTEG0wbJz4Q==
X-Received: by 2002:adf:e012:0:10b0:4a2:dae8:ca5f with SMTP id ffacd0b85a97d-4d1eb4f8bd6mr15488714f8f.36.1796649238014;
        Mon, 07 Dec 2026 05:13:58 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm24573310f8f.11.2026.12.07.05.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:13:57 -0800 (PST)
Date: Mon, 7 Dec 2026 14:13:55 +0100
From: Petr Mladek <pmladek@suse.com>
To: Miroslav Benes <mbenes@suse.cz>
Cc: jpoimboe@kernel.org, joe.lawrence@redhat.com, song@kernel.org,
	live-patching@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] livepatch: Use my kernel.org address
Message-ID: <axaxEz7Tjr4zFlYJ@pathway.suse.cz>
References: <20261202094558.113031-1-mbenes@suse.cz>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202094558.113031-1-mbenes@suse.cz>

On Wed 2026-12-02 10:45:58, Miroslav Benes wrote:
> Switch to kernel.org address in MAINTAINERS to be more flexible with the
> email setup. Also update .mailmap accordingly.
> 
> Signed-off-by: Miroslav Benes <mbenes@suse.cz>

JFYI, the patch has been committed into livepatching.git,
branch for-7.5/trivial.

Best Regards,
Petr
