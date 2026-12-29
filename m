Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562883;
	b=YFJkF59jrVFZ6h/Rejg6YHNGiSuPttKgTspFba8hBmW44SxBBi7pofAjl8lGEtWyujsk
	 aRP125XRYIacWyzyqhvNothoPDFQKJmDFpG1ECKLGA5guhp1Y0rK1wKpe618gLT9BTm/b
	 glr3+WYA+mRLtcljX2WoJD10vhGMNusBUI7cvrirAOVA1Sk+SgxDfoVo38mNLxSDPlGjT
	 s0uPpNbQ9c4WUs/RbhlltFBi2TNu4LyV1wmHdsDEliS9tuyH/AW5i2ah6CGRqJdocK3Oo
	 h9bdm9tnnhyqMR5SCixhoc5IHUOkFrnHe0neHNzQ+mjdFZ0elHdONv7pFD7OsCKop5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cOL11deXVMK99vat1hVrWf6y4jrHu+x2Y70Ga6W4RnI=;
	b=RUBCCUzvvGWX2yWfYGBdd1C0KTV34uzDm5mIW0I/idEmpuuSh/HOJf6MZyWFKjQnCzP7
	 GPwhy/ikJSPTJKI9x2d+xGiRgE2bX4puvWH/TTBI1YC0AX9bT3dZYjXeFquiTgZMDsxqD
	 CESyes+54nd6UEb93Gqi5Ip5ifnS6PiExSI0qm3uzDIZIiMi5sdeaNhc0iELRuYwWIuML
	 U0TeQp2goJqOdfqpl8OWaCAHcTm2/6hhz8HwzXPevcUreqSNYzhADRU/sZ06vXwLvXP1k
	 haAjoHxZvqrKiXSPzOV2Kze1ykuu/DpLI99sat/2mlONVJuI9LtHCQnuGkxJFsqB1qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaWBy973;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54379606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54379606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaWBy973
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59fa9b695aso888465466b.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562882; x=1799167682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cOL11deXVMK99vat1hVrWf6y4jrHu+x2Y70Ga6W4RnI=;
        b=EaWBy97300aQ26dDVTCCKtZJEAZDp2TByPEOGzYQdCq7xlFeTdCZXiP5fzO4AUdlEJ
         1w5abg4EDehs9C2XHFVhryE1+KEwDoWWS/D57bpiA3jwGbItRiX7rILQTMVrmBLTZLuA
         XIKjJHxRMD2UQJMK0zreba20962JB99zw/gdWq1E10Wm5aOO8twvO6WzGr7eAUsDnH9Z
         fpitGS0ltMdigFcDbd3gCKsKllju9TeOk/xCwjcDh6VkUpwBAjUJ/wJCOrmJQqOwpzbl
         snsqjtZyRF3BReQhLpyYlGrK7u18RPbKRJ4OKDd75JLO7hj3P/zB5lA4/mmJdfJHjZkQ
         +PuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562882; x=1799167682;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOL11deXVMK99vat1hVrWf6y4jrHu+x2Y70Ga6W4RnI=;
        b=iP2supXxNL0+6p8viMqgaIFsJJb0U1zwTzPXiZy651Ngl3NeTBHLeywC0SMEYTezgE
         qbqtCuqA+p/JiWrSHV4c8L1IxiAfPJWCKExBsN8VqGU3je+GLRrrf4tCaB3EFrb0BwwY
         QfpFSiLWFYoFBa2A+X97YHiLfR8SMdRmMCUBe59eAc+E/dw/LgRQekiwUvOxnYWP8n7d
         9UsgqvnULTqxzUtbQFPPPD+aCmyXrHmCDoiqIRg3hmtHGKEKesYFn8SEYWm93W/RZ/kW
         azUMygQl/ydUSBBQ4BMcZnjhQqC2mGqKdaTmoJPhOAkPlL2EU2moA01OtBQ3HRfDUfjl
         MpAA==
