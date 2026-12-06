Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532918;
	b=VnYH4T0aRFYkQ+Pbg5P6kKqNZOgpAvd6XJZEM1hqVR6i1U/8QZtUKMcJdoWv9xvX3ocU
	 9/cOEhZydGNXbgzq2hC2MrHwZhizNnk0yGXAmmrfs+L7XJaQuXZFSnEXIrgUZJyBWVQkr
	 zxrAYAPWqgcOxSMmxXdjTphQwNQM7dELQGouz/MRfqJMKAuYEWorwxSW8hxXs2BZhk5mA
	 inMSMilM8v3+SqHCrJBtm58Zi68yq5yOIFi+BJ3J2gfrv9mM7RXqeNn9mqKw45R5bdGJi
	 7J1dN3y96gUAfsYLJlQua976XLbk8w2V0xfdnPRU7mHJteQ4IQS24rXOUoOngI4DJNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6E2/t1bv/kK08qXLWB7o7npPE7KJxvq+WVDuzDGE/E=;
	b=KH6Kf0FEDUSA4McmqWZibR1TrOju5UDxVJgnJw+UObQFT8HB9FcgZJu4nAyjEXG0Iusi
	 x3BpKF2s9kVC1oUFVnHVYBJv7IhE0bjfmMKtwawUTN+1+YbQSsH4ICucASQXMdgxhS97w
	 2vIl0bg6tH0bbI+fzHGHFERN5uh89/gcSMiz9BlI2A8+iIXcOUlTT/gMur3Lie0AzPhwx
	 7ikTO7iIA3qbX+SWXorJ+gP1JNyRI7Gg2IZnloCOn6EeF1TFtgjrtrhHO2vl2/V0h3vED
	 US3e0p3hhXPo3AUDYSe2bXdulEvyF1Cq1X2D7WF42jJH9krs0WwpQGt2XQ5nm+2czXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htbibr09;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5B0606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5B0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htbibr09
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so1236824b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532916; x=1797137716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6E2/t1bv/kK08qXLWB7o7npPE7KJxvq+WVDuzDGE/E=;
        b=htbibr09h1jDw+8N4sciGjD575j6d+meiRrKqZq+JCarF0qzLKvYoh09YPoWJ9ChxM
         kfNGP/5jQsTINQeaz1JNB2uTgRFb2xPlSu0hQkkc/mLXqNt1ws/wQQ7bdffAXmup7idZ
         Xwn0t2c8Z6tThkQm7duj2CDM1HBJhvmVE/9y3Sb+hDzbLCG00xAbl3BwMVk6whKWjqr3
         BgX2y4AGMiw5CetF9bo5SPpvELETe+Su//uN1/gNKKaImciqv2lySYXZNKGxHHUCOyNg
         vK59NpLbNex+kDyDyEVMNuM87fvsVyiyfSoH1vWFK0HtB9GUAcZVnWPx1ixB1VllsO2l
         i1dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532916; x=1797137716;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6E2/t1bv/kK08qXLWB7o7npPE7KJxvq+WVDuzDGE/E=;
        b=MhlkhIG2oDAFhvReqYFUpmdyP6V/wl0Sicscan4Lyv2BMKOtfadiwXuFZHObW5jMhY
         Vz3JmpiEijpWdPsv5DLHufy+qd4B7E1+rEatPsikLM3k0W6eLf3cyW4OwT2RZVB/KXTF
         hT+DoKCh+Z/a77P2S2LAUvPY5BAlApDl0sISSWbXip+cBXdxhYKkmgtYsE8TDwARSJCG
         1z5zIDZkp5LMaTrvU6AEyXW/ieSmvhaoJGiHEY3hWjL35fAercK1L2+ZV4aQo4tbzmTL
         sp0V850WUs59tum2+t3Sy71KEPZc+pGE3nAIjjxlxgVmEU1rmQ447VEDQcR7jlKBar0/
         rd1w==
X-Forwarded-Encrypted: i=1; AL+hErGEuFnZPqYxe1Qmc5sBnB/aKzhs9plKCk3v9j6uX8DSCPaEziWixs4dMPQRLBEfL+5pfZ8K90VSLDTtM84=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYqaLD8pEJFoVHlVD57hOiz14Er6j0byYqK8spr4ewze/UHHMN
	3I/vq50Od98AfsIN9BGsLjBXxEI/2wvu/MnrUSOqyZ9WOFbFt5oA3GQb
X-Gm-Gg: AZFdTZexxaUbMD3jGAOPja6Lyx8vDEvBJ6YYtKjUr2RjUvBB+KqJiM0bNQlXcYvTQCm
	Uo0Vd3LXB6TKJOuAxKLXqFtIO75nf3XowsgoV+UcCKQ8CncmaJ/ikgV/WSDGQvNbdJWDrcdoerK
	QZjtUie5NAc8X5vuuPANt+ESGAbhAWDJI+QCxAo+0nc/jk8/UJ1KN7Sw6iFyt9Z7MlogzEOsFwU
	pmniKnpdGsqzyHkNBnBrmSSf9aErTtt3SCVVug2BSb3DplnG0ibvjEkT5gxMcIvIFGtERlIlZ/X
	A8bSGoiiui0U+iRlV21nTrn3gbjan9MRdjdAhm47YP98PGzmVaYZalXPUleqgTB1dBRtSNOXUiW
	r+1bYmPWGTW4yST+xWlaU+iGmxUVVnXI8KA3PHTJUEERzXUxhR/orZA8kBTca2sQv+IC/l0lc/d
	V0aOVssT5WCEKQKhkWazVvTP2+y13jsmxrAk4qVlK0lTpZiVnCSfWswyZPSkh9FcuyVvZ56gLuO
	ba/nizvS036PZZ7ut0KUB0bv4Nck+sII0EENeYiDXGLvRhF35J7osDvBWqmWXc+MRwbFKGm/U34
	pq2Z2QymWNkIPGwKIB2tPqKqatCl+WJvqSvfCov26n28eIKuvweCnYxzfCDdli0=
