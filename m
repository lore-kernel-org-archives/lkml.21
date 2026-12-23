Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994499;
	b=rAzTrq1FS4CV4L2l1zNY2JMHEhuiA+PG91FdNBaZxmiSq3PGKiiC6G200N9b5sENjElR
	 SRJakXKHi5T5qHAePoqasdy65hdHd4pg20dMkfiDNUbHp7JvyS1lZt//kYRcwAWTM2QkX
	 Yl7SJ7XEeB++gNSEsj6VRTCVSrPSL+5rT5bU0t999/+D7MeT2jO/sBeHZNBD6hFTZ+JVw
	 RI+ShAI0shBbHeTaK3LQDbmq98Pj/Dihzv1ceIX76zEJ4yfQUcVjbwxcDEVKiChuJoi37
	 +9cJKlO/0CEbTQ4kFlz3zkU4TCYAanRe+qmYy2vPjhaY47HMkCZsbudIinwYlSUcOnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994499;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=esLhFFdRZxzCGOzWNRBP7cLQQui5g2I3XuEAaua4BWA=;
	b=0vvZ20PJP/uBSSCn4nsNk8soJtXR2dmZ9VjRfQy58wsMTTz+O3f/fk451LhMAiZBuncg
	 tQh+1izlzM+e+5cS5BPCKCg+AyC/rhQ6HK4R5+J6oEkPZ65E+bDGPzthubv1HmNn8GCuI
	 tgFF88dU7aJY8VDBCvVoFVe+Dxxl8b8jd40e3Z87rEg7RrdXo4JgXeK9zJ7UafcBH0p6C
	 W0dqW34dbLZBJkMnilNH2vecrU7YTOw9G+s0/Sdew6k09+D9s0eC7yT0CkiRQUcMTX26l
	 vb7QqUMAcIEYvUTLT8TVnfN8NISqIbl+JBXA/NSA5sr2kny/nKbkivnGn17UluMWpVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=c2NCD4dB;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC57606A31A;
	Wed, 23 Dec 2026 02:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=c2NCD4dB
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BN2rRAL12234467, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1797994408;
	bh=esLhFFdRZxzCGOzWNRBP7cLQQui5g2I3XuEAaua4BWA=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=c2NCD4dB0Ic+jIgZooHdT0PNBYo3VFmdavdCiYIfceZPbZctPArj9e7uNVDROz6mg
	 Az2YZV7rpJMqLAZD+9nRlFvCTBIe98pHmjtAgoroQ/1yRduwQ1FzZbIfG+ePhH2UqO
	 /8WqTTsEME7LiTKyLbYI2n+ub5ipsxM1GsRKdnOppHG7/cXqwYiq0cpLw9oFVnlryr
	 JwMtGaCpFCFR6B5jH4uE2DzuRPhYJEo3XXY1DT3IpTlcvVe1Cw2nuRYDBUkYn+kBPf
	 M6EkTWlHyN++W6PgBmRTJVylYisXqzYlN4XtRNr9AuLpzwcfgCPowYp9keqX2xyZO1
	 N+5MZKMFOj5XA==
Received: from RS-EX-MBS3.realsil.com.cn ([172.29.17.103])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BN2rRAL12234467
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 23 Dec 2026 10:53:28 +0800
Received: from RS-EX-MBS3.realsil.com.cn (172.29.17.103) by
 RS-EX-MBS3.realsil.com.cn (172.29.17.103) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 10:53:27 +0800
Received: from RS-EX-MBS3.realsil.com.cn ([172.29.17.103]) by
 RS-EX-MBS3.realsil.com.cn ([172.29.17.103]) with mapi id 15.02.2562.058; Wed,
 23 Dec 2026 10:53:27 +0800
From: Javen <javen_xu@realsil.com.cn>
To: Jakub Kicinski <kuba@kernel.org>
CC: "andrew@lunn.ch" <andrew@lunn.ch>, "hkallweit1@gmail.com"
	<hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@google.com"
	<edumazet@google.com>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"nb@tipi-net.de" <nb@tipi-net.de>, "maxime.chevallier@bootlin.com"
	<maxime.chevallier@bootlin.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "daniel@makrotopia.org"
	<daniel@makrotopia.org>, "vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>
Subject: RE: [PATCH net-next v8 1/4] net: ethtool: tsconfig: allow selecting a
 provider
Thread-Topic: [PATCH net-next v8 1/4] net: ethtool: tsconfig: allow selecting
 a provider
