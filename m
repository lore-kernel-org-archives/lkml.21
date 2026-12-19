Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682917;
	b=UqxTdaD/tyiAeNVSUdAJznVPuiZ6odY4xm+yNsFZoxTgqL9I4nPmJ3YrgK0dnW6sVfoH
	 +sweNL5YRTVIOAuXb6NOkPF+oiuHMVB4H/JR7Jqdvdg/tFvOBEkfJvy7i/tGZ3lnK35C7
	 Cwzkak931DBQg0NQQVBg4GZ/yB6pnog3BN8VJ+WosM1EAI45MCyHXZcC50VlNi1v6Ywet
	 VZ+QBtYx8AyiXoc3jDMRO558dNQoWFPQPZ2Fbftn6LVoXRRdgbdaVVCbOSJrO+qDIgc0C
	 x+OeBCYKyABvu/bieRgtT7k3sIQyFPc9UGBzzV4o3+FkKhPMXkrjEI63x6KVl85v4MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tW+AOe8pRJASc5XhiP4t2nblTrxHepd63Dx55LM+yls=;
	b=f/cLp6s6c+K2F53zujwfCe5k1K3V+ly4h++FEudUlSnmopL8CpnF+WtVUIy44aYb/iAm
	 LxfGoU38skM2TBPkvXk+PteVDmzm6Brlb9ufTuYtlG2qCSVCCViiKZFNeNT+PS+SIs04N
	 wbHIf+BZThNQStzDIdCnt+kxyw+AtYCeIcjQ38FohiyUtijkChrFBT47eKlSMtA1KQrr3
	 zKHs2Qxz38rD+P6CPbpT5qtlCWl8NOZOxnyWos/fmBhVsgNDvRZD+nyCAFUqfUl5cEA4q
	 NpwDvW0JE/Xzp77aQdg+o1Jr0G1T0CFAb8AC2Bc2Yt6DS2Ey9C/sVPN0BRDs7RdYHqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmC59L8u;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08231606A339
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08231606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmC59L8u
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so28363665e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682915; x=1798287715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tW+AOe8pRJASc5XhiP4t2nblTrxHepd63Dx55LM+yls=;
        b=CmC59L8uGpRx4tDvptWx2rjizESZEjbUng/VwTFGGSABlA7UvwjngNi2DEq4+CNQvZ
         2B94tiRpVXndIhGK3ZPigGh8z77Yhnalvsh+rvgxrN5eO3cTTF8VbpB21bbPHMLI/bhl
         2Sw6BCt+yaSJdIaXJSGk/iitm7cQMmgbmFBniFrCH4lOrXb2isknuITpOq+NXLZmyj8e
         +u8sRo7EnR+iReQnT+a6OXq7w+fFfix/b96e0LKG+GYyfXZSU4a96gUpsvu/Mw8NIpg+
         kVij4i3fkW77Gglsb8EQQsY4cNRrPd5z8BmNzLlWVudGZc1BhmCxIk0FChJsFlG4HJt8
         JzxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682915; x=1798287715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tW+AOe8pRJASc5XhiP4t2nblTrxHepd63Dx55LM+yls=;
        b=KKWQpGi1ykCzZx3cezp0D23ZLkyOuJJaM6Dhvq1LHd8idMDMS9lnBRNtt1wuGE6qY6
         SKMX+iVRh3/Tc/lWespKoiPKScfXKzoaZ7K4DhJkln57Skct8auicmK749ku5uvZhXI+
         4fDq11+rzrWBBecBdFbjJt7B9E5HdiwavZN60/EaQryA6+sCcTdNgD45jdCjP/xcvmqS
         xT8zMEwWq79X3fgJvBCs+sLMpz/+IrkLo5sH+HppIwnUEH7hXxw/E+t5pFsunaSHkiuW
         AcPLVy2PaF/McWQh+XdFlLjrkDMn0st2cEZ8JABnUp+SKN4RzGrvPmxLUrgq9wpt7GyM
         juwg==
