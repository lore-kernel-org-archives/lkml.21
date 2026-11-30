Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040318;
	b=JrOJN/M6f7P9eaTJLqTsCfJmYG+YsvbT1ZbLuFKqmOEAfRwPjtPRw/gp6Sksr7AXE0yl
	 +6wrXYb5hF1v1I0lVXC8Yq1nGNQtqD6l8FLF4gC9zCOwbqrzCOZN6pIHqNyrb1gQLXb2w
	 wmF2oB310/Al3lCEQIM/LB1A7XVvJwyvxXSCLNIdfN3+0AN00kmvPaglTxSuHnxbiZJXh
	 5goMtwRu9AU28FR+Psx10i256zC2gnhCgXo518x62qzeEdcah3OMJiL0/umA8iQS0SIcF
	 n7WhFy7G1wkuRM7baFxSXMicNmnwb+4lhQv/fUBAHKYzQ5auEsbWicJ0qA0/7qLe2vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TQx+M6UFg6SdxEXfFruo4L9caEjoQHVKx1Xb541gZBQ=;
	b=hkrS8MCYQ+AjF7HvHYoREnWKMShqGTNHKtdvV1UB6Gg+/VeTjunFi7+3FwJzgRuxBmYM
	 92v45OrrP/KiPCqzcrYh7XAC8I2YnJ04x7l1YT4JBF0WWto9uLrZasfThgaqSDUFtaEs8
	 +uSTuI8m6cL/m/kfmZ9Axdv/lIGAgHvYNwiplK5SOK6Ad3TU1fPUH5DGjIHLchNsBQG4n
	 C5mRodRx+rYtxN0iYOYbeIqDoMeDG2E0fzh/dDsrEBzZKLXpeUk3weyGH8ui7rLn8LrCa
	 xK+LtNzxvI1ooiCBeZe9xbS/Yws1RStg65tLv2e9feOMYVMBzpXXFFNDHvmWMUmJGRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOgNOvh9;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297F6606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297F6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOgNOvh9
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b59dfe466bso3014218c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040317; x=1796645117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TQx+M6UFg6SdxEXfFruo4L9caEjoQHVKx1Xb541gZBQ=;
        b=kOgNOvh9RGkasq9IHcbbhmOjs2mek7tRkWTYchcAUICl1lW7o2cPTZkzODJ9BQQJaY
         86fSQQxiILTp/X1LcAZET76hbbhOtl2/oPrMQIdv0asqEvy5Xy2kUDmCMwEc6PIFr4+i
         bfb8H4OkoZogGXH3wxjlF6Vatf2mHkJmBv+ymbJFXMi6dDYXSBSz31VBAZOS4MOdrdPN
         8BYVdH0XVq5dWzl0P4UnwvPC83B3ru+7vpGKfMsMGJdYwVUZyY8/BxeTCNG96fvTtd//
         2o7UGEthekzbWdRIbXVVEHgNZIenDxtLrUobFw15tw7pZZPKGxjbccunKAywj0ZEiO5Q
         Gh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040317; x=1796645117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQx+M6UFg6SdxEXfFruo4L9caEjoQHVKx1Xb541gZBQ=;
        b=mE8kmIbQdWcXmbIE5PyRVqCegx4CEmQJY/3d1IRyf1wozomtMD1lyyA2+OGYcNtiRZ
         NFBzy7kHQn1VETDWyLRr4EnJ1+VE8m88ok2ynVDGKjBTrfowsZArnC2PMkfh8AB1bHef
         TOdbVcz2ePdDngMOiGE4f9J4otI8oHvU/hNqPLhnS6eCjpfnygswWETVe9cUWOYLn0ev
         j173GWc/cJegggn3NrQkxb9AeZa9wNxAAhLgXp/K+jcZ/LPLd0xSiKhD+vZxYIA/Mm5F
         8D2P1DfFqMMioRfelRSVpEWXG0kLgy6iYNQ+9toayTlUSs1Fn36OrDFUsT6cSvfD1Hm2
         Un5Q==
