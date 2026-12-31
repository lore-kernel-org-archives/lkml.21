Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683106;
	b=VzCAhrXUUg45YwnSA/zw3X4xzotKoZWyzuqKJpfKd35dDha5xhDS59cppMrCWQyozReW
	 fj9nZJ+ja6x0JmPX3kWRvZQIFS2XBOeJDI5WPzBE47wV762q6MLRUjqDJ3S34u84F1o4D
	 8FO95U3grnvYAPHw0MkLAInnFBUWQ6xWuvbcMrNvtczpBDLaY4SWZVgAUL0/LY/vCNkWk
	 JGytYDRtomc8E596V7bM2JTps7pCcosNQotvQNqqweJOoYdiGDqXfnUzXnNO5aSUL1Yfh
	 M+SP2yOQ8u/lB7v25Kdwml45k2aXb406uO4ZGWuZyMKfsgDwa4S3RrsBxILZy4R8zOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683106;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UyRAycXxwoPbmToVTAvyd4iplmE4i7rZiDc/Oec4W5k=;
	b=RnaJiKXNDnF0BQUfCOaeHQ0uUmetBsn3TMTjK295C1AcxwX8Wvnqz75hyvk56s7wCh7y
	 GIls0Ryq8pLXEp4uoJWW+LU7i3puYRqzAm1qpREyTvtu+ny6NIKPb46XU1vOSHVc3qXX1
	 fWR8/sLcPwDBgWeZMZXxkTSHNgafM/SsETkfn564gdOzHHqf3B3RyLYBNYjXRFiJAPzIQ
	 zg2J1ssuOMAtdFJkVJXQ7V32waIghyfk7FK8HEuCod4ePdqddUWnY7IkE7T3zXCKdizup
	 Yn0ygHhLrqRtA7+9RjISkEwpKTTFPlOLotxtIxu9catHl60GvKKIkNc/kZAdv3/pdwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.169
Received: from out28-169.mail.aliyun.com (out28-169.mail.aliyun.com [115.124.28.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF12606A31F;
	Thu, 31 Dec 2026 02:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07827824|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00918807-3.1807e-05-0.99078;FP=11707009225680670342|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.ka27rxP_1798683095;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.ka27rxP_1798683095 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 10:11:36 +0800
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
Subject: [RFC v22 net-next 2/5] net: dsa: motorcomm: use max_ports in series for port bounds checking
Date: Thu, 31 Dec 2026 10:11:25 +0800
Message-Id: <20261231021128.399744-3-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231021128.399744-1-kyle.switch@motor-comm.com>
References: <20261231021128.399744-1-kyle.switch@motor-comm.com>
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

No functional change for existing YT921X devices, as their
max_ports equals YT921X_PORT_NUM.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 drivers/net/dsa/motorcomm/mdio_bus.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/mdio_bus.c b/drivers/net/dsa/motorcomm/mdio_bus.c
index a4062e6b0f00..78836034e075 100644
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
@@ -167,7 +168,8 @@ int yt921x_mbus_int_init(struct yt921x_priv *priv, struct device_node *mnp)
 	mbus->read = yt921x_mbus_int_read;
 	mbus->write = yt921x_mbus_int_write;
 	mbus->parent = dev;
-	mbus->phy_mask = (u32)~GENMASK(YT921X_PORT_NUM - 1, 0);
+	max_ports = priv->series->max_ports;
+	mbus->phy_mask = (u32)~GENMASK(max_ports - 1, 0);
 
 	res = of_mdiobus_register(mbus, mnp);
 	if (res) {
-- 
2.25.1

