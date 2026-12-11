Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996461;
	b=HbaoCk4h+zaNNLTHhpMSuWQhLAqrzPu6FjNTyJXb9A3m6psentUDS736wwl/xzV9O+MD
	 eIwHdlKk/YO8TGiMgaaTacb/CCL0INCTCZj01zzfA+sor8pCVOeztVJhYQlPIo2UXgJMO
	 ruHSIY1KJZsyliEnuysEhprNWoMDVX+NsOM41Xj1EMVa0jcuGOUY+QI+npOtt4ZHMhhz6
	 /kIg9vQelxjK+DLY6eO8tGp7MCKWi0CYWhW84Wa8b6DC5VM7JH3bcu7GVzb5usRtKqSLV
	 A9pzxsx/KoBJ/mx/7orSKDFzVCxY6KAl+8ylTAM4ZkeIrtz5UWuKnVCDOiZIav1MQpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wFDS8IHvTjvrQur5Gw6DLU3xwLaJDxffSY0UtpBe/ts=;
	b=aeiO5Jqj88P1j8mBfhX4H6txZGRRfNhvCL+FUcWbxK/IszJ4+FBaRSFkOw0VtlP0GbIO
	 tDch1wUDOO2obnyHhVhOpR0jb5zL+Dkx9X0QF/067IgyALO2c3NXrQgJI/9gGliadK2Hi
	 Yu7ki0pjd+rvfpsBSm8+9OyXJ9C1RwXgoRVsYOCcZdzMESdDw/wQDmZ3gYVZp1C54Omza
	 zOteMZFAbon/ma16uCLyZ86OWT317Z/tq54lvRp5IQKV3lF9sQM+SkQlgxU9DEM85Y5OQ
	 c2py1dZJc1SFUFLGHHN5H5dSzy/6bMc4IyIuUeU28ZFm7X0b6JlE4aoukGY7B57C+sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A8lzFX/k";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4981606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4981606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8lzFX/k
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55725f83eeso139380866b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996459; x=1797601259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wFDS8IHvTjvrQur5Gw6DLU3xwLaJDxffSY0UtpBe/ts=;
        b=A8lzFX/k+vcZ+b7y/UBL6qJcXS2fWyd5rDX6c/mbkrjMWyFWn3ZDvX1TJOSxIsoqse
         h+Je09qRmwSWFikRRhXnkCmMX+RqJKgkrq1MhxF4zf1SOTyRctYscrtLiK4Q4Cz8q8uq
         bmkJ4ssentmaUm/hcdZNX1iKu6jBgzEMPbdCIbyZUC3RHT3AJikJpeh/s62g/uA7eGK1
         MXa7k8b5amlPh5ypWSQYetxB3gf4Hc6vGnNBBxJZJrvYWENFkMmalX93CnxCBqdBbklT
         uCI3QPt39w9h7qDL6mL2c+MtZLVZ8qjP3k4rvMZxlPNynx68k7ECyYllTQDHhJhOEy4j
         psJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996459; x=1797601259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wFDS8IHvTjvrQur5Gw6DLU3xwLaJDxffSY0UtpBe/ts=;
        b=c7yl+6Ouw/8MyrJ3qm4HWjwspRB8+GQSsQzumMfc0Jx29m4hSLn/RiRADTV+YdcYsI
         2ov6x9OTVwf3C0zmc/PCRMWSv2J8qrFwi/941tQSbb9wZM9zRnqYW03nicp4TFro6RRN
         F/iA7EzTfs5P8cc+g9IMCfblZ59br3ZuM4KhGuMaUGWQyyaYcZ+6rt+DU5phaaHILqiy
         3kd+sMaTuJhiCKzS4A0s5yYAtp7Ak7FoG7r76fl6GVDF42QL1BzYOrS71gXbeM8NDIM3
         IXDHGiKNlepafC3BOUlynH8sDBMQBIdrrglpuc6L7fqGxkTdiSlWdGCCtTjje9ZAP9Ex
         kfUw==
X-Forwarded-Encrypted: i=1; AL+hErHMjG6fUAFlEDbP5c3Nu6xTCcUjHYeziPDsBQ4Wuhm3AMAz83oyXLZN5J3AOaHDKRr1eFIsAbm/W90B1pQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH01VIX7EWJya5Qjd6qto36d0MrpX2Ga2ZG9n3k4szIEMWB1ElK
	B+bx1x1QEtDIRrtIJbpVmoBRAzqTNaFWmHmrlaw2WPUQuPVHFx1a1VO8