X-Forwarded-Encrypted: i=1; AL+hErH/8QxWjTVbHA7C15DkfjP1D2WSLCTGmieRMBYyGTgG+VT+crc1r3cHXhuLQPBfNX/rHKxYeI78ijAq/7I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XIS+YIHNmFDTr8cbGM7vKtX+a/nI0tfmZ0ww22wAHV+xxCQU0
	rGWQ3OdAKJs73lxy0gUFf9P61lIQnAUv08k3BCC2TzQPfpRfgMW/aa9g1rU2uQ==
X-Gm-Gg: AZFdTZdL6fvHS3Rh6DMA7gXxHwL1ug3oive15tFxKSdZQ5C+4k42cjGEqIWaPJ3GUN1
	XFLnM0cI6RuYnaSSTwozMYOOpMHZdaDE9kKN5kfvnBvOoICJLvMOtFwtBnPt/mNHzouICym5vTi
	i5BtX/NUtueiuG0lDuBiXYtvqlL+sE3FMg3bb2WS01qJA2zJD302xMM+XI3drA4G3cJbm6GnjfR
	so2Zii/4PlDkbU5VformTTvJr78rNIJ/ABKfHTne8fpID4fCNbnzihUJpjqPsXZI6UB9uLMi62N
	jVa7gaHLlYKRLGrPl9GgfEIC4KjQ1nW4dw0eEucf8Dxn/YwM27xi7/xG7rn2CBUfnjpx+CXZjJj
	QXn6lYKfUQmOwTQx2XjCooUiL3ytK/l97/Nz8/KpnX3IRIWePlZlHl7n6tQEA4xK3C6a7FFnH1J
	PtZ3nEBH70ifGzMzjVYN8EsxZdoQqNStNLXb4mw8hmyN8vCvpLTG560nBzC4WXVv9MYbkksI27m
	jAb+0mBaSMPhqsNvvXdSI4DkAEJKiA2MrgD4avT9g0Dc7+zyRYlMfsAdg2nkkni9l0RpxlBl92+
	vhyyxTyh9CgkjTSpR6W5bo2COwq+XgkWOr6pKqMJymWvwmDP4EagmTZz636fZ97s6OnU
X-Received: by 2002:a05:7022:3c14:b0:16f:c9db:c5af with SMTP id a92af1059eb24-1b5568a16c2mr27543264c88.11.1796040317062;
        Mon, 30 Nov 2026 04:05:17 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm95149881c88.5.2026.11.30.04.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:05:16 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: rt1719: unregister the port on probe error
Date: Mon, 30 Nov 2026 19:05:11 +0700
Message-Id: <20261130120511.2139502-1-congnt264@gmail.com>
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

If rt1719_init_attach_state() or rt1719_irq_init() fails, the probe
error path puts the role switch but never unregisters the typec port,
or a partner that rt1719_init_attach_state() may have registered.

Unregister the partner and the port in the error path.

Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/typec/rt1719.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/rt1719.c b/drivers/usb/typec/rt1719.c
index 354ecb25e976..6e1049167188 100644
--- a/drivers/usb/typec/rt1719.c
+++ b/drivers/usb/typec/rt1719.c
@@ -902,13 +902,13 @@ static int rt1719_probe(struct i2c_client *i2c)
 	ret = rt1719_init_attach_state(data);
 	if (ret) {
 		dev_err(&i2c->dev, "Failed to init attach state (%d)\n", ret);
-		goto err_role_put;
+		goto err_unreg_port;
 	}
 
 	ret = rt1719_irq_init(data);
 	if (ret) {
 		dev_err(&i2c->dev, "Failed to init irq\n");
-		goto err_role_put;
+		goto err_unreg_port;
 	}
 
 	fwnode_handle_put(fwnode);
@@ -917,6 +917,9 @@ static int rt1719_probe(struct i2c_client *i2c)
 
 	return 0;
 
+err_unreg_port:
+	typec_unregister_partner(data->partner);
+	typec_unregister_port(data->port);
 err_role_put:
 	usb_role_switch_put(data->role_sw);
 err_fwnode_put:
-- 
2.25.1

