Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121056;
	b=de1oZHz+BYSvdm6creaCGVeIlrcEYkKdb5YR6Z2Z3RciE8sz8QUe171UbBxj1ZvBiSd/
	 1e0GCUldotK9jkZ9FpZU4AjJmTs3ucDuE+TdGkMk7m+nj3oIQjJWJjTk3DmvwZEz3d0sL
	 gSRMQvjF4E8mc5qKxRVfAIgNgp0TjHn1Pb46AnhtzUhxwJX3fhZuO3CBKFRxXanYht5OH
	 3aez0NYPvbDIZY1NsbwBajUysTArJJa5swpzg24Xn4Q4wSlXww4rVOwqmSLYfy6CG7Pyk
	 4MkZ+I+9spJj69fU0P9tx5bF0BAj+y8Op41GZPlrr60YBAA+H4+TG+MA/AND1B8By8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PrJHCDPU7PJAU0Aqw2pFWiP1IdwLmzBsCGiXlD9P4Fo=;
	b=XhPNnfG/F67c5nET8OGztDnHf8UN1WvKU1aRln8LMkfJLTTmkdKH+WACPgt9JteB2ivJ
	 LEMJpBw7DDpB1xgCh1XdwU+dTZWYdLnMJNXiVQZYaS5YVrD0nS50BomWNYHnXcz+122Ml
	 BuhaQbFhR+RxyCFeWbFBKeJa8mCyitJrAwT+zIKFxz1TK//E3FYCnxb3vx3ZWxTFNrE/o
	 R3UClyZiqgI6hOtpUTLNLlESCoszKB6C8grTs2jiiPBcU+SZeKZ6+1MY9KHsWMiMSqH0c
	 5HC3eCIpWhRJFs7cBJRhRBQK29vKVqiimF9n6hAUI/aDom16H+tUwYVbS6K87gId+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XzOKzlM;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB061606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB061606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XzOKzlM
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so19958945e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121054; x=1798725854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PrJHCDPU7PJAU0Aqw2pFWiP1IdwLmzBsCGiXlD9P4Fo=;
        b=0XzOKzlMES6jKIt4BzFQXl4tPbOH4Zm+4uDk9pxX9zV51tc5qz4ReR4yyAtAf3EMdK
         +pPmeDZZy938dvlz+pskgV7RI6DnXZ54oe/Mbavmz9yuK+kaZaUPlcRlfZR1VzKtONhy
         5qjcwcUB5UrG8FCHZHhSY/f96s4aXHG36AWltxJe1Msz4xBiezcHHvZSBdRTndUTBw7M
         v/QubxHNDyogzvQ57hZXparI35kPUB/MMkluE3M7T+xHjKUQQT3fH5xut93ZvMdwAX4U
         6smAEu5vDQnR884yoI0wnovHPlOTFZjdAgogwK3FKwi+gSKDCB+Sj36+nj1ix0lbaL8O
         tbSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121054; x=1798725854;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrJHCDPU7PJAU0Aqw2pFWiP1IdwLmzBsCGiXlD9P4Fo=;
        b=Y9phxqTOWl2veDIo3X/5M/XHJqqg/GK8+luCCWk3V6v2edZ/zx92sb+o121yBgKY+d
         B0mHr7EdUMoqRW8A1MNTXFD8Ry3OC0zjk3dFg+GgakQKhORRHls8ZACReSEZmt7poqHt
         tNMyFsORJOqzvwohr3wPYngGA/xHxEW1T55o572P9fJzHpZrVSApk229l/LvglJDIIpl
         Bgh3P9xKC9GJTmsI7/GQjFQUSaHO9MWvVQX9ZUe7KFGlK5rOO1J9g8gRSuQEgpIZM9mp
         lblAeZtqfcX/1YhqGrUICAUZqChNRbas5019PRwFNf9311QXzs4+y1ia15+NJ52WcNlU
         o7GQ==
