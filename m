Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160622;
	b=n/Mppe1c3cNGxqnlnGZcKi5n+hmCkyBGAi6RAsc42aYhFwpGkMf8/SkA9oZJn+lPw2Bu
	 I5GIeCgSu47VJYOxA9tGRCPz+BorT88LvmPeV7a4qu/5zQ4uOZlLDQPA9lRQsFrMQOkGX
	 z/pSiFYK9GabgZ8mlL4B0ACRwZIgV4HOdvuW71Kv7C6UE6wmKs+IsHgBQvPEV6IUdilkZ
	 FKT3IBMbOMAfjLTrRT/r71NDSIjG6YelQlp/XYEust1PRX1GS9AL8YPRXcs1sPxiXLYCZ
	 zqzs/hdleEbVSRgfeX+eatR3JM7vQQdJMPav5rW1jMDtw0iLz6CoOi6g+qG3W9xU3VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kOOK+bsD1VxgzGpirHLCvh5mi/JJpKg+rHJv1aMBJno=;
	b=peY/4gx/9RDwOF22NnRxcr8sgrFOytuxDOF6ZHVlUoYEVhns2ayKSz9bDWL/J9DvDJlm
	 QN12qsTyhn7MMSn5HIwAo4wDxv2t/hPGfXoa1orIBVAed/AvOFL9JBT8pAVGKXRGoeCkF
	 PVh+1ouMORmXoZ3C1c+yK5rBckwNGStOAVw6NoinJixG1vB2bLbQ6IUN6kJRCnbWPv6al
	 PdcpSj9IKHL4SpVGqo9/pFhUaSxQYuMnaLRIMW1IavnJ1K+EWT6ye6+peUjHPP9m0jHTG
	 yrwvB2JM86biFIxoCnl2dx4YWokVW85vbZ0y/xy4if1BpOsCZRxH5pzoFuQVOwVTc+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laF9D3kU;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B38606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laF9D3kU
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1933714f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160620; x=1798765420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOOK+bsD1VxgzGpirHLCvh5mi/JJpKg+rHJv1aMBJno=;
        b=laF9D3kUBOlYO6YgJ5bjnh2i27DIhC7G7ZAVi4d9swhfNXdUkJouKvmyWmNgjvJq7d
         +zE1jWuDOddkguYqDo33Z9V22SBejRqeY04tcUGeQEwnY85lvhyvve/fLfxIfkrf8Vef
         oz563B6gj9pOC9HWLN0MSZmk9dywSzs+o/WMYyfr+D5b9YWvrgzQY8Vd3EZo6RyIzy1R
         59bR95LpzjZu7urQ8dWE86DiDp5kecDG5sfNMdX/AAP9mwOIpJ/gsndvKQTXPK5zvfj4
         I4xLLkQtlSLPYIlHLHmZqDUg4++bf5tHZ353byinNvnRsKAmS0lwN35giLmGuELjFX53
         f1fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160620; x=1798765420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOOK+bsD1VxgzGpirHLCvh5mi/JJpKg+rHJv1aMBJno=;
        b=V7qhG9bRIZBTXehKAcx6J0OqV6DCmS4SXd6LY8WkYsVRKB4xs3yMEi+GZw03nw1PQl
         /1G/Q8eDTpPVVjj/TU4GLaaG25yfC4Bn84lBZLZPmPandgNO59oxaJ0jOzdpZNFx94OM
         rDq7HwjbMH9T7Ce670VmFiZKMoyLo4fuIDHcdvPqSSAliy0Zkf5GzDcv7O+HXzKPsef3
         qLob0CJWkGvevvRdTSX3VjGhCkDFtr8R+sVOZjZKyUkAeTkuQmNxDURyGAtuAsBcJpI7
         j7Tbwy86l31LLpjzd5+TwJ+VDkU3fSErF5GMAmJrZ5phZNqxGxMLt7kgjgT8nXpd0J7R
         4fCA==
X-Forwarded-Encrypted: i=1; AL+hErF1O1s74BOHXZEM9qlLOsyxe7X2iE62rZ1MrszRQC06V7B1Xr/jwaHmf7DDFduipV3ryG3IkCKmhAfvte4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7VtLrafOCYjliG68LJYAOwDqdlaFwg68Ply+EJ7Sdc4hdOc19
	1DFBuPzdETspZaHO5zK96pn7vvL+zCwFbjWTOnKMJ1J3yTB0Z/qqgl91NX/nOq5lmIk=
