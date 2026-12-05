Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.71.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443276;
	b=cjIrZOa+mhE1UlK3R3ZBP7yKJkonCppoWgdVp0GhR/I7lSoRDQX1gF/WqQzOjTFhUrUC
	 pxbSiwTriNMIMjdp+YNzitVrKyqlFqI76oZ4JqX80HmP5wEA+BcCs8pOvd31Fpdvyq/W8
	 Z9NIyU1+qSbAsHxFxo/nZTSN8pFBFM8eolpmyu3ggEtcw3tgyJQ86VZi0S1iJ8pl9Bx4+
	 EcWFPabEMFV+Vzclf7fqzkGqPso3S10Q00NDlc+ut6HlFTsiMbIl62Tiq09KtjYbeWTnW
	 O330ScDkjIhGxsQPeI5NFlQSd56iX+0hbxEffI9e0IpSo2tNMvhMRNXvPV+td1nkAoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443276;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=Vxw73810a8Ulir+NqvhAbJtGaBM2TS6qJgBr9LNhDbw=;
	b=I5KimeThq2XBjx+aV1dHT4c2/am0V6LvWlV3VO3IghFb8kPguLFRLfHfP4xjZvqTU6w2
	 uSLaJxTSpa3egRAirvcNoiC9Yjnqw8806jW2PJ9sfnu+TeC68IwzACgM+oIZ6GIuk4Tsc
	 mIWp4ae36RZjx+uqjY0xmbD+Lvod11aTO1Nblp4SSrUmbFA7wJMbeZVKhor60heeqwOhj
	 RzCbemupcF470JjGHUlau+oIYJm8vOzfDt18TEJIyfO8iR/TKFtO4jvvS62Yn70cZK60y
	 PKTlh1CgkXTxNgsWueVEBx+zvc7NHVtZKcGLHXG+BekcWZR8TlelCUv84sj3ek/bCTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=IbKMm5wx;
	arc=none smtp.remote-ip=170.10.71.231
