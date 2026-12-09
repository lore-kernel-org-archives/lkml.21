Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812885;
	b=Q+8u6c2DMHP9GTaCYwFvVuDZQPoZumUlE+JIugzFFsCNt1avN1k7n6bfFwTP+hu8oD6M
	 J8G8MGsYAASk45N5OEyJDoqrqPHfGb7KHyPW75bHqkwELILpFaqZgBEIyxnnxjn+JhbNi
	 T0uW2yVIp+jrWez1nM93KuIWWERTH4kFfccPRaNpOoWzLudwQSw+de8lvEJd55bY8vVg3
	 l2nrYCX50VGo6GTBKwaYKsXNEPhyuPMOEPyf3azlLKoONPLf1VtDcrnTwT6L2DNYmASbC
	 HsgVe4BpJHM2OllETj2/66+3Y4WVb0FrkoQQkuSwoBpGsVxSrC3VKnIikhkCddmvZ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
	b=UhKbM07pR2rrIAkxnFIcpmxtVoQ1m5Ii9RL3H8Z5e0eoeIBpZGMFxQApxDHX67Bj83Un
	 iu25yBLL69LZoCkeUljYUC7DKGwac3c1Knf7m1lEva8zNq0y+2y6zjFXrmhWYunYzPR/E
	 IBxfc2lG2FLzju2eCp0ueGNjZt77V7BmFWy7sD9ew7UcI8HDENgSgDDpyAtdZd79RDlnT
	 3zs/fzsxiUM/YiwpxnSOYnmGFrIu418sXxnKCpBLOEYmg3pCCIDzzjblUA1qws84A4SQx
	 /9DID17pUUwMTNNFifmaOvh35U1wk7EiAzUvDWmReVVjtt9otNLmI4dX/kewk/HeXng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxzoqFiO;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADEE606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADEE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxzoqFiO
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so989384eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812883; x=1797417683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=RxzoqFiOKR346c73KhNDVQJlsfloHrHxoPrwUQXXgezYZKXLiD4zHLqQua84BbCXdf
         WxTZjxDNfzXdOh1qI/MH5uRflyAp6RnrJmnK1BKNmeVi1yqPy3PI3LshhoDfnM+Nk9mH
         NZKzUFbxXl2rfgx+GihTR4AyCJfSSouZnZM+Gkt/tFirCIsqgfbJBTpQwvH1XcJYCHv4
         WoSlJwWFqB6mbM3OtB0KNwTEuus7jfx5KrYU9NENj86qcM5jqLEOtxzZciolSmDPWsQ5
         I3eq9jhTCLoTjYslW11Q+GVEaB4ulOc6FBt59X8dKL3Ky5p52qhFt8CCVE3Jf8vg/Kt3
         x7hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812883; x=1797417683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=0hLAig9mJA4UbiMTOPdMqBLuXpum413Y0krskquoQ+DOQSQFGguvLw358C6mpHQ1ah
         igkgDUwzZ4c+X95uc/Lk//WQpDaaEJqFq3nHqnyNfDbRqC4utY3Vhdd3wrrXAN0H3BW3
         DMqqRKtmFl5syLQd4ZvFIsA3tRfG17Oh0yAqioyPIWG5vz379VwrHtG3eM4jSfeLcaUp
         nFNT6P9aA04EbNz6d6jf6Fc7fcCDo68bwcRszwTnwtvDd07ecIu+NjYNlhXnYLZPeLge
         cHhVfpSccMVT/VHzHeXzS35rQm2O8eRn1nw7l4oQ0CATmKuQoIZNOu3oIf2OwiSKqrYB
         uzpQ==
X-Forwarded-Encrypted: i=1; AL+hErGI/C2I42PfqFZBJ27342B923jHLLSB8UgeahafpFk0ksZAzg6hQpyv+yzc69SqIBfxSMNlZpJBQGrxOhA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Dl6aKiwU80lflF2jx6yMPJUF+rQUchLc+Ya+Qj4H7fgYTSjT1
	HNm3FKcfu/6CkVWTED77brGkIuyjBbt/H/VU1rJDEA0WJwfu8TETRdrq
