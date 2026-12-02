Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200842;
	b=1p3xyc9Y8whj65RSrpsN1W+7o+W9OH2uOxEZCnVvVyUd/7XjIvEWS5DXc7E5UvYsthNV
	 p98S3bzGAe/PPdlkf1phBjkazpT3n4jsBHZHdlh+t2uEimqzClPW3WDr4zqxPuVHJg5+v
	 7RBn/3y7meR2NTwv9jwNgBc2gA73hKOwIpk3UBN/o/9B364AIGs3J1vWLYq+XGom+RBiJ
	 xOxi0BiZ4euwYNYX5GIKVn3PKLMgJgUDJL4cCE8s7LBNBG29+gLhMfZiUJZzgXreicN3j
	 OqJlJEn8KziK6DE+BLX/+vR1yFAVgYhRVgLY2bKD5V7w/zybmudN/A+uYJHU9QuOCuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200842;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GKai6i3oDHKuAXiJAqwF1goWa4PoEyRgGdbyqYVbiyQ=;
	b=LVlSPIgI4tGMnzVaCAz6wyBpRpynerAM/6ImO38XbciUAfldMt9qwwTX9Qq1AcTFVBHy
	 qjQRWfcVUiE+GXuBsbiJVaoBq+e5gY5BKfXtEFv7nZrUqeJEl6L63a0IPkL5u7qNnxpcu
	 GX/mFFh7Zn689sHH2yRQznYaLriV8dT3cmgymQlrH4rf95e6rWVIKc+A3Xc4pu3ac3n8T
	 atQVZSkHKyY+8DfdEJz98LDn+eYLZZ4iBQJynpChgK20L+W+Z6lFRKt9WCchnHlDVJrp3
	 NRypEGN9fmXj57f8nQQfM7GCrtY/4DxZWj/d55V80pN8FWUFi4AnWUEhBdwRPic94fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.149
Received: from out28-149.mail.aliyun.com (out28-149.mail.aliyun.com [115.124.28.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CAC2606A6B6;
	Wed,  2 Dec 2026 08:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CAC2606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.09469818|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0182852-0.00122468-0.98049;FP=12206695613431721364|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=20;RT=20;SR=0;TI=SMTPD_---.kEtRdiX_1796200830;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kEtRdiX_1796200830 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 16:40:31 +0800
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
	sijia.huang@gl-inet.com
Subject: [PATCH net-next v18 3/6] net: dsa: motorcomm: use GENMASK_U32() for mbus phy_mask
Date: Wed,  2 Dec 2026 16:40:19 +0800
Message-Id: <20261202084022.3716891-4-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
References: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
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

mbus->phy_mask is a u32, but the mask was built with GENMASK(), which
has type unsigned long, requiring an explicit (u32) cast to avoid a
truncation warning.

Use GENMASK_U32() instead, which yields a u32 and makes the intended
32-bit width explicit. The cast can then be dropped. GENMASK_U32()
also lets the compiler reject out-of-range masks at build time.

No functional change.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 drivers/net/dsa/motorcomm/mdio_bus.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/motorcomm/mdio_bus.c b/drivers/net/dsa/motorcomm/mdio_bus.c
index a06e2cc94a3e..94087c9962cc 100644
--- a/drivers/net/dsa/motorcomm/mdio_bus.c
+++ b/drivers/net/dsa/motorcomm/mdio_bus.c
@@ -173,7 +173,7 @@ int yt921x_mbus_int_init(struct yt921x_priv *priv, struct device_node *mnp)
 		dev_err(dev, "Invalid max_ports: %u\n", max_ports);
 		return -EINVAL;
 	}
-	mbus->phy_mask = (u32)~GENMASK(max_ports - 1, 0);
+	mbus->phy_mask = ~GENMASK_U32(max_ports - 1, 0);
 
 	res = of_mdiobus_register(mbus, mnp);
 	if (res) {
-- 
2.25.1

