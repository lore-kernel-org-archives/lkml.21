Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107927;
	b=U66QMJwFnHNLh3y3vdzb+mUGDGUP97Mrfmwroq7P+/qARw/vQxNgg22vfplLdJLx6pbE
	 ZPoe+Gth5YZsAUI0nZ14lXfQTp2dsvIu8K42Hm47X3mD0pKOPHf/1JubqauJgUVI/405c
	 kzyzJ/bW80toXzqRj1mTGi1WEOKzrbQexzfcAzqthmzj55wM745WnMasM+wEiM2logxL4
	 3tbiIL+lrf73CP3l4BywvNZZB3vhiE+XDj+4MdmgrgtBQhtf41NgHG7SqND4DPXdrrcbu
	 fyO/4hEw7D1hJoP9X/ibu8VXZoqCEnMBoSa5r6/pF9YwGPihAXdUiAlJ9TtDXsUEKHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=j8ObExO+9ElPG9de8aIOzrhnpdsgVVkzOKl7r8rNI/Q=;
	b=mryka6CSCihbeBOHPLD9SQy93u9wCraosVVqFHut5ypn0UnPWeHJztGS/zxO6YRGDl5B
	 mkP4UAM/j3XqYSqZPLB5iuGQCpZCeMxO47abu3xi0ULLaNofuaGWj8UfE3VT/9Wvrl9n8
	 E16rXxrIkD5cEZ/3Eu6fw/t7jns5Gr/h68cLAtLZXM1gyqkO40uDGRJgkt0Ezk9F6jatu
	 DmrpYNkCXmY6LwHwDAIPk3etBAxQdZxHHzxpOl16omIL0drKcuM4jsgeekQH1r1GptCIw
	 B3Dcs1YI3hN8BAVYn6bFJbC3b1o1JZUUhByDeJAEiLw/7QujfqwZQlDTKzkBtZIB6Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=UV4xOzSH;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CE9606A31D;
	Sat, 12 Dec 2026 20:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=UV4xOzSH
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 0B701E830E6;
	Sat, 12 Dec 2026 21:38:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1797107916;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j8ObExO+9ElPG9de8aIOzrhnpdsgVVkzOKl7r8rNI/Q=;
	b=UV4xOzSHZCeRy7jnPLFgXPPxlRaS25Er/STFV4ebc0j2R4lcpFoSMXAH3PaMeKJMoCTtiq
	J1v1/b7VMRxrsIed9K0bRJ0RiHJu8eaasU67chwou8ML6B+v7rUtXD9w4BXx6NA7Z9+FW/
	y4ZS62W8Z4T1qbjfvSUqYqvqqM8eEYAQ7VihdUGTUros9ooEwh+8nR+K8NLWrFJ42Pnlz4
	1M8eB3HNxEWtxkYmHJ82E2IrWAM7gkBWzHT7FD6EBRZoAnc9blOTxmG7LKr3dyHU2aWYCD
	qIx0aOl1+6ggzjKc1msIoBnGqM22j+Bu1MOUicvyulv62yx3Rv4VCS0y5j+QzA==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id m9MgIz8wDdRb; Sat, 12 Dec 2026 21:38:36 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 12 Dec 2026 21:38:35 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Kory Maincent <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/4] net: pse-pd: pd692x0: check the firmware state in get_pw_limit
Date: Sat, 12 Dec 2026 21:38:10 +0100
Message-ID: <20261212203813.2704048-2-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212203813.2704048-1-github@szelinsky.de>
References: <20261212203813.2704048-1-github@szelinsky.de>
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

All other PI ops that talk to the controller first check fw_state.
pd692x0_pi_get_pw_limit() does not. So reading the PI regulator's
current limit in sysfs during a firmware update sends a command to the
controller, and the update can fail.

Add the same check as in the other ops. The check alone still races
with the start of an update. The commit
"net: pse-pd: pd692x0: set the firmware state under the PSE lock"
fixes that.

Fixes: a87e699c9d33 ("net: pse-pd: pd692x0: Enhance with new current limit and voltage read callbacks")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 drivers/net/pse-pd/pd692x0.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
index 7958f5741463..102fad32e4a1 100644
--- a/drivers/net/pse-pd/pd692x0.c
+++ b/drivers/net/pse-pd/pd692x0.c
@@ -1337,6 +1337,10 @@ static int pd692x0_pi_get_pw_limit(struct pse_controller_dev *pcdev,
 	struct pd692x0_msg msg, buf = {0};
 	int ret;
 
+	ret = pd692x0_fw_unavailable(priv);
+	if (ret)
+		return ret;
+
 	msg = pd692x0_msg_template_list[PD692X0_MSG_GET_PORT_PARAM];
 	msg.sub[2] = id;
 	ret = pd692x0_sendrecv_msg(priv, &msg, &buf);
-- 
2.43.0

