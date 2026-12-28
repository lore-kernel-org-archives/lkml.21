Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426015;
	b=gl0bYxPnpMGaAMBChLB7rWs9ooSSWZL2RyHgk+kOPlDoT4sMcRa+VXEuF5eCr2HE/r19
	 WdYNzBQKRclYd865467vdLWvbFXVOvWHPhxO/mqYyqaBTOWjKQz/8lEiFQGlDQzgLLmcp
	 SZYxfPLle7vnUTRgYtfUerG7v5ynuNxVvwMnlbAkwpstsUFKD+xaykkwZ0qxrD3ozjdFl
	 52tXzjiIuRqJMp+VRM1DPRJA2WlXQKhJK4fRbI3kAzzU1eZDv6APsnmGWuTwf2mgDf00M
	 zshRNAju1GJG9OVcJ03/OGgWgEGNADjpZhaAH42d13c9qxmG+OT93liMJx8hAk6Jecg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R106GEv/j4DuaJ7UXYJQpRsW2mVkUOwniWkk/eGDsVk=;
	b=k5+2GDRurJ32l66xDp/qUbe4kb2I5RbxWwRkdW3D74UJmsVPP2EBs98lPYJ/KxfRQ6wn
	 teIaeG4O2pC3T683ylT5KPU3rVU0QW46t7HZvpNp1BrcFjqzMER6+MK4z1EcYfCnCW7Ew
	 MwK0AOx1rokyKVYsUlH1cjH762e2liFErubGZ5ix/Ey9fQcT8J9oTIYB9La1j1wPzqfiq
	 1FjBldvy3uX8gET9VJ7AEX29OAn7YBT6hSUrv491fY2f0nxU7bjywpI9ZVGTabm+lvQEL
	 V/4RXujTFZJxH2v4NXBdxFOqc5kQh714ONM+kx1QMQWsG4QGrVAW0+fXGKYi1WwOdjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZDAviLXG;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BBF606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BBF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZDAviLXG
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f738ca2b60so25229535ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426014; x=1799030814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R106GEv/j4DuaJ7UXYJQpRsW2mVkUOwniWkk/eGDsVk=;
        b=ZDAviLXGY2DIP5jpIpVx4tkfAUHrB/vE35LEtncnrj0IQdYlwnDR7+wVBV4n7a1v++
         u43h3i2sve5cMLJjm8pjXk9AiJmGBYZInl8GROSVXAEnf6JWXoL/kerU/Nd1zAADGqTp
         Y/5Fg2yrGbgzWhNmB6pghaHDT0/XktjVG204hFi8mUYohGfL3yn/bkRKQ5M7Y9E/2fH1
         SR0d3H2Izfu1bXJlyrE0yigDLHhYdzcOb8CphgAzez6ZIzF3qY+7dV09mRNj/V/oJ065
         YfE09Z7VGaQyqTaBroWusxvsCaOAiPcyerBcYTHGZ37x+JDTgGVdDM2Ocy7UgKiyK/9S
         2rtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426014; x=1799030814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R106GEv/j4DuaJ7UXYJQpRsW2mVkUOwniWkk/eGDsVk=;
        b=J6aDfVaQ7gObeaUNbb8bSxR2JhJarmh+8UGqmnGWHsdT1rrg2COJKYqylYxMybfljY
         fjITNFQZgP+7Nmd5fmWAZSw4MRoYnjvznvcHDMv5SevKPuuaNlTPck4CpSCrTkMVBgIo
         f15YxV+LcaZVTHM3ltB2cwt8Wd2aK4ikrFOSrysvb/FLlsRjP2LoRnIHedRv90bJfyq/
         F5VQwqlUXkY1/nS7KRW8C+dqSvJz5n0rzVTi2MEvU8tms+uZU5JbXuO5FI0j0Q231zOD
         5075JParGWbmfdUYw7V0T3VnDl0xNiNnMac3g5WpiWq5VIMrhkeVBKShdy85k3T8M5Wa
         N5fA==
X-Forwarded-Encrypted: i=1; AL+hErHRIUvY7eJG42XffFdOW46YKxcvXhQwGWtemf9Y7achizc4WxM6gXS46tP6SChJQAwxnCVt9PI3dQXjmto=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpF37Y4ivzhXpGaAsLh/toAKVne3Hhc6UrRxJqSbqx7vnIJzhW
	+Hn7vmRVkF2icKULfJL7QzvEVdChNpLu59hZcqfYdTBiVBoO+H4DLRPU+tPGBWHFQpY=
