Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239344;
	b=BskqFjjS6ZOr5wkYS6E6NuN8ybFy6CT7jJAGtrfTTjXVvCfAUT/o5zoMhoiuYIKenSVd
	 YfPYesNsreJf58qPwPH1XUpxHKPX7BulrKkYTmxJgs3UN9xEmTXbMuCocs7SbPk7Gfmky
	 n6ZfMTz0ElmooYVBkVBWpvJGVeb9s8NGWAJc3xYX0YEKX+lT+PwtSbaePwy2UGORqIUeF
	 AP2/RrAj6tKGI2PZwNpvYBaRoi2fAHGHXTWKhMExnqOfUKEHYIvuhrd/nfyNCV0ueivk2
	 DrZOj/GrzHy2xSDvWVy9+tRBeenh6phfglCSHlzFewrEThhFgv0SFLY7OtV/8YyWJJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9WJtFwVjNspSD1Rzx1jVuGg+HsZ8dFN+p7/35VYqS18=;
	b=zA4g7jgomMzsUt8jnwIf3/12aknzI//sdsooXJteEDrPb6HyOrTNB+Itb/WBw3iyg7EZ
	 SYeM1wpaXTMmoHsI2MDLgoT7eq5RfL7Qt1uweFVE+DZkMgHTF1jvbNIA+Zqhg1Yfipcdv
	 97Ye7D6wDGeMDmHxwZxm5F/AbXwCGGwb7nU5WSpCQ9EG3KRi/ELuZI+eN7KaYVzODm1/F
	 pE2gGuR6im33bvNVK1KXZSvZc7ocIVs/axrOmAooDvPudtlI/6hz4fPwPa0E8cgRLrEb9
	 G8SU30H65bY0QeMHAJA9u9bZJ7wy90p8tLfmLt3YDbDfJ0/ajLegFcCmXtuBlCRoX2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnc62tub;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A0B606DEF1
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A0B606DEF1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnc62tub
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55d67e5a29so454139166b.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239342; x=1797844142; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9WJtFwVjNspSD1Rzx1jVuGg+HsZ8dFN+p7/35VYqS18=;
        b=dnc62tubw/fq2TYXZ6hSKtzZV9CyWxpAiMo6aekd1eGRzHwJSXwUFlyj4TVc4NP45L
         ebrHTJRPozPxLaIUCzUUx/EiUksUf9rj02KzzfJeitUSmaNCSvpYsx+8tFDh6FFyKRoF
         9RD4yZp7SGt02mj4MQtb2WUPhwnLygl/MGYJlxL0fkUQVR6nnTGa95jWGpOuM+404/y3
         yCrpYi18Bn9ryhAljhrEr6M7xAMpWXumbXS3qzjvCwZEd8Wok94oq0H2OYNzRBAml/XD
         jYnMqyMX8mJTmlUhgZKGop+17EZPK3ap3WFCntWiUNt5ICH7q8EgsYO9biKtFNG+11ee
         C2dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239342; x=1797844142;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9WJtFwVjNspSD1Rzx1jVuGg+HsZ8dFN+p7/35VYqS18=;
        b=kZL2pWM55KSwUK5St5teYo0M7eIZ2D8S4zzdhZTqp3TczgL+laDfUxFu7VwLSL37X2
         Jyqvq2CYV97dDZ014cpIymheMvxBvfItm/EvPm7/PmYVbZLdvwKTW4dmnskjCZDZru3A
         1TX1wVPU2fVGeB8Gj4qfuikdxBSnzg289SEw0ybfrKzBhktMWvalrEtpV/mLYWHZWrwA
         FtlFDP2h1uXpuSzZUFqp8UvpzD9P5Sca+Ib8nV2pMJkPTsoYll5LcXcD2HI4rRwte4Y1
         B0lbi4PPhmr0jpMZu5hIJC0PJP2ykcGgoNGpqDsQcak7WaPJ7OoqLitkGsgdWs9TVWaE
         ycjQ==
