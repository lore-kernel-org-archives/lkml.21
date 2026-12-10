Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914720;
	b=pv4DqJwK1m/ZL+VwR2WXYuKQHSQ8/f4IET8Eh//qJOIKFGp1VKyRWKOPS2OM7MstGSqX
	 rFRpXP9UWhGwfBW3xDKb0jbYDfk7LAdyXnDbrsG++M1RzYCiFNz4+WzCuLfAVrtic/PxK
	 2EkeJO5MW7H7cLUN60Ew5F56mAUFIycTC65DHSp0jGIwyRzqCefxTHOcDlE41ev0PJt23
	 W1aatchq4L6HZxCQQvWEYP6SZVtwhySDcFTsriuAcJ0sWQi0a2MFEQdZdKa/lc3I7YvSL
	 e0wOKY3+Ky1vDNaJ6yktuC8eauVWSTdqb6s7nau//4Um+VRcPboo+tSH/H+Ql6Qtf9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914720;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=7yDfBXt1ir+exnhVLlwRv9CCHL4I58QixXc3dG3zKeg=;
	b=qK4yUOicCbXjwAUw8PJEmHJilMdXk/1QyG+OB3dQSRbHOTsEGQkY8xaxUw7FXDSeyq57
	 Qmwx15LAhW093d1uAcK5rmTpBlpRVQ0hJhNrQJ6ulSn3g12xluUt+2YBWKFkPBhH0DkJ3
	 cFbUS9j0/4tcySSGUKE/jNTcdPlwXU2Zkn3fTpZ099VX6pVFk12ZeMMrVdhpxLk0Lj5GT
	 J9DvXs15URLM+J48+vE0+iMwbs9zzsd8KbtBWO9tYqb6IWz+1QuS4+5ahCS4R8t76e/jv
	 XFFLXCAXcxrL5JXTWlNaSdcBcDkUxmTvg8974EPw/wtoWgglEqikJoIcsgolQkRKCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ng3KJuja;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DA060A380D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DA060A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ng3KJuja
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5CEBFC026DF;
	Thu, 10 Dec 2026 14:58:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C5A37604ED;
	Thu, 10 Dec 2026 14:58:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 25F8A11ED12CB;
	Thu, 10 Dec 2026 15:58:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914715; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7yDfBXt1ir+exnhVLlwRv9CCHL4I58QixXc3dG3zKeg=;
	b=Ng3KJujafl5W3RRYW2eQYQbsJikm8WpF0py9UVw0vx/GW/7I62VYQz3GD9HMa+IRUJbF5d
	dK8sgFhlNutu0aoMgq2tICjH4OEMPlOLVxSFw3quephkVL9ulgfWSUm2Yzh0exdBexm0aV
	WVLqzVE5bzfFEq0pZROYBExm+FekzPhIAxoBSWhFx7lk5SWKeGI8EYyxbj/VRK/Oii0cIh
	JH6BCCCGlC7vrllyC1nEsgPRB/LcIakqs0wqrcjzx6cRWqws5z7JhZQ+sVrchZXXjvkJLY
	UehpDPv/O5VlOjI8KBYAyuvbWkNID3YvFbiYe6cQOo2sNTDCyxLE5NFFxHX0sg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:15 +0100
Subject: [PATCH v3 07/21] phy: cadence-torrent: move refclk clk_init_data
 to the stack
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-7-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

Simplify registration of the three refclk-related clocks by building
their struct clk_init_data on the stack instead of keeping a
clk_init_data member in each clock structure. Use a fixed-size stack
array for the refclk driver's parent names instead of allocating it
with devm_kzalloc().

Remove the derived and received refclk wrapper structures and embed
their clk_hw instances directly in struct tp_data. The clock operations
can then use container_of() to access the register fields in tp_data.

Also reject an out-of-range refclk driver parent index before looking
it up in the mux table.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 144 +++++++++++-------------------
 1 file changed, 51 insertions(+), 93 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 3aaf028e8538..367e6d82d3ca 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -276,32 +276,17 @@ static const u32 tp_refclk_driver_mux_table[] = { 1, 0 };
 struct tp_refclk_driver {
 	struct clk_hw hw;
 	struct tp_reg_field fields[TP_REFCLK_OUT_NUM_CMN_CONFIG];
-	struct clk_init_data clk_data;
 	u8 parent_index;
 };
 
 #define tp_refclk_driver_to_clk_data(_hw) \
 	container_of(_hw, struct tp_refclk_driver, hw)
 