X-Forwarded-Encrypted: i=1; AL+hErFtK9KoN3CdcZqI0glMwTgYo3kjR4vVp5zwvkt1TSsW92pMQ+/vPIg592RAHZ6MCH2VcG3e+QPrORB57lA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXQQdbTMcIVMEpk7YfYvJ2Vav31LXh7w0zAov6vyXWQzGRf++T
	d18NrHlevZBHoSMnYFLJ/fv6Pwwnj7v+iX4mK1D+08+kFYnQc+j/d5E=
X-Gm-Gg: AZFdTZeuBEnYeADMh4znTKlUhqTVmt2YGO2CBILF5PRshWIE6+OMS7NxwRz0OAw6Ums
	zczmiX6fxRuM8taCcgMpEE8CGQzWa7vHmrEWyXXgWjypxxyojhqCiodA1BpWsQBwTkBrCNWqwt0
	K9tGjSJPUtmJy89mdNvD7H0UFVZpbR0L5U7yW6hqYKap+b/cMynW9UqTaxMa0vl/ODuu7UDE8HB
	4hHgplvHyaDG8CrhAkZJ3otZrOZLgklACfWdR5HzuhhmB4AFlXB3RxecDJ83+L5WUiB2RD7nqQv
	4Qc/UJHBm0zQjqtRT8752fx7p4VbLvSqrWKDDX+X50eSXuD4VsIZphFoofkN74OHHoP3x1mp7By
	cbeQAW1UZ8yJlyr9+H/5sKwN79uO31+4fiAsdJFqf9v16MVfM4Hs9Hm9grV0zg/9sHcENA0p2+C
	FkMYgG4UdTOg5RnmX3MXAKw9l7oKK4jpYLwaz3/BgFEtcoffPH2SyfTFYqpBQH/imYRBmMOAYon
	YPEKFN/vK+CuozFpI7r54Mdgm//UANxc/BS9JZvcRzGVJaFRZxOvsBMGxEMeZfvnZmriUxrtc33
	43pn0U3M/UE4LcBU7gd2CZ4BaIpcHsiRjAA4T77WL1MLitkj+mO6lPQQSJzBkg6sTHYo2HPkz5g
	QNBUrKJdvCCJjWnPajat7awd6c/H9iTEGr8/BVVTkOM1VwnC+llDbyfQy5cvkBD+z9g==
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdb28a92d4mr21615635e9.11.1797682915368;
        Sat, 19 Dec 2026 04:21:55 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:55 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 1/7] wifi: ath9k_htc: shut the tx cleanup timer down before the device is freed
Date: Sat, 19 Dec 2026 14:21:39 +0200
Message-ID: <20261219122145.2089392-2-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ath9k_htc_stop() deletes the tx cleanup timer under priv->mutex and
cancels the fatal work only after it drops the mutex. A fatal work that
is already waiting for the mutex in ath9k_htc_reset() then runs to its
end and arms the timer again. The timer re-arms itself, so it is still
pending on the stopped interface when the device is unplugged and
ath9k_htc_disconnect_device() frees the wmi and the ieee80211_hw.
Forcing that order on a kernel with debug objects gives:

[    6.465364] ODEBUG: free active (active state 0) object: 00000000ddc0b99b object type: timer_list hint: ath9k_htc_tx_cleanup_timer+0x0/0x1a0 [ath9k_htc]

Shut the timer down in ath9k_tx_cleanup(), which runs after the hw is
unregistered and before either is freed.

Fixes: 859c3ca1e460 ("ath9k_htc: Add a timer to cleanup WMI events")
Cc: stable@vger.kernel.org # 6.2+
Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
index 31ddbc1c7c03..f22a6c1bc417 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
@@ -828,7 +828,7 @@ int ath9k_tx_init(struct ath9k_htc_priv *priv)
 
 void ath9k_tx_cleanup(struct ath9k_htc_priv *priv)
 {
-
+	timer_shutdown_sync(&priv->tx.cleanup_timer);
 }
 
 bool ath9k_htc_txq_setup(struct ath9k_htc_priv *priv, int subtype)
-- 
2.56.1

