Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624500;
	b=k/7EPVs4kc8V+gjUk6SwD8lVlHnh4GVTOR4a9GVAAi5AkVGWcIDjePnWCFvA3nO2IR+x
	 SfhBncwaLGYPvsNmcHfPrP1lZtAZ84UsSxyQ+Ie8BrD8gnNtgkgo0vziUJ2mhhP8bYj4r
	 kA/dAncriU6X5rgU+Dz4VMHoeLFB5FRsePRZa7uwPL+ft9VDx+ia72ak9t95H4icRg3Dw
	 pLVYZZ2Q5fwBOZ+fNnU4QwKc+fOBcamLCsuZPIJpnRilxPTMAWEYhLJVNSkkExihZZTff
	 PiNN1Grdm46Jbbm3Cns1Hu3BMk02VQKYq9uf0XOlXFslHrzczJcfzMl8LzD7jaa02jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qP731NtQYEQ7V76rN8JTp6aNGNz0plUxVY7hvTDYeSI=;
	b=HndnbWw+Q3cVYsZC24/j1aJRro82jmXM6ZJ4Q2FqWH++hMrPgPU+t3rWb64yt5XuzuR8
	 U/PwIlbkRX0MxpxCj5+0oVmEUYw0Vipb8cj7GP6pImqmqNbqBnpJxpPd7NVHYpuDwwQ2T
	 OBpw3Ue4p44dNJ+GPJHBLoZu/bT52epjMngFd7ScjUWCbtOHcViBE8VMGKOmQhKrZX8KG
	 DT2lVpqmn52cstwdnC5Kba1uURbFsKBwG1Y8m46f9AanLToCiP0SAUmdjSXTDCI/lL7xR
	 rySLXaQaAPIYpMq9LzsxPiDr8C+gX0h/XpwgXPJE/GH+v7G6I7ClAMk4tKFmsIGvMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFhey635;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D7C606A6B4
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D7C606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFhey635
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1542142f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624498; x=1798229298; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qP731NtQYEQ7V76rN8JTp6aNGNz0plUxVY7hvTDYeSI=;
        b=mFhey635GG8B+NezDjB3Kzp+KvHYwWpxuHg2lqprOOFeqqI5mUuXToswve5RO8/+7w
         oPIPkpMU6203MVDNPhR8wsU7TMr/T4WxaF6q85QWpcxxfhZSvI+IFytzaPQx6JwgR94u
         GH3nO8q/NyUR/ts07NWhzVzuo/VHxd1po00qkCs8UQmQd/fGRaoYDXl74msygJMZ/xv+
         Gb427rOfnMgByOBAF3lxDDVESEnYvVupyNkuKt8BdPisExrXd0j1+4LvbKzZ4z9/A7Td
         AemLQBvHkpjR4+NIvn0FveBVnySOXVD1Pg16RVV1vhweOXUGCNWDEmK5mAdUJuAgqx5n
         3/tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624498; x=1798229298;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qP731NtQYEQ7V76rN8JTp6aNGNz0plUxVY7hvTDYeSI=;
        b=bgMQOdyOLAPGEVoVdTERKH83SQjQDiq81sMUYZfP3Ahu6juefc4o4/ZohYT61RbHVc
         QSTOxe8E6IHUxCG58VgNwTCXuP0TSdYtfpxOuQ0Dp8pT8muOggnrDNYqeEZ1rmiHk5Ru
         KusCrLAN5wt/w3pge1A35Svuc5hAGLQavjB080GmcM6dAxGkuAXecfaJU1xmORRapw+u
         FuZaTOMxkK0PI/PbTAfTv4KJlI+is96wbBrJtvhfHomi5R3c2fDmcXOPn4ctTI7h46RC
         JSDu+Cg7aucHKVxv6oktVQ8VsSESWOU0McxBSy74ob0PXQYlVlsVnwPvkwghLnkU+AII
         UKFA==