X-Forwarded-Encrypted: i=1; AL+hErESQo1q2risPzqBa1O4kU7MN6wk3Y6wnOVzlFKWTktoJSzyI9hI2YKboxCneqG4eB8zT73LgHSJ9PNbXfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy+BJcc31rYMFqVNQOc+DI+RPWxFYpoFKvr/ZeJ5d5zPjq4kqd
	d8ljLEgcpKeajyqoS3A30JGZL8nf8qSmxYrgAMudc8u0OtuqYnFF3CR3
X-Gm-Gg: AZFdTZfkasKv0sEXRuyJcPXZXXvP5VxoYCVc+Mdc/hCavdBa7Ltf7foWBbkuoXPi1/5
	DZGs8SIGTYMyVDA7HY9Rq5qGQyp9AnivTDCaqMLGYxvSG0Y5CzNNWhLGRbAc1RzaTD+ZzYi793B
	e4XaVsekUuH9DmY7NrSk6/vmvECHTw+X1QQkcmR+YPSTYnE1qRUeLMD2lagdIecIyKx2xZKDJNf
	8lxefAYJ0HQZ6NKTa6XSuIVBgrdwnesUmbbGGNN3FrH9rLcGrM/Z+Jg8sXWIH1zIVdygD1PxMeP
	97hcOeUP98I1d1vSA3dWtd/8QZYSdVHmnjlT1SVfDZAnyxvbrk92XrEBuUG/4Igl3CQ4X6F9dsC
	ykSsoMiXFj5Uo6Lx7q8iowC2sguegjRf875Xxr8hdSoNI3x+EJzwXuRpzEg9L0J7filFzxh8dbD
	mVX8lGK9+JkZjI0MRPkV2st7K9d/BtcP2yQFTo/P5vDSy3BfU5VEL/C9ifrQgn0YAdkVFY1J5s7
	8WTYrzHaHo1FPC4hitrDGx15kxHUUA8Oc0iE/LXPgyVjU1WTfmjrEYOmg8Bu/zeVOyVnb9gAt9i
	wKFUW1qEUnU5Fy+XVbfhWlbJ8ercdCOpLBapJX29Pu1D6dHLdHzG6UY5M+kH56LejdL9QrxrdlP
	x8O7LEflsLJqGB07HcSw4zhaeuq3Oi47KXFvRRMRhIyJCpR6id7cThP5GlMI8H6f2/GZ44XfVNZ
	wJftqYbfWcyOlFNOixKvn1WEfx6yj+BlER6DF/ODonZ0N72bZdG+stzcbVMXYXJg==
X-Received: by 2002:a17:907:94c5:b0:c56:af30:98f1 with SMTP id a640c23a62f3a-c59ea7be98cmr1506705266b.14.1798562881492;
        Tue, 29 Dec 2026 08:48:01 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3389sm870437466b.41.2026.12.29.08.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:48:01 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: udknight@gmail.com
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bpf@vger.kernel.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf v2] bpf, x86_32: Mask the shift count for ALU64 shifts by register
Date: Tue, 29 Dec 2026 19:47:55 +0300
Message-Id: <20261229164755.1027983-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The 32-bit x86 JIT implements a 64-bit shift by register (BPF_ALU64 |
BPF_{LSH,RSH,ARSH} | BPF_X) with an shld/shrd plus a correction that is
taken when the shift amount is >= 32.  The shld/shrd and the following
shift only use the low bits of %cl, but the "cmp $32, %ecx" that selects
the correction uses the full value in %ecx, which is loaded straight from
the source register and is never masked.  The interpreter masks a 64-bit
shift amount with 63.

A shift amount of 64 or more therefore diverges: e.g. a left shift by 64
wrongly takes the ">= 32" path and produces a shift by 32, where the
interpreter leaves the value unchanged (64 & 63 == 0).

