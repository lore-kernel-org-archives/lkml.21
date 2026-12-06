Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796533975;
	b=Uyy3VCWMIKKuhMIn0MTlRuj7J0GCgbKkCiOn0ovEX9UCQFhax8uUUNg2Ayiu+qsuYDjH
	 XSZRONPo0bbUpRHzf8z4td5YTbdTVEw5plCWon15G+yheddz2pZo6yJPhL4rD2TSeBgIb
	 YpihKGhta4F9PS6TDsp9A4wyMYlLorwR72mki/N5RmhlrXT5ZQ3KjN1S/rMkX5JPaXqXN
	 kw42g9HPVxFQeSWzGiRHQG08UjaNPuETAdcnXTRLBzPjRVG9AFjp6mpoA+hdXoca8GeaZ
	 3lCp1UPhPzfDi545NLaSM1EEt3yoYRNohj/SVWNNFl+dgMFPZZj6uyHOmEUtxyoonjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796533975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=j1N+pf7eK69QOanMk5bP0xlRcW7BYpgQqIlGhxrEUDY=;
	b=dwneFBxSrPForppXIk+D5EQBf+U7EX5TFCBVq1qD5/FwR7rhIfntW7odSz8AeQQJb2bg
	 3nLxkzJy5sWGKSv3D1QSvs5TuQmiB7JkFGql1cCHmicdT2aFtaSLjo6dd0wHMSBmQcmu0
	 ussSGac7dYz40XKY0TEUIAX+gpsHii2klMfgwLx7TbXO04rj5/5FwRdAhrBjrm5fICie6
	 N3hB3T70JbWPq0WASqTN2x7SaxQlfXvgbCojZolsr3zBHBOLEzvge3wJOrtfYGJki07Ot
	 oOuCOKLYqPNhQX/VX15WKTBaXOyIfaduMrpPp8WldOrBkd1Hyqpy0gWjb3UPudfcqAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZXgcFYJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633C5606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZXgcFYJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFFF11F00A12;
	Sun,  6 Dec 2026 05:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796533975;
	bh=j1N+pf7eK69QOanMk5bP0xlRcW7BYpgQqIlGhxrEUDY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RZXgcFYJ+aPowgEPLEcM0avTgeDMsDh5Wpx3bRaUDq2SbL0wj12eScstdiUrCDcyL
	 ++gDTQ+maMC9YIRdn3k3KQ5mjiscqZD9EDuwx1ZlkmGxVvOyu8g/Ef7HAeAPPh6q/n
	 MN8PTgdrsTReDT0/NG+M1Ab3PmVANF9koiwiiS945IQrGJPglUdAtnzyf7j54RUBoT
	 ddJ7bEeJEG7UVz+E8g8oQ/y5kZiy48BasbXepGvyusIeEAuyfdANeQzKl4jZGhkSr3
	 x4HPAvE1GmSea01ypZ2NAtPkAAclpzU6+/HwSX9buPGXE8wEhjqHtOa0wmoC+Mnnk5
	 vNnP3mS0fZRhg==
From: Eric Biggers <ebiggers@kernel.org>
To: x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>
Cc: linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Kan Liang <kan.liang@linux.intel.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jiaming Zhang <r772577952@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 1/4] x86/fpu: Check for missing CET_USER xstate component
Date: Sat,  5 Dec 2026 21:12:22 -0800
Message-ID: <20261206051225.298193-2-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206051225.298193-1-ebiggers@kernel.org>
References: <20261206051225.298193-1-ebiggers@kernel.org>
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

If the CPU enumerates shadow stack support, verify that the CET_USER
xstate component is also enumerated.  If not, warn and clear
X86_FEATURE_SHSTK.  Also make X86_FEATURE_USER_SHSTK depend on
X86_FEATURE_SHSTK so that X86_FEATURE_USER_SHSTK gets cleared as well
(both here and if XSAVE is later disabled).

Previously, on a buggy CPU or hypervisor that enumerated SHSTK and
XSAVES without enumerating the CET_USER xstate component,
X86_FEATURE_USER_SHSTK remained enabled even though XFEATURE_CET_USER
was absent from the kernel's xstate mask.  An unprivileged process could
then enable shadow stacks via arch_prctl() and trigger a WARNING in
get_xsave_addr() (e.g. via ssp_get() during a core dump or ptrace()).

This fixes the warning and allows kernel code to assume that
X86_FEATURE_USER_SHSTK (or X86_FEATURE_SHSTK) together with
X86_FEATURE_XSAVES implies XFEATURE_MASK_CET_USER.

Reported-by: Jiaming Zhang <r772577952@gmail.com>
Closes: https://lore.kernel.org/r/CANypQFbh+s+dORvfGnJ=Wp-2VDQPCJ7_wFWiVkVacdJA_U=6Ww@mail.gmail.com
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/x86/kernel/cpu/cpuid-deps.c | 1 +
 arch/x86/kernel/fpu/xstate.c     | 7 +++++++
 2 files changed, 8 insertions(+)

diff --git a/arch/x86/kernel/cpu/cpuid-deps.c b/arch/x86/kernel/cpu/cpuid-deps.c
index acbcec394ef16..a1a7b2c1b2f07 100644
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
index da303714379cd..346aa126e1730 100644
--- a/arch/x86/kernel/fpu/xstate.c
+++ b/arch/x86/kernel/fpu/xstate.c
@@ -861,6 +861,13 @@ void __init fpu__init_system_xstate(unsigned int legacy_size)
 		}
 	}
 
+	if (boot_cpu_has(X86_FEATURE_SHSTK) &&
+	    !(fpu_kernel_cfg.max_features & XFEATURE_MASK_CET_USER)) {
+		pr_err(FW_BUG
+		       "x86/fpu: Disabling SHSTK support due to missing xstate feature\n");
+		setup_clear_cpu_cap(X86_FEATURE_SHSTK);
+	}
+
 	if (fpu_kernel_cfg.max_features & XFEATURE_MASK_APX &&
 	    fpu_kernel_cfg.max_features & (XFEATURE_MASK_BNDREGS | XFEATURE_MASK_BNDCSR)) {
 		/*
-- 
2.56.1

