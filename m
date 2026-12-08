Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721899;
	b=hc9J+n10f4gE0YMxaMQ4hyFC4pjpqM+o6/GAnPYK5HNKbzbmzvlEv4mO+EfCsJ8OmKbQ
	 Cv7CiTZjtOLbYr4WPTwWh+l5CM1rB7oqxi9J/AlqrWY7AblDmJo+zgCCS3yvQl1S5gvwG
	 SqpFsaLqRoXsHMw2kbeQcRr1d8P8swTyYghQhuToCoMvNTXuHtD/fBY0lf9jlIImLX0o9
	 UK3SXyQRm/crb4ApC75r0ZWlFjrhiKPRHuqYCW/B1dLLE9w/2VHWarNGTD5HdlZC9GBnm
	 AF05zzVhMTVITZNGrNn46Qi2+lesyOaGr3hXsuMrDKdj7k2Ztt6BKHi2MUTzXe6Vaqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721899;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=psEiEW2zu8FeZNY1xsEsZTDVDblLZD7i1jQ3EsEAkOM=;
	b=j7yCB0w7jhDxkQuNDRQnV/+3e7YUMAQCXynK0kL+RQPuKRJQfM2W268FojJO8WrwvxDQ
	 7RRZkubw0usAvM5FNKvoug5hdIttJOSlKWhiPhJT3jdtiXkIb4GrX8qhB25F+0Bd2uL5C
	 IFQ9K29ePxPgbYpPM7LQ+jFiRJ2JfzyK0NxANleuX8RZCWNXa7pMkfvPWsEHrSnURan8d
	 WapZZQci9N8/aeJdyb9fgIhCNEDN1w7uVDtQ5dtcupM/1MCUiK60VZg+/ljhsU7isD6/1
	 3bMkFKfqxI2HSSNQm1Ac2Tygm/MQFg2EU872eQ1VWSNvlcXJGWYQU1DaGiBcXEnzxnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=VtomkRS4;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3499606A334;
	Tue,  8 Dec 2026 09:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3499606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=VtomkRS4
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B89NjBxA1724684, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1796721825;
	bh=psEiEW2zu8FeZNY1xsEsZTDVDblLZD7i1jQ3EsEAkOM=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=VtomkRS4+dmtLJqNaTM+sdo0hUXC2jSkmPeZzpUIjHuROkqRkGCoXCn3upWOdc6ih
	 MdzF2iF/GFq3Q0XBYFU1Yw1LhfilCh7AIOs/GIhq38a6y4IqIkBpLR0B1qRUXsxHl8
	 yxa+JO7BWsDTx3Gqi9OGF+n9oZhCP5bpYgOEiEEAQI13nLx9h7SQiEh/D/HqEdDuZP
	 Z/PPevxryBjditMsG7DtG14BGr7efLuhKzjPWGagpUbukFx0/6svYVbR2Dt2igXio+
	 3+Eo+sdf1LbxYNV+9uGD9ZKQTXo/N7XvFvkGX7yizR9WTkvEFUUhM3pzy1sKQrVc+X
	 Xz9KerQTqx14A==
Received: from RS-EX-MBS3.realsil.com.cn ([172.29.17.103])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B89NjBxA1724684
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 8 Dec 2026 17:23:45 +0800
Received: from RS-EX-MBS2.realsil.com.cn (172.29.17.102) by
 RS-EX-MBS3.realsil.com.cn (172.29.17.103) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 17:23:44 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS2.realsil.com.cn
 (172.29.17.102) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 8 Dec 2026 17:23:44 +0800
From: javen <javen_xu@realsil.com.cn>
To: <andrew@lunn.ch>, <hkallweit1@gmail.com>, <linux@armlinux.org.uk>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <nb@tipi-net.de>, <maxime.chevallier@bootlin.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<daniel@makrotopia.org>, <vladimir.oltean@nxp.com>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v7 1/4] net: ethtool: tsconfig: allow selecting a provider
Date: Tue, 8 Dec 2026 17:23:39 +0800
Message-ID: <20261208092343.778-2-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261208092343.778-1-javen_xu@realsil.com.cn>
References: <20261208092343.778-1-javen_xu@realsil.com.cn>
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
 
Changes in v7:
 - no changes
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