-struct cdns_torrent_derived_refclk {
-	struct clk_hw		hw;
-	struct tp_reg_field	*phy_pipe_cmn_ctrl1_0;
-	struct tp_reg_field	*cmn_cdiag_refclk_ovrd_4;
-	struct clk_init_data	clk_data;
-};
+#define tp_derived_refclk_to_tp_data(_hw) \
+	container_of(_hw, struct tp_data, derived_refclk)
 
-#define to_cdns_torrent_derived_refclk(_hw) \
-	container_of(_hw, struct cdns_torrent_derived_refclk, hw)
-
-struct cdns_torrent_received_refclk {
-	struct clk_hw		hw;
-	struct tp_reg_field	*phy_pipe_cmn_ctrl1_0;
-	struct tp_reg_field	*cmn_cdiag_refclk_ovrd_4;
-	struct clk_init_data	clk_data;
-};
-
-#define to_cdns_torrent_received_refclk(_hw)	\
-	container_of(_hw, struct cdns_torrent_received_refclk, hw)
+#define tp_received_refclk_to_tp_data(_hw) \
+	container_of(_hw, struct tp_data, received_refclk)
 
 enum cdns_torrent_phy_type {
 	TYPE_NONE,
@@ -394,8 +379,8 @@ struct tp_data {
 
 	struct clk_hw_onecell_data *clk_hw_data;
 	struct tp_refclk_driver refclk_driver;
-	struct cdns_torrent_derived_refclk derived_refclk;
-	struct cdns_torrent_received_refclk received_refclk;
+	struct clk_hw derived_refclk;
+	struct clk_hw received_refclk;
 };
 
 enum phy_powerstate {
@@ -1699,28 +1684,28 @@ static int cdns_torrent_dp_multilink_init(struct tp_data *tp_data,
 
 static int tp_derived_refclk_enable(struct clk_hw *hw)
 {
-	struct cdns_torrent_derived_refclk *derived_refclk = to_cdns_torrent_derived_refclk(hw);
+	struct tp_data *tp_data = tp_derived_refclk_to_tp_data(hw);
 
-	tp_reg_field_write(derived_refclk->cmn_cdiag_refclk_ovrd_4, 1);
-	tp_reg_field_write(derived_refclk->phy_pipe_cmn_ctrl1_0, 1);
+	tp_reg_field_write(&tp_data->cmn_cdiag_refclk_ovrd_4, 1);
+	tp_reg_field_write(&tp_data->phy_pipe_cmn_ctrl1_0, 1);
 
 	return 0;
 }
 
 static void tp_derived_refclk_disable(struct clk_hw *hw)
 {
-	struct cdns_torrent_derived_refclk *derived_refclk = to_cdns_torrent_derived_refclk(hw);
+	struct tp_data *tp_data = tp_derived_refclk_to_tp_data(hw);
 
-	tp_reg_field_write(derived_refclk->phy_pipe_cmn_ctrl1_0, 0);
-	tp_reg_field_write(derived_refclk->cmn_cdiag_refclk_ovrd_4, 0);
+	tp_reg_field_write(&tp_data->phy_pipe_cmn_ctrl1_0, 0);
+	tp_reg_field_write(&tp_data->cmn_cdiag_refclk_ovrd_4, 0);
 }
 
 static int tp_derived_refclk_is_enabled(struct clk_hw *hw)
 {
-	struct cdns_torrent_derived_refclk *derived_refclk = to_cdns_torrent_derived_refclk(hw);
+	struct tp_data *tp_data = tp_derived_refclk_to_tp_data(hw);
 	u16 val;
 
-	val = tp_reg_field_read(derived_refclk->cmn_cdiag_refclk_ovrd_4);
+	val = tp_reg_field_read(&tp_data->cmn_cdiag_refclk_ovrd_4);
 	return !!val;
 }
 
@@ -1732,17 +1717,14 @@ static const struct clk_ops tp_derived_refclk_ops = {
 
 static int tp_derived_refclk_register(struct tp_data *tp_data)
 {
-	struct cdns_torrent_derived_refclk *derived_refclk;
+	struct clk_init_data init_data = { .flags = 0 };
 	struct device *dev = tp_data->dev;
-	struct clk_init_data *init;
 	const char *parent_name;
 	char clk_name[100];
 	struct clk_hw *hw;
 	struct clk *clk;
 	int ret;
 
-	derived_refclk = &tp_data->derived_refclk;
-
 	snprintf(clk_name, sizeof(clk_name), "%s_%s", dev_name(dev),
 		 tp_clk_names[CDNS_TORRENT_DERIVED_REFCLK]);
 
@@ -1752,23 +1734,16 @@ static int tp_derived_refclk_register(struct tp_data *tp_data)
 		return PTR_ERR(clk);
 	}
 
-	init = &derived_refclk->clk_data;
-
 	if (clk) {
 		parent_name = __clk_get_name(clk);
-		init->parent_names = &parent_name;
-		init->num_parents = 1;
+		init_data.parent_names = &parent_name;
+		init_data.num_parents = 1;
 	}
-	init->ops = &tp_derived_refclk_ops;
-	init->flags = 0;
-	init->name = clk_name;
+	init_data.ops = &tp_derived_refclk_ops;
+	init_data.name = clk_name;
 
-	derived_refclk->phy_pipe_cmn_ctrl1_0 = &tp_data->phy_pipe_cmn_ctrl1_0;
-	derived_refclk->cmn_cdiag_refclk_ovrd_4 = &tp_data->cmn_cdiag_refclk_ovrd_4;
-
-	derived_refclk->hw.init = init;
-
-	hw = &derived_refclk->hw;
+	hw = &tp_data->derived_refclk;
+	hw->init = &init_data;
 	ret = devm_clk_hw_register(dev, hw);
 	if (ret)
 		return ret;
@@ -1780,26 +1755,26 @@ static int tp_derived_refclk_register(struct tp_data *tp_data)
 
 static int tp_received_refclk_enable(struct clk_hw *hw)
 {
-	struct cdns_torrent_received_refclk *received_refclk = to_cdns_torrent_received_refclk(hw);
+	struct tp_data *tp_data = tp_received_refclk_to_tp_data(hw);
 
-	tp_reg_field_write(received_refclk->phy_pipe_cmn_ctrl1_0, 1);
+	tp_reg_field_write(&tp_data->phy_pipe_cmn_ctrl1_0, 1);
 	return 0;
 }
 
 static void tp_received_refclk_disable(struct clk_hw *hw)
 {
-	struct cdns_torrent_received_refclk *received_refclk = to_cdns_torrent_received_refclk(hw);
+	struct tp_data *tp_data = tp_received_refclk_to_tp_data(hw);
 
-	tp_reg_field_write(received_refclk->phy_pipe_cmn_ctrl1_0, 0);
+	tp_reg_field_write(&tp_data->phy_pipe_cmn_ctrl1_0, 0);
 }
 
 static int tp_received_refclk_is_enabled(struct clk_hw *hw)
 {
-	struct cdns_torrent_received_refclk *received_refclk = to_cdns_torrent_received_refclk(hw);
+	struct tp_data *tp_data = tp_received_refclk_to_tp_data(hw);
 	u16 val, cmn_val;
 
-	val = tp_reg_field_read(received_refclk->phy_pipe_cmn_ctrl1_0);
-	cmn_val = tp_reg_field_read(received_refclk->cmn_cdiag_refclk_ovrd_4);
+	val = tp_reg_field_read(&tp_data->phy_pipe_cmn_ctrl1_0);
+	cmn_val = tp_reg_field_read(&tp_data->cmn_cdiag_refclk_ovrd_4);
 
 	return val && !cmn_val;
 }
@@ -1812,17 +1787,14 @@ static const struct clk_ops tp_received_refclk_ops = {
 
 static int tp_received_refclk_register(struct tp_data *tp_data)
 {
-	struct cdns_torrent_received_refclk *received_refclk;
+	struct clk_init_data init_data = { .flags = 0 };
 	struct device *dev = tp_data->dev;
-	struct clk_init_data *init;
 	const char *parent_name;
 	char clk_name[100];
 	struct clk_hw *hw;
 	struct clk *clk;
 	int ret;
 
-	received_refclk = &tp_data->received_refclk;
-
 	snprintf(clk_name, sizeof(clk_name), "%s_%s", dev_name(dev),
 		 tp_clk_names[CDNS_TORRENT_RECEIVED_REFCLK]);
 
@@ -1832,23 +1804,16 @@ static int tp_received_refclk_register(struct tp_data *tp_data)
 		return PTR_ERR(clk);
 	}
 
-	init = &received_refclk->clk_data;
-
 	if (clk) {
 		parent_name = __clk_get_name(clk);
-		init->parent_names = &parent_name;
-		init->num_parents = 1;
+		init_data.parent_names = &parent_name;
+		init_data.num_parents = 1;
 	}
-	init->ops = &tp_received_refclk_ops;
-	init->flags = 0;
-	init->name = clk_name;
+	init_data.ops = &tp_received_refclk_ops;
+	init_data.name = clk_name;
 
-	received_refclk->phy_pipe_cmn_ctrl1_0 = &tp_data->phy_pipe_cmn_ctrl1_0;
-	received_refclk->cmn_cdiag_refclk_ovrd_4 = &tp_data->cmn_cdiag_refclk_ovrd_4;
-
-	received_refclk->hw.init = init;
-
-	hw = &received_refclk->hw;
+	hw = &tp_data->received_refclk;
+	hw->init = &init_data;
 	ret = devm_clk_hw_register(dev, hw);
 	if (ret)
 		return ret;
@@ -1899,6 +1864,9 @@ static int tp_refclk_driver_set_parent(struct clk_hw *hw, u8 index)
 	struct tp_refclk_driver *refclk = tp_refclk_driver_to_clk_data(hw);
 	u16 val;
 
+	if (index >= ARRAY_SIZE(tp_refclk_driver_mux_table))
+		return -EINVAL;
+
 	val = tp_refclk_driver_mux_table[index];
 	tp_reg_field_write(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_4], val);
 	return 0;
@@ -1915,23 +1883,16 @@ static const struct clk_ops tp_refclk_driver_ops = {
 
 static int tp_refclk_driver_register(struct tp_data *tp_data)
 {
-	struct tp_refclk_driver *refclk_driver;
+	struct clk_init_data init_data = { .flags = 0 };
 	struct device *dev = tp_data->dev;
-	struct clk_init_data *init;
-	const char **parent_names;
-	unsigned int num_parents;
+	const char *parent_names[ARRAY_SIZE(tp_refclk_driver_parent_idx)];
+	u32 num_parents;
 	char clk_name[100];
 	struct clk_hw *hw;
-	int i, ret;
-
-	refclk_driver = &tp_data->refclk_driver;
+	int ret;
 
 	num_parents = ARRAY_SIZE(tp_refclk_driver_parent_idx);
-	parent_names = devm_kzalloc(dev, (sizeof(char *) * num_parents), GFP_KERNEL);
-	if (!parent_names)
-		return -ENOMEM;
-
-	for (i = 0; i < num_parents; i++) {
+	for (u32 i = 0; i < num_parents; ++i) {
 		hw = tp_data->clk_hw_data->hws[tp_refclk_driver_parent_idx[i]];
 		if (IS_ERR_OR_NULL(hw)) {
 			dev_err(dev, "No parent clock for refclk driver clock\n");
@@ -1943,20 +1904,17 @@ static int tp_refclk_driver_register(struct tp_data *tp_data)
 	snprintf(clk_name, sizeof(clk_name), "%s_%s", dev_name(dev),
 		 tp_clk_names[CDNS_TORRENT_REFCLK_DRIVER]);
 
-	init = &refclk_driver->clk_data;
-
-	init->ops = &tp_refclk_driver_ops;
-	init->flags = CLK_SET_RATE_NO_REPARENT;
-	init->parent_names = parent_names;
-	init->num_parents = num_parents;
-	init->name = clk_name;
+	init_data.ops = &tp_refclk_driver_ops;
+	init_data.flags = CLK_SET_RATE_NO_REPARENT;
+	init_data.parent_names = parent_names;
+	init_data.num_parents = num_parents;
+	init_data.name = clk_name;
 
 	/* Enable Derived reference clock as default */
-	tp_reg_field_write(&refclk_driver->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_4], 1);
+	tp_reg_field_write(&tp_data->refclk_driver.fields[CMN_CDIAG_REFCLK_DRV0_CTRL_4], 1);
 
-	refclk_driver->hw.init = init;
-
-	hw = &refclk_driver->hw;
+	hw = &tp_data->refclk_driver.hw;
+	hw->init = &init_data;
 	ret = devm_clk_hw_register(dev, hw);
 	if (ret)
 		return ret;

-- 
2.56.1

