Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596780;
	b=GJU80Szwc2TT9Ch8q0y7G7Mw2lN+uxIulE5Cz1vKDkqERyrN34fn0yuHNkJCG0KnnhJy
	 2a5ZQdQLKXLntRxDLjWkJOhU5hiJouCuaA/Ez4BjfpskKABaspaEiZEq4LE3/M5iAN3jC
	 2AZiIyw/+kIk2GpKG80kNDV1nH2CxCiA72RfkdumEZXsriNhgvCCGi9anHN18dBtQlNug
	 e/YyqjUsyIxO6SPJvOseoNtlvvW9mACkqBMMKyA5M7EYo5Y8YtRlzHXrmB7NQP9bX/aAo
	 s0a53sGYECbAqCpuwN2OrzyejYm8hA+KX05Pj/tbHsMlDNbHENKSrgTVVzmskbZjLFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596780;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=Ud5iZM2iUnRoXX9HPnbBT9IJVRpCWQDaYdQsjXsGKTI=;
	b=BTFoAWayNJPqbQg6qK2iGioh/yeRgsJarkX7i49tdSx9ZQJvfC7+I2bTQkNetEkI59AY
	 +U4PepcwgiweaMDSWR+lW9gTmm05kAYykRn4zY5jrXWiC3QqcJSmJ0m/E/1esGULFvbbO
	 PUnI5ikcbWsjz5gCmXk9pS6yD8eIvIC+BVmI/GL0RrLzJE4oVPsu1EKU6cTM1EtRfPZ+M
	 6CtdScS7cDgAIR520VbXvgoHRNLSo17QHiWnE6ueiauUu6eORWflqdCrXM9YAjaW1G6oR
	 vPm8H6jENbOYVyZLaM57Sh0zheai0dtJMpCjJJtlmNnsPAFu+maEZKVigLbrQLx+/dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=SzgX+aiS;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BBC606A31F;
	Wed, 30 Dec 2026 02:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BBC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=SzgX+aiS
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU2Ccm563781922, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1798596759;
	bh=Ud5iZM2iUnRoXX9HPnbBT9IJVRpCWQDaYdQsjXsGKTI=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=SzgX+aiSrKzsbFAxbLdNiO5KMB81C2ttdcUWom++HkI7hKYOIb3uRQ8MA11DI5u5B
	 znVXfMIqxnLEBTTUQer4nBWUSHDimYagXx9rPUSFONmFIyzifRxlqeCR3DwIsMCBvv
	 iFizRiCo++bw6sUvGD7vk9wW5oveHOuWH+ZC/zsGXJCaUjEfM74/CwAax2J3jpHdh3
	 0M8w8D+0YsAwRBJeGWgzLTs0gcGQJ1UQO4uzr6VVijcNaORTJ9QQ0XDyro4MHifJEl
	 PbhN4FSkKFmAATtHdIiIi1a2d/SKdw3UIbcu9wtZudGDmlsRz4c1e7ZQN/OwB7aw2L
	 L4ZAfGpwPGCgQ==
Received: from RS-EX-MBS2.realsil.com.cn ([172.29.17.102])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU2Ccm563781922
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 10:12:39 +0800
Received: from RS-EX-MBS1.realsil.com.cn (172.29.17.101) by
 RS-EX-MBS2.realsil.com.cn (172.29.17.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 10:12:38 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS1.realsil.com.cn
 (172.29.17.101) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Wed, 30 Dec 2026 10:12:38 +0800
From: javen <javen_xu@realsil.com.cn>
To: <hkallweit1@gmail.com>, <nic_swsd@realtek.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Javen
	<javen_xu@realsil.com.cn>
Subject: [Patch net v1 1/2] r8169: disable TSO when gso_size exceeds TD_MSS_MAX
Date: Wed, 30 Dec 2026 10:12:16 +0800
Message-ID: <20261230021217.2005-2-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261230021217.2005-1-javen_xu@realsil.com.cn>
References: <20261230021217.2005-1-javen_xu@realsil.com.cn>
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

From: Javen <javen_xu@realsil.com.cn>

Commit 4abc3c04810b ("r8169: improve handling of TD_MSS_MAX") assumed the
device MTU limits MSS to TD_MSS_MAX. However, forwarded GSO skbs from
jumbo-MTU ports bypass the MTU check and can reach xmit with gso_size >
TD_MSS_MAX, overflowing the 11-bit MSS field into adjacent Tx descriptor
flags in the v1/v2 paths.

Disable TSO in rtl8169_features_check() when gso_size exceeds
TD_MSS_MAX.

Fixes: 4abc3c04810b ("r8169: improve handling of TD_MSS_MAX")
Signed-off-by: Javen <javen_xu@realsil.com.cn>
---
 drivers/net/ethernet/realtek/r8169_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index cc4d34630c95..e234ddefa430 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -5192,6 +5192,9 @@ static netdev_features_t rtl8169_features_check(struct sk_buff *skb,
 		if (tp->mac_version == RTL_GIGA_MAC_VER_34)
 			features = rtl8168evl_fix_tso(skb, features);
 
+		if (skb_shinfo(skb)->gso_size > TD_MSS_MAX)
+			features &= ~NETIF_F_ALL_TSO;
+
 		if (skb_transport_offset(skb) > GTTCPHO_MAX &&
 		    rtl_chip_supports_csum_v2(tp))
 			features &= ~NETIF_F_ALL_TSO;
-- 
2.43.0

