Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118264;
	b=XJhghapgqzuMDpqG4a79p35e6Pd1IeoXIys1jWmYJAx9j4HqWXX4GRlObMHLViDMh8Bz
	 v+AxQFjtYryEOL+6ZkymmRH8UHmBpJGT/1T0zLn8ENXb3fCj8rgXVr+gL/PmSqaFUkVHf
	 KIfxFFUWQSYCfHkUIAhbxKdPaKyw98oEcKLhRzAA+9KwLCXfnTU3KRoHdy9pGIdSUad+j
	 2EGSrTobiofb26ikDS0VMV9/E4ZuX/KzME+LXeuaVk5sEJOGWxCrIlHHGUF2mbZ9oob1A
	 L/9G3XU9LxoR0AGdVwdDUpecFa9flOhMS6h7sISCpm5Aq/zQlHrsryERaHQGMLxZuZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118264;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O4kYBJbVs3fFaSdXjYMh1oJTJwdf1RpjzRLppAfb1W0=;
	b=D+1vJZYejUo1hCb95FKC7QP074tik8+NJnQCavT+q/ZaJy+yBO7KmRtAU5xLHMLQGezp
	 svZ5cXF6YXCTGsIR4/QynRKRVUuilGRT70AWcrBYRfipCbcw10b10Qy1+szmGSHtCZp02
	 czXiR0CkLJWEUvlQiMpELeDnve85Cpx8jdugz/PRq0H2oJ6Ni0MxPtRI9BXNKCh4wgW+X
	 //FIffX7cZkY2P8K/1L0vieAR4g+Y/F0tcAsHAh8cKEQj1TwSZMCGBZY8JLWyjni3vu6O
	 tMViJWJHajs1NcdRcu/RmUD2Ey4028KxVtSxZV5fDMcC/oyMXrRrVI8CiL1CWiaCpHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.74
Received: from out28-74.mail.aliyun.com (out28-74.mail.aliyun.com [115.124.28.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2DD606A327;
	Tue,  1 Dec 2026 09:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2DD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0671508|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.221489-0.0039106-0.774601;FP=18230057788781383602|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=18;RT=18;SR=0;TI=SMTPD_---.kE3pRx6_1796118253;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kE3pRx6_1796118253 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 17:44:14 +0800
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
Subject: [PATCH net-next V29 2/3] net: phy: Add support for Template Control register for PMA
Date: Tue,  1 Dec 2026 17:44:04 +0800
Message-Id: <20261201094405.3036391-3-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201094405.3036391-1-kyle.switch@motor-comm.com>
References: <20261201094405.3036391-1-kyle.switch@motor-comm.com>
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

Add support for the 10GBASE-T PMA Template Test Mode register
field, which allows selecting one of eight test modes (Normal and
TestMode1..TestMode7) used for PHY validation.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 drivers/net/phy/phy-c45.c | 20 ++++++++++++++++++++
 include/linux/phy.h       |  1 +
 include/uapi/linux/mdio.h | 12 ++++++++++++
 3 files changed, 33 insertions(+)

diff --git a/drivers/net/phy/phy-c45.c b/drivers/net/phy/phy-c45.c
index 828af4c4e9d4..0136727767ac 100644
--- a/drivers/net/phy/phy-c45.c
+++ b/drivers/net/phy/phy-c45.c
@@ -1444,6 +1444,26 @@ int genphy_c45_fast_retrain(struct phy_device *phydev, bool enable)
 }
 EXPORT_SYMBOL_GPL(genphy_c45_fast_retrain);
 
+/**
+ * genphy_c45_pma_test_mode - configure the 10GBASE-T PMA test mode register
+ * @phydev: target phy_device struct
+ * @test_mode: test mode to select, one of MDIO_PMA_10GBT_TESTMODE_*
+ *
+ * Set the 10GBASE-T PMA test mode to Normal or one of Test Mode 1..7.
+ *
+ * Return: 0 on success, or a negative error code on failure (e.g. register
+ * read/write error).
+ */
+int genphy_c45_pma_test_mode(struct phy_device *phydev, u16 test_mode)
+{
+	if (test_mode & ~MDIO_PMA_10GBT_TESTMODE_MASK)
+		return -EOPNOTSUPP;
+
+	return phy_modify_mmd(phydev, MDIO_MMD_PMAPMD, MDIO_PMA_10GBT_TESTMODE,
+			      MDIO_PMA_10GBT_TESTMODE_MASK, test_mode);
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
index 2806f60ed105..40e76bc147be 100644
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
@@ -320,6 +321,17 @@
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
+
 /* PCS 10GBASE-R/-T status register 1. */
 #define MDIO_PCS_10GBRT_STAT1_BLKLK	0x0001	/* Block lock attained */
 
-- 
2.25.1

