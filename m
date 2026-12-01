Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142766;
	b=zbeXsLaoZ8r85C0EyO5Obv6b9s4s1sbBG/TkJsJlgDxzxwd7UNIN88UosoiKoQOEQm1N
	 UyU9+GvOfEZA4xyFD3L/m0n7k+zi/zthhIgT4LPvzLWLIGlstxIO6mViXuMWTzj5hS0yQ
	 QlpEKPRssPTetvhE4MHnQqoGYJmTVHku93bBY1IPJ6ORZ+QreKSxQPKseSW0UTwJ69Lpd
	 J2bY6ANsqeW0O8rBUMawjuDqOSJwDtjcfCqhz2mfbs0N71Peq5vqOD8MoHwQQ84W+u1FS
	 g6kfRFxW04+9cmPoAOCJ9C1hfsxl0fgdnh5M5jBNt96DJn7/jMWLHD3q0jyhwkbPG6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SZ9zv6Hi+EJrPZUWkjP5ivW213pdL1EVrCk2E/RTjI8=;
	b=nf5o9QNWpDBgPD2wzpvbHuYXggy/VJZcHcmqRIK3i0X+LKRC49WviQ/sADXPIhllWjQ+
	 25icXQfdZ0uR3NzBYJgm5olDs1USXOcrfTBbCP1PMxSbS8rMLU5X1AITTU7rzElyUT8YH
	 IJr0sRmTdsWpZlmfDYQqKaAPBRmdmjxUI86+CAJm3vdvHiL0dWJ1ElBJ4YqPzFPVCL6Mt
	 GuuZpU0ZG7qGo0eZKvjHfkGumSEZaFk05IQhDHjf84HoQAlC5ScbmslPkb9ZVbXKahqG+
	 LnFXFS8pyc5hf1beY3Q5qZ0q+xSIyS4GMIeYBr0evLXvnppMtgC5rD63+eqLA1fVGJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtHTbdQq;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB7B606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB7B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtHTbdQq
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5430f70c827so139696561cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142765; x=1796747565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SZ9zv6Hi+EJrPZUWkjP5ivW213pdL1EVrCk2E/RTjI8=;
        b=DtHTbdQqCDKXpX6vRiiS67IJtaI/cZGkw2uYuEUp+8/W8FkU3FbgWwlpSSDMzhvcRZ
         OqwdxkJPJtx88SDjknaUHQtyAJUFdWC7zejEwfm1n4PKG5KR6PNZP2mVFMP7NceQetOL
         qi++4UushTDZEYhcsxv32xTsTOyimA/bIChAcD2iBgkBtFodzDmK97eb0SZsKPDT4OSA
         YY5KmrGhCIjlN/L4JzVVQeXn2hDe97+28ud/LnWFX4aVX5I6R8uDdj8A2gpVjMDyr0s8
         2mlwbj58kamCMjEjg1OD40ZpZuxMN3kkt3aKLy5EJ/tuQOc1+9u1Nou34gvo+QgB1k9n
         5PUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142765; x=1796747565;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SZ9zv6Hi+EJrPZUWkjP5ivW213pdL1EVrCk2E/RTjI8=;
        b=1RUFk6YSxkZrjDovgWB3Ywe+Jdxoz+MK5UrRDblwu8yyv4DBAijO9Y6utzUvlaIBZ9
         iVz3cdcIXFUhUzpJeq/zGJGt+PY+echdxdYcV+TfJCpv+0NpOJFHB8YKxJTEIzNq+z90
         6uEw9sEJwpC0Ay98wH9Q8TzOP+i5nxrcwuzHEkPIA0Z3NCwGA8aZdcsLckxDSL8x6BX+
         pS9SX4FdV4G+rh7lCrJgR5uWK46NBLIGIGf3ETmTsirH4DfQh5LpHjqJupt2r+DU2j6I
         /u/TeX/z8HPDuloeH5ZiXhfn2iwewNNIcLcWvtJ9Mb57mWITP18Uz5V2NP8DVwCtQdG0
         0mqA==
X-Forwarded-Encrypted: i=1; AL+hErHuZaympSAecim6ZPfh6N7cE3LHeE4+0WOhfzMIkhPJu0jGtTAwR/LnG8wccEKr+cyJusyVP3wGISejwa8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zoKy9JP9iWOyB1zWV98KBF9SK7yeESDXakvv/s1lRAHTOgWFF
	1adLnyPyJRFxhtAHAhqSjTCgHDvDHedywnXaRFr4xmQUQCPyfuS1eiSd
X-Gm-Gg: AZFdTZfrswarGaD67MmKzoNivxrAXOHGXHI4ghE7UE4hLHmiumbXrQmlVRXELZ0OYRL
	wVDwAudaQfFp/kEMzBQ5DD8b5TNSe8qItAXbcOP3B3NZp9CCjRBmaG6WtQ4Du2408DwOTiizIai
	mIHmX+AjAiawqFkPcoxlSA2JigEI42YnGVmBsRVr80MlYctPR5Cfzsz7BJ6rAHpRl/PYYLFt8er
	dgmV18FXpXtRwri3KmCgZeuH/GVdipyUZJqQvRHEYQQC5VFF74wALsWsXvJNRBf0sAbwjjiAwYB
	pwBEF03Rtf2TrOn9nu37QJb6Fobi3nS8R2VVEjS3GmytLTXz/SHLEVs9mWe/UpwoFlLp00HX3pc
	7wdSOD2vY3HYta2ddWmtT+VzwFPH8TZyElpt4l9hCi19GA9XqmzFXkZy2cOHzuWeKn/Cm+561QU
	2sl6+XFB9x7Bl3/TbbtDVomLdVsVyAXFdRrrt+u9JAJBw8QfNTXKFGsMupMcZAqysVxYGHv4p4/
	lc63GIBaRckmpxBhb81K6t5dyb5glPEwUT1hNJPJTtFxbrfrS3JzJpnIGVv9eTHVNYryboGOgld
	+RmLbUQrTmtUaNg2o8E+BkMYtF4pdmTAinSQV7IjLp46VZ4J4I03KV/3PyG2qGi/K0/5rSu3Ai1
	Eo/7NYw==
X-Received: by 2002:a05:622a:5984:b0:555:e775:5d84 with SMTP id d75a77b69052e-55d76a3c660mr735627911cf.44.1796142765111;
        Tue, 01 Dec 2026 08:32:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882ea2dsm313920881cf.15.2026.12.01.08.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:32:44 -0800 (PST)
Date: Tue, 01 Dec 2026 19:32:42 +0300
Message-ID: <d702930d5b486dd1b8a7ec4de135e62b.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Xu Xin <xu.xin@linux.dev>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
In-Reply-To: <8484220d-2c65-4143-a798-e5d293ad1e7a@kernel.org>
References: <20261201162600.42818-1-ndokutovich@gmail.com>
 <8484220d-2c65-4143-a798-e5d293ad1e7a@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Sorry about that - v4 went out before your comments on v3 reached me, and
the result is exactly the mess you describe; please ignore v4.

On v3 you asked under which circumstances the inconclusive branch is taken:
only if mmap(), open() or lseek() fail, or if write() returns anything other
than 1 or -EIO, which cannot happen on a freshly mapped anonymous page.
I'll drop that branch and reduce the comment and the commit message to the
minimum.

I'll send a single v5 with "FOLL_FORCE write not available" and wait for
review before touching the series again.
