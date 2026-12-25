Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201584;
	b=USielwBQCBseMgu4bRAKs0OwdR/MMLnqSURKsDgwgRgXEl5ybQPVdaEFW/y8Gi0ngjmd
	 GKZfwusvcrCTR7iyPVKh3ooWSs5s8BEcCTNR8Xg2Vf1Z4RVTNG+B/wrV/mMMpt7BD/Hoj
	 jcJT/JqhmnbsEAzM1c9r/GX8HX+0UW1e8ORFDq53TkqmcB/XEefmjPTA/0XW9gOCs2fIH
	 VbIggvzTvW1deBJsIaEsjn3LUx0F5zjNfHCJhR6TAzgk6Ls5hJIG2AY6Z2bqDFq2yFFYR
	 yBeu3Nc+35L7QLON1kEnC84i+ggHHMcC35NTjk0jWTMt30ezWoieIRevfkSvO75CgRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AwLlgvHNtVgy1roIWHM4USYLEsWDJupy6dBudrTa+3g=;
	b=kK+HbjviraRoTgZ/TRaJxDkjiMR6FqN9IVPEKxzDOhSZEG6blbRisV10z0rww1ANTVhy
	 2nymrpWjl0mCdp5Su74n0RlSRNEin1IAsoiFgSv8ThUNAnfdhEZQ++jfTXJsn4iGV5aUW
	 fDQfMse5StOygMAF2vSD24HU/SK+dIrnD86Nkm2dPNIfLiNZHPgMa7Fl0YN7WffLmQ3Ol
	 jFnPPGq18VxILteVyNhNJqcsj0HEn1z0lywAYxiWhN4nStaqqaXL/Obf2E27L0MAH6RN3
	 f5p4dZG2rJZ05I77fS7OjBIgSlipxhmuyUCUaiFR12rVhfaKZlanCHnltvSDYCkeMrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg8fUFSV;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37057606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37057606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg8fUFSV
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f738ca2c22so22513995ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201583; x=1798806383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwLlgvHNtVgy1roIWHM4USYLEsWDJupy6dBudrTa+3g=;
        b=bg8fUFSVY+oSQ9nfXs/COh/XNBknMQQubwpKePbappMk5KBFjsMd99M7qEKV8IN8uM
         ZNPWtm63TLq+cdwnEMSdUsixs5/qqgNnWTqWRZllPPdt9zXHiYZyGKjv5QKKfJRMxYcZ
         DpunuQRQkJlxjtWau4d8BduiNDD78Oieh4AGsUgAj5FHxhE0sAYbueZGtkMBUjQ8n1fb
         cBYgqU1C3nVPVkaO0ELU6UGi7Bu4sXjBqV2LCS3EIRNNNJCzPAq8Q+DnBUSVqG4rutrJ
         MkhjUbT82yowi7UXSisEikaIhU5loQfw8ZqvjHkloos8uxn6ecI00IxPDA5duUn8UctP
         l8Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201583; x=1798806383;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwLlgvHNtVgy1roIWHM4USYLEsWDJupy6dBudrTa+3g=;
        b=bm5HgtIy3fvwWOgkydM626WAr1vJbZkDFZJmGeWK3t36CjwP2HZuxHY2OjJ/EOE7mo
         4noyzMyUEcErkX1HHw0G94Ds5XliRM+yF/l2y6djBUOo7+C7W7vhWKoPv6ILIXvIr+KG
         6kHhLeqsNO2wIqaqo45nPwl3BTFAiWaSADK11G9RI/vZfM1Uly0o24wFxR9oQakx8oEx
         Y9mT0LLvH7NBVl4DWLeCQzYOv8E49MPHMPkFgdgexgqAPzE5czqtMIQ5BXviJS4vMQuM
         uNMVjwU7I66AOY3b9pJzko1zJj1tDrAKUMBgmSAzOT9OO3FbdFlF2G1pvE2vm3FljJS6
         8csw==
X-Forwarded-Encrypted: i=1; AL+hErFs0hZcP4l7xoT6Ybrf4YrL9Ds4wfxQyzd09FQr6wc9zAXnMlTqvnBwcpWxq2bnabEVE8e7ENTet2UKDGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/AG5zujGIizK5euA/THiVwFWhmNxuEQa/wESCMY1AK8DT9um7
	RrUu3x2BLCW0+tg4l7XLEFDqFj8AlYZmaP4KBraIijZpzRK6OIkAbPTG
