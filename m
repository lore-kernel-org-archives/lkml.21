Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796533975;
	b=MgLZKVV/4h3apPQ2DOEBZnko3dWiDW8xIIiiuTkar60yM4CY7ElD6+W2G8YnXIwvbfO8
	 gbUeKYAH2hDPZo/m3I1ZZt7n2rlu4XfIbZHRXdACuJADs5Vg8bMIo4RcKyWUvcJWo5hpK
	 nH4t0vDRoxKSqqciLCVEAx8Bc8Wdrw5blS7/aZIkc/n0XFGwYAJF0b8n+7R7uNFG6hTNl
	 QfDWrrM91VeCbu7OdpoS5ipwv3hJD0B9O9R4uoMeDkPKYnfTkiEuTKL08sTEua8fgiwAZ
	 aqd9JK4Fi8iA0fCECkRJlWnu5Jnhb+x3ogOFeZEjIYFmDdY0MgCPiiEUZOZ/ckwE1lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796533975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6IeZc9NOQTyA41cClCprPWog0/qmDtUnCwA9MIryHSs=;
	b=fqQDWM11NNVvV+ojdwB/a2Twaaao1IdjokOe7PFL8bMlJDOCkuJoQKzJsFseiXblOt7T
	 sKd6owmnhwWkDiV8qV+huUbgdEpru+Fccd6OCy4G6obt6AhWZlKvbBw194whGzJ8nyr5u
	 lGaeciSUqY3GUyUkg4e/xPlgDgCUd8Jz6wz+lDwM8yZq9iz/0oJBJWBrNjEudpAMgY1f3
	 t6SWwjKwutbliW/KT3UFxEfiePGMoUUSUYLRxdDgJvyOhb+8jxaruwpEImbaRlX/dPWFa
	 rg/I4CU1SOwImQum229JawWvCQEFI4qeMkE5eWDAJveotuYAaUoRHqZrWdPd26o1JEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V40RwrmF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDBC606A335
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V40RwrmF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424F41F0093B;
	Sun,  6 Dec 2026 05:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796533975;
	bh=6IeZc9NOQTyA41cClCprPWog0/qmDtUnCwA9MIryHSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V40RwrmFMsYLzJiY1W/7up6b3rndNtjOXBeotb7yO8peMhdyflOm63pbswjhu32Ov
	 LhBBEiJqs/BPZQ+adrj05M8WFLBwS24studVTde52clyhxY3RVHBS2O6bbvEsXLJlZ
	 ZQhh1lbdAblRpT82ZS2oKEqZxqBswsMEtVFHbiKiKRQMET9ElhUF97MkMzTaSylaMB
	 3CxCJ8qgeyEGBVkktyTmf+mt41yvH33GMGC83xyrACQAK1i2wTrgfZ3oK42VlHhlUu
	 N7taru8O+N1IAu/dy1ScuXhEp1k2ZNNkKvsjTOTVP50X4yH1zn4+ibA6lmNGG+9lgB
	 3kuDbB3PsKHNQ==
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
Subject: [PATCH 2/4] x86/fpu: Check for missing APX xstate component
Date: Sat,  5 Dec 2026 21:12:23 -0800
Message-ID: <20261206051225.298193-3-ebiggers@kernel.org>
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

If the CPU enumerates APX support, verify that the corresponding xstate
component is also enumerated.  If not, warn and clear X86_FEATURE_APX.

This allows kernel code to assume that X86_FEATURE_APX implies
XFEATURE_MASK_APX.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/x86/kernel/fpu/xstate.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/x86/kernel/fpu/xstate.c b/arch/x86/kernel/fpu/xstate.c
index 346aa126e1730..12759e17f3410 100644
--- a/arch/x86/kernel/fpu/xstate.c
+++ b/arch/x86/kernel/fpu/xstate.c
@@ -868,6 +868,13 @@ void __init fpu__init_system_xstate(unsigned int legacy_size)
 		setup_clear_cpu_cap(X86_FEATURE_SHSTK);
 	}
 
+	if (boot_cpu_has(X86_FEATURE_APX) &&
+	    !(fpu_kernel_cfg.max_features & XFEATURE_MASK_APX)) {
+		pr_err(FW_BUG
+		       "x86/fpu: Disabling APX support due to missing xstate feature\n");
+		setup_clear_cpu_cap(X86_FEATURE_APX);
+	}
+
 	if (fpu_kernel_cfg.max_features & XFEATURE_MASK_APX &&
 	    fpu_kernel_cfg.max_features & (XFEATURE_MASK_BNDREGS | XFEATURE_MASK_BNDCSR)) {
 		/*
-- 
2.56.1

