Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418250;
	b=gqLVYU8iOR7CUoe3W9o25QFrfCDdCR4PvSfaJWoPFo4LrknOeUEU3SMkKRQx+PVmYikb
	 iBfOLvqKYeupP8ts9LtVQL9n7KDMOaLj0OVMVWW+vOMiJxKgTAXeuNiiDhseL+ARQ6PSo
	 XzQ2p92Ysa/DF8dxPCBg1JGKBp5Q2aLemdbCcVyin6py3TI9nyoAhqFhLgWjpaaHdbQcA
	 amkoWn59cYMHgLGzEaNQ0/rfTc4waA6uLwk6YXcuyviEK7dP/5z0AjRu2dzE0X4sjLS4S
	 /cnf7oDecnBS1PyxRdGFZ+PoK20LNiNG/Nic/sK/yoGSnQmgCLtuREXWfGTT0py5AFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418250;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=es3sGpAfOygTBY4XVDIKB2osYbq/iokU/KkJthqgy6A=;
	b=gBEtVdzYsY3fo2mBk17W8slWRKEblyyVwnMzGLMgskkr3xVR9H1vH+/VP+MCpzrdJPvH
	 me0adIr+WaiEeteO+XcrOsy+6K3Hg5Kt1aW+RvpyPrDHh4OPFJeT/3zWqXUBOWKd+LyJl
	 q9aGxkCm8uEqxta0DDPD++DegKhN7rDjceea6wmuafQYeKx52I7NLKePpfPx51hR32eEk
	 w5gl2dj7hYllIihq5VzPva4mOgy6elh1dDkRf53XDOovcsXcr+Uu0+wjNjiYWDRzusQgs
	 46s0pDJr1oqKMYyLrgYwdAbILYaVrK9BBHi8CuVOIjisVMPFs2kqzPdDX34Oz3nZ0EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V4zkW28g;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7528D606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7528D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V4zkW28g
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2BA6A4E419E0;
	Wed, 16 Dec 2026 10:50:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DEEC760887;
	Wed, 16 Dec 2026 10:50:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 25130103C0FE9;
	Wed, 16 Dec 2026 11:50:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418246; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=es3sGpAfOygTBY4XVDIKB2osYbq/iokU/KkJthqgy6A=;
	b=V4zkW28ghM9gflzUrlxbe+dbHWrjM4HEhqPwlozifsAsfqIlm/ndUNdFH7qpnisTOhHoOm
	T4DO59og/p2jQL4+vVoWsLTTfX4zJIQ0JHPqCYU1JfgmXeTy/XjXpudH3ItgVMxHRO+6bt
	aVyFmGLSSoP5a1Ose8JzykVZUNt2kKHsxrMA4kZf3W/L/HnEgzwdYGZdWSbh7mi7K1OKGQ
	BvqApVNfa2dh/KbqccLAOSz1qF/u9X+7dsqy0jwZ7yMeOeKaV1kLkxewp2AMZAxYkw7uKT
	iU5pxNNFn2hEnd7owEdMS0uCLMrxpTXEWAQq6fGeguTAuLSKXp+Sbow/oWsPTA==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: theo.lebrun@bootlin.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Conor Dooley <conor.dooley@microchip.com>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Marcin Wojtas <marcin.s.wojtas@gmail.com>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	kernel-team@meta.com,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	bjorn@kernel.org,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
	Daniel Zahka <daniel.zahka@gmail.com>,
	thomas.petazzoni@bootlin.com,
	alexis.lothore@bootlin.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 4/5] net: dsa: Let phylink manage the carrier state for user ports
Date: Wed, 16 Dec 2026 11:50:13 +0100
Message-ID: <20261216105015.599270-5-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

The carrier state is set to off on user ports, right before setting
phylink up for the port in question. phylink_create() will set the
carrier off too, so let it do so.

This should have no visible effect.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 net/dsa/user.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/net/dsa/user.c b/net/dsa/user.c
index 041f9060c8ef..d4c855271e9c 100644
--- a/net/dsa/user.c
+++ b/net/dsa/user.c
@@ -2816,8 +2816,6 @@ int dsa_user_create(struct dsa_port *port)
 	port->user = user_dev;
 	dsa_user_setup_tagger(user_dev);
 
-	netif_carrier_off(user_dev);
-
 	ret = dsa_user_phy_setup(user_dev);
 	if (ret) {
 		netdev_err(user_dev,
-- 
2.56.1