X-Gm-Gg: AZFdTZc1PWkrSMb9kslC+1s5QPaB4Rm0GjWTFJh6ODcs4mNqnWH/y/139h+JxY78/wG
	GL2ix/oFn9BsDJ8TB5DJHqS6gCVmySi1EjXEtXzCPSAKLEe1kayVmcEBEGbKAyAOSPPJIXBE/xO
	mM23/WsvwMEsvQi00ZXgAH25lJUJ+JBt0BadRFMfvEDXXAIOb5TIDDCZEANqYnTZIHHL4AETgSi
	IkQYIO1CCt0uFTsFlhyn6M/bMlRdOrcpLhVWom4majL6ZDI5bJdkt6o22D9gWO9NDfMPDY8tBo6
	afo/JG88UwRgCetSRbhp1us7kznzW+2bKNYWoZdHTW0a/fir2+y4nm+cWUUZp1eHgVIPA1UJKq2
	KNq1QcoMCgWVn2J/gCokdDMgN2TOJaBPelPm9S/8JgFytZpQDtZUhMIB42+JFbsuitOb9JABs3A
	KHcLqpw5XlJmnc+8XGSbzPfqQLqq3ZLk4XJ0oVpucmSiIycRowkfByjCKT25+Br1u9EvclsxIsv
	VQp7/vB6u50etFocK6Q/cYVoxlnK+4wOzwZX+5slIWmWvR/FVd5c6awSJvv05fVTjjgiFC8BDIv
	PcsH6tWo71GHhpWZFVo9BH1K3rRJEKVdQpYk7L14dfOhvHU/7XrYh4zgCpCeXsD7Q5D+MQnCuOo
	nSLwKqZ4pka+Mag==
X-Received: by 2002:a17:903:46c8:b0:2f5:9823:8577 with SMTP id d9443c01a7336-2f7723d951fmr144437335ad.59.1798426014284;
        Sun, 27 Dec 2026 18:46:54 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.46.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:46:53 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	anup@brainfault.org,
	atish.patra@linux.dev,
	oleg@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 1/5] riscv: fpu: Split FP state save and restore into macros
Date: Mon, 28 Dec 2026 10:46:29 +0800
Message-Id: <20261228024633.96310-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261228024633.96310-1-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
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

Use assembly macros for saving and restoring FP registers and fcsr so
callers can reuse the sequences with FS already enabled.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/kernel/fpu.S | 40 ++++++++++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/arch/riscv/kernel/fpu.S b/arch/riscv/kernel/fpu.S
index f74f6b60e347f..ae82214ac7a15 100644
--- a/arch/riscv/kernel/fpu.S
+++ b/arch/riscv/kernel/fpu.S
@@ -19,11 +19,7 @@
 #include <asm/csr.h>
 #include <asm/asm-offsets.h>
 
-SYM_FUNC_START(__fstate_save)
-	li  a2,  TASK_THREAD_F0
-	add a0, a0, a2
-	li t1, SR_FS
-	csrs CSR_STATUS, t1
+.macro fstate_save_regs
 	frcsr t0
 	fsd f0,  TASK_THREAD_F0_F0(a0)
 	fsd f1,  TASK_THREAD_F1_F0(a0)
@@ -58,16 +54,9 @@ SYM_FUNC_START(__fstate_save)
 	fsd f30, TASK_THREAD_F30_F0(a0)
 	fsd f31, TASK_THREAD_F31_F0(a0)
 	sw t0, TASK_THREAD_FCSR_F0(a0)
-	csrc CSR_STATUS, t1
-	ret
-SYM_FUNC_END(__fstate_save)
+.endm
 
-SYM_FUNC_START(__fstate_restore)
-	li  a2,  TASK_THREAD_F0
-	add a0, a0, a2
-	li t1, SR_FS
-	lw t0, TASK_THREAD_FCSR_F0(a0)
-	csrs CSR_STATUS, t1
+.macro fstate_restore_regs
 	fld f0,  TASK_THREAD_F0_F0(a0)
 	fld f1,  TASK_THREAD_F1_F0(a0)
 	fld f2,  TASK_THREAD_F2_F0(a0)
@@ -101,6 +90,29 @@ SYM_FUNC_START(__fstate_restore)
 	fld f30, TASK_THREAD_F30_F0(a0)
 	fld f31, TASK_THREAD_F31_F0(a0)
 	fscsr t0
+.endm
+
+SYM_FUNC_START(__fstate_save)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	li t1, SR_FS
+	csrs CSR_STATUS, t1
+	fstate_save_regs
+	csrc CSR_STATUS, t1
+	ret
+SYM_FUNC_END(__fstate_save)
+
+SYM_FUNC_START(__fstate_restore)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	li t1, SR_FS
+	/*
+	 * Keep the saved fcsr load ahead of the FS write so it can issue
+	 * without waiting for the CSR update.
+	 */
+	lw t0, TASK_THREAD_FCSR_F0(a0)
+	csrs CSR_STATUS, t1
+	fstate_restore_regs
 	csrc CSR_STATUS, t1
 	ret
 SYM_FUNC_END(__fstate_restore)
-- 
2.39.2 (Apple Git-143)

