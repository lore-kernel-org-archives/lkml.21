Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160340;
	b=B7E24fFTz6t3cf9Y5F56DOMrNSi5FfBzvZmitKrNdukAro07EdiaBIQQmWUntHS1HfX4
	 AtSsHs5uDMn4u27lb6va3Z4u4M0Q5QXMr/iN10/1VQJMNahTvcffRLhQ2XLBJG4zGc2qj
	 3CCF8zVhObfLITArJSd+1GvTe/vmafoKa02oAm1F4UTlptWzku8N/S8lDo82od2lBsA4n
	 rTnw9Y3LUGkCF2YdTV5gZ+/+Xeupt3hh8JyzifunL6GZel16YZJL5SNnd24uTKcb0GP/m
	 14RHiG1DlCYcmAsvTqUPrkxrmJ2JlRYlJGKB7SKkE72HRlT4VGw+hM4bJo05ao0gN3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
	b=DNYee2m8Es7eh9/cwS25qziDtnOJfReIEzsF86IgO3T1kFUEvl7DS2dg+PU0mVfJLHuo
	 8lDsJJTNKVbOFBlqxn8+8Cmk3vswO8WLLaQIufUbY3QMv2x77Z9XpLtoQKnY3MLGJ3Hgq
	 qPrOMuFlWZd0YGRUw5qyq2VexOXxEBxL3o+p8ajNlamEE+R4d5vDYvk9znMzC/ET6Yjz7
	 eZ7OR+e9/A16CEktf19ufVEq2t/Aqfs3E/Xlk4h2DqDx/0GtSPrjdS71U/1XlpFR3iAds
	 uuaEqA48QZyH5LDgpRgXhivnl/4w5SRt3YVwlWkgAIdw0EaByDdsAQensZ29Tpv753w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7dAnXmM;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EE3606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7EE3606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7dAnXmM
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so30248145e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160338; x=1798765138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=m7dAnXmMb7OVuJJ+6wQL/rXWz71m1mH/LRK0Qa2WfYJrNhUzhXXpCexBHDjiHOhlV9
         g+I19du+GcBE1o8M67S0uTJvy/4J2YnXdrF2pMeRh5wJiGLbECoGOTcU+rzrg1pmMprB
         T6e//lXPgjQS10/GiESnlLr+hiEeuHpGF+pmL3APEyJLRb4FQglDPKF3rmVV2++iFXg/
         YzcLcMaqSJk2DsurhJJQZMkRFOtzUPwMSDOG/F4S3XUHe514QkemMhs+0tj6/XXoAx3k
         lQNrf557d7pbWwDw5Wmpr+ZKphaZZAUmZP/gLAE+Ad7hezQd5SWoTC2i3F2drG6NKZWp
         ydXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160338; x=1798765138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=oNe4A+J284mAl2o4jMHzAk+cEvkIp20a5dM1UD8qcFm9xwNcIejUayBa+Tv5sCZrMJ
         M6mgT/aDrsFTf0MJl9ozWOcnjxtE97UsZao8Rrp3kAMIacDvuoFuBGNUs7oapffSah9i
         giBakkRL3jIhWFNbTj2MC+mWNxafrKZm0B27af1D9mxOXc0hn+bkdzI7xBgoX8CZ/7Wj
         qi5SxT2n8oWIeFyaWbDJQoH7SXU2XZh97Kp2Lm1hULvLvkEuQVa49wFI0XaCHtGs8gaB
         ITZKiD7HPUOHMq280a9pY3wQNNujL3iOCvTERSbucISBJFW7DllkSaWg/BUOr9Vj5i6n
         E2sg==
X-Forwarded-Encrypted: i=1; AL+hErFT0a/4QSSYXAEgyCwBp7doRsbD3nWMPnOU9j/JHoKv6pPdzi0BabCJQfwp9mLuKdNH3ihdypclp8QzrXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9wTNQ/MhcnVqUqhvEApN2P1/uUI0+3X0GYW7OZuvQ50fjOFC7
	z+wOG7sQh6V060HKwJaJ2/8ZFdt1BK/bhWfbp2GofA/uMJmu/Y7hmfBL
X-Gm-Gg: AZFdTZdyFAOtFGQ227sqx0CoYvr6vcpouw9wNUVmZYQ4ISW/WJuDGFc1Es1J2YCcD+6
	P8428MYzTqJC9M3OoD3LNF1Vt4/oUf3q5s10it2KpM8C8XsBI9yxwVROIriI509CBz3KvKTgudw
	J4I1M6oXtwix5zNR9cpWXObtWTl+FSXwr9QuusqQE5JASkM5IB68+Y7ag0/c8J4PEkzkH+yBli/
	J88DWiLvheKnxwRJAWRm2XE+KdVuB+KT4I7Pt6N9gkaZHG3Q/XbZKjEdpnZGxpAzUc1cXNetkG3
	9NXNKzslS/w+M7M94g7t5HzzNjjFuFQap3FZGGK0GEgLKkd9be4tV/srsqbL/vWluHvpMgk2MKl
	VL3l5IY1fw3QZ7PFnvB2tHeWyuBbgbh+y+Hm3AMSo2sqBEqlNqY2Yf01odOPu9EFBD/EbDu4/bJ
	6JgvIYWHNkpyChjqbLfoEg0qMuVciWcmqfcSYIoJ+KKj0hSiuWtdlqpwnRoAQiDN8Lue/4BMglw
	8QlTGHhu/L/fE8wn+5jbMWmv3BwvoS07rjlutvDOzkI4u3k5ruQP/YvQngnvB0OJG/vt1p7FEek
	1efYDbC9/Wn3Cx5/H7My3ykXRYOl2eFv58CiJIZbNVUZMp159kgq/L1bsXIAKXsOAGnbdmbhdhg
	3pSVAJcSlaRfIqLRF6YeFAewjxU+kesDJdy8JhkSbXlG6Yj0AZ7+ZYTV6ERwQuXXQHHHFWHaxzz
	wolHwxDjLsAJ+reV2P1L5d6rL7a6cj2EO9b0MrKzEGIwWHBt8C28L/dCUbu0Qi4knPdNtOsSjM4
	Oo=
X-Received: by 2002:a05:600c:1f95:b0:4bd:c97c:c886 with SMTP id 5b1f17b1804b1-4bdcf8dba74mr184944005e9.27.1798160338228;
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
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
Subject: [PATCH v2 2/4] powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
Date: Fri, 25 Dec 2026 01:58:52 +0100
Message-ID: <20261225005854.61216-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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

