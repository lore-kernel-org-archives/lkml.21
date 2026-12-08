Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722304;
	b=lHltGZCDHUGnZc7Gkrx7xlNi333glSJdXwyRWQWCIZFto0cHUhtsjmMGShHv7cQTlIfn
	 HLVjtu+eOVOOE4T3G8AuaVa2AW/9gtMm86egt2kp8Lrxoq8cJpWHLqS8WzmDmH49SLYSb
	 yxZ+FI6EwNM/6cu0MXMIDuEK2t/rnGZXqJiHREVqGPoisubwlVmpr0RsDtGNrib7QqqsV
	 MAI7FdfO8361vcCL3XvO7nb8DPw3iiJiULccZ2CC9v7yifoBYPJRTuqTlfnP2uTorBgs3
	 A0Ty0XfQa65TZxdzNYh5vUkGCz7H2BqmyS/bAIWVc+k/9PzWcf/SHrBELnUvf4YwRog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UnTfltQpzL602rMu64rz8+nSTzStK5abNfj8CYedsKg=;
	b=FkQkv2au411y+rVWF7WFBITDQLqxOP0U/PpVk/Bp6SnK5e9KPhAuI18FvRVrWu/vf9n2
	 CjPXpGF5+0RMFExN/tRJVgr9LvuVDOgWAUTlfIxW8JJ3zp8Aok/iNTdCW1WeOOrNV/Z/S
	 o5VHcTG6WNZB9ekCKmUl5g6VTc9JstfdvCV/9F3Rd/Rda0RkjfaQ39t3hhK+iUgYlZCh8
	 Sqh65f8BZAv5IZkyJqH6oI4Wbv4VATCK0mgKFQ7HXSMJKes+YMX7VEo2JbFa8c715Lank
	 vJHa6hUOyIsLDR2mZ8lQSYhwYEBDqdcXTJP+6zM52wDnkBOhQcRXOIMRVChUcHYsdNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEGmU+w0;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18900606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18900606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEGmU+w0
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so3221688f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722302; x=1797327102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UnTfltQpzL602rMu64rz8+nSTzStK5abNfj8CYedsKg=;
        b=vEGmU+w0L25KfpXz/tiUhowbrhsUCXzRFL0gwmYPY1SY9VKwyZtsXImiH6eaCXGOME
         7Ew4FuZPQnLL9IYW80iUR8Vpc9lnhAmG1eTBFFdScmf/X3rrB3ZiyajJG38cHujLat73
         H9WtqlXGgpLEIKV3dJbepVLtdkKMk41Jk7yYCjm9qFUFzddSRr6SPvDwTPtTV8wKkeX3
         ZFW6HYkPOZlQBNDwsc2PYOnNTJdxVXuON9x07bkI0M6cp7XVqNGDqBvqt1NIyuUCEQhQ
         vxX/N7zejMuu6VTBQYUZ9OLL5kDEcKJSOo6XEfUxsiprvTV9OdS6KhJMpIiRHg0/fOD6
         DnBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722302; x=1797327102;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnTfltQpzL602rMu64rz8+nSTzStK5abNfj8CYedsKg=;
        b=KJTLtZCu9dB3kSQqYPOuw8k+Wy/Of1bBw6YqqFep2qbE03qRbF+m+i7G5F2752yaSL
         XOzDvX5bxhnNAzz2HMTisYMOdZYEGy6N5FHkNw3QGO7e9IfiLSesn+FemtYDCFL8eJwy
         BBNKBFHUZz1Ud/EwiPIXfufMHk8gmtZw63XVDIzin+hAZcVnFa/1u63O9xQ73jI78QPr
         Fb1JwprHU0xVb8jQZOo+IBjCjuz+FeOLKADlZU+/ClSSGjZYYaWx63dUu/pQPeVYMyiw
         MCLu9y9S1iFPwR+iWSzYNyvrecNli+O7PpIYfSfUP8DNeX0n2B25zRgNLAe3dmuA9Aok
         f0bw==
