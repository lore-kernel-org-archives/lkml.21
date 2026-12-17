Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497414;
	b=ul34/AXddsO2KrSVBuKg0EpWmjMWeF69O9HGzsMAanx5DgP9JHWPQhV/NgqZz3JitUJr
	 u+Ms3mIwe2ToUraDqNHS1/+tEv/f1kqVubvvfv7DyB8VMSyyIXvCmMXfJG5yI+T1veRtd
	 +vuujoHogE6OgCr5+C8yhK3u8HUABDT2r0SxPmmZXYpQVqookJMuafMheRyhpTwWRQ6MK
	 CGGNqAl9Hp0MOwarpGTTtjwpedfzF47iIwp8nnn0TCZgLhBfvfjiPit7d+SyxLVyPfh/2
	 2IFogtHYz9ycXd+r3QDnHqLHcW0rpdU3Dt7uyiEp/4E7EuSDKgIfMUogESfLCxU4nOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497414;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g+IptD74HGEZyciuIca4bGgvVF5vamyMA6Vx932AHa4=;
	b=LRgl2LePQtaKsjookjJjqYGAY4S40F+zXKNBRA0zP0TtUoMzrm+au8VFcjNeTXqFZnRS
	 l1YqixOr380qaZ+/WNPJw2aGpRhUejxANCUUO14y9ko8+Y9T68oduL38KuQ72i1li/CKX
	 Iqqx3toK1/i5z6DJ7aXpTMcMRwmld4E01xxmn+E+pFb3Dtu3B8ukmbP6H9SsuM7H2cn8c
	 7KvnG36/OD3etP5DquwS3Q0idZ2vwL8eWMLUbxLiCzFIQS4sB1X7I+mbgFNd7bS4mEjrw
	 VvV3b1bH9zYrq+6rqEY6RJUsnbSxcZw4fmm7UkT80PwCpZbiPHrFxu/EDw5BQkaaFYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.49
