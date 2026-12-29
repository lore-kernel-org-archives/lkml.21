Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798514280;
	b=BiuXoz5bWR1Ve4KhX8waKwT9WK+W1xAerc4RCbrUenTC0xV6aiNDCMtvBJbie7z0Ltt3
	 Sb3d6e3/ZkpS+SIXjUCWDi+fAHlkaojyJTBGHvrummV55OnvvJYfvJeQ3VKv6bvizeX92
	 utOxNVWYRC8U5u/3lCHEVTJgJI2HuCWXubKiytrzyNZX/SlyQaDfO5sjc9x9/3HselfUC
	 J9zJ86NRmW+18QM02t7DEOegXsCg/wZiJdYkzKhrJxfY+Miv48fwvEJgaNAMFfru2mFhL
	 zyFYtwee6ATOTn0JBhA82TCBkEu18jSV2sBQ10HdYVmd/1q8Z4yamL4hrF+TnZmJGUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3Ryyt1QEPLSpX4dLkHRIxXYL6ByT+Ri0ZHJ+WCY7fxw=;
	b=Ld6mYhrdO705D+ko/9Yslug6A/7MUo581q7wv91vTSym1JmGdqQI6qIy+3hSsssxg3tD
	 2ksebhPIGj8Wgm7dla0kiyMr2gpX2g6C57fc4M6PbeFkRALNOsG4z7mu3QaCwKBXnhe+H
	 vI/3fOoqdbw4QLiP2fR0HaAK0q6MgCwZZTihetfMo4pLXZcI/SIZBM45UkZR1diGvvo3J
	 1y8dUw+KxvR/sRzMazIfism7x3oGxw5eWgvHzepQF6u7C8cw5q+N8I1+iXtAU/xjzbuK4
	 12XnixVOOsVG/oBUgSFbW7dsgoa4Ibe1/OlI3k+U30qdLwv3E+D1eIZQFXwsyC/5S2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g01FetcE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3ED606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g01FetcE
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bca6f0fc00so375391a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:18:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798514280; cv=none;
        d=google.com; s=arc-20260327;
        b=qoVsCLmhYPwTNLEedijRnGXpKTOgyVkDICfb5Wrrn6PgzavWMEj38YE9dra50i4cHu
         50MsEl/rS51iqPR1samhHxgss8wGxzAKqs+4qoym96s2bXZNF5CgzPSyOpFrIUFFQwmI
         NL0ZfRu/+doIODti/86U9UaQ2icOz/DuejVzQR8aMtuc/vYXdoMYxXcWdkfNFNdxisDl
         sTZEGmkcv/uAdIQvtAG6yeTAZbrT0xN+zhzy834bxlFW9+VKTiMkQp9gZUyHIYJCHLf0
         KGO0TWkHKUFkLB0jOAwh2zlth2zrVicKRng6pI7i1T5Dn7/m8+854s+ksn4uSHNXN9Ok
         3FYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3Ryyt1QEPLSpX4dLkHRIxXYL6ByT+Ri0ZHJ+WCY7fxw=;
        fh=p4cMm3e1SR18TgsyX9enbULLDDvoqWXZBeemoHwS6OA=;
        b=jvmkng/x5RfwKBfNZ457/MaVz4+LGteuX2UxpkI9aRK5mVfo0Vl/j5QXA4ysgjKHdz
         MXhobGefJKjapvG45gQGDrtPUVAQY1I9BYaPGOx4M2jw+14hdR2ws27kSxVHB3QvF/8e
         ZXZsvd9uU3OL+JJq8sUPOU/ZWYrzjMsbWka3YHAGiN0KTzZ5vaMhr1Gt2U2XjbXtBbSA
         TGvKcGoH90+W/juH3brJvmf/0F5zGs8CYGR7sOI89eQVPtx9RD2CjqoQLccRIydHhzlk
         //ttYbkZaER0Jr52L6KSwRfTEPOCoTMQxhCqDFEl49z4/4WLRDlUSBUB8Xw0swnzLaNK
         87uw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798514280; x=1799119080; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Ryyt1QEPLSpX4dLkHRIxXYL6ByT+Ri0ZHJ+WCY7fxw=;
        b=g01FetcEcwb7smxCzDV5qVJljPCJ+gG3GVxx+szmWVkuuumda4WbwNEDSZLzEfGYYa
         CUZAWoPd0MBwmagdTO+aQQdXr49Hz8RuzS2awMysccPrYLOscBLWEfVWGvLFMF+eescI
         nYzKoP1+u3ZzeZdQnjBdKOvcnZPmWcRHXRXZOy95aoVicVGuYKIh+YUZIIjI0KuvKnbr
         FAbzuN8QX8LZL8y4/WBBwwVZbtnE0XFV3joV+3DjHJibEud0OmioMsHDwvcqApPq+rB6
         MK2S0WTo4tPpsxAIOamuSx68uQYjarjKIVW/tHlp/C8qWRaGgAyB8Us7rcfdO3C0ZH3c
         qh+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798514280; x=1799119080;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Ryyt1QEPLSpX4dLkHRIxXYL6ByT+Ri0ZHJ+WCY7fxw=;
        b=s5AumykeHtsVLh94HbWe6CQQMGyhxBTbPQeXUvZcaM/QavXy818DGmwXYlSbXuIPZt
         9ek3q8v2O8K0VkZScuf0q2xZXtgNnkOPUC95Plt6bwWm48H/BZBZRvHagYQUKiydDkjP
         rHIKkZFd+ZmbuLDJF5d3scl1vMBmZSw/cQLvUXEbZjOYadjGGG8lT6Nho5oGLpKwJkAP
         0Il9SRy2Dom/MNkdal8M/nKYfzxAGKb6/+wr8KebpFAa09L2ok/vY+sJfGNeSoNoGC+F
         +0JO9YvJiZGm0+e+9DGGmyUHN9ll7WJyHowI8Zbj5139INY9eunsbfe4h9gBG1EC279F
         E+Ig==
