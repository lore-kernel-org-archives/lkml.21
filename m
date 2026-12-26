Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287897;
	b=LCSaKuqO5nrRV4AQjYmQ+L1lshG1hX6jljWzCExFEy7KlTmoAPb1GfPWBcLeo2d1wSf2
	 h1QJQGXJi4kdlZJWgFL1K9fsMFKsZ6P3rQXO6KD6q+Wfn11svT4TzXE8ALex5wS51+FVD
	 zg0ONyAQHXtw6Wzz6sL9szmlX2qMEBJqmh2vQtu6ZRqto6aM1QXZhbwc9IdysyyzzK4K3
	 tzavAgv3g5vf1lMb7PBV1Mm+wKgVowViEP8+R590UGXUcv+r8Gm5w3oRD6Mxh2sEkowHr
	 KudarBtKe9dvTOIkl1v5bEEfLbPe4zwt0UXwVCPmySNVyzA2/3CZ0gVlxkzlm8bgiaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bMU+s+K08Rkm6PYutVLIc5ApDwQmIm6Fy+X4+puwZpk=;
	b=Ke+u7HFS8Td+xPhA+fMFoii9guao75Y5/jFfQeWSD+Rxf2Y4pvy7mtYKPXcRqZbAvNRD
	 p/k260IvWfH/ueVfEc3HDMDTVWYhAYa82KBNVqCldY+wj0Vuv/K3/3S8u72YmdXQNn7u+
	 jW6s5fB6p2AFQThkHp3irPwTctoBhPcoRWqSuJEcWDaloEjA/Wr1w7cEg3CpseS00jZG9
	 Lu4YhlCM3BguyA91w2JuirtS/2SQp/rZ0BRQWdy/AIkFYKLMjs2GHYUNZIepdXyrKLwFt
	 X0VXV2kM/fk/469tMzalUgn47r1A9HKh8YX6SZfA6yFLYwA6DF9kfJirOrSgYXzmBww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=Nu2KrbVW;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8DA606A31F;
	Sat, 26 Dec 2026 12:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=Nu2KrbVW
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 29DC0E83A78;
	Sat, 26 Dec 2026 13:24:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798287895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bMU+s+K08Rkm6PYutVLIc5ApDwQmIm6Fy+X4+puwZpk=;
	b=Nu2KrbVWrxV/k7IksreAJz5WkZ96GXKYPqAFhvvVVjcxivnnb7uluv2JVRyaLmx/gL0VaD
	/YpJ9jN0WLqq8sVYNNs1maSl/4O/qXKxBjQ31h2SRRenrHr1teMIydOwTtpGM558HGzb04
	U3Ic3I1VHBqjKtJ2DOpmqU/fANLsCwHwINbmoNxnWIH7j2WfJN0BiXjs1ax4s3KFV+EsPV
	PQqbGNhYmogYKfv6YyJI368MEe4jHm6XXffj6p3/Mg93bj6WDdD0pUDLVRhKhEByrBEOFq
	NWjbP7FyjWKhrKyF1a8ELPsqonHIeAHlW84a8hGUbZ42vru6Hxc69U9S2oGDpg==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id AU-i7os2xKxC; Sat, 26 Dec 2026 13:24:55 +0100 (CET)
Received: from p14sgen5.. (tmo-102-70.customers.d1-online.com [80.187.102.70])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 26 Dec 2026 13:24:54 +0100 (CET)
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
Subject: [PATCH net v2 1/4] net: pse-pd: pd692x0: check the firmware state in get_pw_limit
Date: Sat, 26 Dec 2026 13:24:39 +0100
Message-ID: <20261226122442.3990221-2-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226122442.3990221-1-github@szelinsky.de>
References: <20261226122442.3990221-1-github@szelinsky.de>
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

All other PI ops that talk to the controller check fw_state first.
pd692x0_pi_get_pw_limit() does not, so reading the PI regulator's
current limit in sysfs during a firmware update sends a command to the
controller and can break the update.

Add the same check. It still races with the start of an update. The
commit "net: pse-pd: pd692x0: set the firmware state under the PSE lock"
fixes that.

Found by code inspection. Not reproduced on hardware.

Fixes: a87e699c9d33 ("net: pse-pd: pd692x0: Enhance with new current limit and voltage read callbacks")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/pd692x0.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
index 665c1aaea981..f405511efd3a 100644
--- a/drivers/net/pse-pd/pd692x0.c
+++ b/drivers/net/pse-pd/pd692x0.c
@@ -1355,6 +1355,10 @@ static int pd692x0_pi_get_pw_limit(struct pse_controller_dev *pcdev,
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