X-Gm-Gg: AZFdTZcBnrNwb9NBUQBcKltrcH4EN8carknA7B++9FXfMod3Un/P1XeJJK3az0uTZM0
	Ho8ttwT7SxddBvbnsBeRwbVpdXbxPADPO8BgaxLeP05klGOATihGAiiYL7/eZCAwgJGtKVq4Yat
	2FpB+1apGKKiZInOvObGHAz88Fhv1xjIMU0yTc36K+jTxK4CocTO8snoFTdttbSX8WbBJlzaiE5
	nswDAwR9ylp5D23fQk6VHyWjfE/xV3w0d5ylepTY5A/l7Tq8l9WgRcd1iRFGERzSgryFfDo6wAy
	OoKRS0tXaUUR6bt4bohf50IrqABBdWQjkf7f3iOWcnPNVVlje7rcRX4yey8fP/zV2EHy0DHVsys
	R9J+rcZsUh/4Pz8WzMUSCUGlt2MKovNaPWJ5S5/rgmS6XmB40osM1DxzISU6oI/UUPJvjsjXkUh
	WjYWWQgdJHN76aOmvSSY2iqIdfSD6pPrS5dexVpB4QIz5NHaaNj37aMuNWzyJKIa5LnR190GK9X
	By9wB1ODXTtkx2Z4THTBOOFSZ9YVwN4yr3OLns569yF5v5uqe4f8lUcqsNp/3m/7VP6ylwnoQ7R
	OnGuhOS/TCOtIB5BCtJnTrh2IIap0UN2nW8gQK6aTY4WZ4WD82JIrExvENCgjUPhQxE=
X-Received: by 2002:a17:903:98d:b0:2e2:e3aa:7a35 with SMTP id d9443c01a7336-2f7723259fdmr101513975ad.36.1798201583526;
        Fri, 25 Dec 2026 04:26:23 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm14951060b3a.8.2026.12.25.04.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:26:23 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] usb: typec: hd3ss3220: put role switch on probe error
Date: Fri, 25 Dec 2026 19:26:16 +0700
Message-Id: <20261225122617.918250-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

hd3ss3220_probe() acquires hd3ss3220->role_sw before looking up the
optional vbus regulator and ID GPIO IRQ. If any of those lookups or the
IRQ request fails, the error paths jump to err_put_fwnode and leak the
role switch reference.

Jump to err_put_role instead so hd3ss3220->role_sw is released on those
error paths.

Fixes: f8d2bf7c0c5d ("usb: typec: hd3ss3220: Enable VBUS based on ID pin state")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/typec/hd3ss3220.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/hd3ss3220.c b/drivers/usb/typec/hd3ss3220.c
index e8b93da9f491..baa2d44a5c12 100644
--- a/drivers/usb/typec/hd3ss3220.c
+++ b/drivers/usb/typec/hd3ss3220.c
@@ -453,7 +453,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
 	if (IS_ERR(vbus) && vbus != ERR_PTR(-ENODEV)) {
 		ret = PTR_ERR(vbus);
 		dev_err(hd3ss3220->dev, "failed to get vbus: %d", ret);
-		goto err_put_fwnode;
+		goto err_put_role;
 	}
 
 	hd3ss3220->vbus = (vbus == ERR_PTR(-ENODEV) ? NULL : vbus);
@@ -464,7 +464,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
 							      GPIOD_IN);
 		if (IS_ERR(hd3ss3220->id_gpiod)) {
 			ret = PTR_ERR(hd3ss3220->id_gpiod);
-			goto err_put_fwnode;
+			goto err_put_role;
 		}
 	}
 
@@ -475,7 +475,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
 			dev_err(hd3ss3220->dev,
 				"failed to get ID gpio: %d\n",
 				hd3ss3220->id_irq);
-			goto err_put_fwnode;
+			goto err_put_role;
 		}
 
 		ret = devm_request_threaded_irq(hd3ss3220->dev,
@@ -485,7 +485,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
 						IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
 						dev_name(hd3ss3220->dev), hd3ss3220);
 		if (ret < 0)
-			goto err_put_fwnode;
+			goto err_put_role;
 	}
 
 	typec_cap.prefer_role = TYPEC_NO_PREFERRED_ROLE;
-- 
2.25.1

