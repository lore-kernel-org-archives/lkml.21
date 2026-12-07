Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623022;
	b=ckP8/Ft6q6IeAapNnB4PiVWxP39Y8O6w4+nvEJyH0hAip2MXsXk3JnigvI2qO0s4gNbW
	 JtasrRrnYCC+kk4BoSFzHS5vA6295Je9a4iRRCgu87hlpHvkLAE0JJfCLezkW0IQltNnG
	 fes83FZjlfsXZJBlKF1KGLBS1vXAOnjxE4dUDJc2rZqObAuIUz8XdHEhs8kEte4qwzGrV
	 IKg6U1rFScErsVzWefT+hwg9vi6j5s53Z2PdgOBNmzedR8U/hq0X4YLRItuVEIJRcn2la
	 +z8C/bTzGTmonUlhvGk207t/vVK8lRtcjirvZx2vDHfb6O9JVqA7j299ihsOVOxFyaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uA6ylw7Pe99Kl/SH48jHWd9j7j76MzM0oAZMCqZdTGg=;
	b=t/D/GL7a1IfcYF+ElRncVLJMWUzz46/jQlHtU1WA63TwgBihkkYxbhsQLxYohuzJ6GHr
	 AyH/k9PpWHcxzo9Q6gmlDy+bQS5TdPMNEKe7azKzWz6Er0YT9LEtLBHGPPDtbBupfZDYe
	 AGFxePz1qXjM73c2/cQ7Eq/efsO+BgaQvlnutvD85SOlyM6bApHs6h74AP7RI+iJCum51
	 qv8XyHBJb4rMg7+oc+lIxYPFCYhuN23cATjpsN2NvxCDmmfTl7SPt7pJ6Ktyk50UJ4x3y
	 1auYkwIY6Qb9o5+9GaoJ3CxMf4sM2DskHuGSKYBEpvtjGXczt96IBJQ8BO6o60mLPig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmN1W62n;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A005606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A005606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmN1W62n
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso1289508eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623021; x=1797227821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uA6ylw7Pe99Kl/SH48jHWd9j7j76MzM0oAZMCqZdTGg=;
        b=LmN1W62nmjl1vUau1R9Sp4FKjZEJiaGe3i4Q14nViZmniBQvFR5L4qct3+pbm6325f
         1s9LuF+K1Z3uStllDcHSnR65ZMUvcvOzHKHTsup6H4PlZnzSo+nyohuYA/OBxT38oaFM
         KIKcW6ttDwCcGhgyy1OAtCWF5hy2Nb9gOG2AK7QB/JHD1gUBIp4VmfPwyN4By473qsdJ
         IxLuevz6lIFm3u/LdiwGkTQjAnjVU/UAXVQDTgi/NNopDru+oLHuCj74gX/5wyhhCw6T
         Ns5XqH5wG2odjTNnlkMxFbjDBFw8DoqdmN/Z4OzyMLLO+vQMBYa3qjtBcviEkvwsEKka
         ykCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623021; x=1797227821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uA6ylw7Pe99Kl/SH48jHWd9j7j76MzM0oAZMCqZdTGg=;
        b=ePHPb3mxaKBn8RCLuChDXhsKOJ0P3qcXfg66tooZRgKS4YFaohjXc/71rN6XwHrvi7
         bgXbTNODd7w6YYoNphGNQyVvlzQiDvx8cgpGBNXgEKm046V4D0lllfyn+VAi3xwWnrxo
         3YjFTBffxZObfab1vyu0ElkETf0SzZOR9HEUkMG0nM/p6HA3tNTRNucsvIU99X5CGmGa
         V1HApwjRMKGYXVfVBh0kDLez5s5sRcqdm8m4kYuKXIdrtcIj9MI3Wg0hcx3rj4B1nlXI
         rrnHgPOVr3dqimBaOZbGPgmxiHryJQDcp1aGqQ1Uyn5mejilbC3JZdn74R0UtAP/Y4sI
         SLcA==
X-Forwarded-Encrypted: i=1; AL+hErFAm8H00T1d3NuD5fZavIL/VN3fuaq0SQr9zPTQvdcXXym816Guj8H13gxLzMfhteEqvC+zSSwSSS02vTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwhpB59f6yeRtQ0IUP0DM9MO254EtQduaaxXi7uwiOqkHrieYK
	nlJm6g81YXQJjJ9CuFOacEPyfJjH4CTj+H7VFIkt6sMgH4a+lMB0HZHj