The correction only needs to know whether the masked amount is >= 32,
i.e. whether bit 5 of the amount is set (bit 5 is kept by the mask of
63).  Test that bit with "test $32, %cl" instead of comparing the
unmasked %ecx.  No extra masking instruction is then needed, because the
shifts themselves already mask %cl to 5 bits in hardware, which matches
the interpreter's mask for the low bits.

Fixes: 03f5781be2c7 ("bpf, x86_32: add eBPF JIT compiler for ia32")
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Changes in v2:
 - Select the ">= 32" correction with "test $32, %cl" + je instead of
   adding an "and $63, %ecx" before the shift sequence.  Bit 5 of the
   shift amount, which the mask of 63 keeps, is exactly the ">= 32"
   condition, so no extra masking instruction is needed.  Suggested by
   a reviewer.

 arch/x86/net/bpf_jit_comp32.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp32.c b/arch/x86/net/bpf_jit_comp32.c
index 852baf2e4db4..bbbb9dd24bdd 100644
--- a/arch/x86/net/bpf_jit_comp32.c
+++ b/arch/x86/net/bpf_jit_comp32.c
@@ -758,10 +758,10 @@ static inline void emit_ia32_lsh_r64(const u8 dst[], const u8 src[],
 
 	/* if ecx >= 32, mov dreg_lo into dreg_hi and clear dreg_lo */
 
-	/* cmp ecx,32 */
-	EMIT3(0x83, add_1reg(0xF8, IA32_ECX), 32);
-	/* skip the next two instructions (4 bytes) when < 32 */
-	EMIT2(IA32_JB, 4);
+	/* test cl,32: bit 5 is set iff the masked count is >= 32 */
+	EMIT3(0xF6, add_1reg(0xC0, IA32_ECX), 32);
+	/* skip the next two instructions (4 bytes) when bit 5 is clear */
+	EMIT2(IA32_JE, 4);
 
 	/* mov dreg_hi,dreg_lo */
 	EMIT2(0x89, add_2reg(0xC0, dreg_hi, dreg_lo));
@@ -811,10 +811,10 @@ static inline void emit_ia32_arsh_r64(const u8 dst[], const u8 src[],
 
 	/* if ecx >= 32, mov dreg_hi to dreg_lo and set/clear dreg_hi depending on sign */
 
-	/* cmp ecx,32 */
-	EMIT3(0x83, add_1reg(0xF8, IA32_ECX), 32);
-	/* skip the next two instructions (5 bytes) when < 32 */
-	EMIT2(IA32_JB, 5);
+	/* test cl,32: bit 5 is set iff the masked count is >= 32 */
+	EMIT3(0xF6, add_1reg(0xC0, IA32_ECX), 32);
+	/* skip the next two instructions (5 bytes) when bit 5 is clear */
+	EMIT2(IA32_JE, 5);
 
 	/* mov dreg_lo,dreg_hi */
 	EMIT2(0x89, add_2reg(0xC0, dreg_lo, dreg_hi));
@@ -864,10 +864,10 @@ static inline void emit_ia32_rsh_r64(const u8 dst[], const u8 src[], bool dstk,
 
 	/* if ecx >= 32, mov dreg_hi to dreg_lo and clear dreg_hi */
 
-	/* cmp ecx,32 */
-	EMIT3(0x83, add_1reg(0xF8, IA32_ECX), 32);
-	/* skip the next two instructions (4 bytes) when < 32 */
-	EMIT2(IA32_JB, 4);
+	/* test cl,32: bit 5 is set iff the masked count is >= 32 */
+	EMIT3(0xF6, add_1reg(0xC0, IA32_ECX), 32);
+	/* skip the next two instructions (4 bytes) when bit 5 is clear */
+	EMIT2(IA32_JE, 4);
 
 	/* mov dreg_lo,dreg_hi */
 	EMIT2(0x89, add_2reg(0xC0, dreg_lo, dreg_hi));
-- 
2.34.1

