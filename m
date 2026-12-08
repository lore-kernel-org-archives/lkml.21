Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765897;
	b=gsPlHoP9cnF6tirKAlNVRPJeCser4goHcbs0M9yo2WgFg5qJKTh5+R28w477PqKYwAum
	 sxfimHCL17GDJmuGhe7qV/8MfLt3iPVPfSHhjioLY8M8ygmIV2Y/vKYsnQLT2rMS81ani
	 JXJDD/l/Zk1wcjSplsx9bkC7VLCNE8IGjvZUP2hXZg0iWrwEQBvBQ3m9ObZ7PatVHSvaM
	 KFmxPDrjn7uR1oH5JxF39mpRHPv2fEtuyMUx4jDvHPblIqleBS1W/Zt5Mr3uPK8CFt+cU
	 CxyeJ6ZHiKXQx39NITbRw2L20YtB5CqP0YHORzYbWIZynVUSdVDxirJzMaYX2g/o+vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=fPbyV6TXfgCDirZxiaQZOuWuBhgPp5qH4xZSpCCUmxc=;
	b=Pniukia921f3O7DF7bNO5qwudWYe3uoguv6/D4E76J9TmdhCbnagZFxlyl2j3Vp1qALZ
	 2ivA95n/fBJwd/o8sIOfSChF50k2/GPQa1NL1betQ4eJJs9JCOMRAYYXhZminx9bYtJJ3
	 /HniNbolwStt7FO8mRQAoN+t5qPVyn5sCnciXJz8iv3D4gVSEpB769ivjkMMaLddchj/S
	 5KPPEgYly3jWV7yieMwwNqt0e2tbBb1Z+2CWZStUvqyCXXiUnvBHSerCNRw4Irk2mbnJn
	 DK/bgkarMwGJCc0/wthgExFLomLHaBG5ZVoGdhfgXRVei+Uhgvnz2Hnp+aB0id/Wv9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZgeE5aKd;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E1F606A686
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E1F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZgeE5aKd
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5c0d8a835so3576967b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765895; x=1797370695; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fPbyV6TXfgCDirZxiaQZOuWuBhgPp5qH4xZSpCCUmxc=;
        b=ZgeE5aKd7tQ1bb9VQtZdW5gqzJE7aHfazzlHJWl1LCLIV/okUz7KPcuRDRICb6jg9u
         tJIG03sxlbl161EQR8RIcWUZs0L5XpqPl62rbB+Ie/g69yNxhv12ZBTQihN8jgPv3PRs
         NaKYmw5/Ve9/s1bb3p2kLBkdMa6xoPmt7Of7s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765895; x=1797370695;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPbyV6TXfgCDirZxiaQZOuWuBhgPp5qH4xZSpCCUmxc=;
        b=rUQYHtv6nsZHegXSsPK/paA0pPxUCJQok9yXAzIDTDum0pVE2dTE27YSQmRE4O2JcH
         veNihYpyt2Oml84vOlFmzmKadjZDABUzDuqJCUUZocAzFhIoqnVnT4fjWTGHEcAMF7mT
         cV2+AThOZXUVkryVqncJj9Zem1RowCKhPGMsHaSNRX7HU1FJ7EpXwPHtQRIo8mWV7hrk
         hqRdXuDya8GoLDzhAhDnjezlyRlJd7c/00QKDdhIGLM8KPw3OUzpa+jXBfQboAAc42RB
         4EmZPziK5iNsSiReMkA/I9SSvXEx22PqrNEfWBJuTGWeehz+CbCWhQ8ZMdMoLwSfqz/U
         DsOQ==
X-Forwarded-Encrypted: i=1; AL+hErGmzhygjA6tGlkUt9ntIrs4UKULMnzgiQOQ6tb+FB2vR8y3S5qjhnvgnzLlwqtEct2WFRuSb7qBso5Ru8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg9/5u1dMt1i7Y2SK9gvjqSz5p6UjHSQzJM8YyeP0Bwtiu3hVD
	482Ig6YU/lQNpG/hGCJMUi5TeXTNLYW1gmwDHabeEvcGuELwwGasKujTkCSX3wfyUH0=