X-Forwarded-Encrypted: i=1; AL+hErHqdyo+NqCQ6rmEwcwJzP6D3+BbggmjDNFjFrYoXgyClF0sfWCl+DJeiFsTS9fy1DAW7tQHdRCnmOx68Us=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnt/1/zXpk1C8+/pMFTCcVmAIL4q3yUMMD/pCooAOwKATPemaV
	pmyVZeFwVEP9zNE8ffCE6tVWNyheWOAZCXVdW+7dgMhXcQEx4jPC4Rom/juM
X-Gm-Gg: AZFdTZe9I3AG1jojUF40mUzRHSrYNUpBOdRoj3WbIzHHLYdbUy+95leJF8AN95MSwRC
	2YdwCBJHpERj0TnAJalgfNr2zu9N1WQpGHMMef3OeDBWs2mPa5SBDT6mN/PkI6+vXT5NHm/OFmW
	3xMn4SvICkJqZAt8jnGUKFkBsEpxlWQomxp15Bxr0+865zZSYLfH/R+sq3O488XETtg4udl4Msj
	+o4cIgrSFoiRMZOEWa8MbLhO3Un+oYoZPsckZLtxPhFtaX6qqZZdx8+CRMxUHs1illgQaw3jUc/
	cl5pKmzxXbuKDkVVTc/iRqt47MURkR+OOSpxE/YxMO5qc60YAQmXalBCFvpiTqNdoki+j3PnmlR
	K+pURJ+qlqlZbYoDes5YFGWUYbf+O6Rbnjz0yF0rwAeoJsYiE43fbN6c6vubaBb9aOM9Ih4uh/H
	eBCeFyh/R9s1naLd2+AQv6dV+fzQ6mVtwe49+081cNLpAULCAZltEOWLH8B3/jdwhlBD5GY+BIH
	+YC0dspfz56Pcfn2tDsEVxrMf2/pGeT80QHmzf4vnTZNEwgmyXEHMppJhazKRlLXBVjjI5KGJyO
	t7cvzG3oJwhiNWhvqqgiGPtGsIm0zgH6GLK2
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr109933025e9.14.1798121054153;
        Thu, 24 Dec 2026 06:04:14 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm456994155e9.13.2026.12.24.06.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:04:13 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: kernel@pengutronix.de,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Thu, 24 Dec 2026 14:04:05 +0000
Message-ID: <20261224140405.549609-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

j1939_ecu_unmap_all() iterates priv->ents[] to unmap ECUs during
NETDEV_UNREGISTER, but does not cancel the address-claim timers on those
ECUs. Additionally, ECUs that have started an address claim but whose
timer has not yet fired are only on the priv->ecus list, not yet in
priv->ents[], so they are missed entirely.

If a pending timer fires after the network device is unregistered,
j1939_ecu_timer_handler() calls j1939_ecu_map_locked() which re-maps
the ECU into priv->ents[]. This creates a stale reference to a freed
ndev, leading to a resource leak and potential further issues when
the priv structure is later torn down.

Cancel the address-claim timers for all ECUs on the priv->ecus list
before unmapping. This covers both mapped ECUs (already in priv->ents[])
and unmapped ECUs with pending address claims.

Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
- Cancel timers for all ECUs via priv->ecus list instead of only the
  mapped entries in priv->ents[]. An ECU with a pending address claim
  has an armed timer but is not yet in priv->ents[] (sashiko-bot).

 net/can/j1939/bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index b045d5c177e37..d857e93140c8e 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -109,9 +109,13 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
 
 void j1939_ecu_unmap_all(struct j1939_priv *priv)
 {
+	struct j1939_ecu *ecu;
 	int i;
 
 	write_lock_bh(&priv->lock);
+	list_for_each_entry(ecu, &priv->ecus, list)
+		j1939_ecu_timer_cancel(ecu);
+
 	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
 		if (priv->ents[i].ecu)
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
-- 
2.47.3