X-Forwarded-Encrypted: i=1; AL+hErHCSwHkqX/99EUy7RKhKQa3uvULwC/c4GT+MmYeopzp4NtCA3EOCfLCc/anGpf+oYVP3UxuYs/t1BWoixM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2aXtEIcvvM2tpDGZixy+2q4wIpQRDz4E4vK28fyTqGPxBRamY
	oybB2yWWnMo2FMRKsXITcX3wViGu1/LxBuVEYbCHUfemEijRbrVMkqaDmOK30Q==
X-Gm-Gg: AZFdTZckOlsBmoHbUxWYqAm+9zvKYYDlxUTu8tQ34hEGGQ9uCsehLNxXtDJVOlHCDcX
	aI2beExXvVo3HIa3P799Sy9lg/kn36EhNwFlEPTLwF0TQgo0SPB94Zj2iyWN/7Li1DxYmfMWlXt
	J4bopJaaXnT65g4bt7WSnawRBVNZu/3ksN2QgZUrEkwnygLGZUC1FTqFogu2LbKKxRyDUo5b0a5
	UDYLJQOe64Dhff8oqC7iLwYk6wOWsGhVggPKmEYjVzfz1ysBwmB0Ata0/dKBBFWEntOBP6r72p9
	MElKBDLRbQNCqU7mYK6N4q7b14eRZ4EKKhqXFTy0LncVQgZV026pFR6yPvtL9mchaL7iOJHVJHx
	r75L3TxB5kge+8voIanHAOALJxd4Z22Qw3QvFaOLwzq7HEyWCYPbCZdV/Y4KxTETJ5NebueshVv
	J311d6ZXhEu/AYIl5MUcTr71MBzWJBlmFV+Fm8ROrmeNvoXdUPfBQ0sNm4qkCNeO+4DHhZhIV5B
	vkD9PKYMiKaq1oummRM8M2srk6n85g5mL9mYzRK2Zr0VQNHSmsiGxX6Q7AmOr02wjhmgUURBSth
	kVinOHI/o0vhGq/W4xav3His9Ol6/d1QloK/4FS3qYNbJJkF1YlvV2jk+LlQVfaopDo1hNMel8H
	k/pYDtDtt1Ys=
X-Received: by 2002:a05:6000:2008:b0:4bf:2f54:8389 with SMTP id ffacd0b85a97d-4ed70addcdbmr6320160f8f.9.1797624497772;
        Fri, 18 Dec 2026 12:08:17 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:17 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:14 +0000
Subject: [PATCH v2 5/9] clk: renesas: cpg-mssr: Handle RZ/T2H reset
 registers in second bank
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-t2n_bringup-v2-5-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=4072;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=wvceC3GIAs3cDbqeyPL/+huRystJ9Vp/4q8WNsbKlGQ=;
 b=5OXxLNxejCG2GnJdTxU7FPrmn865dl1AUU/dzTw1e8227PRPMMR/EUySSTznN/oNzC/FlRTMd
 AhIaw/H64tXAc6zEm3brhv5PcOjPbe1H90t2FQhJQMRgsczlbYybDU9
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

On RZ/T2H, MRCTLI is located in the second register bank, like some of
the MSTPCR registers. The reset code always accesses the reset
registers through the first bank, so asserting, deasserting or reading
the status of resets controlled by MRCTLI touches the wrong address.

Add a helper that selects the register bank from the block encoding
used by RZT2H_MSTPCR(), and use it for both the module stop and the
reset registers. Encode the register block in the mrcr_for_rzt2h[]
entries, and add a dedicated status callback for the MRCR reset ops.