X-Gm-Gg: AZFdTZdFdSYV5+ZgzXvoysILhlsAxHk2h4mvMkYC0L8Reliivm2VPFW3LacDl5yGbBe
	oA3C7RpOoa8nTbgFO4iHlIL7afKgQvoQXKt65bFNc8NIwBZ7fz38QhWGOKFI++WkLsn8NeSI9q+
	FB2o8Ii6I5XzRyxWs1gFhmAPDHakT9PeNAOkc2Fn/qR3Ue1H/0Nd/8ebTGkZmb751D6GFJx6CG5
	OIJxwGqo3tZAlVrDOwKcN6ZK7j4KViP3Wt65lm1aPongcd56sKkojKbUrMfhMfF/3jokKx88S14
	ouGSYyJBZ9WBWnK8OpBGMpj83LI9C/MKlaZvaAdXw+Ctyr5mpzE8uawuRrcC5WSHfA7uGX2XIqZ
	nFcv7yHJ9BTPgIAaqDaqlBJRypv8LnU1umZOjU5DuQFRA+0TNrZMxgYMdH+EMce8wJnDb+BRfN+
	zykfPVi2MVOH5WaOHvJ2MccL6YMsoBI9QWHaloFunICC5LMKo0n4PImcqnLri32+SUEShderUhK
	VztBexT2KBfE/8c9dCGvfyMtiMo/OZA42rvBypua7cA02w6lMV1Et1xeozMYBM7BrHYIHxjuTpe
	vsHPhSxSfMDif47QN0WLwf7SAb3K0rd698DEvI1DYYn5+R2FlMeDJMZjsAr7ICcaIk8C8R+GeDz
	2OHPItB5EBF/dL9Y+6++F8CleJVpcOzJXfm4gqH2oBuwQYsa+Xb62zJK2ImrbMbNSiG9r3A7ea2
	jgzLzvvboEE85FGl1nEo8r3yw49ZZ7oE9tcfQxQWUPGwGhhowoy+ScW8c0x5a5AZuKanvmOAsa4
	fuqUFOMI//nf6VWQOI=
X-Received: by 2002:a05:690e:4001:b0:67d:b729:eee6 with SMTP id 956f58d0204a3-6802db60b79mr206894d50.85.1796765895387;
        Tue, 08 Dec 2026 13:38:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb13c99sm390566d50.20.2026.12.08.13.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:14 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:13 -0500
Message-ID: <4c84a50d9a7baf833e19bce790fdcb759d5f5bc3.1796764253.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/3] crash: Don't report a misaligned crashkernel offset as
 memory in use
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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

When the offset in crashkernel=size@offset isn't aligned the way the
architecture requires, reserve_crashkernel_generic() can't reserve
anything. Rather unhelpfully, it then prints the following:

    crashkernel reservation failed - memory is in use.

But the memory isn't in use, the offset just isn't aligned.

To fix this, let's check the offset's alignment before trying to
reserve anything, and tell the user what it must be aligned to. With
this applied, crashkernel=256M@1000500K on x86 gives:

    crashkernel reservation failed - offset 0x3d10d000 is not aligned to 0x100000.

Acked-by: Baoquan He <baoquan.he@linux.dev>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/crash_reserve.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
index d3364242e3a9..817cfe6b7d93 100644
--- a/kernel/crash_reserve.c
+++ b/kernel/crash_reserve.c
@@ -400,6 +400,11 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
 	if (crash_base) {
 		fixed_base = true;
 		align = CRASH_FIXED_BASE_ALIGN;
+		if (!IS_ALIGNED(crash_base, align)) {
+			pr_warn("crashkernel reservation failed - offset 0x%llx is not aligned to 0x%llx.\n",
+				crash_base, align);
+			return;
+		}
 		search_base = crash_base;
 		search_end = crash_base + crash_size;
 	} else if (high) {
-- 
2.56.1