X-Forwarded-Encrypted: i=1; AL+hErGfUE65jNycqIuLwpi3dwki/zGJv7bePrFZn9HFmd8sb97Z0+lgdvBagBNUgRbIsIFv7lvoQJ5slT+Py4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj0zKlSyb4fB/XNyH6/yz5rVERKqXAOkv92NLuz5nfPMSZ9cQW
	sZM6j8gD/wJyqSRYlIiqj62KwYzM8Uwy238Sm/TkiSUUv1rACCUDePc7
X-Gm-Gg: AZFdTZfKfHukXBAEedoMacLZbZwsM96jYwehZcwREv+ilxkXMFBrtEdbCf58bJtvX6s
	PGoewmEHJQe3b9t6zqFpZI/tfw8tBGHvbDVjPtUkxQKcUDizt11aH0yM7bYii3/bDwOrAYB3sAD
	lgCyZAv0JKqPgwbjYu7/4ezCoscu2IvsSqtww9BUWmU+DxyRauBOoNz2+RruOVdEcHEVvD6mC2z
	DJTgvOKRiLXpmAXoNWFpZQlQvODIZ5BcaCYftGAVFrE2r/04/fu2/c477kafbFU1lRgLXoGYHNI
	0ZiIUhh0hkLhjgucvFZM8V4Gxcv4nGgu5xpnaA1TUrV3ceo15F3kcZexrSIb7MqObFomYSKUEaI
	nZKx+4yvDl8Yoh+/LsdnZBxofPdFBf+blY70/HBK7nL/EKlikf7SN6kiRj8juxYEjqH2+DoPBcN
	ANFp8CJ/as7DwJyk0wgxb3YT3H9znpOBXJ2kF/hmYmhFqwxiUqB4xLLrvxGh8VsJer+jLp66nyr
	gYM7Z4mDCnF6EZdS2hC1caHzt4nYSTP96INI7sFLFkWkyeQL9ud2o96jEqzij39scOhtcxSxAcF
	UHpuesskjhJCdEshjMmbLPKyZVbpdbGcBHX4+PN7tk4QAK+qNMV19CcPZaEAwKoh5cUpoSa7R3h
	d
X-Received: by 2002:adf:e189:0:b0:4aa:323a:d7b7 with SMTP id ffacd0b85a97d-4d1e974d9camr24039538f8f.23.1796722302290;
        Tue, 08 Dec 2026 01:31:42 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm27564092f8f.14.2026.12.08.01.31.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:31:41 -0800 (PST)
Message-ID: <cd913308-9971-4e20-b50f-e1b909c1180c@gmail.com>
Date: Tue, 8 Dec 2026 10:31:40 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] mm: shmem: retry swapin when the swap slot disappears
To: Baolin Wang <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org,
 david@kernel.org, hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
 <6f0900082f2c2a65b3045d565141cfde1e527c66.1796703590.git.baolin.wang@linux.alibaba.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <6f0900082f2c2a65b3045d565141cfde1e527c66.1796703590.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 6:29 AM, Baolin Wang wrote:
> On SWP_SYNCHRONOUS_IO devices, concurrent swapin can free a slot before
> swap-cache allocation checks it, returning -ENOENT. Reclaim can reuse the
> slot at the same shmem index before the final mapping check:
> 
>   CPU0                    CPU1                    CPU2
>   shmem_swapin_folio()
>     shmem_confirm_swap(..., S)
>     shmem_swap_alloc_folio()
>                           shmem_swapin_folio()
>                             ...
>                             folio_put_swap()
>                             swap_cache_del_folio()
>       ...
>       __swap_cache_add_check()
>         -> -ENOENT
>                                                   shmem_writeout()
>                                                     folio_alloc_swap()
>                                                     ... (publish S)
>     failed:
>     shmem_confirm_swap(..., S)  <-- matches; error remains -ENOENT
>     return -ENOENT
> 
> Callers retry only -EEXIST, so this causes spurious SIGBUS or skips
> partial truncate/hole-punch zeroing. Convert -ENOENT to -EEXIST even when
> the swap value matches again, forcing callers to reload the mapping.
> 
> Again, the race is hard to hit in practice, so it's not urgent.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-e239709d-95e2-4d9b-bd59-263488f32879
> Fixes: 02d733a7ec1d ("mm, swap: unify large folio allocation")
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