X-Gm-Gg: AZFdTZfORQYihx0aRa25wfVLBxd2bfxVsi20LWR1mRiKiOTIw+pTq69xcG1O2XnZ2mq
	PTdTXn5yRel4jBFAMjDrJ97imtBayaZldq2no3Xk9zICyfxhZD8hgbFSQulW0r1xyLcrhDKu3DS
	0yBWZnnUz5OMqA1OfrbgprjsxGmstl218/8ce+FQEj5oAF03T3vLwfsj/Af4kBOM2hyMCJd8TBO
	eDn6G3DhcsuRyn8OUxPx44L2KnJ410s5XKYf6+z7Lut3oxRX0uvYfwWUuryBTZ/wf2HkK3+TG7l
	FBRAK9AYq5wF79f9RbGiXzI4rT6PYVwZqIrAUa/vhKRqektC4LgPVtxsxI52+7bstUoi6tKbdh9
	ljvZ3Jg006FtjyBoAqcY9ZDYesL6bN/W9DWum2K2BlWEbT3OvcZYX3iZMoQ15EtIKFfCUTBrANx
	VlsXLmMYv5HrWmKInLUWqe5IIYWiVJNIG7MAPDLjAhEus18Xh4jEkzg4Te/Inm6cvpojQXZHqLl
	KNuWxXPV+oOJwLBrfCkJNUbsHhWd0JG3xYh5eP99jFEL82ERoIVNugkl9OR2lSCctXkscBFMxen
	3Q+yITxsq+rHJHhru2m5I3uznMNhhD/SDqQLef6YT8v5bhalr44uBnxMRhiDfKKMt4gE6h05AAC
	VG3W0A8nhywRUPxameFbXvRuw5AgDwJ4d0pn9TDThV7OLKEc=
X-Received: by 2002:a05:7022:e80e:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5fe75fd7emr1866345c88.4.1796812883436;
        Wed, 09 Dec 2026 02:41:23 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:23 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/3] phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733
Date: Wed,  9 Dec 2026 07:40:25 -0300
Message-ID: <20261209104025.84201-4-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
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

On the A733 the PHY0 control registers (ISCR, PHYCTL and OTGCTL) sit
behind the OTG bus gate. On the D1 and the A523 the MUSB controller
holds that gate, but a host-only USB0 port has no MUSB, so nothing
would open it.

Take the required "bus" clock as PHY0's extra clock for the A733. Init
enables it before the first PHY0 register access, and exit disables it
once phy_exit() has finished its own register writes. That doesn't
cover other code that touches PHY0 after phy_exit(), such as the detect
work, which is a separate issue. PHY1 never uses phy_ctrl and doesn't
take the clock. The other SoCs are not changed.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index c918085a9281..cc3c9732e36d 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -106,6 +106,7 @@ struct sun4i_usb_phy_cfg {
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
 	bool siddq_before_reset;
+	bool needs_otg_bus_clk;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -843,6 +844,15 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 				dev_err(dev, "failed to get clock %s\n", name);
 				return PTR_ERR(phy->clk2);
 			}
+		} else if (i == 0 && data->cfg->needs_otg_bus_clk) {
+			/*
+			 * The PHY0 control registers are behind the OTG bus
+			 * gate: hold it as PHY0's extra clock, from init to exit.
+			 */
+			phy->clk2 = devm_clk_get(dev, "bus");
+			if (IS_ERR(phy->clk2))
+				return dev_err_probe(dev, PTR_ERR(phy->clk2),
+						     "failed to get clock bus\n");
 		} else {
 			snprintf(name, sizeof(name), "pmu%d_clk", i);
 			phy->clk2 = devm_clk_get_optional(dev, name);
@@ -1035,6 +1045,7 @@ static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
 	.phy0_dual_route = true,
 	.siddq_in_base = true,
 	.siddq_before_reset = true,
+	.needs_otg_bus_clk = true,
 };
 
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
-- 
2.43.0