Fixes: 3b37979dcbef ("clk: renesas: cpg-mssr: Add module reset support for RZ/T2H")
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- New patch
---
 drivers/clk/renesas/renesas-cpg-mssr.c | 55 +++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 847e2b586f57..0946bdac6299 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -139,19 +139,19 @@ static const u16 srcr_for_gen4[] = {
 };
 
 static const u16 mrcr_for_rzt2h[] = {
-	0x240,	/* MRCTLA */
-	0x244,	/* Reserved */
-	0x248,	/* Reserved */
-	0x24C,	/* Reserved */
-	0x250,	/* MRCTLE */
-	0x254,	/* Reserved */
-	0x258,	/* Reserved */
-	0x25C,	/* Reserved */
-	0x260,	/* MRCTLI */
-	0x264,	/* Reserved */
-	0x268,	/* Reserved */
-	0x26C,	/* Reserved */
-	0x270,	/* MRCTLM */
+	RZT2H_MSTPCR(0, 0x240),	/* MRCTLA */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(0, 0x250),	/* MRCTLE */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(1, 0x260),	/* MRCTLI */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(0, 0x270),	/* MRCTLM */
 };
 
 /*
@@ -236,20 +236,22 @@ struct mstp_clock {
 
 #define to_mstp_clock(_hw) container_of(_hw, struct mstp_clock, hw)
 
-static u32 cpg_rzt2h_mstp_read(struct cpg_mssr_priv *priv, u16 offset)
+static void __iomem *cpg_rzt2h_reg_addr(struct cpg_mssr_priv *priv, u16 offset)
 {
 	void __iomem *base =
 		RZT2H_MSTPCR_BLOCK(offset) ? priv->pub.base1 : priv->pub.base0;
 
-	return readl(base + RZT2H_MSTPCR_OFFSET(offset));
+	return base + RZT2H_MSTPCR_OFFSET(offset);
 }
 
-static void cpg_rzt2h_mstp_write(struct cpg_mssr_priv *priv, u16 offset, u32 value)
+static u32 cpg_rzt2h_mstp_read(struct cpg_mssr_priv *priv, u16 offset)
 {
-	void __iomem *base =
-		RZT2H_MSTPCR_BLOCK(offset) ? priv->pub.base1 : priv->pub.base0;
+	return readl(cpg_rzt2h_reg_addr(priv, offset));
+}
 
-	writel(value, base + RZT2H_MSTPCR_OFFSET(offset));
+static void cpg_rzt2h_mstp_write(struct cpg_mssr_priv *priv, u16 offset, u32 value)
+{
+	writel(value, cpg_rzt2h_reg_addr(priv, offset));
 }
 
 static void cpg_rzt2h_mstp_delay(u32 idx, bool bit_valid)
@@ -779,6 +781,17 @@ static int cpg_mssr_status(struct reset_controller_dev *rcdev,
 	return !!(readl(priv->pub.base0 + priv->reset_regs[reg]) & bitmask);
 }
 
+static int cpg_mrcr_status(struct reset_controller_dev *rcdev,
+			   unsigned long id)
+{
+	struct cpg_mssr_priv *priv = rcdev_to_priv(rcdev);
+	unsigned int reg = id / 32;
+	unsigned int bit = id % 32;
+	u32 bitmask = BIT(bit);
+
+	return !!(readl(cpg_rzt2h_reg_addr(priv, priv->reset_regs[reg])) & bitmask);
+}
+
 static int cpg_mrcr_set_reset_state(struct reset_controller_dev *rcdev,
 				    unsigned long id, bool set)
 {
@@ -795,7 +808,7 @@ static int cpg_mrcr_set_reset_state(struct reset_controller_dev *rcdev,
 
 	spin_lock_irqsave(&priv->pub.rmw_lock, flags);
 
-	reg_addr = priv->pub.base0 + priv->reset_regs[reg];
+	reg_addr = cpg_rzt2h_reg_addr(priv, priv->reset_regs[reg]);
 	/* Read current value and modify */
 	val = readl(reg_addr);
 	if (set)
@@ -856,7 +869,7 @@ static const struct reset_control_ops cpg_mrcr_reset_ops = {
 	.reset = cpg_mrcr_reset,
 	.assert = cpg_mrcr_assert,
 	.deassert = cpg_mrcr_deassert,
-	.status = cpg_mssr_status,
+	.status = cpg_mrcr_status,
 };
 
 static int cpg_mssr_reset_xlate(struct reset_controller_dev *rcdev,

-- 
2.43.0

