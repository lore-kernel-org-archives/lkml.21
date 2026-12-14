Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230565;
	b=I/CRP9r+QNK4wuVQCmKoe3TNBL6dkgFXYAaneccsSipWhYt2CJ9ch+ot86tuNLi9k8PN
	 cwSR7gzTgicCDEG7xyWm9BWxZ+uE3EPIwbRVgoIvB9kSg20kgmwoSbW06Ob+cqRLItxIa
	 IC2g1Qri9wUeWrhWqQmxi62UIFrNiLn26DZSGb020R0xlV3ctMXwY1cfv89PkyLDjg4ML
	 nl2v/nCdGLsdafgd3SEmJIpxrPGUMNNfSbvj4MnyyicXfckPa00SOe5cQdz+f+usNhX49
	 fZfOTRbQ342oahJPtfuzNj+mfOJ370q8ojtV/tG5S2mtbCzO4/cT+a/5q5xEwjYa35g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230565;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=m915KiBuq0OKpIAEex9v0+aRPA77/lKtJjb2LUUL65A=;
	b=L4dVwBqIEAK2CaLuuQ8PryFzUvO13i0Dmm7M6IGrFHGVWJoDLM7AhrDjCv9YFBg6AxQy
	 qqfi8Qvgorcr8eVLfSV4bw9y4VtKzIKO3bnfh5+DfQeJ7OfjX9pQe7w4HQien2BiC9qos
	 IjwUMq/Xpr132307PhEbEWL1RtQM3hN9mgvgtC61RFDbHREOQFPKJROdBhxeS0INB+Ffr
	 ryCdE2uxGHs72Z1ONfuoV35mooJoVP2jzVyyypQsrOgHGFUWZQaXM3MJ/f/nqTzysoavl
	 MGui6/9qJ1803bgWjjyBjt8cFUnIPSLPJzaDfIGvTdIxuGDnSZtjvJY52sApGgz/LZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=pgiEzQnN;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88403606A33E;
	Mon, 14 Dec 2026 06:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88403606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=pgiEzQnN
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BE6fcA832862844, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1797230499;
	bh=m915KiBuq0OKpIAEex9v0+aRPA77/lKtJjb2LUUL65A=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=pgiEzQnNfk8Aql6xaaGW1+pMdaPg4sgwzZa0h1jnNLet4eToIVocWmbMMTDvn4HqZ
	 TmU2ECGHC3JxyYKJRlocZrr2C9cc9XeF0OPJnTrdxxVPF4oACTHU+tKyRCFNVCB3Dc
	 L6bgs99v/WKtkguz36/DZN4bQYtgK85cf94sFUYpjA7j+yK/TyXZCBLqLP0vmL/usp
	 Ha7spqSFjomss5fNnvlFSrARjPstM8xxhJE5/T62dbZk2XvKSpp5W892yTBLB4ZTcM
	 TMUlW9HM5fax+Hx2TVnVoFMnJl2XPo446qiz+h0AQxKIxNFyYqedbT/fS1ONWqDHO3
	 uGKMYFslVp3jA==
Received: from RS-EX-MBS2.realsil.com.cn ([172.29.17.102])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BE6fcA832862844
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 14:41:38 +0800
Received: from RS-EX-MBS1.realsil.com.cn (172.29.17.101) by
 RS-EX-MBS2.realsil.com.cn (172.29.17.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:41:38 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS1.realsil.com.cn
 (172.29.17.101) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 14 Dec 2026 14:41:38 +0800
From: javen <javen_xu@realsil.com.cn>
To: <andrew@lunn.ch>, <hkallweit1@gmail.com>, <linux@armlinux.org.uk>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <nb@tipi-net.de>, <maxime.chevallier@bootlin.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<daniel@makrotopia.org>, <vladimir.oltean@nxp.com>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v8 1/4] net: ethtool: tsconfig: allow selecting a provider
Date: Mon, 14 Dec 2026 14:41:33 +0800
Message-ID: <20261214064136.617-2-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261214064136.617-1-javen_xu@realsil.com.cn>
References: <20261214064136.617-1-javen_xu@realsil.com.cn>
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

From: Javen Xu<javen_xu@realsil.com.cn>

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

Changes in v8:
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