Received: from a5i231.smtp2go.com (a5i231.smtp2go.com [170.10.71.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5809A60A2606
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5809A60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=IbKMm5wx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1796443273; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=Vxw73810a8Ulir+NqvhAbJtGaBM2TS6qJgBr9LNhDbw=;
 b=IbKMm5wxOktCSjN4ZeuXoZNFRQlbxGwsZi5Y0ma1a/4uPjAzTU/4M1trzVz3RjzWjnKxy
 I3M1bUs3DLasE+WSI+wMTHLwqkXw6BWuzBb1umtulRUv6BV7/P+8OdPpZz+JKEScvJngVIV
 yeD6dInet1HU67PjnBGTC5pPQ28utgdCZEjloCdxToSqy3gKXhtoefsNujZPrVZr7vt449u
 HiiNiHgfsWDz9pzRPlwMO5M9p49cP7TI+brdg0AULi1h4MWiS+DZBQlKpv/CGa+XlKCrqor
 u2KpSbQj+amqRbr/VnSMnGAFX9e1N1yMjW+yDi+l0LnqG7CpO1qJOlysoj/w==
Received: from [10.40.244.132] (helo=dilluti0n.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.1)
	(envelope-from <hskim@dilluti0n.com>)
	id 1xZgxI-4o5NDgrjlIz-fCAh;
	Sat, 05 Dec 2026 04:01:01 +0000
Received: from localhost (<unknown> [10.42.0.2])
	by dilluti0n.com (OpenSMTPD) with ESMTP id 5512902e;
	Sat, 5 Dec 2026 04:00:49 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
Date: Sat, 05 Dec 2026 13:00:37 +0900
Subject: [PATCH net-next v2 2/4] net: phylink: add MAC_500FD
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-giga-lite-v2-2-5b84410edb9f@dilluti0n.com>
References: <20261205-giga-lite-v2-0-5b84410edb9f@dilluti0n.com>
In-Reply-To: <20261205-giga-lite-v2-0-5b84410edb9f@dilluti0n.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Daniel Golle <daniel@makrotopia.org>, nic_swsd@realtek.com, 
 Andrew Lunn <andrew+netdev@lunn.ch>, linux-kernel@vger.kernel.org, 
 javen <javen_xu@realsil.com.cn>, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, 
 Hee-Suk Kim <hskim@dilluti0n.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2220; i=hskim@dilluti0n.com;
 h=from:subject:message-id; bh=kExgePie8TRnGuj1gS/PhygIMxqZg0yEobs4dqcXwDs=;
 b=owGbwMvMwCncbZ4x63W37CbG02pJDNnCPXm3bxTHbDvx5WZ2Tm5Y46noWBsXM9Pvdgb7dydPi
 ojO/PqsYyMLgzAng6WYIstN/9n/09W9z03NnuEEM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RgxcnAIw1ceVGBsWBVvMc/5zfZ/MxLCtR4KefFzqxzZj2UlR8185n7L0W7+Xv2Jymzjt+V2
 ufZObzldbqTQw1pnOZdzVxfZ2a3venEyH1pKkZ4Jqm+XMM7j57ecWTqidklpwwjggZXvok/qLy/
 4e3RrFDQA=
X-Developer-Key: i=hskim@dilluti0n.com; a=openpgp;
 fpr=3D4686CAC75A49A69E49692099A8DC6DA49AB13C
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 840244m:840244atORciv:840244svO8RXFlno
X-smtpcorp-track: AV09sBse4nYU.Y1NATki_ZpU4.po2fJQjzNRc

Add a MAC capability for 500 Mbps full duplex. It is placed between
MAC_100FD and MAC_1000HD because the capability bits are expected to be
ordered by speed.

Signed-off-by: Hee-Suk Kim <hskim@dilluti0n.com>
---
 drivers/net/phy/phylink.c |  1 +
 include/linux/phylink.h   | 29 +++++++++++++++--------------
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 6f5af388210d..c6aef11f544e 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -327,6 +327,7 @@ static struct {
 	{ MAC_2500FD,   SPEED_2500,   DUPLEX_FULL, BIT(LINK_CAPA_2500FD) },
 	{ MAC_1000FD,   SPEED_1000,   DUPLEX_FULL, BIT(LINK_CAPA_1000FD) },
 	{ MAC_1000HD,   SPEED_1000,   DUPLEX_HALF, BIT(LINK_CAPA_1000HD) },
+	{ MAC_500FD,    SPEED_500,    DUPLEX_FULL, BIT(LINK_CAPA_500FD) },
 	{ MAC_100FD,    SPEED_100,    DUPLEX_FULL, BIT(LINK_CAPA_100FD) },
 	{ MAC_100HD,    SPEED_100,    DUPLEX_HALF, BIT(LINK_CAPA_100HD) },
 	{ MAC_10FD,     SPEED_10,     DUPLEX_FULL, BIT(LINK_CAPA_10FD) },
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index a7b6294cc4a0..d03634d8ab70 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -79,21 +79,22 @@ enum {
 	MAC_100HD	= BIT(4),
 	MAC_100FD	= BIT(5),
 	MAC_100		= MAC_100HD | MAC_100FD,
-	MAC_1000HD	= BIT(6),
-	MAC_1000FD	= BIT(7),
+	MAC_500FD	= BIT(6),
+	MAC_1000HD	= BIT(7),
+	MAC_1000FD	= BIT(8),
 	MAC_1000	= MAC_1000HD | MAC_1000FD,
-	MAC_2500FD	= BIT(8),
-	MAC_5000FD	= BIT(9),
-	MAC_10000FD	= BIT(10),
-	MAC_20000FD	= BIT(11),
-	MAC_25000FD	= BIT(12),
-	MAC_40000FD	= BIT(13),
-	MAC_50000FD	= BIT(14),
-	MAC_56000FD	= BIT(15),
-	MAC_80000FD	= BIT(16),
-	MAC_100000FD	= BIT(17),
-	MAC_200000FD	= BIT(18),
-	MAC_400000FD	= BIT(19),
+	MAC_2500FD	= BIT(9),
+	MAC_5000FD	= BIT(10),
+	MAC_10000FD	= BIT(11),
+	MAC_20000FD	= BIT(12),
+	MAC_25000FD	= BIT(13),
+	MAC_40000FD	= BIT(14),
+	MAC_50000FD	= BIT(15),
+	MAC_56000FD	= BIT(16),
+	MAC_80000FD	= BIT(17),
+	MAC_100000FD	= BIT(18),
+	MAC_200000FD	= BIT(19),
+	MAC_400000FD	= BIT(20),
 };
 
 static inline bool phylink_autoneg_inband(unsigned int mode)

-- 
2.56.1

