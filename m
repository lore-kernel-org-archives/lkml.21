Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264323;
	b=bFqnbTRLhkhXRz+R0qjuX8uJuZ40XWdCTRsI4Q3m6KNKkRURd0FTK8vE1zHuKtVvh5c9
	 Rofxu2GvVZP39xEt0fudvdkZcfyZYR9vvDBH6eVEkdUypMO8qunl+ZZLSYdRPWGhdh9Wd
	 8R/QVw4lRM1MLLcaldsgdtQ2LCQQben0i1Myc6ppLnJzaHe9kxnuQf8CPsmQdIlg3IHIx
	 XJ9WTBc9cNFZc480xZtP+77NacaZwXzAz1p1S3QSaFz4HcLRg6q0cBvpjVshQtVFAAs3y
	 02trxILNtiHpa1fTBAZMGvwYMVKs/Nh75gojgRZcohpmhMZHddfidQ3TJtXEUarQilg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264323;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kkPoElT8XpkBL/BO57wwhf03hz+zvH+SY2BAkm2GNlo=;
	b=C0AUwcbqTUOQpa2VK9S7jBnhPsGIEulCX7oDb2Gg7kei2YC16Un/UpHUqVHgHGMMTet+
	 Mak9QQNUID0BQ9zo4vYof7s3WqV2N6GyJ7S0BBhLmCEgjtecJBY//XrbIMfanIzCwfrpM
	 o4Ln1Ci5XOrY2JoH75VRY7ep/fHfhmkHYbWHcev1jFUHDOQa/Am56XOH3VZ20N+8lJvdC
	 B+Z9aAz7DihxIGgoV4ArA51RVzhEWUc8+jBe7AUkgCU6Z55IQc5ujOP5YNh3TflTJuVNJ
	 6BxLHhuBm5DGwzKdtEvbR/kpIMQovNSmlVi75n0T1Qm1omPySbznXuFG10F6mBFwjJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=rs2e7L+I;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E63E606A6AC;
	Mon, 14 Dec 2026 16:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E63E606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=rs2e7L+I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=kkPoElT8XpkBL/BO57wwhf03hz+zvH+SY2BAkm2GNlo=; t=1797264322; x=1798473922; 
	b=rs2e7L+ImCUF4h0eFqlgHOiFjJ0rPCrW5O9gZ+vEJo0F3MZX3K+QGGLM55ZaYn3nYjFU5QX4FLT
	WGH1aEmhQGF8/twT2DViMCCzW0hIICXrxfetg/7x2Bfc6TBFSFr/w0hikkvODIPmK65hJC3ZsuAnu
	0ncdGCRMk0NA1JdOFoVjnQtwVvOKf7q6jwyf1srxsXBLkAlhS53wG4DmLhsAFte9WLMulQPO+8HMX
	eHr0kJN1Z3kX01mkSHpfbV8xojYzQQR//q5EX6zd5iGRVIZ7+HsYnHzh0vp6BXAmfTXE6aicS+aqn
	J13GDaDvL2a6Fd0QzAT1J2yIDxx9hWnSLanQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 14 Dec 2026 17:04:04 +0100
Subject: [PATCH RFC 1/7] wifi: rtl8xxxu: use struct device in non usb
 specific places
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
Message-Id: <20261214-rtl8xxxu-sdio-v1-1-d3c2f1705eb1@kemnade.info>
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
In-Reply-To: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
To: Jes Sorensen <Jes.Sorensen@gmail.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 hns@goldelico.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=37896; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=kE3qx2xpUzc5JP3Ze59JvemU7fsxrtMJopIoCInGxIE=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrIBORsSy/RXPHa1r4CCUE6nNgoqpRg0OBa+FTn
 H/UMvAmAEeJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCayATkQAKCRCEYUX6QCjc
 8bJ5D/sEo9MqT/wGsy7QeBsNOcpR+ydbLIX+HmjRRV9dp1PJbUfTOsqCiPdkgRx/9p1KimFj2eQ
 HgAWqDsQPmhjOfRBqBLNm3Mnk95I1jqGdHDyeecFVKfrCt00drSxERL6/vgD7LJVPKpJq009B+Y
 rwkKXD0/+TCwwOADz/+5/FWGoQTMoUCwSzMjcSJlHgGJXEdBEVHk76y/Ecg0UJ281y52vkr+7gl
 6KC/k1yhDqJ7Irp6v+x0o8VSGmh38zkGXxZE7FN3sQwAXs4GD+wDVDtYvVdfkuguAQMQxJ+PAj6
 hdMPPT6z76iGnea14nIfAwKVuIGkX3KKPElbUfESZD2DOL0rboQAkHjJr95yZAT8iDJiTxGEgUb
 JlRw2UO0eQ4S0xYAuDQsyq5gqPRWGDk+flAwuznwZm2s+ZZlKcNsgU86Qd19176UhP9jV2DkBEl
 ArKsQt8nC5Auy8tG2DxnnAmwFVCL6JQtgp1cB6SzizO+MOnnMMkRXjkn13qNDF/4hvY2RJPZLGI
 d6xaUc73yqC+wOU+hTC9pgD4hXvnGCRrapLquKjKOhfb1l7HIZyN6d3cWSHwMeytNWIR/f6obkJ
 DIYIPZKNVsu/uSj9umw8pwxvltzb6E2ygpLopNkQTQn+6Lj6nGj+T5k1nLifnxgWgyzPrKrbHEt
 U3YlkOCDSYBJzlw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

To prepare for different busses, avoid getting struct device from
bus specific structs like struct usb_device.