X-Gm-Gg: AZFdTZcdfbnXZSIhHsbj4lFiiIxaQttj4qA4G2DNbnmBfmWrS2VVGg4DFYoEQsGq/Yi
	V5JJoJc3Hm4snFIAZI0Ylqc3+4KBcGDLz2it1Pdvf1e6MKW7TwsHrehGt2Wd9R1qN8UvTq/LtHr
	2DASfL/uMkwd+1jNHiUokjitSWjhQvulh8ePpPnyi4XfEg9luJsvB8R74J2gYmFxYTKOwWFZwV2
	yplQ5Co8KF3FTIdsw+y4N/uw6bkqsiQeLjDtwm+Lx6bDLYUwHe6NI6GhQ6qoQzVbMOCYcTqwv47
	ikSo852AK07+3K0p6hyFwbuxthXJBQYtKjtV6zKTrg4EcT/NsHDxnsHOsCM0YIcZ+yc094T8XmU
	n4KJ1hNl3fhGlf38/ZTfEuKVaoRy1H6OKqUZxTlWu31298+juCKsl0SckNQX4t1h+Ai2skitXxM
	I5q/bBcWpg0/UN6fUkpbnptrC55mcOKrtjWj4RuI4SS6pqUOThfXbChd8pRO+/Be4LRi5XIr2XV
	2cO0H5+cNdTvKfDad6uRbRw0T5TeZqOmRc7BljOxivq63drsWhoKYcZp5hTqhz309VI41WFuJra
	qLmqnGhZJBV9a3iIhhoXZJUDktG56m2CdXzOZRAU+ZDbIZpjk05P5nCPVdU2OJ1dQ0MSUqK5rwC
	BFGSX69HxaQ==
X-Received: by 2002:a17:907:3e8a:b0:c55:8c17:377f with SMTP id a640c23a62f3a-c55d11b28a0mr196453166b.26.1796996458494;
        Fri, 11 Dec 2026 05:40:58 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d06564c1sm84201566b.3.2026.12.11.05.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:40:57 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 RESEND] media: i2c: ov5693: Implement PLL configuration
Date: Fri, 11 Dec 2026 15:40:49 +0200
Message-ID: <20261211134049.164951-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Currently, the ov5693 driver hardcodes PLL register values in the global
register sequence and assumes a fixed 19.2 MHz XVCLK input, resulting in
hardcoded link frequency (419.2 MHz) and pixel rate (167.68 MHz) values.

Add dynamic PLL configuration support for multiple XVCLK frequencies
(6 MHz, 13.5 MHz, 19.2 MHz, 24 MHz, and 27 MHz) by:
- Introducing a PLL configuration table and ov5693_pll_configure() to
  program PLL1 and PLL2 dividers and multipliers during sensor init.
- Dynamically deriving the default link frequency and pixel rate from
  the selected PLL1 clock rate rather than relying on static defines.
- Updating VTS, frame interval, and V4L2 control initialization to use
  the calculated pixel rate and link frequency.
- Fetching XVCLK earlier in probe via devm_v4l2_sensor_clk_get() with a
  NULL connection ID to support standard DT clock lookups before checking
  the hardware configuration.

