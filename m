Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316819;
	b=RpJw8MyP5d1NUezdYYwSlW3/022b8jo+wF2sSFgdKQp8WEW1w3c0v2NBwT7zQ2AfSlfm
	 pg5dxao3zrRLkkpUFpgsSMgYVWKPWBu8OocY1+hyxRkK9s1kuCopfX4QBd1D6tQk09cES
	 2a2A9Ui7eyEIJzXscjbrtI8KYmz4/oy0Iwcmq2DMKSGTybbn5ri2U4yoQgZ081Y9kGDiI
	 6lBfPqLYHv34B/Cgu6t21o5y329yKDGpAV3l3YoM7KdwbGg3y4w+3zXtYwwi0y95+nQET
	 ewe549LVLM86DG2tKc+vgxPvreyyYvVNIze2ogJbga8xwD+3U5KbUmbcdH9AXkzGlvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316819;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HinddrXyQUcGgDEcMPFZYZwYLbqRAubJMavLNHoAT8A=;
	b=tmOfwYqiMj6F4TBWcN3Na+95VSVdpasH1d+C08JR0NvAEIkcHgT2iDMIJLEOp+4ZEZlf
	 WHoG45WGvW8FfGeeGxhMpLoiOPERvbnfvc0PnMLP+X8hIzI2Ct+EvOMMR6SXRTFFi00KU
	 av4ydsIFVl+a0syp5wWKmAY9TNeUeAQ7slw1UFYx5l28PCYNxDYsshCmW/RAYe3xhnyB1
	 BdGXQqgDnfRMh9QZVlXn1gjI+9gbzMq5M1nkUozpOAiqI0vgYfOJuYOd2Cx3p7eBgGzlH
	 eVYC1DVs6SumkeDkXGSTCerEkh/7zJrZ26W+wjreooCnFmGdU7sFO4PgEHURFb3jaqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.3
Received: from out28-3.mail.aliyun.com (out28-3.mail.aliyun.com [115.124.28.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4880606A31D;
	Tue, 15 Dec 2026 06:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4880606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07587291|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00510849-0.000227271-0.994664;FP=11707007026674192022|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kOIIkLV_1797316812;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kOIIkLV_1797316812 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 14:40:13 +0800
From: Kyle Switch <kyle.switch@motor-comm.com>
To: andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	mmyangfl@gmail.com,
	horms@kernel.org,
	linux@armlinux.org.uk,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	david.laight.linux@gmail.com,
	ming.xu@motor-comm.com,
	xiaolin.xu@motor-comm.com,
	jianmin.wang@motor-comm.com,
	wei.zhang@gl-inet.com,
	sijia.huang@gl-inet.com,
	robh@kernel.org,
	willemb@google.com,
	mail@tioan.org
Subject: [PATCH net-next v19 2/6] net: dsa: motorcomm: use max_ports in series for port bounds checking
Date: Tue, 15 Dec 2026 14:40:00 +0800
Message-Id: <20261215064004.2133749-3-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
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

Replace the hardcoded YT921X_PORT_NUM macro with the per-series
max_ports field in port validation and in the internal mii_bus
phy_mask setup. This removes family-specific constants from the
common code path and simplifies adding new switch families with
different port counts.

Validate max_ports against the size of priv->ports (and the u32
width of phy_mask) before using it in GENMASK().

No functional change for existing YT921X devices, as their
max_ports equals YT921X_PORT_NUM.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 drivers/net/dsa/motorcomm/mdio_bus.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/mdio_bus.c b/drivers/net/dsa/motorcomm/mdio_bus.c
index a4062e6b0f00..e4f1f0cb3853 100644
--- a/drivers/net/dsa/motorcomm/mdio_bus.c
+++ b/drivers/net/dsa/motorcomm/mdio_bus.c
@@ -113,7 +113,7 @@ static int yt921x_mbus_int_read(struct mii_bus *mbus, int port, int reg)
 	u16 val;
 	int res;
 
-	if (port >= YT921X_PORT_NUM)
+	if (port >= priv->series->max_ports)
 		return U16_MAX;
 
 	mutex_lock(&priv->reg_lock);
@@ -131,7 +131,7 @@ yt921x_mbus_int_write(struct mii_bus *mbus, int port, int reg, u16 data)
 	struct yt921x_priv *priv = mbus->priv;
 	int res;
 
-	if (port >= YT921X_PORT_NUM)
+	if (port >= priv->series->max_ports)
 		return -ENODEV;
 
 	mutex_lock(&priv->reg_lock);
@@ -155,6 +155,7 @@ int yt921x_mbus_int_init(struct yt921x_priv *priv, struct device_node *mnp)
 {
 	struct device *dev = yt921x_priv_to_device(priv);
 	struct mii_bus *mbus;
+	u32 max_ports;
 	int res;
 
 	mbus = mdiobus_alloc();
@@ -167,7 +168,13 @@ int yt921x_mbus_int_init(struct yt921x_priv *priv, struct device_node *mnp)
 	mbus->read = yt921x_mbus_int_read;
 	mbus->write = yt921x_mbus_int_write;
 	mbus->parent = dev;
-	mbus->phy_mask = (u32)~GENMASK(YT921X_PORT_NUM - 1, 0);
+	max_ports = priv->series->max_ports;
+	if (max_ports == 0 || max_ports > BITS_PER_TYPE(mbus->phy_mask)) {
+		dev_err(dev, "Invalid max_ports: %u\n", max_ports);
+		mdiobus_free(mbus);
+		return -EINVAL;
+	}
+	mbus->phy_mask = (u32)~GENMASK(max_ports - 1, 0);
 
 	res = of_mdiobus_register(mbus, mnp);
 	if (res) {
-- 
2.25.1