X-Forwarded-Encrypted: i=1; AL+hErHYd1+niDl/oxBv6qIWF8L7S1/Wsw580iRNh0m+urakN+sXpnoPE2jPFv3kjsJ26NS96beXzY7G6M7DGSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHmcnh/OwIvf57mq46NlJQja3kNhI6GeJF7yFPv5ujBFa4eNo8
	2W4rypufVsho8DSkU94R37y2hdydGA0r2qGCtj/qQ7Iq4LjuOt7kz8kR
X-Gm-Gg: AZFdTZft2BabjY0Omtw2xDyL5XaH2j5RAYcWndctAbk9/r5/80OtBd8kPxPGaZX1gP4
	eK7fni8VESbdGbvLAQMXDYl2VqVthrpWHZoG2VNh5djTY3K5Whu5KuQcgap/4prhYG2tnKIGEot
	/gWe0K6NPOm295w9jQsMVB5WaaYhZfMCj2ynvBJmLIOBp0Bz8PMAwvLiLzou4/QLc4XA/al4Q9C
	30NnGWPBpp7ZYFweWTJLHakx91iDbdOyijpoQDIwbLpDrQ5sqdTqAtY1fHW1S3Zyw8zz1VPEao0
	BNRQezAdcvIzD9Aj5iz5gh/+3gAlNUZH56r3znsRvEKyPas80Pv4f6IzO+dgoEP2e/6FwwZmaZA
	KF3aGnmZJaBUt6SnKkPy8/9NH470XM+W3YiemCZZ16MBNe5YRwm1f/ZD8xCHPRKeUXE22y1mIkZ
	IKbWo5btmeEuvD6nRytdJ3ysgxhQqHkmedIH+uG4Dxn2SjmaSsjgtNrfYMqywesWD4pMyE0JMCD
	fyCvkhJ+E4sNJiWTLVz2PQzK8OJfpWWf2/WRhM/hiCQkVfJcGSf6s0WzrI1BzhTqt6Luw==
X-Received: by 2002:a17:907:9408:b0:c55:8b99:e60b with SMTP id a640c23a62f3a-c55eddb114dmr390080066b.48.1797239342270;
        Mon, 14 Dec 2026 01:09:02 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56011595a2sm156147066b.0.2026.12.14.01.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:09:01 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Mon, 14 Dec 2026 10:08:59 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	LKML <linux-kernel@vger.kernel.org>,
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Message-ID: <ax-yK28PiiTyRNcI@milan>
References: <20261213181635.2596444-1-urezki@gmail.com>
 <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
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
In-Reply-To: <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>

On Mon, Dec 14, 2026 at 10:09:53AM +0800, Hao Ge wrote:
> Hi Ulad
> 
> On 2026/12/14 02:16, Uladzislau Rezki (Sony) wrote:
> > __vmap_pages_range() may fail during installing PTEs. When
> > __GFP_NOFAIL is specified, the attempt is retried without
> > clearing the PTEs left in the previous attempt.
> > 
> > The problem is that, next attempt will trigger a kernel splat
> > if PTEs have been partially installed within the mapping range,
> > the __vmap_pages_range() fails and the retry loop never makes
> > progress.
> > 
> > This can be reproduced with a map fault injection:
> > 
> > <snip>
> > ...
> > WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
> > CPU: 33 PID: 2091 Comm: vmalloc_test/36
> > ...
> > <snip>
> > 
> > Fix this by calling vunmap_range() to clear the mapping, flush
> > the caches and TLB before retrying.
> > 
> > Cc: David Hildenbrand <david@kernel.org>
> > Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
> > Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> 
> We are still discussing whether __vmap_pages_range should perform
> its own cleanup on failure, right?
> 
Yes. With minimum changes we should add this support.

--
Uladzislau Rezki