The new 19.2 MHz XVCLK link frequency and pixel rate calculations match
the original hardcoded values.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
Tested on Nvidia Tegra Note 7 and ASUS Transformer TF701T, Tegra 4 devices
where this sensor is used in the rear position.
---
 drivers/media/i2c/ov5693.c | 194 ++++++++++++++++++++++++++++---------
 1 file changed, 150 insertions(+), 44 deletions(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index 56599f9ca74ba..1a5647c7b764c 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -17,6 +17,7 @@
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/i2c.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
@@ -44,6 +45,21 @@
 /* Yes, this is right. The datasheet for the OV5693 gives its ID as 0x5690 */
 #define OV5693_CHIP_ID				0x5690
 
+#define OV5693_PLL2_PRE_DIV_REG			CCI_REG8(0x3098)
+#define OV5693_PLL2_MULT_REG			CCI_REG8(0x3099)
+#define OV5693_PLL2_SYS_DIV_REG			CCI_REG8(0x309a)
+#define OV5693_PLL2_SYS_DIV_DEFAULT		2
+#define OV5693_PLL2_DIV_REG			CCI_REG8(0x309b)
+#define OV5693_PLL2_DIV_DEFAULT			1
+
+#define OV5693_PLL1_MULT_REG			CCI_REG8(0x30b3)
+#define OV5693_PLL1_PRE_DIV_REG			CCI_REG8(0x30b4)
+#define OV5693_PLL1_PIX_DIV_REG			CCI_REG8(0x30b5)
+#define OV5693_PLL1_PIX_DIV_8			4
+#define OV5693_PLL1_PIX_DIV_10			5
+#define OV5693_PLL1_SYS_DIV_REG			CCI_REG8(0x30b6)
+#define OV5693_PLL1_SYS_DIV_DEFAULT		1
+
 /* Exposure */
 #define OV5693_EXPOSURE_CTRL_REG		CCI_REG24(0x3500)
 #define OV5693_EXPOSURE_CTRL_MASK		GENMASK(19, 4)
@@ -114,6 +130,7 @@
 #define OV5693_ACTIVE_START_TOP			6
 #define OV5693_MIN_CROP_WIDTH			2
 #define OV5693_MIN_CROP_HEIGHT			2
+#define OV5693_DATA_DEPTH_RAW10			10
 
 /* Test Pattern */
 #define OV5693_TEST_PATTERN_REG			CCI_REG8(0x5e00)
@@ -122,11 +139,6 @@
 #define OV5693_TEST_PATTERN_RANDOM		0x01
 #define OV5693_TEST_PATTERN_BARS		0x00
 
-/* System Frequencies */
-#define OV5693_XVCLK_FREQ			19200000
-#define OV5693_LINK_FREQ_419_2MHZ		419200000
-#define OV5693_PIXEL_RATE			167680000
-
 #define to_ov5693_sensor(x) container_of(x, struct ov5693_device, sd)
 
 static const char * const ov5693_supply_names[] = {
@@ -137,6 +149,14 @@ static const char * const ov5693_supply_names[] = {
 
 #define OV5693_NUM_SUPPLIES	ARRAY_SIZE(ov5693_supply_names)
 
+struct ov5693_pll {
+	u64 xvclk_rate;
+	u8 pll1_pre_div;
+	u8 pll1_mult;
+	u8 pll2_pre_div;
+	u8 pll2_mult;
+};
+
 struct ov5693_device {
 	struct device *dev;
 	struct regmap *regmap;
@@ -147,7 +167,11 @@ struct ov5693_device {
 	struct gpio_desc *reset;
 	struct gpio_desc *powerdown;
 	struct regulator_bulk_data supplies[OV5693_NUM_SUPPLIES];
+
 	struct clk *xvclk;
+	const struct ov5693_pll *pll;
+	u64 pixel_rate;
+	s64 default_link_freq;
 
 	/* Gate the MIPI clock lane when idle (CSI-2 non-continuous clock) */
 	bool clock_ncont;
@@ -180,24 +204,40 @@ struct ov5693_device {
 	} ctrls;
 };
 
+static const struct ov5693_pll ov5693_pll[] = {
+	{
+		.xvclk_rate = 6000000,
+		.pll1_pre_div = 1, .pll1_mult = 134,
+		.pll2_pre_div = 1, .pll2_mult = 20,
+	}, {
+		.xvclk_rate = 13500000,
+		.pll1_pre_div = 2, .pll1_mult = 121,
+		.pll2_pre_div = 3, .pll2_mult = 18,
+	}, {
+		.xvclk_rate = 19200000,
+		.pll1_pre_div = 3, .pll1_mult = 131,
+		.pll2_pre_div = 2, .pll2_mult = 25,
+	}, {
+		.xvclk_rate = 24000000,
+		.pll1_pre_div = 3, .pll1_mult = 100,
+		.pll2_pre_div = 3, .pll2_mult = 30,
+	}, {
+		.xvclk_rate = 27000000,
+		.pll1_pre_div = 3, .pll1_mult = 89,
+		.pll2_pre_div = 3, .pll2_mult = 27,
+	},
+};
+
 static const struct cci_reg_sequence ov5693_global_regs[] = {
 	{CCI_REG8(0x3016), 0xf0},
 	{CCI_REG8(0x3017), 0xf0},
 	{CCI_REG8(0x3018), 0xf0},
 	{CCI_REG8(0x3022), 0x01},
 	{CCI_REG8(0x3028), 0x44},
-	{CCI_REG8(0x3098), 0x02},
-	{CCI_REG8(0x3099), 0x19},
-	{CCI_REG8(0x309a), 0x02},
-	{CCI_REG8(0x309b), 0x01},
 	{CCI_REG8(0x309c), 0x00},
 	{CCI_REG8(0x30a0), 0xd2},
 	{CCI_REG8(0x30a2), 0x01},
 	{CCI_REG8(0x30b2), 0x00},
-	{CCI_REG8(0x30b3), 0x83},
-	{CCI_REG8(0x30b4), 0x03},
-	{CCI_REG8(0x30b5), 0x04},
-	{CCI_REG8(0x30b6), 0x01},
 	{CCI_REG8(0x3080), 0x01},
 	{CCI_REG8(0x3104), 0x21},
 	{CCI_REG8(0x3106), 0x00},
@@ -340,10 +380,6 @@ static const struct v4l2_mbus_framefmt ov5693_default_fmt = {
 	.code = MEDIA_BUS_FMT_SBGGR10_1X10,
 };
 
-static const s64 link_freq_menu_items[] = {
-	OV5693_LINK_FREQ_419_2MHZ
-};
-
 static const char * const ov5693_test_pattern_menu[] = {
 	"Disabled",
 	"Random Data",
@@ -557,6 +593,32 @@ static const struct v4l2_ctrl_ops ov5693_ctrl_ops = {
 
 /* System Control Functions */
 
+static int ov5693_pll_configure(struct ov5693_device *ov5693)
+{
+	const struct ov5693_pll *pll = ov5693->pll;
+	int ret = 0;
+
+	/* PLL2 */
+	cci_write(ov5693->regmap, OV5693_PLL2_PRE_DIV_REG, pll->pll2_pre_div,
+		  &ret);
+	cci_write(ov5693->regmap, OV5693_PLL2_MULT_REG, pll->pll2_mult, &ret);
+	cci_write(ov5693->regmap, OV5693_PLL2_SYS_DIV_REG,
+		  OV5693_PLL2_SYS_DIV_DEFAULT, &ret);
+	cci_write(ov5693->regmap, OV5693_PLL2_DIV_REG, OV5693_PLL2_DIV_DEFAULT,
+		  &ret);
+
+	/* PLL1 */
+	cci_write(ov5693->regmap, OV5693_PLL1_MULT_REG, pll->pll1_mult, &ret);
+	cci_write(ov5693->regmap, OV5693_PLL1_PRE_DIV_REG, pll->pll1_pre_div,
+		  &ret);
+	cci_write(ov5693->regmap, OV5693_PLL1_PIX_DIV_REG,
+		  OV5693_PLL1_PIX_DIV_8, &ret);
+	cci_write(ov5693->regmap, OV5693_PLL1_SYS_DIV_REG,
+		  OV5693_PLL1_SYS_DIV_DEFAULT, &ret);
+
+	return ret;
+}
+
 static int ov5693_mode_configure(struct ov5693_device *ov5693)
 {
 	const struct ov5693_mode *mode = &ov5693->mode;
@@ -657,6 +719,11 @@ static int ov5693_sensor_init(struct ov5693_device *ov5693)
 		return dev_err_probe(ov5693->dev, ret,
 				     "software reset error\n");
 
+	ret = ov5693_pll_configure(ov5693);
+	if (ret)
+		return dev_err_probe(ov5693->dev, ret,
+				     "PLL configure error\n");
+
 	ret = cci_multi_reg_write(ov5693->regmap, ov5693_global_regs,
 				  ARRAY_SIZE(ov5693_global_regs), NULL);
 	if (ret)
@@ -771,7 +838,7 @@ static int ov5693_detect(struct ov5693_device *ov5693)
 
 /* V4L2 Framework callbacks */
 
-static unsigned int __ov5693_calc_vts(u32 height)
+static unsigned int __ov5693_calc_vts(struct ov5693_device *ov5693, u32 height)
 {
 	/*
 	 * We need to set a sensible default VTS for whatever format height we
@@ -780,10 +847,17 @@ static unsigned int __ov5693_calc_vts(u32 height)
 	 */
 
 	unsigned int tgt_fps;
+	u64 temp_fps, vts;
+
+	temp_fps = div_u64(ov5693->pixel_rate, (u64)OV5693_FIXED_PPL * height);
+	tgt_fps = rounddown((u32)temp_fps, 30);
 
-	tgt_fps = rounddown(OV5693_PIXEL_RATE / OV5693_FIXED_PPL / height, 30);
+	if (tgt_fps == 0)
+		tgt_fps = 30;
 
-	return ALIGN_DOWN(OV5693_PIXEL_RATE / OV5693_FIXED_PPL / tgt_fps, 2);
+	vts = div_u64(ov5693->pixel_rate, (u64)OV5693_FIXED_PPL * tgt_fps);
+
+	return ALIGN_DOWN(vts, 2);
 }
 
 static struct v4l2_mbus_framefmt *
@@ -879,7 +953,7 @@ static int ov5693_set_fmt(struct v4l2_subdev *sd,
 	ov5693->mode.binning_y = vratio > 1;
 	ov5693->mode.inc_y_odd = vratio > 1 ? 3 : 1;
 
-	ov5693->mode.vts = __ov5693_calc_vts(fmt->height);
+	ov5693->mode.vts = __ov5693_calc_vts(ov5693, fmt->height);
 
 	__v4l2_ctrl_modify_range(ov5693->ctrls.vblank,
 				 OV5693_TIMING_MIN_VTS,
@@ -1032,7 +1106,7 @@ static int ov5693_get_frame_interval(struct v4l2_subdev *sd,
 	struct ov5693_device *ov5693 = to_ov5693_sensor(sd);
 	unsigned int framesize = OV5693_FIXED_PPL * (ov5693->mode.format.height +
 				 ov5693->ctrls.vblank->val);
-	unsigned int fps = DIV_ROUND_CLOSEST(OV5693_PIXEL_RATE, framesize);
+	unsigned int fps = DIV_U64_ROUND_CLOSEST(ov5693->pixel_rate, framesize);
 
 	/*
 	 * FIXME: Implement support for V4L2_SUBDEV_FORMAT_TRY, using the V4L2
@@ -1119,15 +1193,15 @@ static int ov5693_init_controls(struct ov5693_device *ov5693)
 	/* link freq */
 	ctrls->link_freq = v4l2_ctrl_new_int_menu(&ctrls->handler,
 						  NULL, V4L2_CID_LINK_FREQ,
-						  0, 0, link_freq_menu_items);
+						  0, 0, &ov5693->default_link_freq);
 	if (ctrls->link_freq)
 		ctrls->link_freq->flags |= V4L2_CTRL_FLAG_READ_ONLY;
 
 	/* pixel rate */
 	ctrls->pixel_rate = v4l2_ctrl_new_std(&ctrls->handler, NULL,
 					      V4L2_CID_PIXEL_RATE, 0,
-					      OV5693_PIXEL_RATE, 1,
-					      OV5693_PIXEL_RATE);
+					      ov5693->pixel_rate, 1,
+					      ov5693->pixel_rate);
 
 	/* Exposure */
 	exposure_max = ov5693->mode.vts - OV5693_INTEGRATION_TIME_MARGIN;
@@ -1243,6 +1317,8 @@ static int ov5693_check_hwcfg(struct ov5693_device *ov5693)
 		.bus_type = V4L2_MBUS_CSI2_DPHY,
 	};
 	struct fwnode_handle *endpoint;
+	u64 xvclk_rate, pll1_clk;
+	u32 ndata_lanes;
 	unsigned int i;
 	int ret;
 
@@ -1260,7 +1336,8 @@ static int ov5693_check_hwcfg(struct ov5693_device *ov5693)
 	if (ret)
 		return ret;
 
-	if (bus_cfg.bus.mipi_csi2.num_data_lanes != 2) {
+	ndata_lanes = bus_cfg.bus.mipi_csi2.num_data_lanes;
+	if (ndata_lanes != 2) {
 		dev_err(ov5693->dev, "only a 2-lane CSI2 config is supported");
 		ret = -EINVAL;
 		goto out_free_bus_cfg;
@@ -1272,17 +1349,51 @@ static int ov5693_check_hwcfg(struct ov5693_device *ov5693)
 		goto out_free_bus_cfg;
 	}
 
-	for (i = 0; i < bus_cfg.nr_of_link_frequencies; i++)
-		if (bus_cfg.link_frequencies[i] == OV5693_LINK_FREQ_419_2MHZ)
+	xvclk_rate = clk_get_rate(ov5693->xvclk);
+	if (!xvclk_rate) {
+		dev_err(ov5693->dev, "XVCLK rate unknown\n");
+		ret = -EINVAL;
+		goto out_free_bus_cfg;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(ov5693_pll); i++) {
+		if (xvclk_rate == ov5693_pll[i].xvclk_rate) {
+			ov5693->pll = &ov5693_pll[i];
 			break;
+		}
+	}
+	if (!ov5693->pll) {
+		dev_err(ov5693->dev, "Unsupported XVCLK rate %llu\n",
+			xvclk_rate);
+		ret = -EINVAL;
+		goto out_free_bus_cfg;
+	}
+
+	pll1_clk = div_u64(xvclk_rate * ov5693->pll->pll1_mult,
+			   ov5693->pll->pll1_pre_div);
 
-	if (i == bus_cfg.nr_of_link_frequencies) {
-		dev_err(ov5693->dev, "supported link freq %ull not found\n",
-			OV5693_LINK_FREQ_419_2MHZ);
+	/*
+	 * The default link frequency is derived from PLL1 divided by the
+	 * number of data lanes.
+	 */
+	ov5693->default_link_freq = div_u64(pll1_clk, ndata_lanes);
+
+	if (bus_cfg.nr_of_link_frequencies != 1 ||
+	    bus_cfg.link_frequencies[0] != ov5693->default_link_freq) {
+		dev_err(ov5693->dev, "Invalid link-frequency, expected %llu\n",
+			ov5693->default_link_freq);
 		ret = -EINVAL;
 		goto out_free_bus_cfg;
 	}
 
+	/*
+	 * The pixel rate is calculated from PLL1 by multiplying by the number
+	 * of data lanes and dividing by the word length of the CSI-2 interface
+	 * (e.g., 10 for RAW10, which is the OV5693 default).
+	 */
+	ov5693->pixel_rate = div_u64(pll1_clk * ndata_lanes,
+				     OV5693_DATA_DEPTH_RAW10);
+
 	ov5693->clock_ncont = bus_cfg.bus.mipi_csi2.flags &
 			      V4L2_MBUS_CSI2_NONCONTINUOUS_CLOCK;
 
@@ -1295,7 +1406,6 @@ static int ov5693_check_hwcfg(struct ov5693_device *ov5693)
 static int ov5693_probe(struct i2c_client *client)
 {
 	struct ov5693_device *ov5693;
-	u32 xvclk_rate;
 	int ret = 0;
 
 	ov5693 = devm_kzalloc(&client->dev, sizeof(*ov5693), GFP_KERNEL);
@@ -1308,6 +1418,12 @@ static int ov5693_probe(struct i2c_client *client)
 	if (IS_ERR(ov5693->regmap))
 		return PTR_ERR(ov5693->regmap);
 
+	ov5693->xvclk = devm_v4l2_sensor_clk_get(&client->dev, NULL);
+	if (IS_ERR(ov5693->xvclk))
+		return dev_err_probe(&client->dev, PTR_ERR(ov5693->xvclk),
+				     "failed to get xvclk: %pe\n",
+				     ov5693->xvclk);
+
 	ret = ov5693_check_hwcfg(ov5693);
 	if (ret)
 		return ret;
@@ -1316,17 +1432,6 @@ static int ov5693_probe(struct i2c_client *client)
 
 	v4l2_i2c_subdev_init(&ov5693->sd, client, &ov5693_ops);
 
-	ov5693->xvclk = devm_v4l2_sensor_clk_get(&client->dev, "xvclk");
-	if (IS_ERR(ov5693->xvclk))
-		return dev_err_probe(&client->dev, PTR_ERR(ov5693->xvclk),
-				     "failed to get xvclk: %pe\n",
-				     ov5693->xvclk);
-
-	xvclk_rate = clk_get_rate(ov5693->xvclk);
-	if (xvclk_rate != OV5693_XVCLK_FREQ)
-		dev_warn(&client->dev, "Found clk freq %u, expected %u\n",
-			 xvclk_rate, OV5693_XVCLK_FREQ);
-
 	ret = ov5693_configure_gpios(ov5693);
 	if (ret)
 		return ret;
@@ -1342,7 +1447,8 @@ static int ov5693_probe(struct i2c_client *client)
 
 	ov5693->mode.crop = ov5693_default_crop;
 	ov5693->mode.format = ov5693_default_fmt;
-	ov5693->mode.vts = __ov5693_calc_vts(ov5693->mode.format.height);
+	ov5693->mode.vts = __ov5693_calc_vts(ov5693,
+					     ov5693->mode.format.height);
 
 	ret = ov5693_init_controls(ov5693);
 	if (ret)
-- 
2.53.0

