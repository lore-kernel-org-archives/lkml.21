Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497412;
	b=PR8Og6Fm9NbIcuk7/Xr3UYzV2uXzuHdWVSlBXYki6BEf7NOEgrdoi1EGJidW6lEmZEzj
	 kcrz2KuVYLZW8n8gY7MYJDloFDWfm/t30UelcDNLJV9rdoOYfUd+0lWufOpm04jOGxa32
	 YcheIXFfYWqDfpSTR71MIe2lDxJ8fwSFvxbloCpCZLFswr1SnVQtI6UbSvAu6laX9Q6P7
	 VPveDkiU3yNhshruhP8eEkv5ZDRt5eglYCmdMZyDuMDp20I7oNEKPVk25f/rGSBLR8eqa
	 rcHuBTvS96OQGI8UTTM9SbZAtKR5tMI4T2j3LxGDQOB0G/J0QCgr+CFaw3ip+z/eyyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497412;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DF2SaP5atnGcstrOSL7udVRxsjCfBJCe41YuGANJ4BE=;
	b=EI6jijpiqvWgIDviaqcDb4Oy84q1VSDACwrNPSLwsNf6yVX1EsxxKipn3w7tVDsLNSpX
	 QrtQjRlGXu8sLp46Ph+9sNlEbdmL0qU66ntbzrkv2liolA0glG72ifLTUgNh6jbZ9rYaf
	 7K95EiW9pqxuNEIIsfLj4Sg4B5zchDAsMjjdo9zBjhtRpp7I9DYVB1UtEx9TzSHxuonCl
	 S24pek1BouiGt6txq0zdmrIrLYenOH7NbNlA7Ftp4owFqGd5IOrCPY61Kyfu5UitT5ytu
	 nTGxgTAZdjmGtu/QRyWoCDRH2+oYbbuTigE83HllT+xQc0WZpLSydaXeaa6ALHAWidA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.53
Received: from out28-53.mail.aliyun.com (out28-53.mail.aliyun.com [115.124.28.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C8F606A336;
	Thu, 17 Dec 2026 08:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C8F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0706383|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.017868-0.000320945-0.981811;FP=12453994659713680566|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=18;RT=18;SR=0;TI=SMTPD_---.kQ6u28p_1797497403;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kQ6u28p_1797497403 cluster:ay29)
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
Subject: [PATCH net-next v31 3/4] net: phy: add phy_package_get_base_addr() helper
Date: Thu, 17 Dec 2026 16:49:53 +0800
Message-Id: <20261217084954.2475807-4-kyle.switch@motor-comm.com>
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

Add an exported helper to retrieve the base address of a PHY package.
This allows PHY drivers to identify ports within a package.

Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 drivers/net/phy/phy_package.c | 6 ++++++
 drivers/net/phy/phylib.h      | 1 +
 2 files changed, 7 insertions(+)

diff --git a/drivers/net/phy/phy_package.c b/drivers/net/phy/phy_package.c
index 735806c5bea8..691fa12bdfe8 100644
--- a/drivers/net/phy/phy_package.c
+++ b/drivers/net/phy/phy_package.c
@@ -52,6 +52,12 @@ void *phy_package_get_priv(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(phy_package_get_priv);
 
+u8 phy_package_get_base_addr(struct phy_device *phydev)
+{
+	return phydev->shared->base_addr;
+}
+EXPORT_SYMBOL_GPL(phy_package_get_base_addr);
+
 /**
  * phy_package_lock - acquire the PHY package lock
  * @phydev: PHY device that has joined the package
diff --git a/drivers/net/phy/phylib.h b/drivers/net/phy/phylib.h
index c6e26ac6b28f..b6144786deb6 100644
--- a/drivers/net/phy/phylib.h
+++ b/drivers/net/phy/phylib.h
@@ -12,6 +12,7 @@ struct mii_bus;
 
 struct device_node *phy_package_get_node(struct phy_device *phydev);
 void *phy_package_get_priv(struct phy_device *phydev);
+u8 phy_package_get_base_addr(struct phy_device *phydev);
 void phy_package_lock(struct phy_device *phydev);
 void phy_package_unlock(struct phy_device *phydev);
 int __phy_package_read(struct phy_device *phydev, unsigned int addr_offset,
-- 
2.25.1