Received: from out28-49.mail.aliyun.com (out28-49.mail.aliyun.com [115.124.28.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B99606A696;
	Thu, 17 Dec 2026 08:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B99606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06713431|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0844309-0.00110973-0.914459;FP=18374515763565841970|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=18;RT=18;SR=0;TI=SMTPD_---.kQ6u274_1797497402;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kQ6u274_1797497402 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 16:50:03 +0800
From: Kyle Switch <kyle.switch@motor-comm.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	Frank.Sae@motor-comm.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: ming.xu@motor-comm.com,
	xiaolin.xu@motor-comm.com,
	jianmin.wang@motor-comm.com
Subject: [PATCH net-next v31 2/4] net: phy: add genphy_c45_pma_test_mode() helper
Date: Thu, 17 Dec 2026 16:49:52 +0800
Message-Id: <20261217084954.2475807-3-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217084954.2475807-1-kyle.switch@motor-comm.com>
References: <20261217084954.2475807-1-kyle.switch@motor-comm.com>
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

Add an exported helper to program the 10GBASE-T PMA test mode control
register (1.132). Bits 15:13 select Normal or Test Mode 1..7, and bits
12:10 select the dual-tone pair used in Test Mode 4.

The helper takes a single @test_mode argument into which the mode and
frequency selectors are OR'ed, so both fields are written in one
read-modify-write. Test Mode 4 requires a valid frequency selector;
missing or reserved encodings (000, 011, 111) return -EINVAL. Other
modes leave bits 12:10 unchanged.

Add the pre-shifted MDIO_PMA_10GBT_TESTMODE_* and
MDIO_PMA_10GBT_TESTFREQ_* defines to the uAPI header accordingly.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 drivers/net/phy/phy-c45.c | 54 +++++++++++++++++++++++++++++++++++++++
 include/linux/phy.h       |  1 +
 include/uapi/linux/mdio.h | 19 ++++++++++++++
 3 files changed, 74 insertions(+)

diff --git a/drivers/net/phy/phy-c45.c b/drivers/net/phy/phy-c45.c
index 828af4c4e9d4..0693ea343b8b 100644
--- a/drivers/net/phy/phy-c45.c
+++ b/drivers/net/phy/phy-c45.c
@@ -1444,6 +1444,60 @@ int genphy_c45_fast_retrain(struct phy_device *phydev, bool enable)
 }
 EXPORT_SYMBOL_GPL(genphy_c45_fast_retrain);
 
+/**
+ * genphy_c45_pma_test_mode - configure the 10GBASE-T PMA test mode
+ * @phydev: target phy_device struct
+ * @test_mode: test mode selector, optionally OR'ed with a transmitter
+ *             test frequency selector
+ *
+ * Program register 1.132. Bits 15:13 select Normal or one of Test Mode
+ * 1..7; bits 12:10 select the dual-tone pair transmitted in Test Mode 4.
+ *
+ * @test_mode must be one of the MDIO_PMA_10GBT_TESTMODE_* values. For
+ * modes other than Test Mode 4, bits 12:10 are left unchanged. Test
+ * Mode 4 requires a valid frequency selector to be OR'ed in, using one
+ * of MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_1..5; the reserved encodings
+ * 000, 011 and 111 are rejected.
+ *
+ * Return: 0 on success, -EINVAL for an invalid mode or frequency
+ * selector, or a negative error code on register access failure.
+ */
+int genphy_c45_pma_test_mode(struct phy_device *phydev, u16 test_mode)
+{
+	u16 mode = test_mode & MDIO_PMA_10GBT_TESTMODE_MASK;
+	u16 freq = test_mode & MDIO_PMA_10GBT_TESTFREQ_MASK;
+	u16 mask = MDIO_PMA_10GBT_TESTMODE_MASK;
+	u16 val;
+
+	/* Reject bits outside the two supported fields. */
+	if (test_mode & ~(MDIO_PMA_10GBT_TESTMODE_MASK |
+			  MDIO_PMA_10GBT_TESTFREQ_MASK))
+		return -EINVAL;
+
+	if (mode == MDIO_PMA_10GBT_TESTMODE_4) {
+		/* Validate that freq is a legal dual-tone encoding */
+		switch (freq) {
+		case MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_1:
+		case MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_2:
+		case MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_3:
+		case MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_4:
+		case MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_5:
+			mask |= MDIO_PMA_10GBT_TESTFREQ_MASK;
+			break;
+		default:
+			return -EINVAL;
+		}
+	} else if (freq) {
+		return -EINVAL;
+	}
+
+	val = mode | freq;
+
+	return phy_modify_mmd(phydev, MDIO_MMD_PMAPMD, MDIO_PMA_10GBT_TESTMODE,
+			      mask, val);
+}
+EXPORT_SYMBOL_GPL(genphy_c45_pma_test_mode);
+
 /**
  * genphy_c45_plca_get_cfg - get PLCA configuration from standard registers
  * @phydev: target phy_device struct
diff --git a/include/linux/phy.h b/include/linux/phy.h
index f1b1ad1dd82f..7b401169ebe1 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -2368,6 +2368,7 @@ int genphy_c45_loopback(struct phy_device *phydev, bool enable, int speed);
 int genphy_c45_pma_resume(struct phy_device *phydev);
 int genphy_c45_pma_suspend(struct phy_device *phydev);
 int genphy_c45_fast_retrain(struct phy_device *phydev, bool enable);
+int genphy_c45_pma_test_mode(struct phy_device *phydev, u16 test_mode);
 int genphy_c45_plca_get_cfg(struct phy_device *phydev,
 			    struct phy_plca_cfg *plca_cfg);
 int genphy_c45_plca_set_cfg(struct phy_device *phydev,
diff --git a/include/uapi/linux/mdio.h b/include/uapi/linux/mdio.h
index 2806f60ed105..eea7b2ed6217 100644
--- a/include/uapi/linux/mdio.h
+++ b/include/uapi/linux/mdio.h
@@ -63,6 +63,7 @@
 /* Media-dependent registers. */
 #define MDIO_PMA_10GBT_SWAPPOL	130	/* 10GBASE-T pair swap & polarity */
 #define MDIO_PMA_10GBT_TXPWR	131	/* 10GBASE-T TX power control */
+#define MDIO_PMA_10GBT_TESTMODE 132 /* Test mode control */
 #define MDIO_PMA_10GBT_SNR	133	/* 10GBASE-T SNR margin, lane A.
 					 * Lanes B-D are numbered 134-136. */
 #define MDIO_PMA_10GBR_FSRT_CSR	147	/* 10GBASE-R fast retrain status and control */
@@ -320,6 +321,24 @@
 /* PMA 10GBASE-R Fast Retrain status and control register. */
 #define MDIO_PMA_10GBR_FSRT_ENABLE	0x0001	/* Fast retrain enable */
 
+/* PMA 10GBASE-T test mode register */
+#define MDIO_PMA_10GBT_TESTMODE_MASK	0xE000	/* Test mode control */
+#define MDIO_PMA_10GBT_TESTMODE_NORMAL	0x0000	/* Normal */
+#define MDIO_PMA_10GBT_TESTMODE_1	0x2000	/* Test Mode 1 */
+#define MDIO_PMA_10GBT_TESTMODE_2	0x4000	/* Test Mode 2 */
+#define MDIO_PMA_10GBT_TESTMODE_3	0x6000	/* Test Mode 3 */
+#define MDIO_PMA_10GBT_TESTMODE_4	0x8000	/* Test Mode 4 */
+#define MDIO_PMA_10GBT_TESTMODE_5	0xA000	/* Test Mode 5 */
+#define MDIO_PMA_10GBT_TESTMODE_6	0xC000	/* Test Mode 6 */
+#define MDIO_PMA_10GBT_TESTMODE_7	0xE000	/* Test Mode 7 */
+/* PMA 10GBASE-T Transmitter test frequencies (valid in Test Mode 4) */
+#define MDIO_PMA_10GBT_TESTFREQ_MASK		0x1C00
+#define MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_1	0x0400	/* 001: 47 / 53   */
+#define MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_2	0x0800	/* 010: 101 / 103 */
+#define MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_3	0x1000	/* 100: 179 / 181 */
+#define MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_4	0x1400	/* 101: 277 / 281 */
+#define MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_5	0x1800	/* 110: 397 / 401 */
+
 /* PCS 10GBASE-R/-T status register 1. */
 #define MDIO_PCS_10GBRT_STAT1_BLKLK	0x0001	/* Block lock attained */
 
-- 
2.25.1