Thread-Index: AQHdi5Yr03lKQ5SsJU6GjxK/XoUlyLdkYAAAgAKy9TCAAe9CgIAA9cpw
Date: Wed, 23 Dec 2026 02:53:27 +0000
Message-ID: <15b6faa82d134906b2ff17dfbd668c26@realsil.com.cn>
References: <20261214064136.617-1-javen_xu@realsil.com.cn>
	<20261214064136.617-2-javen_xu@realsil.com.cn>
	<20261219131934.7a36dbf3@kernel.org>
	<b72f392c972347e8a60937794e27545c@realsil.com.cn>
 <20261222120511.59be4527@kernel.org>
In-Reply-To: <20261222120511.59be4527@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

>
>
>On Mon, 21 Dec 2026 06:36:23 +0000 Javen wrote:
>> >> when the device already has an active time stamping source: a MAC
>> >> implementing ndo_hwtstamp_set(), a PHY flagged as
>> >> default_timestamp, or a previously selected dev->hwprov.
>> >>
>> >> This patch makes it possible to select a PHY time stamper on a MAC
>> >> without time stamping support. New phy drivers are expected to rely
>> >> on
>> >> dev->hwprov rather than default_timestamp.
>> >
>> >This lacks context. Why do we have to select anything if there's only
>> >one option? Cover letter also doesn't explain. Please improve the
>> >explanation, and answer the unanswered Clashiko reports.
>>
>> Kernel uses the MAC as the time stamping source and new PHY drivers
>> are not allowed to set default_timestamp. So on a MAC without hwtstamp
>> support, the PHY cannot be auto-selected and has to be selected by
>> user.
>
>Not just this, but also why can't this happen automatically!?
>
>Please note that net-next is closed.

It can. I left it to user space because I applied maintainer's earlier comm=
ent(keep the choice of the time stamper out of kernel, new drivers uses dev=
->hwprov rather than default_timestamp). Maybe that comment was about a MAC=
 and a PHY which both have time stamp? If MAC doesn't have time stamp, ther=
e is nothing to choose.

So for the next version I will try to replace patch 1 with this:

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index b39e945..f8ecb67 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -1973,6 +1973,8 @@ int phy_attach_direct(struct net_device *dev, struct =
phy_device *phydev,
 	if (dev) {
 		phydev->attached_dev =3D dev;
 		dev->phydev =3D phydev;
+		phydev->mac_no_hwtstamp =3D dev->netdev_ops &&
+					  !dev->netdev_ops->ndo_hwtstamp_set;
=20
 		if (phydev->sfp_bus_attached)
 			dev->sfp_bus =3D phydev->sfp_bus;
diff --git a/include/linux/phy.h b/include/linux/phy.h
index 21afc20..6ca8a4d 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -655,6 +655,7 @@ struct phy_oatc14_sqi_capability {
  *             requiring a rerun of the interrupt handler after resume
  * @default_timestamp: Flag indicating whether we are using the phy
  *		       timestamp as the default one
+ * @mac_no_hwtstamp: The attached MAC has no hardware time stamping
  * @interface: enum phy_interface_t value
  * @possible_interfaces: bitmap if interface modes that the attached PHY
  *			 will switch between depending on media speed.
@@ -730,6 +731,7 @@ struct phy_device {
 	unsigned irq_rerun:1;
=20
 	unsigned default_timestamp:1;
+	unsigned mac_no_hwtstamp:1;
=20
 	int rate_matching;
=20
@@ -2101,13 +2103,15 @@ static inline void phy_txtstamp(struct phy_device *=
phydev, struct sk_buff *skb,
  *
  * This is used to get default timestamping device taking into account
  * the new API choice, which is selecting the timestamping from MAC by
- * default if the phydev does not have default_timestamp flag enabled.
+ * default if the phydev does not have default_timestamp flag enabled and
+ * the MAC is able to time stamp.
  *
  * Return: True if phy is the default hw timestamp, false otherwise.
  */
 static inline bool phy_is_default_hwtstamp(struct phy_device *phydev)
 {
-	return phy_has_hwtstamp(phydev) && phydev->default_timestamp;
+	return phy_has_hwtstamp(phydev) &&
+	       (phydev->default_timestamp || phydev->mac_no_hwtstamp);
 }

One limitation: MACs which implement ndo_hwtstamp_set() but return -EOPNOTS=
UPP on some devices are not covered.

Does this approach look OK? Any suggestion will be great helpful. If it is =
ok, I will re-send it until net-next re-open.

Thanks,
Javen
