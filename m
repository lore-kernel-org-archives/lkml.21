Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418237;
	b=H/WKU/pemf+igsXDB6PIpbwZRkERnZAnrTB+MOBKpjlpnRCkhcvGAJiJuF8D6PU6sJA+
	 imPBaKyDVQiuVgh1ttaLICzFxDaxlseMrTQG2GPHWoaGxyXOqLqPxExmQLGGKCpXZ9Mqe
	 W3FMbhDCeVG56mEnBcqDd7VKB8Rum9iODj9di22AUzF4rjEpZFSS+YzZMe5CYAOUqGC3X
	 XzqIFMSeaOBeWoANCLxUZu/Zjm5qPeisvPjpsgQ6TR5rh2EAFExU8Ktz+6hN54b1TUDW6
	 B9dRSxiPwrI3KUpspHNwsRnCPf5/lRixl3c8e8vanNU1oSFQPHzNGc0aSD5jODW/lhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418237;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Zcy/tgOyhwPO48BidjYj3SgHanIj6iRl0YchL/J+Tp4=;
	b=vPaG/WBY5nL3FlwUFm0pvCzP8WJfkOwE2Gpke1zDU5xhl0EemMUo2O9WosTPTeGgfrzm
	 fHdzD1LfUqUwFev0zEOB6s4V3rks7yPP4S7LrDeD64HIj2jwcfBDYGnnuDqhBDWxljl8c
	 dCJs98tOfNcIDiQC/aQHbi/mJcpxq1P+9Ta9TXYLtt6TB/0g6aN/wseQUw0fxT+iydC5v
	 lbnBsjmnPaWl2FVPFVy1QDtOrWu4aZ4UvpEzGFe8gk0ErTeVwDn98bCXwJNydrctGl395
	 Zg9o19m1u0DMuBzOO2gMH/fYJFtCMxf+ZKuiNY4nW/jw8k888MWjnqRECWxrmTcfpRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FrmsmjhJ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB290606A322;
	Wed, 16 Dec 2026 10:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB290606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FrmsmjhJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 626221A1ADD;
	Wed, 16 Dec 2026 10:50:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 313F560887;
	Wed, 16 Dec 2026 10:50:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 59029103C0FE9;
	Wed, 16 Dec 2026 11:50:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418233; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=Zcy/tgOyhwPO48BidjYj3SgHanIj6iRl0YchL/J+Tp4=;
	b=FrmsmjhJtpUsYyf1EaQa4cRP899nuullrS7uqMlNoQH4jqzGXizY2/ynJ5SrPeTiS2ij7u
	f12SuYHv04NbXaazqWe42wnm+weXsVdJNRv7+Ut1NT0uKpyTYCik1jEErWiEgsIciTWZHw
	oMG3kCee6EbobaehiMJDE/du3mCydZhbGGoD8O4GqnIJIn2sA5+LofnjrQDupmsqiU316z
	tgDjVS8sDc4bGcAywdO94GoaEx+jusnHt1dQCMFpNDEYFPTOnCcwPh2j+N9qi36EDhsz9a
	MNjq4xWI8IC1eG8Bwu7cgI855ZazoLxxl8eGgkEe2cvV5BVAs9V72Lh86l81Bg==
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
Subject: [PATCH net-next 1/5] net: mvneta: Don't set the carrier state off when stopping the MAC
Date: Wed, 16 Dec 2026 11:50:10 +0100
Message-ID: <20261216105015.599270-2-maxime.chevallier@bootlin.com>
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

mvneta uses phylink, which takes care of managing the link state.

Remove the leftover "netif_carrier_off" upon stopping the device, this
should have zero impact on the behaviour.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/marvell/mvneta.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/marvell/mvneta.c b/drivers/net/ethernet/marvell/mvneta.c
index ef6465ce78a2..5ee8776d6817 100644
--- a/drivers/net/ethernet/marvell/mvneta.c
+++ b/drivers/net/ethernet/marvell/mvneta.c
@@ -3861,8 +3861,6 @@ static void mvneta_stop_dev(struct mvneta_port *pp)
 		napi_disable(&pp->napi);
 	}
 
-	netif_carrier_off(pp->dev);
-
 	mvneta_port_down(pp);
 	netif_tx_stop_all_queues(pp->dev);
 
-- 
2.56.1

