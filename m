Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923591;
	b=HjG3D3nTJU8POJ9NxGUR0WvZ9LnH8s+OkGhtf1QejLc4Uxnhe58uGuwLE1n3ym1yUOEW
	 Hf3st12ebYBnHeAGqUwJUjh7ZJYhtTuFPHGdEgC71iFNusYo4lJJprXIsrxuLtNCq7Qhk
	 p5MvTnMveWW+XZZ21IIwcBPKM3jtACRx/ggMD3bzK8CY1leZBboFUIWVnMGV8gj4kMkuU
	 z0OTt2PbkjjPc/YZMiWrGncRD8syxOd492/zZZWPPmmA2LIZEw48WJsGszCLh3sH+llSy
	 lAWW7U38dvcghu73P5KsGGiZvs7KeonwocjgCrt1qVdMXFxCV480wii5lYNftB0bT9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923591;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UyRAycXxwoPbmToVTAvyd4iplmE4i7rZiDc/Oec4W5k=;
	b=nvx0fkxDBKjD3PPC6X9Bet+O9xgBZYjSayaUnIDMCagAjQJitazSvCdZs4MVKEz9X+5f
	 S3ZE1HyqBsdPdrchGphSRZSjtx80LiSGGWqbMmdxXYR/38XUyofV24NxFN0mlDXoiwcq+
	 Z6xxtl/SQb1w1/760MIxqLczrYOFvK3dWYK/EcO1NLcXqfH+yyxXdDrNM4YpPbrtg8wgf
	 pc/bWUBb9mlLeYB5SwoImowNOhkP+JiMVSPDg3LqJ2vq6fN+i0Q/+ZD4f0a54y+3A+yKp
	 cFwJzewPJOLHB8fkRohB0VV18loQWwnjoq+8M+QHLNXUkwT75yZWB8KMhKw12BIVfug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.172
Received: from out28-172.mail.aliyun.com (out28-172.mail.aliyun.com [115.124.28.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E73606A333;
	Tue, 22 Dec 2026 07:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E73606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07862917|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00918807-3.1807e-05-0.99078;FP=11707009225697447554|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kTVD4CK_1797923578;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kTVD4CK_1797923578 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 15:12:59 +0800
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
Subject: [PATCH v20 net-next 2/5] net: dsa: motorcomm: use max_ports in series for port bounds checking
Date: Tue, 22 Dec 2026 15:12:48 +0800
Message-Id: <20261222071251.3430711-3-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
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

