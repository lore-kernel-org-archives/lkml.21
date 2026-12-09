Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837919;
	b=saDrNMQ48KJDLNQRiSfBY4wRVCME7CEl6UNLn5Ii0lSYmqiaj6JUwXeJQDk+hkAqEidd
	 mGiXRMxOpznQQZPLEmok87TaDWAC8ClbGMSA8SsL9DHYWUOjZacei1sAqtEvg9yWNk+cw
	 sRvXgw2C3MGWPepeJZH/cKvNbxv7WPf9eW5d6uuBYRPcaTcX/qxIPFXC1qq03l7k0l5eh
	 cp9S++JWLSCmkoY4aOWgJMyr9DkMlHZqSwf86yfetI16II+WCpX68sPSb3UrJGAKEEiwR
	 SWq1HkDePCcDdkdnj0ckRcH38uJ8RnCIhE/SPqDzoi+FrsBn0keqYDvyx+bn59/9Syg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=;
	b=ib7VMPDKCqvih59RuqLxsDduNvFaOArpwVoS2pQbFR3Nvf69h+StYOopfqCp0AUjE22U
	 C11u9l4TAS/UN3f/58TvFndIwk/R3Urc9560Uregler5R/Y8015+j3xbhULTxpKljfoUk
	 GlIGoqWBlI54+nOSTX42j3o/7W1B4KeHH02CUnrcr3uoaZw5oe9JYacbJxUXdiAglKY4F
	 1oV90ZSj4p5uWN5mf2R2UA95tOZYkdGKWsoDC6NZP+STMxGny2feo52ItVdYq0dQReE2S
	 rHQLemEY24/u0prAQtkXGAhqtxltsGbOgO8ccAIvY+9jKUc3uyBcjvwBJuRM5Rr1KCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ndkP4B+A;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E0D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ndkP4B+A
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4cd576f2aso8220057b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796837918; x=1797442718; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=;
        b=ndkP4B+AsjJkyQVjxY6rIJMTXzGhG9KhjKLiVdEissMGs9fMYsDbSTSFpY+UQjU/Rg
         /GIeHOC+zcyA2f34Mv32+43sTSzx5LNOwEmtObZHlMI8T155UK8bCk/J/GfqFiCWOVd7
         cSzbQysZNLTVliI2VSrYcki5YZ+7vyqzbyGn0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837918; x=1797442718;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=;
        b=XafEABCctvimJ0PHxAJdS/v5UcnUvOmIPxibydT4agvJ6pjJGKtaPSxbR0MQ5Sm2Ha
         gDclwp+WEA+PvnFF9eZXcrzhzJbLRF6oXqeh3uRut44ArPmaDToLvjVzrNXWRmwW9rkB
         akqyeyi6+JBi4H5CJ6AMcyECBuBLwBjTjkp0ovCgFaDqUPU7WB0Kyi/m2hIdD4TD5XR6
         l1/9HvZSf789OKzoMMRa98xO4SDkpVnYZ29zJVvaCxNjuohGV+EBm0r4kpRIgL8fdzm8
         /MLmoGgzM0jehSwcJv9wytlRvm+h/UzfQp5ZHPGzTx/FdyVo+842QcRYRMSiyj9xCojm
         DmLQ==
X-Forwarded-Encrypted: i=1; AL+hErFIMd06uOnQd6YUhiOJKdDwQZdKXAd03IG5+5E4PkwiJHQdVezqGIFKPIJJHWEsRHOFhPQOYb+x5teiK+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z888ryphqG34CM5JFnlQ0P/G6sFpPi1rm2F0XdXbnB5NBFZdQ1g
	fXIxJlv7v0JL84z3dnKEC2yo2rmwlqebOl3JbS170oUKVBG2Qbh5xKzygtsLY+6xpCY=
X-Gm-Gg: AZFdTZfq3KdfHMRl3/onMylaMPmFOrJk2QxlTMIGTbR55yWCTQM/iUnRW/bemJZvCqC
	dPLGehIWA9DZXsU401cCGC3tl1DEO3aBjles2ohoiYEIMbbzjYuXVdBOty7fQIyORE5dZQom6sO
	Q132cOKa8qXkldXfjvVVarqve7mcFBnew4KTBXsw0P83BtbMZqyS2bQ2YKk0sBQsF6XgYIibZ4n
	cBuofV1LfsXSXoyGWKIdKMd1x4d3l7LaVhI2yDZP02NsQYcef7jgsWPtNZNtoCVSnmDi1CWUEZ4
	Jg78OUbHwLmwKeqcWC6ZA1TpSEd6c5M+NlGeL1KyMnaY7n3gI+lMV4G3ATAQvF75aHx+iVtTATK
	6MBbRYMafBbvI7aneNK22O9T8PPDXKC5TjO4pcbhns0k3afpk59Dp1knj1GgpDQjVrFzpnypRNA
	PY/edevzM7xYV+Jfd/hLQTJj6Osk5OM/SG9bVL3tGrkIb0C4yONj+Mo9X06Xby81oFMIQPxVuwY
	Alf+X/IdH9uM+w4tmgv/P3XuoWxQX2eS8DaV6h4khtLV08SrruIwyhP6N08nanFBZXd2b3OQker
	36rH4gkJ71LXqyQ9OYlPWtyLRwz7wC7Wz2wZOxW1Dxq34l/l7Gg4GxVe7USu5E5IPJMUQUquYSF
	fsUl2yvotdBD7KGVfEQV3kvVsC3NEX8PwoxK8Zszi4e3f2WsmTXL4Fp3Yi2oIk60/inmhyCUWOM
	lSbQH2sW33RyuHTiP8R3L9So1sfZrZyMmuySQLlJqSFqiu6DAQjFtcK7VAK1fHjRZoq9EUTHiCf
	84I47r5KJASVxS/g3c=
X-Received: by 2002:a05:690e:484d:b0:67c:2350:fa6 with SMTP id 956f58d0204a3-6802db16fd4mr889240d50.47.1796837918098;
        Wed, 09 Dec 2026 09:38:38 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf4b83sm1581336d50.16.2026.12.09.09.38.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:38:37 -0800 (PST)
Date: Wed, 09 Dec 2026 12:38:36 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
In-Reply-To: <17071821-3202-4010-9e69-11786b35192e@redhat.com>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
Message-ID: <axmSHD658nhKrC8r@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Mukesh,

Mukesh Pilaniya writes:
>The panic quoted in the changelog is a latent NULL deref in KHO's
>error path, not a direct memtest fault. kho_memory_init_early() leaves
>kho_bootmem == NULL while kho_bootmem_cnt is non-zero on its err path;
>free_area_init() then calls kho_bootmem_overlap(), which dereferences
>kho_bootmem[i].

Yes, you're right that the panic itself comes from the error path. That's
fixed by patch 2 of my "kho: handle failures to reserve preserved memory"
series [0], which sets kho_bootmem before anything in
kho_memory_init_early() can fail.

>So, clearing kho_bootmem_cnt in the KHO error path is the right fix. A
>NULL check in kho_bootmem_overlap() alone is not enough because it
>leaves a stale count behind.

I still don't think that's enough :-) By the time kho_memory_init_early()
runs, memtest has already overwritten the memory the previous kernel
preserved, including the handover FDT. So we should still make them not
selectable together, especially given that memtest= may be carried over
from the previous cmdline innocently.

So unless you have any objections, I think this should still go out, just
without the NULL dereference in the commit message, if that sounds good?

Thanks!

Chris

[0]: https://lore.kernel.org/r/3984142382337d767194263a4e23ad15c8814a81.1796530230.git.chris@chrisdown.name
