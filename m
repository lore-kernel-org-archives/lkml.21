Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316819;
	b=wFXe9H4IceXAR9xf2seckls3jmgDgImF/rElPKjQW7ZToG9oFBa+lwXP09TZt1Z8F8dz
	 caPM6GxKQ/L/dpC/1lFAe2iMQ6RQckFHfydRIDGKe+5UYeZQrNGQcIshr1ETa2vQA/4j+
	 mUkHDDdtJuDTV/1hpDAMDtPvYgcVpR3BRsnIbN80uYaJQOaI5HqyHRxMouh0ZKxmTlkYZ
	 3NWi/Zyvo5tCgjWVmKexjzLri0jf9ONtet5UFGt1nagT3+rn89eMb9gGonSdxZbFF5dVs
	 H0C9PUhiAomU2UqqpJ1kiaEvGoBn2q6NmKIUkt7GA97Qm66W9TAAP5rC926mqc2+NDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316819;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7eRnzkzwS2aIP6Raros0G/d2fVStfLxjd4lcY1DPyqM=;
	b=SZIr5L7U5YT2o+k+6INa4QUboXYktsOzBdsyXTPNXsTORg9wPmTWxJBjatrrl3UtqBKt
	 i0P9rfmylyJf5lqIa4ltyZxkkWzJKFmfJx/Ij8zHZPhZgAF2CajoIuIYo5nxaOZM7Nsf5
	 mz4LnwDYPNOjnMG7A1BfnGkHIyXkho2F4V6W2q4UOf/1sbIQc2/CRgmlgRFPa4GipA7RI
	 Zs/rjd5yMWxA2i7yEEmhbKAtSqjv8Pacj7qwR1J0ql2Kx2jItRyKdafq+GidgX33/Ecec
	 uT7MgQlCYJisU1echhyaKJgRJ7FyfIVdrY56LNHQM/bOSCIsaW30M+beuFkAGTXhGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.148
Received: from out28-148.mail.aliyun.com (out28-148.mail.aliyun.com [115.124.28.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AC9606A31F;
	Tue, 15 Dec 2026 06:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13AC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.116112|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0828311-0.000417123-0.916752;FP=12206695614505463172|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kOIIkMv_1797316813;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kOIIkMv_1797316813 cluster:ay29)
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
Subject: [PATCH net-next v19 3/6] net: dsa: motorcomm: use GENMASK_U32() for mbus phy_mask
Date: Tue, 15 Dec 2026 14:40:01 +0800
Message-Id: <20261215064004.2133749-4-kyle.switch@motor-comm.com>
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
index e4f1f0cb3853..de851e311f94 100644
--- a/drivers/net/dsa/motorcomm/mdio_bus.c
+++ b/drivers/net/dsa/motorcomm/mdio_bus.c
@@ -174,7 +174,7 @@ int yt921x_mbus_int_init(struct yt921x_priv *priv, struct device_node *mnp)
 		mdiobus_free(mbus);
 		return -EINVAL;
 	}
-	mbus->phy_mask = (u32)~GENMASK(max_ports - 1, 0);
+	mbus->phy_mask = ~GENMASK_U32(max_ports - 1, 0);
 
 	res = of_mdiobus_register(mbus, mnp);
 	if (res) {
-- 
2.25.1

