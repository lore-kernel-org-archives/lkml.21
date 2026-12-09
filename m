Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812878;
	b=3UP2GapXqJBIyUjCDQKyG/oz9R9Wvgm5VycIhizy2031soi+5Jbxh1UwE7QQ/+rOnxck
	 ri3XdFOIwY8w21wdPEsDfOop+0sJ0or5gihL7aBSlTJkCNmy0VL/Xt0C8ij/S8UvG5EWF
	 7KUDrqxrV7/vZ2IBFWqAkmf/HQHtJjHkScGHIRgWrZWCQXfLODmMn+aekL4ZkOSue79Z4
	 ygZRwSjtUpK8KGgh3Jmd/KKN1UIcA2AsN+HiS9+HQmdwnxcU9go4sLcCU+YhYegPiDCe3
	 z3zHnpYBE39RaUnbBoBwDcE+DpF9saK0SNbgtyjRyFD6/rBLEEFOd8iBb7QkRalg/RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
	b=0OH2pdALmW4VWPY3+/somFrOyIWJWpR9j5e3E52jHJGdiIxCjFP4LpD0Vho4plCbnOst
	 01hH3W5A4kxxhV/dzXcBZxN2gC1nhp18xx/KUDdO1UMPfoDOwQVHGq5BwH9HoxZzm2UQw
	 1LOQvhQxFrZGI6yMy2tFtkSF6us2sEqDaRsTcd2xYD23y/vcABbBOblrANuHS8bxY4VZP
	 xL1entsG7slb9Lko+3aTZsIuzHJJk0mk3tXm9ykSq4sEjEAlY2jscrczEDhJZmsmq5VFd
	 WCFK86d3aWy3QIvWVAQTq3VZFQHbi+2cSfqkedQcKGi1mqAUACU/t9W1zloxA19qRbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rri1w2M4;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5ED606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F5ED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rri1w2M4
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso1452119eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812878; x=1797417678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=Rri1w2M4Clmn9qqFxj66SJqji8rNLIt8mOlZTGpfHzr4tSy+K5NsobsmqCnbp8vbPA
         BMfSiVi4qjipi9XTdF0Dcy7PwILicn4V5nTaC03AOIp9riZ7mz9l/t7ezwSIOWyQI+ao
         Rghy7iyqO11S8Vyr/2WZ8R9Qqo03cPWXFStPpKNdjcBl80tkUlX8406SftWuWYU9b39y
         /yVfpa6aHHpzk3kReDgSYVsC8lQCSbC66AhlEuKOXOE/lQvzNFjYMkBMW90mG7FkYOub
         I28gdaND7qVtdHfwA/lOdm1BZImBP7mEc8oV1Vk5Of/0IiNBCCi0ezYu/1vOaVqOW5LN
         piCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812878; x=1797417678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=GQ6eW9s1xB8BBmsdLHXTJ4a50Pz29VCIV1soGSdF2rnWkogKhJilP99Vg1U+exBNc+
         ynf7J83Ix82TS2pZPyc33kEy9pwdyuV8FoaEFLzezyhpfhKVeQQKXi/NU8ivZKbycGh7
         fKi0/jze5tTkkCRLGRhBhwvONpesiRias5uDs4ezCxja3kXPu5mq6Ng2Y7s+oG3mvFQx
         MJJ/sERwRO1qK3hJIPvhzk3b2JIcW3+vE7fJ7Dx2f1wYfJ+P0ERbNu/7fwkX/qFAt9E9
         tGtQUyunbDOsu3A8OPxsHLfkntdefMNnySpzy9DgsPA5Icr3qmr15mRdq0wEu8NnnGQC
         7b1g==
X-Forwarded-Encrypted: i=1; AL+hErFcPHcIdfupThqtnQ53Gre8XaVfuaxtFK0ZwXouEybSSjqetcKCiHsRBfXXtmxi8LtE22TCnalSVTKPubw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KkFlTZphzFWavZRDQ90+3btZUNR93UeVO1o6fDSgMAetCevE4
	2rvGMIrosvXfJauabopXnV/hLl1dhS1x1h7bSj4WPb5tD2QBAQuk30+T
X-Gm-Gg: AZFdTZf90WNp5UnPeKzsNDPLvW2l+x0VVtbkjZs/VjKkQtgAIfa4e38lNeXLEBLHeZP
	CkQZHOLbOqPfSDzkFfQzPH6odab3mKN7MaO4VS5NKJolUzOrKu3H6oJ/UxrLcCwAHOGp8hSY2Ua
	uNtzNhMsfo2fjeaxdnfE1upXArloKWQJ7OWls53nViii6gf505WtoIedylT+haBxNRH+RDAfi33
	q9Xhz0ny3Ej3ruBzszyIXVch9MH3t4i1+k0isAiOmBa8HojqxB6Jf13WKFrLXfh1qgP22S8PL4Z
	TnW1lyRfiqIqoYOnry1BHpoJtr/RpinpgWbEW4r0PSDVJBpl/KlTrblx5FODGLuJTQLNUj0MCm1
	0pTRmst1IVqSxlrtXE5N1Rt3TaZ5hgKtW+7P+ITg3zp4+ld9M2cNCIPT1IXv0emenB58dyggTYE
	VSN05tbnSEYK4Sg9PR9bKjFABP0WjHPSIjLQtEB/5PgLD6eSvGAVpO+MuwPXTBicKZxhqyMdAZp
	ntilsqrOfSwMAM+iwdE1+MlOLgQFc+zGL5MOI5VvcPPSJVMz6i2FnzncUl/iKR9JcjR20xpdV5C
	h9Nr1XRXAs1kHLMplry+xt7Wa+4wsyavDaAHFe4aB6hzzviXqO3OKUTUOTqSHpVZSf8WA1RBlo9
	lkpRNxuVROm/DiM9I4lmJix9LxfxPbu4j0iHur/vbyk1gsjU=
