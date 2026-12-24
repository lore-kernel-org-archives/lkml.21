Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145759;
	b=QSj3SohuO0SvXnNSxxzWtXzHGBQBRkp4VIeUMGct3tuFQfxvTUKaRY//NvrSTG69vGrq
	 xtt0GG1cX0Vmc8mbl1IYX30Ra9OQgBronMM08qltOeJxggXQY4R5NHmBCo1G9PA1POism
	 KKxGGQPyM/0kf+m8UbZ0Dv5rg8FKxDrJBcoO/xq8VAAu35ABNMoVG/NhBAzaScL6d896g
	 f4qEptv+IAei24psOS2+KHhG5m3jgUTu6g1vjJFN6e80OaUpkWqsIU97yJIqMDpEHjC67
	 wiKYdzI6DhV+o2ld96Mw+UPtZ1ZbVM7aIEkM/AvYghZk+zqH+XRAVtWzxcF5e/mCS3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
	b=M8baDCYLCYqZTdOWB6PxfGIj8sNBYvhgEZEjmahn1MSacPQfFbXWp60C2923NCe6nfsM
	 kPOhCjMps5YqZXgObD4DnKaRgtoU8VY1avtAjIzNa4sDzMriQsZlP6++6iPBrHdp3YZpi
	 8PoOYdwaQMbsYNdTMgHeJ6XPiAI//aema4PXCX5Cee/bxrHd85QiSkA1qCQ8kIHtD1ed5
	 rJRUdAUsIUMifACzr8LEOr1bJFxKzk7ufnZj39vNKNUCncgMfL0Dd4LVl+ZdLlnMXW02d
	 Jo9EoZGflw7XFW+hKu2a1EsnDkf1fLZ0a2QJa4XsxnHVJSM/JDFf+i8wzNg2UPCb80w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4gtvruz;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A723606A686
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A723606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4gtvruz
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f151f8c807so661045f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145757; x=1798750557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=s4gtvruzujC/33ZBzwvaiu41sZUicFqIm72dWV9cQXGg3sBLkvVkNdJtWoDfXABFDZ
         97tonMB7zWMDJVLsBQ1/fmlL7fiWdKGrDVcAtdvRemXOi4Ed3KE4DnxMWBt8gVHLonvA
         0WqnZA9HinUyPNsfXTttaulCIc8V+3PGPFRrjBTgjB3ki1oODBvNY4Jz3E7X0XPMTD9Q
         ugOoL1w2+fQwqJ3GiYfSpWV9BJDbWYuMkSehF3iLk9IbRn0y1nM8YDjuWksP7OVXE2nu
         0K121u+86wLsJevR1uj6brpXb6y2gWAUyWVvnb2xBkiw7m8XBKNiZ7CZOtdlZFVe2kCM
         Tuqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145757; x=1798750557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=axbHfz89v3N+zNhsQc+b0218xtp0WaHKR3I89kRLOJGYPs9t/yz85u2QSAF+vxHPxs
         0l/IjfEGC9s9KgRMDEKNVfvFmjYNJlbOy9frlVgFcJApYAVjEj1OZZlx67vyWWwqwYXF
         KKSIfBxDlu5Qe3Yvw+Nr58KVT1iJQOqOHPqymbvvLtVHlsJFqPNYBmZ0kCeHxXzbAhyl
         EDluk1e9AVaeiN44QlSRsdc/UM39GoKMYPQhIyE1Wawc8VVE7ZLfOqmRTPJ34sUTw8Gt
         qO0ixLUN1gkJMM4NE4DC0Rwq2EHs8oKVVS4LVTnJDFwmxLn3G8XyjrRNYIk4RHIXDdIh
         PdqA==
X-Forwarded-Encrypted: i=1; AL+hErGXedTLwdikRSul3iSaB7s6LnA2WStf0uZMScf5Ks9ZBQrINDUYt+n+PJu2l0vYChOvgmC1qM7I8pYT1ek=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1ZYwtEjp7fYP5LsUbHzS0qL79eWxmVgMbw1hoC1EqFvX9m+e6
	OzBfxW/Ez85Y/9PR1DOCKMxdmiB3nKhKFzN8kr48N2A+dA8/WStiyC7Z
X-Gm-Gg: AZFdTZfbOxMrsuctkD9RGLjBycVxK8LkmOj76Y4EdVqCHRzoyomJlW399kgYLlIO5uq
	LXly1RVbyVxv+mksM0ulTAqyXrxc5ec94MhlMRAwFjCa6emPfnI4kVZkBcXTaYeSUp7WyBM5lCR
	vU/CejgCCGJcAZbWyAeO7x/lIDKLCID2EEG4zzBxo7pRB1lp/zqavvojqlKnuYE3Ulu7i0wuxPb
	c4SWYc+dyHS5p/eNmtfHOV0cihuzzjeIPG6uFKpIxeLNady6APU7SGJpxHY0Qh9soY9i2z4Xek+
	PnAC2F3c4WtCH+QnLXiKT/YaFFORsFzoyQ61hPbDa+HCduXToo5p/XZnvo9zzVt0AxlAETbYYip
	J9tJRq1/b1ouxDv0SchSi4Biz700h2/+K1fL3sQT3+bw5ABwAJeLQy/hEfewbKbrOoIDOme98UQ
	os4KKerZt4gGBRjmWRBeKQ5Wugu8tbW79kmooYT5heyYqFQK2+phgzzNpZhaH9X+LovSDHG1Adk
	asBGDwqZaEJoTeOgOOhuHhrvY1Wjdy+hNd0gg6uc/9hXW+dZh+El/V3kPznKitS8hZTCdoWwTzp
	g18F7Q9dowu/DeSqAkI8M0sEqTlqJf1PQTaZlmTEK5ZpecdzorAWGyBTiLTwkmSkb8cMmN2Nrcn
	h/G7WJRVYO1s8P0axuYySgQtgEJeJ59pefbJLRlF5ZOGKoJZK4VI+L2arcN2QqQu8piAb5Fp/Fh
	344hGGoous/0fOI+Fr2qGQ+V9kal51QawT91d57IGLUfDx35ecRq9iJbQlLOoN9DskFHHJktCXZ
	Jg=
