Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350378;
	b=dHPW6JZAL5z05gKZ74yE0vb2kJOorXhdxsJYv03dSuRpuCi3aOQGr0SRnczWRow1Wcgh
	 R1XgBKLXPZ7LfbGgvcQ2byirzuJNYNNX7mEfYTE5RPxJ4FlG4K+4SFjL58IWsJfvyXxwv
	 TsMTlOoM1UIP91ALZ3elTfjfh9Q/buamE2WcrXjGmPM0K1BpfX/TVguNrYOfSM+24OjWH
	 ic4jIo7UpeYz4jnxLvIBksz0ul9XqBgB1xF97jZiZjB/gBq2F0ndN0An5eCiHFdHHvKjQ
	 iRwPRin8nKR6/JgxoM4hbPNCaWj+znilhajNM+hSq2CquTDZ9bb9ddonhFAGEb1kAkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350378;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=qqi5NT1gA9UMKMTdeH+VUL2n5F6/WtiWdXjLGvoYFP0=;
	b=XlVv3o7Wkj4IlENfhPfXrODWjTYpqTYuGyQBWBZ/NNEnRMa38uHVsLf8C8c6yRovTr2/
	 PlIEfhGT/FxJN05gkcZGr7NehR0oLgccbPYuvtJ2p0M5NxqglstLFT1Rr7znkeD6hSKMH
	 hdhjbdBOoj7fpgiwNV3qT10TRRBTGZ3b/E0q8nV3yo5q+QO5Uiufp+l/q3ixuiqu9vXGt
	 2prGrQEPgNdMR/x6NUAR24NNgAOgDGe7dRiqDS/1S8g1V0sOEyFH+lJPTsqzFSCCGs9FF
	 l6x5bbHdmwwWDmgDxRgMJ4hqyz/Wx0gtDInoh5pwmoKLHY3uOpo3nyPv1e/MOCNVGOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=PApSy6Ih;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743D2606A337;
	Fri,  4 Dec 2026 02:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743D2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=PApSy6Ih
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B42BINE02474063, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1796350279;
	bh=qqi5NT1gA9UMKMTdeH+VUL2n5F6/WtiWdXjLGvoYFP0=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=PApSy6Ih16wGOf1TPt6TltYGyAngvu05jUGmwjJ0S4srsAQ/HlHmQsThFmS4RwGKO
	 TSiaUoSu2rC1QUCvhNZcrfFF8CvasnklzLV28F5m4FcnxU8YvQQ3fEuvR+OtGWj8eT
	 xYfBIZjaINBpARyxoJDVIzu/Ngz9wWMaiv5nGBE9SaeXRGyxESNPYGZKClL9RrUiO6
	 Bj6nkkRG2chJPmkC0ik6TSRg0xF/zZjxY5WODHRew0MC8Iisku2x/dVF5kID+Ygsin
	 PYK5ieOVZpcOrrY1CIgFFt9Si5pDEyWD2EUqN2vqLXuqIDEIMEPFmKv5eoDUqWEy4w
	 yt0RG2QY6PANQ==
Received: from RS-EX-MBS1.realsil.com.cn ([172.29.17.101])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B42BINE02474063
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 10:11:18 +0800
Received: from RS-EX-MBS2.realsil.com.cn (172.29.17.102) by
 RS-EX-MBS1.realsil.com.cn (172.29.17.101) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 10:11:18 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS2.realsil.com.cn
 (172.29.17.102) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 10:11:18 +0800
From: javen <javen_xu@realsil.com.cn>
To: <andrew@lunn.ch>, <hkallweit1@gmail.com>, <linux@armlinux.org.uk>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <nb@tipi-net.de>, <maxime.chevallier@bootlin.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<daniel@makrotopia.org>, <vladimir.oltean@nxp.com>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v6 1/4] net: ethtool: tsconfig: allow selecting a provider
Date: Fri, 4 Dec 2026 10:11:13 +0800
Message-ID: <20261204021116.66-2-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261204021116.66-1-javen_xu@realsil.com.cn>
References: <20261204021116.66-1-javen_xu@realsil.com.cn>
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
Content-Type: text/plain

From: Javen Xu <javen_xu@realsil.com.cn>

A hwtstamp provider can only be selected with ETHTOOL_MSG_TSCONFIG_SET
when the device already has an active time stamping source: a MAC
implementing ndo_hwtstamp_set(), a PHY flagged as default_timestamp, or
a previously selected dev->hwprov.

This patch makes it possible to select a PHY time stamper on a MAC
without time stamping support. New phy drivers are expected to rely on
dev->hwprov rather than default_timestamp.

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Javen Xu <javen_xu@realsil.com.cn>
---
Changes in v5:
 - new file.

Changes in v6:
 - modify spelling mistakes
---
 net/ethtool/tsconfig.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/net/ethtool/tsconfig.c b/net/ethtool/tsconfig.c
index 2db0e7ba8b9f..9c983666a1b0 100644
--- a/net/ethtool/tsconfig.c
+++ b/net/ethtool/tsconfig.c
@@ -300,14 +300,16 @@ static int ethnl_set_tsconfig(struct ethnl_req_info *req_base,
 	struct hwtstamp_provider *hwprov = NULL;
 	struct net_device *dev = req_base->dev;
 	struct nlattr **tb = info->attrs;
+	bool has_hwts;
 	int ret;
 
 	if (!netif_device_present(dev))
 		return -ENODEV;
 
-	if (!dev->netdev_ops->ndo_hwtstamp_set &&
-	    !phy_is_default_hwtstamp(dev->phydev) &&
-	    !netdev_ops_lock_dereference(dev->hwprov, dev))
+	has_hwts = dev->netdev_ops->ndo_hwtstamp_set ||
+		   phy_is_default_hwtstamp(dev->phydev) ||
+		   netdev_ops_lock_dereference(dev->hwprov, dev);
+	if (!has_hwts && !tb[ETHTOOL_A_TSCONFIG_HWTSTAMP_PROVIDER])
 		return -EOPNOTSUPP;
 
 	if (tb[ETHTOOL_A_TSCONFIG_HWTSTAMP_PROVIDER]) {
@@ -411,9 +413,12 @@ static int ethnl_set_tsconfig(struct ethnl_req_info *req_base,
 		/* Disable current time stamping if we try to enable
 		 * another one
 		 */
-		ret = dev_set_hwtstamp_phylib(dev, &zero_config, info->extack);
-		if (ret < 0)
-			goto err_free_hwprov;
+		if (has_hwts) {
+			ret = dev_set_hwtstamp_phylib(dev, &zero_config,
+						      info->extack);
+			if (ret < 0)
+				goto err_free_hwprov;
+		}
 
 		/* Change the selected hwtstamp source */
 		__hwprov = rcu_replace_pointer(dev->hwprov, hwprov,
-- 
2.43.0

