Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862778;
	b=rBfME2mIxQMKYkkndijU3dVaH41e6Fc/MRgKUiauvbQB9vSJ3T8HTfinpAk0ma3hnBU8
	 ErmDVYr4xJp989xsz3EkFHbN6yGdTh5pYBmQd+B1IvcwVZ2a3Y4mgz2gwIpLxlvEGlA5x
	 WpPSD/XF3ACkkGlxEpQIOz0D+BmQqVPZ4vVR22ZSRv74ThveFwJXXB9sUoQGzJscsWDDp
	 kfVXmOcY2ulsgtPee8ZbfygM/+l+D6Ru0m54qSJI4pocEUFQxhtra0ndn/gAJJXSw9Z7o
	 NJLIa6xJFFrOkq4XEJJpVSY5ssUZs68rIPRdcAsOlunZivJz7NpJ8Iyl3usTyGu2ITQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
	b=E0F3SVb8NaD7s2Ma571WeskBcOzJIKwNweHxZfBgcpiZZjgm6xuBD/fk+TjOBAA34TcO
	 1ualuaOiagIdYiizwDjQGJKMNDxjblRStARbmYPglqeJv2ylg7338gJRGcVX7szuy+JNn
	 YAgz9Cg2HaTU1M/OBILYZPzwyB0yxW/obtj2rAtNUlWKMkXtTMu3tDdZPCbMjoWDlI1w/
	 MJAC4y0S1k/tosK2o+QQJy0fPQ5ladlmdyw2DejrjzSmdz9kb1+RNyclDqWuMTYtYMhbe
	 PcHimGSFJMYtyIEBRAWs6xDtIjZ0eYS/Ay2ZpYhZZ1PPUx+5ldzZthdv/e/p+gFd9xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5818606A687
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5818606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b51871c5c4so3618127b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862777; x=1797467577; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=sBZTaW51C/Fc2Qj2Er36jpHaYdS68epAN2XPvcp5eu9YR0oBreA5iaYMYedvnEZgUS
         Bt/m/j/+Mz/nfcSTJoSEbJr4xF7K/NYBb0Ru87JwITm4GiRz9A/4lDAmpVIlSXYuBCja
         YqRa1+cgeHeD0KXzRmf4Rju7Egtzc4HIP3MxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862777; x=1797467577;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=bNdjtee0j2vL8avrUsYcfylTJjNJzB0Qlxv4godqt/2c9yukMVi+w7eQDzg92Lg/aI
         qDy2PsDNzSB4uXjPKbWSy9L/Sorlm2Kkra5qwOQIEYlKzA4bcKXW61jqd+spE8PBHaOZ
         /mUnZl+PLxIWx4huvukLqJy1Ni5MWgcgx/pl0ld4NEBhwKWzfF2E1zkyIyO4u7wdRTlU
         qAa1+l6GFnPjnsWnkm47lGlw9m32+hQ8i3rfVDjYsbeg77qWl4wfU8wUs1uAt9b1TUpm
         XdfG1oub352mBC3FoZdHbBMrWopjCrGLmj1LPf2n9RnvIWJdMrF2IBOqC5dRG4zsvkPB
         IQGQ==
X-Forwarded-Encrypted: i=1; AL+hErHmD77W+/eeI6fROC7ztOeG9Me7nsz/QOLuq2nq/D+e4sZrbXTgLwHVEEwra7xgXeSpQAljfAb1hQAGwMo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UHps25eYGon495MdqMg0hOh38CaP6/7JF1fij2T2B78a2yEWT
	TzCMy9LcWETMrTobyWSy+TrdE6mdXSeenLotX0ZoIwVy3cANSnbUpHtQA6+TCqVtfvQ=
X-Gm-Gg: AZFdTZc+tp9GdM7emeD3/LNIiKa/CbP4wKTh+CFlNN3nGSHL33+upTE+jcSypJzCmon
	MDsiiiyfIvTnd/EPQ9Cnxvc2R70Mfu8IrpYB9MtbeDrn31cCM+wm8gD3P45UmYI4tIXqXhmmG8W
	pWMDWBxqgvWNhU2Bd0HIxoUmB/bOJWs3vlEzUWr+6fcw1yALOuDlcLuM6QsbOBPUJDIrgKOPo9m
	5ZSuOz2WW2f0hOg0kaEjPM1gUnO/2sVdsrS4HZYjZSg2pra6wKKegI3CslfkLsb6OTrhat/1hSZ
	+x+VAwgXLkoJeFRASLxqgPPjry7r+DViFMy4+S3d5K7U5w5Pl1rH64jwd84CJnhnewTYBh4jU8X
	KEf+F/lfjIODL330ueiK6i3z1k3YiauoCFYPtjukkkdeqgIZnrUc7noSvx/a/hx79SEVenlAMIt
	H/SYxdGbJa4MlXSIrK9F/xnkitXFx45sG43Wn+Ob9NUJsUDEzL0ZPcMw/ySEpthOQaA5+TEo7rw
	uWWs1LT8TCmMy5m4TYIzxDMVxF89Om8+gWKufoGaG5miMXlbZKgRPHuh0CgIpuBxf9khqejw9Xu
	IlNTLB1Y4v6oB6Pj/8R22xIa1d9HMbL3qifoy2kt59ekF6TDmCHss72DOYpXmh7bLtWxC9ivveL
	gZZieM4tX1Y5PSDv/MutIyk8qz6FEE8cdgABPb93AvWyns8c4Sfa2PgZDjDyPqMkelu30Qp54fG
	LooOCyfX1pRiwAJ1FgL16NwN3O4uvW5j4xPbKN1YDeYJOfpv9blKAhbTUJ4Hrxzk/xPiV8Fx8bk
	9WM/8DrhouXsWjgHks=
X-Received: by 2002:a05:690c:689:b0:8b5:9d75:1856 with SMTP id 00721157ae682-8b74866f24bmr6112767b3.11.1796862776725;
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm17652797b3.19.2026.12.09.16.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:54 -0500
Message-ID: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline can't be
 unmapped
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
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

Nothing is really leaked if the trampoline stays mapped, since
get_uprobe_trampoline() reuses any existing trampoline which is in
reach of the probe. The failed optimisation has already warned as
well, so let's just drop the warning on do_munmap().

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..f3e99ec2c635 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
 	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
 	return ret;
 }
 
-- 
2.56.1

