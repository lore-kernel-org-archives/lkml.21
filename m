Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701544;
	b=a+hTT9obhHUxM+FXm+sm/Jl4583J+R0GfccPvcYR8NLIgZZwAYS3L/3kdalCM3NSPjMV
	 dycfI66n3AW9rD68WnVWFTph6qk5zlfmze8kqH9527y3x7RFM2Cn6+5kfXl9oRmblHgs0
	 s/AVmOboI6w63ebrpAxdKv/lh+FYQXE7+cxLL+KuzSG6NewDwUSjDnoL8iUQjtuKCVia6
	 5PEnuYe1sXY+FU0b4tID5tCqu0TqCdludY+9BfjQf93VjXDREZyBMPQGFtZkevCd3awZv
	 7OuCMDn7u4bgpcoZ6+O7IHAM3pA3pfKgZ++df7RO3BuzWFUewDhq2P77NB8QvjWVa1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
	b=v19KMrdd2vHPuQVC3zBlS9a+GjEgDEcwv2f+YmLR9gmRARvGzAhSS9/2/IUje6qXec8l
	 kcsjAz88Rqi5nw8XT1GXd1ouRXJ+W5ZeFgUXS5CwuREOqyaVdiolTfmCs+y0pUfeoG09B
	 ITd19wWCONpb8XMJ4Z6HLinYPKYXSbDLpIz254g/6GQM+tQVqA9jFui9QzI4AjTqPgpA6
	 rML3VUaq5aJU/Jc1otaWjzAd/najFlTSW47gzzSVNqrf+PtS/hkRzAK+VqSryLMOnD3f9
	 CAZzE1IF2OwPnSnBxM+12Td5uPOqRj7d1FaqbIvDRDMTLJqj+sjmlGU6OIBGBQsTxUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497C5606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497C5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso39274325e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701542; x=1797306342; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=eA6+vGFeDYm/RA9XNtBTctcALyXSb25MJ+LamKHD0BGymT+TRdYlFczNWz0BqhaeqT
         oLdxLLKQvnx7LqTlBUXl9dGfAUG+2rpd7iI4+0m5DLgkkRhDdQx325M89lqSpTvIRmMw
         6Jr2lgxeWPFzdEuiTYYf533bp9QQATvQacLVo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701542; x=1797306342;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=zyyrhdXGwcP763VBEInlFPyEcQHZ3PuowrENhA7DVB8rItFHzuXtJ/dNtye7/et0ce
         oBFO2RV7aK9sPTilk9bFTxH4zVPYyTBK+PB5Nq5s0gMq1GYTq7cbW5TVuHRRG5y003bN
         cW7U2PjWwUuKiIuLfm+XIjGXe5kx+nEM02J+ircNI1g4gBi86+95RoPGf4dRmqJ9sW+r
         DXRGKdd4d/6wAD2xXuNniks/2WEQS5x5bglTEZQq0DQqy8+37ThnCD2tgTfobdm7FuIb
         /mUZmLoZzdSaJ0kX4LelWWV8ehzKeM2m2sCjJAjG2pSrEquTOHzXn7uyYyYArxUgE8a/
         vaDQ==
X-Forwarded-Encrypted: i=1; AL+hErGNn0pA0SGJlNVrd9tR+miKhA6gKVMxoCzxMH0Z3UyV0FdvkVUXDPBqCQC0vwh0ICWomTUgpjy/Ubu69Lk=@vger.kernel.org
X-Gm-Message-State: APuU4Z81/9qGrLXKTJ/XrO6khfOcJDjbccCfVLz5Mv3Bb0z/wSEfsoDc
	uu9A0K5ewpa223/cy59qrpqH05zZ0jEmEyePoOuBOtVFCVJ9tTMvSErbJZGYRd+R/vo=
X-Gm-Gg: AZFdTZfJO9gbf86XSYNdqa4Ruh9Z/bD34PSSreJBD4B7mxKqnMYx3heNzilgzsRrgnB
	nEDft4Atk8oGdhAKirCC3lA6K8R9hZG+WpSAr/9NWItpYB9rYS9xOxt9vFey+wYX6yOO4Ikx6uE
	lmbaFvJfSLV4UPEoQ3gbUeyqRKuEz72/ho3WA/WNdsdHO5S+oD1qlVl/YqcPCPxEWhiLOdiFK6w
	EYqKoPYccTWGtc47KH8cAtrm/JkYzUNy3UaSebSwEaAlFVZ/hVJLzKhQc/6a58EBbwzndMugW1o
	2SYynkQjnZIJ6UiCuyvnBgPjAD7F5kR2SiFpS4OT01rUIPOHP1v2+0PW9aGrQascmDzmBLB13kX
	3yM6vS9BC9ewywW7wXfYQudjywx664FA4JVHjPanxJblf2jhbjMOECdgdBXs0aViHyK17pcodcc
	xnrONfjPmMJlNJR+nsgps1T57sU9bkNqCkU513IWges58kjLM/0hyZCdjIXFuraCbB8yA6an6dv
	PnNJPa7I/VSCgV73M52aprJMnHLVubiKFUB81poxysE7s8zU29PftLYAgBB7gHHxaWlu0HY+TQZ
	Rip8+8KIMlfiycpc4Evc48X+T6o3/2JP4oDaAzeEYC+6M7Ksyk7R5+E6ShpkZIdAfCCxYa77TG4
	kpbfqmKzYtSLMr55rLS9bn9zAGFTenYz66e/MrdSV1X2Y2apsqF1qOelkGAQoWznMkG0zVVu1Su
	CHRQOBd4JRDoytodw0BteFMwCWfYyaV3wX3lt95CM8PF+yXYG9IzHvyFYrsMcrYyvdictfPpqh0
	6qhC2zeaA==
X-Received: by 2002:a05:600c:4505:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bbeb8f8339mr250521535e9.35.1796701542423;
        Mon, 07 Dec 2026 19:45:42 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4971sm19432125e9.1.2026.12.07.19.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:41 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:30 -0800
Message-ID: <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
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

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if we leave the trampoline mapped in that
case, since get_uprobe_trampoline() reuses any existing trampoline
which is in reach of the probe. So let's just leave it in place when
it's sealed.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..5427cc37c72c 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1183,7 +1183,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (WARN_ON_ONCE(ret) && new_mapping && !vma_test(tramp, VMA_SEALED_BIT))
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1

