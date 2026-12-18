Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582428;
	b=k2jQluAP33+RIRsAbUx2HoKqX9FYGFJufAKmuqR2z1+js6/Pp1B0AmWZN1TCh3eHnvpK
	 9aBXEm7EPJfPUpp8LT8D2ZS8z2Ph5eoiNd51ruB777x9HiM+/jmpXWpGlkQuieY3vWmoG
	 CpdSJOPT1tAgdoDdOYkWQbnJ5mcjgs6ea5Uc/33WQme/Hg/i2VUoZVuAY9Ujpv0vpUoVW
	 xfwlxni0hw1+dXZ8FdMVxBilIc1rJkpFoY5rEIdBbnXifkyD0gNktjA2jvHngQfo4h5oF
	 CCMJzNCyjt+Qg+LUcy6Xv5WFtnmjHdcE0n4N2m3I7eVeGjBlb4qw99DlbsvT8w6wflw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582428;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=EztWJI1zNmh7T1Xs0H6AAQcrG9Qfz6edz30AYB9gh3I=;
	b=oiy9waNhmK18oGv/Y14eRnkJCGzbays7ZjAj8/6LLcJaamny3FySdZfcLEh+JE0hQi8m
	 cSBLaOvq3NPdbTbwncFRf9diJoaBDno41uI8S9DeD96aN6oej0ypssis46g8xAOujbQyN
	 nT6XYq+VEoYd5mXgdtDiqVp/+ehzQbB3+CxWgKtNvrom4+fzsHpug2oo8JQEe7rutGTYn
	 MdDRx4BygURhAsVngcQigQs6qKysK2pd2l/SltboAzjjd5xHFgd6IslIIG0qWYnX5iqHs
	 UyocWA45IB6+z9fT9SOeAuGntgNgN/eIdKeYitZHgPNWJBzactNm0HmsC1yhKnp4rLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=duQmyXXG;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09385606A682;
	Fri, 18 Dec 2026 08:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09385606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=duQmyXXG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=EztWJI1zNmh7T1Xs0H6AAQcrG9Qfz6edz30AYB9gh3I=; b=duQmyXXGFXW2oxicPpMgzZR+8I
	5dMM/w3xNj6NytTPGRuTXremDzGfESUzGbduWTd6dIshiVmthjp0y5uQt3+qt4DuzYza4JD9thHwt
	lfA6cDuYXXvcg7XlwsXnXhh/qHnl/8R05kzzizMUNl02rKV8bCfYoKcEc1zFKwG40BIA=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xeTIl-00000000xt4-40Cu;
	Fri, 18 Dec 2026 11:26:57 +0300
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
Date: Fri, 18 Dec 2026 11:25:00 +0300
Subject: [PATCH 2/3] regulator: qcom-lcdb: Add PM660L support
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
Message-Id: <20261218-lcdb-pm660l-v1-2-8c4a50f55cc3@minlexx.ru>
References: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
In-Reply-To: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0

The LCDB block on PM660L is the first generation of the hardware and
differs from the block on PMI632, PM6150L and PM8150L in several ways.
Its boost converter is programmed with 50 mV steps using a 5-bit
selector, the maximum output is 6250 mV and the default headroom is
200 mV; the newer blocks use 25 mV steps, a 6-bit selector, 6275 mV and
150 mV. PM660L also lacks the LDO force pull-down used when disabling
the newer blocks, and requires a workaround around the module enable.

Make driver configurable: add a per-generation configuration for the
parameters that vary between generations and add a separate compatible
for LCDB on PM660L.

For PM660L v1.x (REV4 < 2), also temporarily disable and re-enable
the NCP short-circuit protection before enabling the module, and do not
request the short-circuit interrupt, as the NCP power-on issue makes it
unusable.

The PMIC revision is obtained through qcom_pmic_get(). As this function
is provided by the SPMI PMIC MFD driver, depend on MFD_SPMI_PMIC.

Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>

---