X-Gm-Gg: AZFdTZfF0AiKFCbGRPSofDadqzs2FVCP6Ix59pweln5YVZ9ybk6F1sWzj4grUmb6lua
	VDmb7yrs9veI+KGG7LrNiBR7XbheoMJ+5G2KAhh7koenqedaFnIZgaRt2RejYWVXppoP7Do7N2R
	XoUIe92d5QdXoqpCX2cBRNEPWmO4qCa1rNzbrls6SSo/4rFCYdC6lZT2RnBS5wzDIwHCAHPIpwQ
	b2J4eo9p0/QQ8EQcmE0r8TRO8R5cnKQQHBsW2434ErkcM1Z0yFPawHM5NTh94mITdRes7MnEu0v
	9XBWo4JX+D+VBNyGI8Jv6ycxHq3jcrXPYJvKmx2kr1btv4x0kwyg6rIRFiFxJofcxFd8y3Gcosm
	N25YGbQVQZwabIxcwNR5YPlBMauB1pM97DsbLrCQAtDbjajjGVoIoEfndy+HPl2vPtLxRQeP/cc
	FV6dR0pqur4dIp2DFwywtQNNM7f8+wh0WsAod1kEwoDyqq0ci5YAPsdDpn6goSSOei80kasX6NQ
	3xC76w+rL5w0fuRz8gn1bNnIiatiNYuSp6yexJXGKmGuvu8q2Ff5hBijxmMIO11rksgpt535d5D
	YYBHL4rtBrrk4Sbrtxq1NJIiFk91vHTIupm4fUqC3uwI4iTiGRCawQWNg1rYWPtcCwDfttWuBOA
	f/kKtoq6q5ieYDO3Yqu9Y66FRRivfKgOEARctaSvW0WEoFsB9w8Lv7qYl7P7QhfIjMdCbZMUtzh
	/TH2vD+j1GbcT6O6o9sB1tEorBh48CZOU7BWJlnfm5KqW9rw+cnpXkuDM/JVIv+5DaVlj1+Wvrf
	iE=
X-Received: by 2002:adf:e008:0:10b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4effe7bd25fmr12479050f8f.21.1798160620293;
        Thu, 24 Dec 2026 17:03:40 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm14423675f8f.35.2026.12.24.17.03.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 17:03:40 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Anatolij Gustschin <agust@denx.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/52xx: Remove duplicate labels from mpc52xx_sleep.S
Date: Fri, 25 Dec 2026 02:03:38 +0100
Message-ID: <20261225010338.65986-1-pepe.schlehofer@gmail.com>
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

_GLOBAL() already defines the label, and mpc52xx_sleep.S defines the five
labels once more. GNU as accepts that, because the address is the same.
The LLVM assembler does not:

  error: symbol 'mpc52xx_deep_sleep' is already defined

Remove the second labels. With GNU as, only the line numbers in the debug
info change.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
To build mpc5200_defconfig with clang, "powerpc: Use cmpwi, cmplwi and
cmpw instead of 3-argument forms" from my e500 series [1] is needed too.
The two patches do not depend on each other.

[1] https://lore.kernel.org/linuxppc-dev/20261225005854.61216-3-pepe.schlehofer@gmail.com/

 arch/powerpc/platforms/52xx/mpc52xx_sleep.S | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
index a66eb311b..4d3b165c5 100644
--- a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
+++ b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
@@ -7,7 +7,7 @@
 .text
 
 _GLOBAL(mpc52xx_deep_sleep)
-mpc52xx_deep_sleep: /* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
+	/* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
 
 	/* enable interrupts */
 	mfmsr	r7
@@ -64,7 +64,6 @@ mpc52xx_deep_sleep: /* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
 
 
 _GLOBAL(mpc52xx_ds_sram)
-mpc52xx_ds_sram:
 	/* put SDRAM into self-refresh */
 	lwz	r8, 0x4(r4)	/* sdram->ctrl */
 
@@ -116,13 +115,11 @@ mpc52xx_ds_sram:
 
 	blr
 _GLOBAL(mpc52xx_ds_sram_size)
-mpc52xx_ds_sram_size:
 	.long $-mpc52xx_ds_sram
 
 
 /* ### interrupt handler for wakeup from deep-sleep ### */
 _GLOBAL(mpc52xx_ds_cached)
-mpc52xx_ds_cached:
 	mtspr	SPRN_SPRG0, r7
 	mtspr	SPRN_SPRG1, r8
 
@@ -151,5 +148,4 @@ mpc52xx_ds_cached:
 
 	rfi
 _GLOBAL(mpc52xx_ds_cached_size)
-mpc52xx_ds_cached_size:
 	.long $-mpc52xx_ds_cached

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