X-Forwarded-Encrypted: i=1; AL+hErE1TO/mYOZOnSjyu1iuhvk1/DTuYzeQaIm409Mr8x0Oq0jlMyzjaVmgBJjETCv/aSnbKx64O7igVBHC5WQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4VotQEV9hX4UTNApgr1AKA+cVaWNu+ObPEd6BrCDueIPzwyAG
	iXLOeaG4yAeyx73q4+K5ukJ5U26KWJNvLjGBeTZmiePIHXx+L6eRjhlMGz5pKC9YKvmuX/KjuRr
	ef0xUE0iou/C3sgAOu4xyAX9hO8+hbN4=
X-Gm-Gg: AZFdTZf0mVDgS2CA4g7cxKPjaIQVRMUpw1W2XrlX2YP1t1GWSSy+AlZh8poXOtqOgjK
	SzktUtt4IqZGRgkE0gShX/PtqRq3NwsTmarNcO7RDwqCG62WwST2xt5oTenBFRGBusNTSfrfrPH
	F3/73JfC/rePoPrn4T8H+tFMRtwA606CJYCpzlugO6V7qLaYkUs1USyRJNmhFv0KsTOW8ZYwLy/
	BywiEE30Fvc8VspeOppnw/zVl7Sxd1bdSJCVYz0c56nD9jOqmvNzjQ45Khj5dS9zxYf/W8KZJRu
	eb+nuB7fVTuMyJXhs8hrbEzoYmn9+ieGdceTU+H7SB2u1J5ZZxlmT5fz7bS/A6/7hDaiy5Nwvp6
	L8RltyPfutx97fkw/LvkZjoZHyXMcZC6zI4PgZC6FGxaBDySjfS1rrQo4a6F0h+gyq/e00Yc6ZQ
	==
X-Received: by 2002:a05:6372:45a4:b0:3de:b120:bb88 with SMTP id
 adf61e73a8af0-430daddbd86mr20479657637.2.1798514279460; Mon, 28 Dec 2026
 19:17:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ay10-UVMJblwp4hf@bmak.me> <tencent_E1857CE0A7D1F65A624EABDDB175F32A7C09@qq.com>
In-Reply-To: <tencent_E1857CE0A7D1F65A624EABDDB175F32A7C09@qq.com>
From: Pavee <pavee.zheng@gmail.com>
Date: Tue, 29 Dec 2026 11:17:48 +0800
X-Gm-Features: Aa3M54rYpAS9gHn1ExSvYIT_yTTA5WddUEOYMvdDskdUWPHQf4MFA6hezdCYAN4
Message-ID: <CA+razEOV+edoH0GjXw6sBvrXeqbXqLA1BivwR7dPzi45Bq6zpg@mail.gmail.com>
Subject: Re: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the
 leaf bits
To: Jingyi Sun <1045704958@qq.com>, Brian Mak <brian@bmak.me>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	David Hildenbrand <david@kernel.org>, linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 26, 2026 at 09:34:16 +0800, Jingyi Sun wrote:
> At the same time, note that with Patch 4/5 making pud_present() return
> true for _PAGE_PROT_NONE, mm/memory.c:follow_pfnmap_start() currently
> checks pud_present() and pud_leaf() without rejecting pud_protnone() (as
> also flagged by sashiko-bot on Patch 4/5). That path directly intersects
> with VM_PFNMAP 1G BAR mappings revoked via mprotect(PROT_NONE).
>
> Since fixing the full pud_present()/pud_protnone() contract cleanly is
> better long-term, I am happy to hold/drop my standalone patch in favor of
> Pavee's series once the follow_pfnmap_start() PROT_NONE check is addressed
> (after the holiday freeze). I already have a QEMU riscv64 Sv57 + ivshmem
> VFIO 1G BAR reproducer set up and would be glad to test v2 of Pavee's
> series against it and provide a Tested-by.

Hi Brian, Jingyi,

Thanks Brian for linking the series, and thanks Jingyi for reviewing it,
confirming the impact on the 1 GiB VFIO BAR path, and offering to help
test!

Agreed on follow_pfnmap_start() -- I saw the sashiko-bot reports on
Patches 3 and 4 as well, and making x86/riscv pud_present() treat
PROT_NONE PUD leaves as present would indeed let follow_pfnmap_start()
succeed on PROT_NONE 1 GiB PFNMAP entries.  The same gap also exists at
the PMD and PTE levels (as well as architectures without
CONFIG_ARCH_HAS_PTE_PROTNONE where pXd_protnone() returns 0), so in v2
I plan to add a separate preparatory patch before the x86/riscv
pud_present() changes to reject inaccessible VMAs and pXd_protnone()
entries consistently in follow_pfnmap_start().

I will wait until after the holiday freeze to send v2 (also addressing
the arch_pgtable_helpers.rst update) and will make sure to Cc both of
you.  Really appreciate your offer to test v2 on your QEMU riscv64 Sv57
+ VFIO 1G BAR setup!

Best regards,
Pavee
