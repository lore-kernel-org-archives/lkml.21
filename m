Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708268;
	b=tmyg8OkrA7OzUut91+80/7Q4ROiP4VQQqAWTLll4HsBNO/RwzU464K4r0LhtH7qCt0h4
	 6lMitr1RSakrkiankMu/XwnlYmf3dlOFnXKrzI27aj3oBJfkaEkty8eFjiHxUD0CCo1W/
	 IsAdyfi4iQnJyJigZ3MpW75q+U4uoKM408FHGXsq+S51W9F1USVKVwKIZrpZuJLWBQIWB
	 CgmToTcYQaCk/+JC7s4tUBDMkxPNv6Q1XPTry9Y5heh7b6Zy8VrIEZ0xp8FYdwV+GvXEJ
	 YcvyvKWBO0PpkbG6USAiwyM3pi7eI5IAbMF3952NLKPciCxhopVa9d7gAOeOAx457dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708268;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DF2SaP5atnGcstrOSL7udVRxsjCfBJCe41YuGANJ4BE=;
	b=OYSmkdKmfN6jW0WC5l+dg31KiimfU+X8zwSFbdA0+q7wpizbFpMSPGK2QjLV0esEY8fq
	 YnM8WTcfL/jMH5hxdLgiLcA5e3Tr153ENgv60S6NpcaWndLYKf/dzl2mu47+UtLmrouHV
	 1IczEJGUZCFyG76W2ZxffI2FXV4StQkkseWGXtdCeaOO734TcKVjvrJdLLcGEoJoNJXON
	 JqAPW133azbukgnQuJQzERXzSgDkNhXWSX18MJ9stC5jGK4+3K2I35gwXNLbDsY1zeo3v
	 oKuxWx0HW1fNQM36aWb0Fkli6UdNX9aayTXummJ8zq9ymP8biu87C4RHX/0Bd3t8fXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.52
Received: from out28-52.mail.aliyun.com (out28-52.mail.aliyun.com [115.124.28.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A0B606A68C;
	Thu, 31 Dec 2026 09:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A0B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07068063|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.017868-0.000320945-0.981811;FP=12453994659984213174|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=18;RT=18;SR=0;TI=SMTPD_---.kaHQPae_1798708258;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kaHQPae_1798708258 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 17:10:58 +0800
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
Subject: [RFC net-next  3/4] net: phy: add phy_package_get_base_addr() helper
Date: Thu, 31 Dec 2026 17:10:49 +0800
Message-Id: <20261231091050.539312-4-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231091050.539312-1-kyle.switch@motor-comm.com>
References: <20261231091050.539312-1-kyle.switch@motor-comm.com>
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

