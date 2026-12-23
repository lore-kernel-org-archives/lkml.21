Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055024;
	b=HcNarkE9fOzVgM5OBlbH+fMxHZP4Wjc7y4BhrCcMow2RwULyXJE5PELpRL3qCvSi2cAd
	 F+4myHWRnVLMIX8T+cRjYl+iBwQGfM4QSfOgdIE0Rjz/S2ebl3K1PkrE1Ob5Xt+xUlD7A
	 mpKN4JLZLnirfoEw5JC+21N3p6oY1bB24Yev3/CP9BbdLJ+TTf2lNbKMJjkw556URA2OJ
	 PXTWUU9omMupeLyefzTOcd4XMQO/pYucve+JnW8AHIp9fXaCY6p5IVhgAmsd9vvj7/68q
	 nahVgFKNMxvMcKMETF6xlAMLFKx3BMG6v8x2wzWrLaI3GxAU9F5yJwV00N46Wy5zCjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kqZq1YYwQkYC7dkan7WwaLswBP2yR0jOEAji1qKkZaY=;
	b=VwSh9jWb3wTBm74BpVXfg2zZ5HJ+rbVLhWzXoSltFrZ9RwuW9jXr7UgBXmnzmLNIaDvY
	 VZRTfbps5gTk5H1ybhRFtNxgJ8CifnyeTA40l8Ser9o/eAx8h8otCOkeSk5YggqTuItw4
	 H0Tq/TEtpcQgt0slzPTtIYC4txbdQcaIqszTwDgGwhNWHFoa3sQ6xnRKf4CqylPEo8zi0
	 Wy24t2mopB4GcvXBi78KUtZQoQ6MJz4u27zNSREGjQumwIgvFHDidSEXvZX1cRRPZcQGz
	 aN5PKkBzUM+SP0GC8/N3C3Qzk2V9kzU8PQP3bvnD9ngMN43dLQGHC7cz+9Xv8rB+QHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCeHj5Bt;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362EB606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362EB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCeHj5Bt
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1776505f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798055021; x=1798659821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqZq1YYwQkYC7dkan7WwaLswBP2yR0jOEAji1qKkZaY=;
        b=DCeHj5BtJ/OPr3zZfMSFhnjFl/W409BItv9F/TJWbYf+lvUGMolGU89dKlP2E+hd62
         HN6cq7h/J2LeLSZRAnFx/uiNLfA9ZjsE5Q1pqv6M+W+oMOEhOIaTga5SKWDl47PULX3F
         MYP1MrFTCems0Qp8+fNLt23GXCLA/qlvPrmMHup38skhDfhh++GyxfrB9UCs5XXWLOsp
         r5nYPdyL5pF+ZfwATMWt51wA980g+xR3HYRlI7DZbxgfVdb8MLq9eVw7y8UHPmSwxPXZ
         AHU+2ej1ZUTWKBjc87pOqNPyGiCZH3Xo2TC5oB7CYOlAArZcnpbVavlyiZs1f088BtiW
         bc2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798055021; x=1798659821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqZq1YYwQkYC7dkan7WwaLswBP2yR0jOEAji1qKkZaY=;
        b=ZOahExjLGXUuTumrorF3SIRNnS5AG/iZGPT77GkIhBeQa9iRmupyhcFG6jsF0BP/Dj
         lfgNCNT2ETZ08GDurWegKtEfrymrTtBD0I77hIaSwkfLUrjRYHr+v5mobgJ1rEmc85KU
         NAueSRD59R3hYXqu6Yi24L2e5MZSXSOVhuZt/KjrJvTGEapS1fQhMK/QQce921ww1O9z
         mGLGyLpyBpFi7XHKpZGrxNECnImdepMws7TMYjbp0sV4wigxLlF7ANrEX/YyQtxSI+OP
         daxlhKOEaM2DxaIq54mFw+RfQSRzz5AgBqAm1HlreuI2HdMl9Re5NC4CUuM+6JOwqHlt
         E7Ig==
X-Forwarded-Encrypted: i=1; AL+hErG2DHW8pGrgDJcKyLO0Zt3KXPvCle2yjAMui3p729LGhKDx1fl9LvvzU/f9bkl/PdASoIopmp9vZSx8tz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfArOYDsXTx28CcpVK+hZqojgfQ1IeDv8vmklEg1Ri1mXpX81J
	um1fikRRJoJrafoDeIlILi7otHGSOiWIDs5J/Jv3d945BzPDy1njS7Y=
X-Gm-Gg: AZFdTZc6GSmD4g/ws43v97oew5sa2heRTUTMU+UZC+4R6xESb54GzZZoeuKHwwbiO6p
	4CJA3kaGAJlwy9MhmeSN6UXgAbqgIvKJxTEW0jC4v5Yq2Sn5ieNCJGGxUMc2bnF4AziUFqb5nXc
	4KgzPZzoaQF3tdiT+QkOMzl5bHISywcfyws8fhlACuBSvTcaVl2E+UuYFXV77qMz4vL4mI55Kjp
	URm6yRLl5Q5OHjlEJ3R9PK/AuyQLqngejS65ouznMuRYATTHbh1mSHeDrveEpTckt8zyWDaYJc9
	AVwt1vfLBOFjaisBWJnaubWOdzuXlybM9qruJ2S3wzNBedAhZ747tA9cnWRNPR78onOkX90pa2c
	/NJfQixWCSIS1t2UUxdquMLtfB9ToiE52oe00t5gKh5NdxJqu6mPprHdgZUBefQEJZtcnODXMA4
	R8319wLnw7G6zo0O6bc3wrFQdHWgBUOn0YsXjWKoXw/CbhDFGaPcUVFdRp4q3Vg4loibiZylGvg
	W3z+vGVYVySDnntMBZ0RN4UCWdUlVCuMFnRiSk0LQ+nRoSJdNVKYaZ32YUoKOZngJs94MEiTI7Z
	UrGcgidFf+1JUlfIkn00w4r5Hgl7354WnvH5VqKkyXWCBV2XLw==
X-Received: by 2002:a05:6000:454e:b0:4ef:f7c7:a408 with SMTP id ffacd0b85a97d-4f005f070edmr8199556f8f.11.1798055021337;
        Wed, 23 Dec 2026 11:43:41 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm33030781f8f.57.2026.12.23.11.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:43:40 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: robin@protonic.nl,
	o.rempel@pengutronix.de,
	socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: kernel@pengutronix.de,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Wed, 23 Dec 2026 19:43:32 +0000
Message-ID: <20261223194332.3608401-1-tristan@talencesecurity.com>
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

j1939_ecu_unmap_all() removes ECUs from the address table but does
not cancel their address claim timer. If the 250 ms timer fires after
unmapping, j1939_ecu_timer_handler() re-maps the ECU into priv->ents[],
creating a stale reference that keeps priv and ndev pinned.  Repeated
interface creation and removal leaks network namespaces.

Cancel each ECU timer before unmapping so the reference held by
j1939_ecu_timer_start() is released synchronously.

Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/can/j1939/bus.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index eb9a3fd847f42..e66f82997b376 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -110,9 +110,12 @@ void j1939_ecu_unmap_all(struct j1939_priv *priv)
 	int i;
 
 	write_lock_bh(&priv->lock);
-	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
-		if (priv->ents[i].ecu)
+	for (i = 0; i < ARRAY_SIZE(priv->ents); i++) {
+		if (priv->ents[i].ecu) {
+			j1939_ecu_timer_cancel(priv->ents[i].ecu);
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
+		}
+	}
 	write_unlock_bh(&priv->lock);
 }
 
-- 
2.47.3