X-Received: by 2002:a17:90b:5292:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b5e0622d21mr4993409a91.27.1796532916125;
        Sat, 05 Dec 2026 20:55:16 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm17062118a91.15.2026.12.05.20.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:55:15 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Eric Biggers <ebiggers@kernel.org>,
	"Chang S. Bae" <chang.seok.bae@intel.com>,
	Andrei Vagin <avagin@google.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] x86/fpu: Disable shadow stack when xstate support is missing
Date: Sun,  6 Dec 2026 12:55:05 +0800
Message-ID: <20261206045505.4051381-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On x86-64, user shadow stacks keep their settings and stack pointer in
supervisor registers saved across context switches via XSAVES under the
XFEATURE_CET_USER xstate component.  Callers reading that state, such as
ssp_get() on core dump or ptrace(), expect XFEATURE_CET_USER to be
enabled whenever a task has shadow stacks on, and call get_xsave_addr():

	if (WARN_ON_ONCE(!xfeature_enabled(xfeature_nr)))
		return NULL;

During boot, however, identify_boot_cpu() runs before
fpu__init_system().  Since commit 0dc2a76092d9 ("x86/cpufeatures: Enable
CET CR4 bit for shadow stack"), setup_cet() sets X86_FEATURE_USER_SHSTK
from X86_FEATURE_SHSTK before fpu__init_system_xstate() reads the CPU's
XSAVE state mask from CPUID leaf 0xD.

When fpu__init_system_xstate() checks that mask, it disables AVX and
AVX-512 if their xstate bits are missing, but leaves X86_FEATURE_SHSTK
set when XSAVES or XFEATURE_MASK_CET_USER is absent.  Also, cpuid_deps[]
lacks a dependency from X86_FEATURE_USER_SHSTK to X86_FEATURE_SHSTK, so
clearing SHSTK or XSAVE later leaves X86_FEATURE_USER_SHSTK enabled.

On a CPU or VM guest advertising SHSTK without XFEATURE_MASK_CET_USER
or XSAVES, any unprivileged 64-bit task can turn on shadow stacks via
arch_prctl().  Context switches then neither save nor restore the
shadow-stack MSRs, leaking them to other tasks, while core dumps, thread
clones, or ptrace() hit the warning in get_xsave_addr().

Record X86_FEATURE_USER_SHSTK as depending on X86_FEATURE_SHSTK in
cpuid_deps[], and clear X86_FEATURE_SHSTK in fpu__init_system_xstate()
when XSAVES or XFEATURE_MASK_CET_USER is missing, matching the AVX and
AVX-512 checks.  Placing this check before the xsave_cpuid_features[]
loop also masks out XFEATURE_CET_KERNEL if present.

Fixes: 0dc2a76092d9 ("x86/cpufeatures: Enable CET CR4 bit for shadow stack")
Closes: https://lore.kernel.org/lkml/CANypQFbh+s+dORvfGnJ=Wp-2VDQPCJ7_wFWiVkVacdJA_U=6Ww@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 arch/x86/kernel/cpu/cpuid-deps.c | 1 +
 arch/x86/kernel/fpu/xstate.c     | 9 +++++++++
 2 files changed, 10 insertions(+)

diff --git a/arch/x86/kernel/cpu/cpuid-deps.c b/arch/x86/kernel/cpu/cpuid-deps.c
index acbcec394ef1..a1a7b2c1b2f0 100644
--- a/arch/x86/kernel/cpu/cpuid-deps.c
+++ b/arch/x86/kernel/cpu/cpuid-deps.c
@@ -89,6 +89,7 @@ static const struct cpuid_dep cpuid_deps[] = {
 	{ X86_FEATURE_AMX_BF16,			X86_FEATURE_AMX_TILE  },
 	{ X86_FEATURE_AMX_INT8,			X86_FEATURE_AMX_TILE  },
 	{ X86_FEATURE_SHSTK,			X86_FEATURE_XSAVES    },
+	{ X86_FEATURE_USER_SHSTK,		X86_FEATURE_SHSTK     },
 	{ X86_FEATURE_FRED,			X86_FEATURE_LKGS      },
 	{ X86_FEATURE_SPEC_CTRL_SSBD,		X86_FEATURE_SPEC_CTRL },
 	{ X86_FEATURE_LASS,			X86_FEATURE_SMAP      },
diff --git a/arch/x86/kernel/fpu/xstate.c b/arch/x86/kernel/fpu/xstate.c
index da303714379c..6982913f2f00 100644
--- a/arch/x86/kernel/fpu/xstate.c
+++ b/arch/x86/kernel/fpu/xstate.c
@@ -861,6 +861,15 @@ void __init fpu__init_system_xstate(unsigned int legacy_size)
 		}
 	}
 
+	if (boot_cpu_has(X86_FEATURE_SHSTK)) {
+		if (!boot_cpu_has(X86_FEATURE_XSAVES) ||
+		    !(fpu_kernel_cfg.max_features & XFEATURE_MASK_CET_USER)) {
+			pr_err(FW_BUG
+			       "x86/fpu: Disabling shadow stack support due to missing xstate features\n");
+			setup_clear_cpu_cap(X86_FEATURE_SHSTK);
+		}
+	}
+
 	if (fpu_kernel_cfg.max_features & XFEATURE_MASK_APX &&
 	    fpu_kernel_cfg.max_features & (XFEATURE_MASK_BNDREGS | XFEATURE_MASK_BNDCSR)) {
 		/*

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