X-Received: by 2002:a05:7022:b194:10b0:1b5:4aba:b087 with SMTP id a92af1059eb24-1b5fe6ff4dbmr1801429c88.3.1796812877551;
        Wed, 09 Dec 2026 02:41:17 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:17 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v3 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
Date: Wed,  9 Dec 2026 07:40:24 -0300
Message-ID: <20261209104025.84201-3-vinicius.eduardo.pedrosa@gmail.com>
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

sun4i_usb_phy_init() deasserts the PHY reset first and clears SIDDQ in
the PMU HCI_PHY_CTL register afterwards. The order comes from the H3
support and the reason for it isn't documented.

On a Cubie A7Z (A733), the Wi-Fi module on USB1 sometimes came up
at full speed on the OHCI companion and failed enumeration with -62.
This happened in 3 of 40 warm boots with a separate local PHY tuning
change applied.

With that tuning disabled, the current order failed once in 31 warm
boots. Clearing SIDDQ before releasing reset had no failures in 60
warm boots in the same interleaved run, or in 10 cold boots.
Why the order matters is not understood.

The vendor BSP clears SIDDQ while the PHY is still in reset, in its
common host path.

Add a config flag for the early clear and set it only for the A733,
whose config is otherwise the D1 one. The other SoCs keep the current
order: the manuals don't specify one and they weren't tested.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 35 +++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..c918085a9281 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -105,6 +105,7 @@ struct sun4i_usb_phy_cfg {
 	bool phy0_dual_route;
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
+	bool siddq_before_reset;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -253,6 +254,19 @@ static void sun4i_usb_phy_passby(struct sun4i_usb_phy *phy, int enable)
 	writel(reg_value, phy->pmu);
 }
 
+static void sun4i_usb_phy_clear_hci_phy_ctl(struct sun4i_usb_phy *phy)
+{
+	struct sun4i_usb_phy_data *data = to_sun4i_usb_phy_data(phy);
+	u32 val;
+
+	if (!phy->pmu || !data->cfg->hci_phy_ctl_clear)
+		return;
+
+	val = readl(phy->pmu + REG_HCI_PHY_CTL);
+	val &= ~data->cfg->hci_phy_ctl_clear;
+	writel(val, phy->pmu + REG_HCI_PHY_CTL);
+}
+
 static int sun4i_usb_phy_init(struct phy *_phy)
 {
 	struct sun4i_usb_phy *phy = phy_get_drvdata(_phy);
@@ -270,6 +284,10 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		return ret;
 	}
 
+	/* Some SoCs want SIDDQ cleared while the PHY is still in reset. */
+	if (data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
+
 	ret = reset_control_deassert(phy->reset);
 	if (ret) {
 		clk_disable_unprepare(phy->clk2);
@@ -321,11 +339,8 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		clk_disable_unprepare(phy->clk2);
 	}
 
-	if (phy->pmu && data->cfg->hci_phy_ctl_clear) {
-		val = readl(phy->pmu + REG_HCI_PHY_CTL);
-		val &= ~data->cfg->hci_phy_ctl_clear;
-		writel(val, phy->pmu + REG_HCI_PHY_CTL);
-	}
+	if (!data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
 
 	if (data->cfg->siddq_in_base) {
 		if (phy->index == 0) {
@@ -1013,6 +1028,15 @@ static const struct sun4i_usb_phy_cfg sun50i_h616_cfg = {
 	.siddq_in_base = true,
 };
 
+static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
+	.phyctl_offset = REG_PHYCTL_A33,
+	.dedicated_clocks = true,
+	.hci_phy_ctl_clear = PHY_CTL_SIDDQ,
+	.phy0_dual_route = true,
+	.siddq_in_base = true,
+	.siddq_before_reset = true,
+};
+
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	{ .compatible = "allwinner,sun4i-a10-usb-phy", .data = &sun4i_a10_cfg },
 	{ .compatible = "allwinner,sun5i-a13-usb-phy", .data = &sun5i_a13_cfg },
@@ -1029,6 +1053,7 @@ static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	  .data = &sun50i_a64_cfg},
 	{ .compatible = "allwinner,sun50i-h6-usb-phy", .data = &sun50i_h6_cfg },
 	{ .compatible = "allwinner,sun50i-h616-usb-phy", .data = &sun50i_h616_cfg },
+	{ .compatible = "allwinner,sun60i-a733-usb-phy", .data = &sun60i_a733_cfg },
 	{ .compatible = "allwinner,suniv-f1c100s-usb-phy",
 	  .data = &suniv_f1c100s_cfg },
 	{ },
-- 
2.43.0