These differences and workarounds were taken from the downstream
msm-4.4/4.9 qpnp-lcdb driver: 414471ad0825 ("regulator: qpnp-lcdb: Add
support for LCDB v2 module") [1], a5a1cb156821 ("regulator: qpnp-lcdb:
Fix LCDB boost voltage configuration") [2], 1054280e9939 ("regulator:
qpnp-lcdb: Add a WA to toggle SC before module_enable") [3] and
fadfa06fbf27 ("regulator: qpnp-lcdb: Disable the SC irq only for
PM660L V1.1 and below") [4]. The PM660L driver in that tree never
programs the LDO force pull-down.

[1] https://git.codelinaro.org/clo/la/kernel/msm-4.9/-/commit/414471ad0825423499e52c925839dd84f7f6f3ac.patch
[2] https://git.codelinaro.org/clo/la/kernel/msm-4.9/-/commit/a5a1cb15682103062ee921ab430492e55c0578dc.patch
[3] https://git.codelinaro.org/clo/la/kernel/msm-4.4/-/commit/1054280e99393992cc3760552fab5578f4e6673d.patch
[4] https://git.codelinaro.org/clo/la/kernel/msm-4.4/-/commit/fadfa06fbf27edbca1022a0b88ebcfd27018b590.patch
---
 drivers/regulator/Kconfig               |   6 +-
 drivers/regulator/qcom-lcdb-regulator.c | 163 +++++++++++++++++++++++++++++---
 2 files changed, 151 insertions(+), 18 deletions(-)

diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
index aba6a81aedd1..95b986ecc4cd 100644
--- a/drivers/regulator/Kconfig
+++ b/drivers/regulator/Kconfig
@@ -1942,10 +1942,10 @@ config REGULATOR_QCOM_LABIBB
 
 config REGULATOR_QCOM_LCDB
 	tristate "Qualcomm LCDB regulator support"
-	depends on SPMI || COMPILE_TEST
+	depends on MFD_SPMI_PMIC
 	help
 	  This driver supports the LCDB (LCD bias) block found on Qualcomm
-	  PMICs such as PMI632, PM6150L and PM8150L. It provides the positive
-	  (LDO) and negative (NCP) bias rails for LCD panels.
+	  PMICs such as PM660L, PMI632, PM6150L and PM8150L. It provides the
+	  positive (LDO) and negative (NCP) bias rails for LCD panels.
 
 endif
diff --git a/drivers/regulator/qcom-lcdb-regulator.c b/drivers/regulator/qcom-lcdb-regulator.c
index bb2d4ee23ad5..87d4d3a874ae 100644
--- a/drivers/regulator/qcom-lcdb-regulator.c
+++ b/drivers/regulator/qcom-lcdb-regulator.c
@@ -16,6 +16,7 @@
 #include <linux/regmap.h>
 #include <linux/regulator/driver.h>
 #include <linux/regulator/of_regulator.h>
+#include <soc/qcom/qcom-spmi-pmic.h>
 
 #define LCDB_INT_RT_STS			0x10
 #define  LCDB_VREG_OK_RT_STS		BIT(0)
@@ -23,6 +24,7 @@
 
 #define LCDB_BST_OUTPUT_VOLTAGE		0x41
 #define  LCDB_BST_OUTPUT_VOLTAGE_MASK	GENMASK(5, 0)
+#define  LCDB_BST_OUTPUT_VOLTAGE_MASK_V1	GENMASK(4, 0)
 
 #define LCDB_MODULE_RDY			0x45
 #define  LCDB_MODULE_RDY_BIT		BIT(7)
@@ -30,6 +32,9 @@
 #define LCDB_ENABLE_CTL1		0x46
 #define  LCDB_MODULE_EN			BIT(7)
 
+#define LCDB_MISC_CTL			0x60
+#define  LCDB_MISC_DIS_SCP		BIT(0)
+
 #define LCDB_LDO_OUTPUT_VOLTAGE		0x71
 #define LCDB_LDO_FORCE_PD_CTL		0x79
 #define  LCDB_LDO_FORCE_PD_EN		BIT(0)
@@ -48,8 +53,11 @@
 
 #define LCDB_BST_MIN_UV			4700000
 #define LCDB_BST_MAX_UV			6275000
+#define LCDB_BST_MAX_V1_UV		6250000
 #define LCDB_BST_STEP_UV		25000
+#define LCDB_BST_STEP_V1_UV		50000
 #define LCDB_BST_HEADROOM_UV		150000
+#define LCDB_BST_HEADROOM_V1_UV		200000
 
 #define LCDB_RAMP_START_UV		4500000
 #define LCDB_RAMP_STEP_UV		500000
@@ -66,10 +74,49 @@ enum {
 	LCDB_NUM_RAILS,
 };
 
+/* PM660L v2.0 fixed the NCP power-on issue */
+#define PM660L_V2P0_MAJOR		2
+
+struct qcom_lcdb_cfg {
+	unsigned int bst_step_uv;
+	unsigned int bst_max_uv;
+	unsigned int bst_headroom_uv;
+	unsigned int bst_sel_mask;
+	bool enable_wa;
+	bool ldo_force_pd;
+};
+
+/*
+ * The first generation of the LCDB block, found on PM660L, programs the
+ * boost converter with 50 mV steps and a 200 mV headroom. It also lacks
+ * the LDO force pull-down and needs a workaround around the module enable.
+ */
+static const struct qcom_lcdb_cfg qcom_lcdb_pm660l_cfg = {
+	.bst_step_uv		= LCDB_BST_STEP_V1_UV,
+	.bst_max_uv		= LCDB_BST_MAX_V1_UV,
+	.bst_headroom_uv	= LCDB_BST_HEADROOM_V1_UV,
+	.bst_sel_mask		= LCDB_BST_OUTPUT_VOLTAGE_MASK_V1,
+	.enable_wa		= true,
+};
+
+/*
+ * The newer blocks found on PMI632, PM6150L and PM8150L use 25 mV steps,
+ * a 150 mV headroom and support the LDO force pull-down.
+ */
+static const struct qcom_lcdb_cfg qcom_lcdb_pm8150l_cfg = {
+	.bst_step_uv		= LCDB_BST_STEP_UV,
+	.bst_max_uv		= LCDB_BST_MAX_UV,
+	.bst_headroom_uv	= LCDB_BST_HEADROOM_UV,
+	.bst_sel_mask		= LCDB_BST_OUTPUT_VOLTAGE_MASK,
+	.ldo_force_pd		= true,
+};
+
 struct qcom_lcdb {
 	struct device *dev;
 	struct regmap *regmap;
 	u32 base;
+	const struct qcom_lcdb_cfg *cfg;
+	const struct qcom_spmi_pmic *pmic;
 
 	struct mutex lock;
 	struct regulator_dev *rdev[LCDB_NUM_RAILS];
@@ -77,6 +124,7 @@ struct qcom_lcdb {
 	unsigned int enabled_mask;
 	ktime_t off_time;
 
+	bool ncp_scp_wa;
 	bool sc_disabled;
 	int sc_count;
 	ktime_t sc_time;
@@ -109,20 +157,21 @@ static int qcom_lcdb_write_voltages(struct qcom_lcdb *lcdb, int ldo_uV, int ncp_
 	unsigned int bst_sel, cur_sel;
 	int bst_uV, ret, i;
 
-	bst_uV = clamp(max(ldo_uV, ncp_uV) + LCDB_BST_HEADROOM_UV,
-		       LCDB_BST_MIN_UV, LCDB_BST_MAX_UV);
-	bst_sel = DIV_ROUND_UP(bst_uV - LCDB_BST_MIN_UV, LCDB_BST_STEP_UV);
+	bst_uV = clamp(max(ldo_uV, ncp_uV) + lcdb->cfg->bst_headroom_uv,
+		       LCDB_BST_MIN_UV, lcdb->cfg->bst_max_uv);
+	bst_sel = DIV_ROUND_UP(bst_uV - LCDB_BST_MIN_UV,
+			       lcdb->cfg->bst_step_uv);
 
 	ret = regmap_read(lcdb->regmap, lcdb->base + LCDB_BST_OUTPUT_VOLTAGE, &cur_sel);
 	if (ret)
 		return ret;
-	cur_sel &= LCDB_BST_OUTPUT_VOLTAGE_MASK;
+	cur_sel &= lcdb->cfg->bst_sel_mask;
 
 	/* The boost has to stay above both outputs while they are changing */
 	if (bst_sel > cur_sel) {
 		ret = regmap_update_bits(lcdb->regmap,
 					 lcdb->base + LCDB_BST_OUTPUT_VOLTAGE,
-					 LCDB_BST_OUTPUT_VOLTAGE_MASK, bst_sel);
+					 lcdb->cfg->bst_sel_mask, bst_sel);
 		if (ret)
 			return ret;
 	}
@@ -139,7 +188,7 @@ static int qcom_lcdb_write_voltages(struct qcom_lcdb *lcdb, int ldo_uV, int ncp_
 	if (bst_sel < cur_sel)
 		ret = regmap_update_bits(lcdb->regmap,
 					 lcdb->base + LCDB_BST_OUTPUT_VOLTAGE,
-					 LCDB_BST_OUTPUT_VOLTAGE_MASK, bst_sel);
+					 lcdb->cfg->bst_sel_mask, bst_sel);
 
 	return ret;
 }
@@ -156,20 +205,74 @@ static int qcom_lcdb_module_disable(struct qcom_lcdb *lcdb)
 	int ret, pd_ret;
 
 	/* Force the LDO pull-down to discharge the output quickly */
-	ret = regmap_write(lcdb->regmap, lcdb->base + LCDB_LDO_FORCE_PD_CTL,
-			   LCDB_LDO_FORCE_PD_EN | LCDB_LDO_FORCE_PD_MODE);
+	if (lcdb->cfg->ldo_force_pd) {
+		ret = regmap_write(lcdb->regmap,
+				   lcdb->base + LCDB_LDO_FORCE_PD_CTL,
+				   LCDB_LDO_FORCE_PD_EN | LCDB_LDO_FORCE_PD_MODE);
+		if (ret)
+			return ret;
+	}
+
+	ret = regmap_write(lcdb->regmap, lcdb->base + LCDB_ENABLE_CTL1, 0);
+	if (!ret)
+		lcdb->off_time = ktime_get();
+
+	if (lcdb->cfg->ldo_force_pd) {
+		if (!ret)
+			usleep_range(10000, 11000);
+
+		pd_ret = regmap_write(lcdb->regmap,
+				      lcdb->base + LCDB_LDO_FORCE_PD_CTL, 0);
+		if (!ret)
+			ret = pd_ret;
+	}
+
+	return ret;
+}
+
+static int qcom_lcdb_enable_wa(struct qcom_lcdb *lcdb)
+{
+	int ret;
+
+	/*
+	 * Toggle the module enable to make sure that the NCP starts when the
+	 * module is enabled afterwards.
+	 */
+	ret = regmap_write(lcdb->regmap, lcdb->base + LCDB_ENABLE_CTL1,
+			   LCDB_MODULE_EN);
 	if (ret)
 		return ret;
 
 	ret = regmap_write(lcdb->regmap, lcdb->base + LCDB_ENABLE_CTL1, 0);
-	if (!ret) {
-		lcdb->off_time = ktime_get();
-		usleep_range(10000, 11000);
-	}
+	if (ret)
+		return ret;
 
-	pd_ret = regmap_write(lcdb->regmap, lcdb->base + LCDB_LDO_FORCE_PD_CTL, 0);
+	if (!lcdb->ncp_scp_wa)
+		return 0;
 
-	return ret ?: pd_ret;
+	/* Wait for the boost output (MID pin) to return to 0V */
+	usleep_range(10000, 11000);
+
+	/*
+	 * An invalid short circuit state can prevent the NCP from starting,
+	 * toggle the short circuit protection to clear it.
+	 */
+	ret = regmap_update_bits(lcdb->regmap, lcdb->base + LCDB_MISC_CTL,
+				 LCDB_MISC_DIS_SCP, LCDB_MISC_DIS_SCP);
+	if (ret)
+		return ret;
+
+	usleep_range(1000, 1100);
+
+	ret = regmap_update_bits(lcdb->regmap, lcdb->base + LCDB_MISC_CTL,
+				 LCDB_MISC_DIS_SCP, 0);
+	if (ret)
+		return ret;
+
+	/* Wait for the short circuit protection to be re-enabled */
+	usleep_range(1000, 1100);
+
+	return 0;
 }
 
 static int qcom_lcdb_module_enable(struct qcom_lcdb *lcdb)
@@ -190,6 +293,12 @@ static int qcom_lcdb_module_enable(struct qcom_lcdb *lcdb)
 	if (ret)
 		return ret;
 
+	if (lcdb->cfg->enable_wa) {
+		ret = qcom_lcdb_enable_wa(lcdb);
+		if (ret)
+			return ret;
+	}
+
 	ret = regmap_write(lcdb->regmap, lcdb->base + LCDB_ENABLE_CTL1,
 			   LCDB_MODULE_EN);
 	if (ret)
@@ -447,6 +556,24 @@ static int qcom_lcdb_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to get the base address\n");
 
+	lcdb->cfg = device_get_match_data(dev);
+	if (!lcdb->cfg)
+		return dev_err_probe(dev, -EINVAL, "failed to get device configuration\n");
+
+	if (lcdb->cfg->enable_wa) {
+		lcdb->pmic = qcom_pmic_get(dev);
+		if (IS_ERR(lcdb->pmic))
+			return dev_err_probe(dev, PTR_ERR(lcdb->pmic),
+					     "failed to get the PMIC revision\n");
+
+		/*
+		 * PM660L v1.x can not use the short circuit interrupt because
+		 * the NCP power-on issue would make it disable the module.
+		 */
+		lcdb->ncp_scp_wa = lcdb->pmic->subtype == PM660L_SUBTYPE &&
+				   lcdb->pmic->major < PM660L_V2P0_MAJOR;
+	}
+
 	ret = devm_mutex_init(dev, &lcdb->lock);
 	if (ret)
 		return ret;
@@ -467,6 +594,11 @@ static int qcom_lcdb_probe(struct platform_device *pdev)
 					     qcom_lcdb_descs[i].name);
 	}
 
+	if (lcdb->ncp_scp_wa) {
+		dev_dbg(dev, "short circuit interrupt not used on this PMIC revision\n");
+		return 0;
+	}
+
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
@@ -476,7 +608,8 @@ static int qcom_lcdb_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id qcom_lcdb_match[] = {
-	{ .compatible = "qcom,pm8150l-lcdb" },
+	{ .compatible = "qcom,pm660l-lcdb", .data = &qcom_lcdb_pm660l_cfg },
+	{ .compatible = "qcom,pm8150l-lcdb", .data = &qcom_lcdb_pm8150l_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_lcdb_match);

-- 
2.56.1