X-Gm-Gg: AZFdTZfVDnv9H0E2AW6Gvp54IrZ3XFJhN996elYUNjvN3fBOdCdMZYM5NqFhz8qXDKb
	p1BOj0SeZZeV3UkklN1F741FwPM6Nh4Mh5W5wOGrMQJxd7ir2pQkXFZwLiTcsiHqniAIpzqtMAe
	i5UIX1Xs366iZBeCn8PxoE1tTKsAor2TKbnqPgRc1Bhvan1DDCwtHThLnUlcs9vmgqB7u9ruCnQ
	19MMu+rAi7CV9mPZe0LaIYZOE/fOYzB4+9Wa7+DCH0OVYSr5IYxuvg8UvsIQm1+IXIm+PBcQrCm
	HoCS5hYV4paWE3n6yg4FUobF7CuFEacebiSWaN9DitGdZQzFg9r7lJXjk3dCMqg3xLRiSH/BNCd
	TuOsFbWH+c4ow4gZ3zVaQRgbuT2Doq1jbyCleu41jw9PIBN7pdJZvz+M2l23fuPhc/xcOPSE7Na
	NZkBhCB+nFltMBCXG02t4rvuHA6hjdjkZ6sDzWDnNWAHGXYnzpqglENEDO2HVmNspM5z8hx1bNb
	zUUfpV2l61hdPYAY/HyB5KpAh0+zEO6PlYM+9fTA/aAf75YgauB1EewpCttfhb3zql02w/ALN5u
	jF4VwosidtEifhy4hH08ArilL7W779s3cQ1x3MN9hH+O8GtRi0Pt6N8+S9YrRexgelzLP0KtST5
	i9hDdJJ4=
X-Received: by 2002:a05:7301:907:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38751fc4a6emr10453000eec.4.1796623021489;
        Sun, 06 Dec 2026 21:57:01 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm41814488eec.25.2026.12.06.21.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:57:01 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	=?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] riscv: misaligned: Do not decode cm.push as c.fsdsp without Zcd
Date: Mon,  7 Dec 2026 05:56:53 +0000
Message-ID: <20261207055655.3554582-2-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207055655.3554582-1-youzih27@gmail.com>
References: <20261207055655.3554582-1-youzih27@gmail.com>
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

The misaligned store emulation decodes the c.fsdsp encoding without
checking for Zcd. Zcmp and Zcmt reuse that encoding for cm.push,
cm.pop, cm.popret, cm.popretz, cm.mvsa01, cm.mva01s, cm.jt and
cm.jalt, and both extensions are incompatible with Zcd. On a hart
with Zcmp, a cm.push with a misaligned sp traps and is emulated as
c.fsdsp: eight bytes of a floating-point register are stored instead
of the register list, sp is not adjusted, and the task continues with
the wrong stack contents.

Only accept the c.fsdsp encoding when Zcd is present. Otherwise the
store is not emulated and the task gets SIGBUS, as for any other store
the emulator does not handle.

Fixes: 7c586a555a48 ("riscv: add floating point insn support to misaligned access emulation")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/riscv/kernel/traps_misaligned.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/kernel/traps_misaligned.c b/arch/riscv/kernel/traps_misaligned.c
index 6e8ae6c66322..4e5d1d09a71e 100644
--- a/arch/riscv/kernel/traps_misaligned.c
+++ b/arch/riscv/kernel/traps_misaligned.c
@@ -387,7 +387,9 @@ static int handle_scalar_misaligned_store(struct pt_regs *regs)
 		fp = 1;
 		len = 8;
 		val.data_u64 = GET_F64_RS2S(insn, regs);
-	} else if ((insn & INSN_MASK_C_FSDSP) == INSN_MATCH_C_FSDSP) {
+	} else if ((insn & INSN_MASK_C_FSDSP) == INSN_MATCH_C_FSDSP &&
+		   riscv_has_extension_unlikely(RISCV_ISA_EXT_ZCD)) {
+		/* Without Zcd, this encoding is cm.push, cm.jt and the like */
 		fp = 1;
 		len = 8;
 		val.data_u64 = GET_F64_RS2C(insn, regs);
-- 
2.43.0