X-Received: by 2002:adf:f384:0:b0:4ef:8dee:8ae5 with SMTP id ffacd0b85a97d-4f00deeded2mr13796762f8f.40.1798145756828;
        Thu, 24 Dec 2026 12:55:56 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:56 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/4] powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
Date: Thu, 24 Dec 2026 21:55:50 +0100
Message-ID: <20261224205552.40369-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

The LLVM assembler does not accept cmpi, cmpli and cmp with three
arguments:

  arch/powerpc/kernel/head_85xx.S:909:9: error: invalid operand for instruction
   cmpi 0,%r5,0
          ^

Use cmpwi, cmplwi and cmpw in the six places that are left, like commit
fef071be57dc ("powerpc/dcr: Use cmplwi instead of 3-argument cmpli") did.
With GNU as, the object files do not change.

Cc: stable@vger.kernel.org # 6.1.x
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/head_85xx.S              | 2 +-
 arch/powerpc/kernel/head_8xx.S               | 2 +-
 arch/powerpc/kvm/booke_interrupts.S          | 4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S | 2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/kernel/head_85xx.S b/arch/powerpc/kernel/head_85xx.S
index 8e17c8642..029f1d868 100644
--- a/arch/powerpc/kernel/head_85xx.S
+++ b/arch/powerpc/kernel/head_85xx.S
@@ -906,7 +906,7 @@ _GLOBAL(__setup_ehv_ivors)
 _GLOBAL(__giveup_spe)
 	addi	r3,r3,THREAD		/* want THREAD of task */
 	lwz	r5,PT_REGS(r3)
-	cmpi	0,r5,0
+	cmpwi	r5,0
 	SAVE_32EVRS(0, r4, r3, THREAD_EVR0)
 	evxor	evr6, evr6, evr6	/* clear out evr6 */
 	evmwumiaa evr6, evr6, evr6	/* evr6 <- ACC = 0 * 0 + ACC */
diff --git a/arch/powerpc/kernel/head_8xx.S b/arch/powerpc/kernel/head_8xx.S
index 393e19ee1..93b065be2 100644
--- a/arch/powerpc/kernel/head_8xx.S
+++ b/arch/powerpc/kernel/head_8xx.S
@@ -397,7 +397,7 @@ FixupDAR:/* Entry point for dcbx workaround. */
 	mfspr	r10, SPRN_SRR0
 	mtspr	SPRN_MD_EPN, r10
 	rlwinm	r11, r10, 16, 0xfff8
-	cmpli	cr1, r11, TASK_SIZE@h
+	cmplwi	cr1, r11, TASK_SIZE@h
 	mfspr	r11, SPRN_M_TWB	/* Get level 1 table */
 	blt+	cr1, 3f
 
diff --git a/arch/powerpc/kvm/booke_interrupts.S b/arch/powerpc/kvm/booke_interrupts.S
index 205545d82..ec468ff05 100644
--- a/arch/powerpc/kvm/booke_interrupts.S
+++ b/arch/powerpc/kvm/booke_interrupts.S
@@ -515,7 +515,7 @@ KVM_HANDLER_END /*Always keep this in end*/
 
 #ifdef CONFIG_SPE
 _GLOBAL(kvmppc_save_guest_spe)
-	cmpi	0,r3,0
+	cmpwi	r3,0
 	beqlr-
 	SAVE_32EVRS(0, r4, r3, VCPU_EVR)
 	evxor   evr6, evr6, evr6
@@ -525,7 +525,7 @@ _GLOBAL(kvmppc_save_guest_spe)
 	blr
 
 _GLOBAL(kvmppc_load_guest_spe)
-	cmpi	0,r3,0
+	cmpwi	r3,0
 	beqlr-
 	li      r4,VCPU_ACC
 	evlddx  evr6,r4,r3
diff --git a/arch/powerpc/platforms/52xx/lite5200_sleep.S b/arch/powerpc/platforms/52xx/lite5200_sleep.S
index 0ec2522ee..d6d3e871e 100644
--- a/arch/powerpc/platforms/52xx/lite5200_sleep.S
+++ b/arch/powerpc/platforms/52xx/lite5200_sleep.S
@@ -187,7 +187,7 @@ SYM_FUNC_START_LOCAL(udelay)
 	add	r12, r13, r12 /* end */
     1:
 	mftb	r13	/* current */
-	cmp	cr0, r13, r12
+	cmpw	cr0, r13, r12
 	blt	1b
 	blr
 SYM_FUNC_END(udelay)
diff --git a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
index a66eb311b..c87f0ec51 100644
--- a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
+++ b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
@@ -31,7 +31,7 @@ mpc52xx_deep_sleep: /* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
 
 	/* wait for it to happen */
 1:
-	cmpi	cr0, r10, 1
+	cmpwi	cr0, r10, 1
 	bne	cr0, 1b
 
 	/* lock icache */
-- 
2.54.0 (Apple Git-157)