Checkpatch moans about one dev_dbg() call, keep it, to keep this commit
plain mechanic.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/net/wireless/realtek/rtl8xxxu/8188e.c    |  12 +--
 drivers/net/wireless/realtek/rtl8xxxu/8188f.c    |  12 +--
 drivers/net/wireless/realtek/rtl8xxxu/8192c.c    |   2 +-
 drivers/net/wireless/realtek/rtl8xxxu/8192e.c    |  16 +--
 drivers/net/wireless/realtek/rtl8xxxu/8192f.c    |  16 +--
 drivers/net/wireless/realtek/rtl8xxxu/8710b.c    |  18 ++--
 drivers/net/wireless/realtek/rtl8xxxu/8723a.c    |   6 +-
 drivers/net/wireless/realtek/rtl8xxxu/8723b.c    |   8 +-
 drivers/net/wireless/realtek/rtl8xxxu/core.c     | 124 +++++++++++------------
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h |   1 +
 10 files changed, 108 insertions(+), 107 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index fea5aec9ced99..eedc28449c9a0 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -383,7 +383,7 @@ enum rtl8188e_tx_rpt_timing {
 
 static int rtl8188eu_identify_chip(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 sys_cfg, vendor;
 	int ret = 0;
 
@@ -740,7 +740,7 @@ static int rtl8188eu_rx_iqk_path_a(struct rtl8xxxu_priv *priv)
 	    ((reg_eac & 0x03ff0000) != 0x00360000))
 		result |= 0x02;
 	else
-		dev_warn(&priv->udev->dev, "%s: Path A RX IQK failed!\n",
+		dev_warn(priv->dev, "%s: Path A RX IQK failed!\n",
 			 __func__);
 
 out:
@@ -750,7 +750,7 @@ static int rtl8188eu_rx_iqk_path_a(struct rtl8xxxu_priv *priv)
 static void rtl8188eu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 				      int result[][8], int t)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 i, val32;
 	int path_a_ok;
 	int retry = 2;
@@ -905,7 +905,7 @@ static void rtl8188eu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 
 static void rtl8188eu_phy_iq_calibrate(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int result[4][8];	/* last is final result */
 	int i, candidate;
 	bool path_a_ok;
@@ -1116,7 +1116,7 @@ static int rtl8188eu_emu_to_disabled(struct rtl8xxxu_priv *priv)
 
 static int rtl8188eu_active_to_lps(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u8 val8;
 	u16 val16;
 	u32 val32;
@@ -1668,7 +1668,7 @@ void rtl8188e_handle_ra_tx_report2(struct rtl8xxxu_priv *priv, struct sk_buff *s
 {
 	u32 *_rx_desc = (u32 *)(skb->data - sizeof(struct rtl8xxxu_rxdesc16));
 	struct rtl8xxxu_rxdesc16 *rx_desc = (struct rtl8xxxu_rxdesc16 *)_rx_desc;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	struct rtl8xxxu_ra_info *ra = &priv->ra_info;
 	u32 tx_rpt_len = rx_desc->pktlen & 0x3ff;
 	u32 items = tx_rpt_len / TX_RPT2_ITEM_SIZE;
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188f.c b/drivers/net/wireless/realtek/rtl8xxxu/8188f.c
index 5556aad1a7ad3..b0ca100e39a81 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188f.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188f.c
@@ -307,7 +307,7 @@ static const struct rtl8xxxu_rfregval rtl8188fu_cut_b_radioa_init_table[] = {
 
 static int rtl8188fu_identify_chip(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 sys_cfg, vendor;
 	int ret = 0;
 
@@ -819,7 +819,7 @@ void rtl8188f_phy_lc_calibrate(struct rtl8xxxu_priv *priv)
 	}
 
 	if (i == 100)
-		dev_warn(&priv->udev->dev, "LC calibration timed out.\n");
+		dev_warn(priv->dev, "LC calibration timed out.\n");
 
 	rtl8xxxu_write_rfreg(priv, RF_A, RF6052_REG_MODE_AG, rf_amode);
 
@@ -1061,7 +1061,7 @@ static int rtl8188fu_rx_iqk_path_a(struct rtl8xxxu_priv *priv, u32 lok_result)
 static void rtl8188fu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 				      int result[][8], int t)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 i, val32, rx_initial_gain, lok_result;
 	u32 path_sel_bb, path_sel_rf;
 	int path_a_ok;
@@ -1217,7 +1217,7 @@ static void rtl8188fu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 
 static void rtl8188fu_phy_iq_calibrate(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int result[4][8]; /* last is final result */
 	int i, candidate;
 	bool path_a_ok;
@@ -1450,7 +1450,7 @@ static int rtl8188fu_emu_to_disabled(struct rtl8xxxu_priv *priv)
 
 static int rtl8188fu_active_to_lps(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u8 val8;
 	u16 val16;
 	u32 val32;
@@ -1657,7 +1657,7 @@ void rtl8188f_set_crystal_cap(struct rtl8xxxu_priv *priv, u8 crystal_cap)
 
 	val32 = rtl8xxxu_read32(priv, REG_AFE_XTAL_CTRL);
 
-	dev_dbg(&priv->udev->dev,
+	dev_dbg(priv->dev,
 	        "%s: Adjusting crystal cap from 0x%x (actually 0x%lx 0x%lx) to 0x%x\n",
 	        __func__,
 	        cfo->crystal_cap,
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8192c.c b/drivers/net/wireless/realtek/rtl8xxxu/8192c.c
index 508322a8f3108..3c0fc4bdeb6be 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8192c.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8192c.c
@@ -338,7 +338,7 @@ static const struct rtl8xxxu_rfregval rtl8188ru_radioa_1t_highpa_table[] = {
 
 static int rtl8192cu_identify_chip(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 val32, bonding, sys_cfg, vendor;
 	int ret = 0;
 
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8192e.c b/drivers/net/wireless/realtek/rtl8xxxu/8192e.c
index 690ace3031503..956549432c304 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8192e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8192e.c
@@ -464,7 +464,7 @@ static const struct rtl8xxxu_rfregval rtl8192eu_radiob_init_table[] = {
 
 static int rtl8192eu_identify_chip(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 val32, bonding, sys_cfg, vendor;
 	int ret = 0;
 
@@ -860,7 +860,7 @@ static int rtl8192eu_rx_iqk_path_a(struct rtl8xxxu_priv *priv)
 	    ((reg_eac & 0x03ff0000) != 0x00360000))
 		result |= 0x02;
 	else
-		dev_warn(&priv->udev->dev, "%s: Path A RX IQK failed!\n",
+		dev_warn(priv->dev, "%s: Path A RX IQK failed!\n",
 			 __func__);
 
 out:
@@ -910,7 +910,7 @@ static int rtl8192eu_iqk_path_b(struct rtl8xxxu_priv *priv)
 	    ((reg_ebc & 0x03ff0000) != 0x00420000))
 		result |= 0x01;
 	else
-		dev_warn(&priv->udev->dev, "%s: Path B IQK failed!\n",
+		dev_warn(priv->dev, "%s: Path B IQK failed!\n",
 			 __func__);
 
 	return result;
@@ -1040,7 +1040,7 @@ static int rtl8192eu_rx_iqk_path_b(struct rtl8xxxu_priv *priv)
 	    ((reg_ecc & 0x03ff0000) != 0x00360000))
 		result |= 0x02;
 	else
-		dev_warn(&priv->udev->dev, "%s: Path B RX IQK failed!\n",
+		dev_warn(priv->dev, "%s: Path B RX IQK failed!\n",
 			 __func__);
 
 out:
@@ -1050,7 +1050,7 @@ static int rtl8192eu_rx_iqk_path_b(struct rtl8xxxu_priv *priv)
 static void rtl8192eu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 				      int result[][8], int t)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 i, val32;
 	int path_a_ok, path_b_ok;
 	int retry = 2;
@@ -1235,7 +1235,7 @@ static void rtl8192eu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 
 static void rtl8192eu_phy_iq_calibrate(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int result[4][8];	/* last is final result */
 	int i, candidate;
 	bool path_a_ok, path_b_ok;
@@ -1436,7 +1436,7 @@ static int rtl8192e_emu_to_active(struct rtl8xxxu_priv *priv)
 
 static int rtl8192eu_active_to_lps(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u8 val8;
 	u16 val16;
 	u32 val32;
@@ -1521,7 +1521,7 @@ static int rtl8192eu_active_to_emu(struct rtl8xxxu_priv *priv)
 	}
 
 	if (!count) {
-		dev_warn(&priv->udev->dev, "%s: Disabling MAC timed out\n",
+		dev_warn(priv->dev, "%s: Disabling MAC timed out\n",
 			 __func__);
 		ret = -EBUSY;
 		goto exit;
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8192f.c b/drivers/net/wireless/realtek/rtl8xxxu/8192f.c
index 5f076da4b5506..830bc9c211ae4 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8192f.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8192f.c
@@ -391,7 +391,7 @@ static const struct rtl8xxxu_rfregval rtl8192fu_radiob_init_table[] = {
 
 static int rtl8192fu_identify_chip(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 sys_cfg, vendor, val32;
 
 	strscpy(priv->chip_name, "8192FU", sizeof(priv->chip_name));
@@ -731,7 +731,7 @@ static int rtl8192fu_parse_efuse(struct rtl8xxxu_priv *priv)
 	priv->rfe_type = efuse->rfe_option & 0x1f;
 
 	if (priv->rfe_type != 5 && priv->rfe_type != 1)
-		dev_warn(&priv->udev->dev,
+		dev_warn(priv->dev,
 			 "%s: RFE type %d was not tested. Please send an email to linux-wireless@vger.kernel.org about this.\n",
 			 __func__, priv->rfe_type);
 
@@ -1109,7 +1109,7 @@ static int rtl8192fu_iqk_path_b(struct rtl8xxxu_priv *priv)
 	    ((reg_ebc & 0x03ff0000) != 0x00420000))
 		result |= 0x01;
 	else
-		dev_warn(&priv->udev->dev, "%s: Path B IQK failed!\n",
+		dev_warn(priv->dev, "%s: Path B IQK failed!\n",
 			 __func__);
 
 	return result;
@@ -1246,7 +1246,7 @@ static int rtl8192fu_rx_iqk_path_b(struct rtl8xxxu_priv *priv)
 	    ((reg_ecc & 0x03ff0000) != 0x00360000))
 		result |= 0x02;
 	else
-		dev_warn(&priv->udev->dev, "%s: Path B RX IQK failed!\n",
+		dev_warn(priv->dev, "%s: Path B RX IQK failed!\n",
 			 __func__);
 
 	return result;
@@ -1269,7 +1269,7 @@ static void rtl8192fu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 		REG_RFE_CTRL_ANT_SRC2, REG_CCK0_AFE_SETTING
 	};
 	u32 rx_initial_gain_a, rx_initial_gain_b;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int path_a_ok, path_b_ok;
 	u8 rfe = priv->rfe_type;
 	int retry = 2;
@@ -1442,7 +1442,7 @@ static void rtl8192fu_phy_iq_calibrate(struct rtl8xxxu_priv *priv)
 {
 	s32 reg_e94, reg_e9c, reg_ea4, reg_eac;
 	s32 reg_eb4, reg_ebc, reg_ec4, reg_ecc;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 path_a_0xdf, path_a_0x35;
 	u32 path_b_0xdf, path_b_0x35;
 	bool path_a_ok, path_b_ok;
@@ -1783,7 +1783,7 @@ static int rtl8192fu_emu_to_disabled(struct rtl8xxxu_priv *priv)
 
 static int rtl8192fu_active_to_lps(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u16 val16;
 	u32 val32;
 	int retry;
@@ -1948,7 +1948,7 @@ static void rtl8192f_set_crystal_cap(struct rtl8xxxu_priv *priv, u8 crystal_cap)
 	xtal1 = rtl8xxxu_read32(priv, REG_AFE_PLL_CTRL);
 	xtal0 = rtl8xxxu_read32(priv, REG_AFE_XTAL_CTRL);
 
-	dev_dbg(&priv->udev->dev,
+	dev_dbg(priv->dev,
 		"%s: Adjusting crystal cap from 0x%x (actually 0x%x 0x%x) to 0x%x\n",
 		__func__,
 		cfo->crystal_cap,
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8710b.c b/drivers/net/wireless/realtek/rtl8xxxu/8710b.c
index a87e692bfc812..b918887f66c9c 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8710b.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8710b.c
@@ -462,7 +462,7 @@ static const struct rtl8xxxu_rfregval rtl8710bu_qfn48m_s_radioa_init_table[] = {
 
 static u32 rtl8710b_indirect_read32(struct rtl8xxxu_priv *priv, u32 addr)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 val32, value = 0xffffffff;
 	u8 polling_count = 0xff;
 
@@ -497,7 +497,7 @@ static u32 rtl8710b_indirect_read32(struct rtl8xxxu_priv *priv, u32 addr)
 
 static void rtl8710b_indirect_write32(struct rtl8xxxu_priv *priv, u32 addr, u32 val)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u8 polling_count = 0xff;
 	u32 val32;
 
@@ -570,7 +570,7 @@ static int rtl8710b_read_efuse8(struct rtl8xxxu_priv *priv, u16 offset, u8 *data
 
 static int rtl8710bu_identify_chip(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 cfg0, cfg2, vendor;
 	u8 package_type = 0x7; /* a nonsense value */
 
@@ -847,7 +847,7 @@ static void rtl8710bu_init_statistics(struct rtl8xxxu_priv *priv)
 
 static int rtl8710b_read_efuse(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u8 val8, word_mask, header, extheader;
 	u16 efuse_addr, offset;
 	int i, ret = 0;
@@ -951,7 +951,7 @@ static int rtl8710bu_load_firmware(struct rtl8xxxu_priv *priv)
 	} else if (priv->vendor_umc) {
 		return rtl8xxxu_load_firmware(priv, "rtlwifi/rtl8710bufw_UMC.bin");
 	} else {
-		dev_err(&priv->udev->dev, "We have no suitable firmware for this chip.\n");
+		dev_err(priv->dev, "We have no suitable firmware for this chip.\n");
 		return -1;
 	}
 }
@@ -1254,7 +1254,7 @@ static int rtl8710bu_rx_iqk_path_a(struct rtl8xxxu_priv *priv, u32 lok_result)
 static void rtl8710bu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 				      int result[][8], int t)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 i, val32, rx_initial_gain, lok_result;
 	u32 path_sel_bb, path_sel_rf;
 	int path_a_ok;
@@ -1405,7 +1405,7 @@ static void rtl8710bu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 
 static void rtl8710bu_phy_iq_calibrate(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int result[4][8]; /* last is final result */
 	int i, candidate;
 	bool path_a_ok;
@@ -1550,7 +1550,7 @@ static int rtl8710bu_active_to_emu(struct rtl8xxxu_priv *priv)
 
 static int rtl8710bu_active_to_lps(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u8 val8;
 	u16 val16;
 	u32 val32;
@@ -1768,7 +1768,7 @@ static void rtl8710b_set_crystal_cap(struct rtl8xxxu_priv *priv, u8 crystal_cap)
 
 	val32 = rtl8710b_read_syson_reg(priv, REG_SYS_XTAL_CTRL0_8710B);
 
-	dev_dbg(&priv->udev->dev,
+	dev_dbg(priv->dev,
 		"%s: Adjusting crystal cap from 0x%x (actually 0x%x 0x%x) to 0x%x\n",
 		__func__,
 		cfo->crystal_cap,
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8723a.c b/drivers/net/wireless/realtek/rtl8xxxu/8723a.c
index 18e038b82f490..2bf6d7d15a9db 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8723a.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8723a.c
@@ -140,7 +140,7 @@ static const struct rtl8xxxu_rfregval rtl8723au_radioa_1t_init_table[] = {
 
 static int rtl8723au_identify_chip(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 val32, sys_cfg, vendor;
 	int ret = 0;
 
@@ -439,7 +439,7 @@ static int rtl8723au_active_to_emu(struct rtl8xxxu_priv *priv)
 	}
 
 	if (!count) {
-		dev_warn(&priv->udev->dev, "%s: Disabling MAC timed out\n",
+		dev_warn(priv->dev, "%s: Disabling MAC timed out\n",
 			 __func__);
 		ret = -EBUSY;
 		goto exit;
@@ -537,7 +537,7 @@ void rtl8723a_set_crystal_cap(struct rtl8xxxu_priv *priv, u8 crystal_cap)
 
 	val32 = rtl8xxxu_read32(priv, REG_MAC_PHY_CTRL);
 
-	dev_dbg(&priv->udev->dev,
+	dev_dbg(priv->dev,
 	        "%s: Adjusting crystal cap from 0x%x (actually 0x%lx 0x%lx) to 0x%x\n",
 	        __func__,
 	        cfo->crystal_cap,
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8723b.c b/drivers/net/wireless/realtek/rtl8xxxu/8723b.c
index 24c6d8ae76ecc..12efd7c50d357 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8723b.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8723b.c
@@ -290,7 +290,7 @@ static const struct rtl8xxxu_rfregval rtl8723bu_radioa_1t_init_table[] = {
 
 static int rtl8723bu_identify_chip(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 val32, sys_cfg, vendor;
 	int ret = 0;
 
@@ -885,7 +885,7 @@ static int rtl8723bu_rx_iqk_path_a(struct rtl8xxxu_priv *priv)
 static void rtl8723bu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 				      int result[][8], int t)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 i, val32;
 	int path_a_ok /*, path_b_ok */;
 	int retry = 2;
@@ -1092,7 +1092,7 @@ static void rtl8723bu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 
 static void rtl8723bu_phy_iq_calibrate(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int result[4][8];	/* last is final result */
 	int i, candidate;
 	bool path_a_ok, path_b_ok;
@@ -1247,7 +1247,7 @@ static int rtl8723bu_active_to_emu(struct rtl8xxxu_priv *priv)
 	}
 
 	if (!count) {
-		dev_warn(&priv->udev->dev, "%s: Disabling MAC timed out\n",
+		dev_warn(priv->dev, "%s: Disabling MAC timed out\n",
 			 __func__);
 		ret = -EBUSY;
 		goto exit;
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 3d0c22db30a80..9400ff1fe17ef 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -901,7 +901,7 @@ u32 rtl8xxxu_read_rfreg(struct rtl8xxxu_priv *priv,
 	retval &= 0xfffff;
 
 	if (rtl8xxxu_debug & RTL8XXXU_DEBUG_RFREG_READ)
-		dev_info(&priv->udev->dev, "%s(%02x) = 0x%06x\n",
+		dev_info(priv->dev, "%s(%02x) = 0x%06x\n",
 			 __func__, reg, retval);
 	return retval;
 }
@@ -918,7 +918,7 @@ int rtl8xxxu_write_rfreg(struct rtl8xxxu_priv *priv,
 	u32 dataaddr, val32;
 
 	if (rtl8xxxu_debug & RTL8XXXU_DEBUG_RFREG_WRITE)
-		dev_info(&priv->udev->dev, "%s(%02x) = 0x%06x\n",
+		dev_info(priv->dev, "%s(%02x) = 0x%06x\n",
 			 __func__, reg, data);
 
 	data &= FPGA0_LSSI_PARM_DATA_MASK;
@@ -951,7 +951,7 @@ int rtl8xxxu_write_rfreg(struct rtl8xxxu_priv *priv,
 static int
 rtl8xxxu_gen1_h2c_cmd(struct rtl8xxxu_priv *priv, struct h2c_cmd *h2c, int len)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int mbox_nr, retry, retval = 0;
 	int mbox_reg, mbox_ext_reg;
 	u8 val8;
@@ -1001,7 +1001,7 @@ rtl8xxxu_gen1_h2c_cmd(struct rtl8xxxu_priv *priv, struct h2c_cmd *h2c, int len)
 int
 rtl8xxxu_gen2_h2c_cmd(struct rtl8xxxu_priv *priv, struct h2c_cmd *h2c, int len)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int mbox_nr, retry, retval = 0;
 	int mbox_reg, mbox_ext_reg;
 	u8 val8;
@@ -1502,7 +1502,7 @@ rtl8xxxu_gen1_set_tx_power(struct rtl8xxxu_priv *priv, int channel, bool ht40)
 	}
 
 	if (rtl8xxxu_debug & RTL8XXXU_DEBUG_CHANNEL)
-		dev_info(&priv->udev->dev,
+		dev_info(priv->dev,
 			 "%s: Setting TX power CCK A: %02x, "
 			 "CCK B: %02x, OFDM A: %02x, OFDM B: %02x\n",
 			 __func__, cck[0], cck[1], ofdm[0], ofdm[1]);
@@ -1652,7 +1652,7 @@ rtl8xxxu_set_spec_sifs(struct rtl8xxxu_priv *priv, u16 cck, u16 ofdm)
 
 static void rtl8xxxu_print_chipinfo(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	char cut = 'A' + priv->chip_cut;
 
 	dev_info(dev,
@@ -1718,7 +1718,7 @@ void rtl8xxxu_config_endpoints_sie(struct rtl8xxxu_priv *priv)
 
 int rtl8xxxu_config_endpoints_no_sie(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 
 	switch (priv->nr_out_eps) {
 	case 6:
@@ -1781,7 +1781,7 @@ rtl8xxxu_read_efuse8(struct rtl8xxxu_priv *priv, u16 offset, u8 *data)
 
 int rtl8xxxu_read_efuse(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int i, ret = 0;
 	u8 val8, word_mask, header, extheader;
 	u16 val16, efuse_addr, offset;
@@ -1893,7 +1893,7 @@ int rtl8xxxu_read_efuse(struct rtl8xxxu_priv *priv)
 
 static void rtl8xxxu_dump_efuse(struct rtl8xxxu_priv *priv)
 {
-	dev_info(&priv->udev->dev,
+	dev_info(priv->dev,
 		 "Dumping efuse for RTL%s (0x%02x bytes):\n",
 		 priv->chip_name, EFUSE_MAP_LEN);
 
@@ -1945,7 +1945,7 @@ void rtl8xxxu_reset_8051(struct rtl8xxxu_priv *priv)
 
 static int rtl8xxxu_start_firmware(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u16 reg_mcu_fw_dl;
 	int ret = 0, i;
 	u32 val32;
@@ -2035,7 +2035,7 @@ static int rtl8xxxu_download_firmware(struct rtl8xxxu_priv *priv)
 
 	val8 = rtl8xxxu_read8(priv, reg_mcu_fw_dl);
 	if (val8 & MCU_FW_RAM_SEL) {
-		dev_info(&priv->udev->dev,
+		dev_info(priv->dev,
 			 "Firmware is already running, resetting the MCU.\n");
 		rtl8xxxu_write8(priv, reg_mcu_fw_dl, 0x00);
 		priv->fops->reset_8051(priv);
@@ -2107,13 +2107,13 @@ static int rtl8xxxu_download_firmware(struct rtl8xxxu_priv *priv)
 
 int rtl8xxxu_load_firmware(struct rtl8xxxu_priv *priv, const char *fw_name)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	const struct firmware *fw;
 	int ret = 0;
 	u16 signature;
 
 	dev_info(dev, "%s: Loading firmware %s\n", DRIVER_NAME, fw_name);
-	if (request_firmware(&fw, fw_name, &priv->udev->dev)) {
+	if (request_firmware(&fw, fw_name, priv->dev)) {
 		dev_warn(dev, "request_firmware(%s) failed\n", fw_name);
 		ret = -EAGAIN;
 		goto exit;
@@ -2170,7 +2170,7 @@ void rtl8xxxu_firmware_self_reset(struct rtl8xxxu_priv *priv)
 		val16 = rtl8xxxu_read16(priv, REG_SYS_FUNC);
 
 		if (!(val16 & SYS_FUNC_CPU_ENABLE)) {
-			dev_dbg(&priv->udev->dev,
+			dev_dbg(priv->dev,
 				"%s: Firmware self reset success!\n", __func__);
 			break;
 		}
@@ -2202,7 +2202,7 @@ rtl8xxxu_init_mac(struct rtl8xxxu_priv *priv)
 
 		ret = rtl8xxxu_write8(priv, reg, val);
 		if (ret != 1) {
-			dev_warn(&priv->udev->dev,
+			dev_warn(priv->dev,
 				 "Failed to initialize MAC "
 				 "(reg: %04x, val %02x)\n", reg, val);
 			return -EAGAIN;
@@ -2243,7 +2243,7 @@ int rtl8xxxu_init_phy_regs(struct rtl8xxxu_priv *priv,
 
 		ret = rtl8xxxu_write32(priv, reg, val);
 		if (ret != sizeof(val)) {
-			dev_warn(&priv->udev->dev,
+			dev_warn(priv->dev,
 				 "Failed to initialize PHY\n");
 			return -EAGAIN;
 		}
@@ -2422,7 +2422,7 @@ static int rtl8xxxu_init_rf_regs(struct rtl8xxxu_priv *priv,
 
 		ret = rtl8xxxu_write_rfreg(priv, path, reg, val);
 		if (ret) {
-			dev_warn(&priv->udev->dev,
+			dev_warn(priv->dev,
 				 "Failed to initialize RF\n");
 			return -EAGAIN;
 		}
@@ -2452,7 +2452,7 @@ int rtl8xxxu_init_phy_rf(struct rtl8xxxu_priv *priv,
 		reg_hssi_parm2 = REG_FPGA0_XB_HSSI_PARM2;
 		break;
 	default:
-		dev_err(&priv->udev->dev, "%s:Unsupported RF path %c\n",
+		dev_err(priv->dev, "%s:Unsupported RF path %c\n",
 			__func__, path + 'A');
 		return -EINVAL;
 	}
@@ -2576,7 +2576,7 @@ int rtl8xxxu_auto_llt_table(struct rtl8xxxu_priv *priv)
 
 	if (!i) {
 		ret = -EBUSY;
-		dev_warn(&priv->udev->dev, "LLT table init failed\n");
+		dev_warn(priv->dev, "LLT table init failed\n");
 	}
 
 	return ret;
@@ -2766,7 +2766,7 @@ void rtl8xxxu_fill_iqk_matrix_a(struct rtl8xxxu_priv *priv, bool iqk_ok,
 	rtl8xxxu_write32(priv, REG_OFDM0_ENERGY_CCA_THRES, val32);
 
 	if (tx_only) {
-		dev_dbg(&priv->udev->dev, "%s: only TX\n", __func__);
+		dev_dbg(priv->dev, "%s: only TX\n", __func__);
 		return;
 	}
 
@@ -2843,7 +2843,7 @@ void rtl8xxxu_fill_iqk_matrix_b(struct rtl8xxxu_priv *priv, bool iqk_ok,
 	rtl8xxxu_write32(priv, REG_OFDM0_ENERGY_CCA_THRES, val32);
 
 	if (tx_only) {
-		dev_dbg(&priv->udev->dev, "%s: only TX\n", __func__);
+		dev_dbg(priv->dev, "%s: only TX\n", __func__);
 		return;
 	}
 
@@ -3139,7 +3139,7 @@ static int rtl8xxxu_iqk_path_a(struct rtl8xxxu_priv *priv)
 	    ((reg_eac & 0x03ff0000) != 0x00360000))
 		result |= 0x02;
 	else
-		dev_warn(&priv->udev->dev, "%s: Path A RX IQK failed!\n",
+		dev_warn(priv->dev, "%s: Path A RX IQK failed!\n",
 			 __func__);
 out:
 	return result;
@@ -3175,7 +3175,7 @@ static int rtl8xxxu_iqk_path_b(struct rtl8xxxu_priv *priv)
 	    (((reg_ecc & 0x03ff0000) >> 16) != 0x36))
 		result |= 0x02;
 	else
-		dev_warn(&priv->udev->dev, "%s: Path B RX IQK failed!\n",
+		dev_warn(priv->dev, "%s: Path B RX IQK failed!\n",
 			 __func__);
 out:
 	return result;
@@ -3184,7 +3184,7 @@ static int rtl8xxxu_iqk_path_b(struct rtl8xxxu_priv *priv)
 static void rtl8xxxu_phy_iqcalibrate(struct rtl8xxxu_priv *priv,
 				     int result[][8], int t)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 i, val32;
 	int path_a_ok, path_b_ok;
 	int retry = 2;
@@ -3399,7 +3399,7 @@ void rtl8xxxu_gen2_prepare_calibrate(struct rtl8xxxu_priv *priv, u8 start)
 
 void rtl8xxxu_gen1_phy_iq_calibrate(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int result[4][8];	/* last is final result */
 	int i, candidate;
 	bool path_a_ok, path_b_ok;
@@ -3585,7 +3585,7 @@ static int rtl8xxxu_set_bssid(struct rtl8xxxu_priv *priv, const u8 *bssid, int p
 	int i;
 	u16 reg;
 
-	dev_dbg(&priv->udev->dev, "%s: (%pM)\n", __func__, bssid);
+	dev_dbg(priv->dev, "%s: (%pM)\n", __func__, bssid);
 
 	switch (port_num) {
 	case 0:
@@ -3656,7 +3656,7 @@ int rtl8xxxu_active_to_lps(struct rtl8xxxu_priv *priv)
 	}
 
 	if (!count) {
-		dev_warn(&priv->udev->dev,
+		dev_warn(priv->dev,
 			 "%s: RX poll timed out (0x05f8)\n", __func__);
 		ret = -EBUSY;
 		goto exit;
@@ -3715,7 +3715,7 @@ void rtl8xxxu_disabled_to_emu(struct rtl8xxxu_priv *priv)
 
 int rtl8xxxu_flush_fifo(struct rtl8xxxu_priv *priv)
 {
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 val32;
 	int retry, retval;
 
@@ -3960,7 +3960,7 @@ static int rtl8xxxu_dump_hw_feature(struct rtl8xxxu_priv *priv)
 static int rtl8xxxu_init_device(struct ieee80211_hw *hw)
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	struct rtl8xxxu_fileops *fops = priv->fops;
 	bool macpower;
 	int ret;
@@ -4557,7 +4557,7 @@ void rtl8xxxu_update_rate_mask(struct rtl8xxxu_priv *priv,
 	if (sgi)
 		h2c.ramask.arg |= 0x20;
 
-	dev_dbg(&priv->udev->dev, "%s: rate mask %08x, arg %02x, size %zi\n",
+	dev_dbg(priv->dev, "%s: rate mask %08x, arg %02x, size %zi\n",
 		__func__, ramask, h2c.ramask.arg, sizeof(h2c.ramask));
 	rtl8xxxu_gen1_h2c_cmd(priv, &h2c, sizeof(h2c.ramask));
 }
@@ -4589,7 +4589,7 @@ void rtl8xxxu_gen2_update_rate_mask(struct rtl8xxxu_priv *priv,
 
 	h2c.b_macid_cfg.data2 = bw;
 
-	dev_dbg(&priv->udev->dev, "%s: rate mask %08x, rateid %02x, sgi %d, size %zi\n",
+	dev_dbg(priv->dev, "%s: rate mask %08x, rateid %02x, sgi %d, size %zi\n",
 		__func__, ramask, rateid, sgi, sizeof(h2c.b_macid_cfg));
 	rtl8xxxu_gen2_h2c_cmd(priv, &h2c, sizeof(h2c.b_macid_cfg));
 }
@@ -4702,11 +4702,11 @@ void rtl8xxxu_gen1_init_aggregation(struct rtl8xxxu_priv *priv)
 		if (rtl8xxxu_dma_agg_pages <= page_thresh)
 			timeout = page_thresh;
 		else if (rtl8xxxu_dma_agg_pages <= 6)
-			dev_err(&priv->udev->dev,
+			dev_err(priv->dev,
 				"%s: dma_agg_pages=%i too small, minimum is 6\n",
 				__func__, rtl8xxxu_dma_agg_pages);
 		else
-			dev_err(&priv->udev->dev,
+			dev_err(priv->dev,
 				"%s: dma_agg_pages=%i larger than limit %i\n",
 				__func__, rtl8xxxu_dma_agg_pages, page_thresh);
 	}
@@ -4722,7 +4722,7 @@ void rtl8xxxu_gen1_init_aggregation(struct rtl8xxxu_priv *priv)
 		if (rtl8xxxu_dma_agg_timeout <= 127)
 			timeout = rtl8xxxu_dma_agg_timeout;
 		else
-			dev_err(&priv->udev->dev,
+			dev_err(priv->dev,
 				"%s: Invalid dma_agg_timeout: %i\n",
 				__func__, rtl8xxxu_dma_agg_timeout);
 	}
@@ -4763,7 +4763,7 @@ static void rtl8xxxu_set_basic_rates(struct rtl8xxxu_priv *priv, u32 rate_cfg)
 	val32 |= rate_cfg;
 	rtl8xxxu_write32(priv, REG_RESPONSE_RATE_SET, val32);
 
-	dev_dbg(&priv->udev->dev, "%s: rates %08x\n", __func__,	rate_cfg);
+	dev_dbg(priv->dev, "%s: rates %08x\n", __func__,	rate_cfg);
 
 	if (rate_cfg)
 		rate_idx = __fls(rate_cfg);
@@ -4887,7 +4887,7 @@ rtl8xxxu_bss_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 {
 	struct rtl8xxxu_vif *rtlvif = (struct rtl8xxxu_vif *)vif->drv_priv;
 	struct rtl8xxxu_priv *priv = hw->priv;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	struct rtl8xxxu_sta_info *sta_info;
 	struct ieee80211_sta *sta;
 	struct rtl8xxxu_ra_report *rarpt;
@@ -5019,7 +5019,7 @@ static int rtl8xxxu_start_ap(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 {
 	struct rtl8xxxu_vif *rtlvif = (struct rtl8xxxu_vif *)vif->drv_priv;
 	struct rtl8xxxu_priv *priv = hw->priv;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 
 	dev_dbg(dev, "Start AP mode\n");
 	rtl8xxxu_set_bssid(priv, vif->bss_conf.bssid, rtlvif->port_num);
@@ -5235,7 +5235,7 @@ rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 			u8 macid)
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u8 *qc = ieee80211_get_qos_ctl(hdr);
 	u8 tid = qc[0] & IEEE80211_QOS_CTL_TID_MASK;
 	u32 rate = 0;
@@ -5310,7 +5310,7 @@ rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 			u8 macid)
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	struct rtl8xxxu_txdesc40 *tx_desc40;
 	u8 *qc = ieee80211_get_qos_ctl(hdr);
 	u8 tid = qc[0] & IEEE80211_QOS_CTL_TID_MASK;
@@ -5384,7 +5384,7 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 			u8 macid)
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	struct rtl8xxxu_ra_info *ra = &priv->ra_info;
 	u8 *qc = ieee80211_get_qos_ctl(hdr);
 	u8 tid = qc[0] & IEEE80211_QOS_CTL_TID_MASK;
@@ -5468,7 +5468,7 @@ static void rtl8xxxu_tx(struct ieee80211_hw *hw,
 	struct ieee80211_sta *sta = NULL;
 	struct ieee80211_vif *vif = tx_info->control.vif;
 	struct rtl8xxxu_vif *rtlvif = vif ? (struct rtl8xxxu_vif *)vif->drv_priv : NULL;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 queue, rts_rate;
 	u16 pktlen = skb->len;
 	int tx_desc_size = priv->fops->tx_desc_size;
@@ -5614,7 +5614,7 @@ static void rtl8xxxu_send_beacon_frame(struct ieee80211_hw *hw,
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct sk_buff *skb = ieee80211_beacon_get(hw, vif, 0);
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int retry;
 	u8 val8;
 
@@ -6189,7 +6189,7 @@ static void rtl8723bu_handle_c2h(struct rtl8xxxu_priv *priv,
 				 struct sk_buff *skb)
 {
 	struct rtl8723bu_c2h *c2h = (struct rtl8723bu_c2h *)skb->data;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int len;
 
 	len = skb->len - 2;
@@ -6237,7 +6237,7 @@ static void rtl8723bu_handle_c2h(struct rtl8xxxu_priv *priv,
 static void rtl8188e_c2hcmd_callback(struct work_struct *work)
 {
 	struct rtl8xxxu_priv *priv = container_of(work, struct rtl8xxxu_priv, c2hcmd_work);
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	struct sk_buff *skb = NULL;
 	struct rtl8xxxu_rxdesc16 *rx_desc;
 
@@ -6514,7 +6514,7 @@ int rtl8xxxu_parse_rxdesc24(struct rtl8xxxu_priv *priv, struct sk_buff *skb)
 		skb_trim(skb, pkt_len);
 
 		if (rx_desc->rpt_sel) {
-			struct device *dev = &priv->udev->dev;
+			struct device *dev = priv->dev;
 			dev_dbg(dev, "%s: C2H packet\n", __func__);
 			rtl8723bu_handle_c2h(priv, skb);
 		} else {
@@ -6843,7 +6843,7 @@ static void rtl8xxxu_remove_interface(struct ieee80211_hw *hw,
 	struct rtl8xxxu_vif *rtlvif = (struct rtl8xxxu_vif *)vif->drv_priv;
 	struct rtl8xxxu_priv *priv = hw->priv;
 
-	dev_dbg(&priv->udev->dev, "%s\n", __func__);
+	dev_dbg(priv->dev, "%s\n", __func__);
 
 	priv->vifs[rtlvif->port_num] = NULL;
 }
@@ -6851,7 +6851,7 @@ static void rtl8xxxu_remove_interface(struct ieee80211_hw *hw,
 static int rtl8xxxu_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	int ret = 0, channel;
 	bool ht40;
 
@@ -6892,7 +6892,7 @@ static int rtl8xxxu_conf_tx(struct ieee80211_hw *hw,
 			    const struct ieee80211_tx_queue_params *param)
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u32 val32;
 	u8 aifs, acm_ctrl, acm_bit;
 
@@ -6946,7 +6946,7 @@ static void rtl8xxxu_configure_filter(struct ieee80211_hw *hw,
 	struct rtl8xxxu_priv *priv = hw->priv;
 	u32 rcr = priv->regrcr;
 
-	dev_dbg(&priv->udev->dev, "%s: changed_flags %08x, total_flags %08x\n",
+	dev_dbg(priv->dev, "%s: changed_flags %08x, total_flags %08x\n",
 		__func__, changed_flags, *total_flags);
 
 	/*
@@ -7020,7 +7020,7 @@ static int rtl8xxxu_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 {
 	struct rtl8xxxu_vif *rtlvif = (struct rtl8xxxu_vif *)vif->drv_priv;
 	struct rtl8xxxu_priv *priv = hw->priv;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u8 mac_addr[ETH_ALEN];
 	u8 val8;
 	u16 val16;
@@ -7103,7 +7103,7 @@ rtl8xxxu_ampdu_action(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		      struct ieee80211_ampdu_params *params)
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
-	struct device *dev = &priv->udev->dev;
+	struct device *dev = priv->dev;
 	u8 ampdu_factor, ampdu_density;
 	struct ieee80211_sta *sta = params->sta;
 	u16 tid = params->tid;
@@ -7352,7 +7352,7 @@ static void rtl8xxxu_track_cfo(struct rtl8xxxu_priv *priv)
 	else
 		cfo_average = (cfo_khz_a + cfo_khz_b) / 2;
 
-	dev_dbg(&priv->udev->dev, "cfo_average: %d\n", cfo_average);
+	dev_dbg(priv->dev, "cfo_average: %d\n", cfo_average);
 
 	if (cfo->adjust) {
 		if (abs(cfo_average) < CFO_TH_XTAL_LOW)
@@ -7722,11 +7722,11 @@ static void rtl8xxxu_init_led(struct rtl8xxxu_priv *priv)
 	led->brightness_set_blocking = priv->fops->led_classdev_brightness_set;
 
 	snprintf(priv->led_name, sizeof(priv->led_name),
-		 "rtl8xxxu-usb%s", dev_name(&priv->udev->dev));
+		 "rtl8xxxu-usb%s", dev_name(priv->dev));
 	led->name = priv->led_name;
 	led->max_brightness = RTL8XXXU_HW_LED_CONTROL;
 
-	if (led_classdev_register(&priv->udev->dev, led))
+	if (led_classdev_register(priv->dev, led))
 		return;
 
 	priv->led_registered = true;
@@ -7857,8 +7857,8 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 
 	ret = priv->fops->identify_chip(priv);
 	if (ret) {
-		dev_err(&udev->dev, "Fatal - failed to identify chip\n");
-		goto err_set_intfdata;
+		dev_err(dev, "Fatal - failed to identify chip\n");
+		return ret;
 	}
 
 	hw->wiphy->available_antennas_tx = BIT(priv->tx_paths) - 1;
@@ -7871,7 +7871,7 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 
 	ret = priv->fops->read_efuse(priv);
 	if (ret) {
-		dev_err(&udev->dev, "Fatal - failed to read EFuse\n");
+		dev_err(dev, "Fatal - failed to read EFuse\n");
 		goto err_set_intfdata;
 	}
 
@@ -7880,7 +7880,7 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 
 	ret = priv->fops->parse_efuse(priv);
 	if (ret) {
-		dev_err(&udev->dev, "Fatal - failed to parse EFuse\n");
+		dev_err(dev, "Fatal - failed to parse EFuse\n");
 		goto err_set_intfdata;
 	}
 
@@ -7888,7 +7888,7 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 
 	ret = priv->fops->load_firmware(priv);
 	if (ret) {
-		dev_err(&udev->dev, "Fatal - failed to load firmware\n");
+		dev_err(dev, "Fatal - failed to load firmware\n");
 		goto err_set_intfdata;
 	}
 
@@ -7925,7 +7925,7 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 		sband->ht_cap.cap |= IEEE80211_HT_CAP_SGI_40;
 		sband->ht_cap.cap |= IEEE80211_HT_CAP_SUP_WIDTH_20_40;
 	} else {
-		dev_info(&udev->dev, "hardware doesn't support HT40\n");
+		dev_info(dev, "hardware doesn't support HT40\n");
 	}
 
 	memset(&sband->ht_cap.mcs, 0, sizeof(sband->ht_cap.mcs));
@@ -7939,7 +7939,7 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 
 	hw->wiphy->rts_threshold = 2347;
 
-	SET_IEEE80211_DEV(priv->hw, &interface->dev);
+	SET_IEEE80211_DEV(priv->hw, dev);
 	SET_IEEE80211_PERM_ADDR(hw, priv->mac_addr);
 
 	hw->extra_tx_headroom = priv->fops->tx_desc_size;
@@ -7958,7 +7958,7 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 
 	ret = ieee80211_register_hw(priv->hw);
 	if (ret) {
-		dev_err(&udev->dev, "%s: Failed to register: %i\n",
+		dev_err(dev, "%s: Failed to register: %i\n",
 			__func__, ret);
 		goto err_set_intfdata;
 	}
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index c6953051d9c40..1437c9aa8a073 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1795,6 +1795,7 @@ struct rtl8xxxu_hw_feature {
 
 struct rtl8xxxu_priv {
 	struct ieee80211_hw *hw;
+	struct device *dev;
 	struct usb_device *udev;
 	struct rtl8xxxu_fileops *fops;
 

-- 
2.47.3

