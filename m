Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682924;
	b=pg83urLrP50G0HadjkncnOxz+guXAP7ehrzfUJ2repGqKWrEQl5nFVT9Xe7ueBJJVDpe
	 R2DlNgYRzX7aNxdwBPQkL6nGQZzpIW0A7kiU1g5cw/HxNVwh1THY2D8aoCiAHgo4hS8Ek
	 e89U/m/Pn5AtC7jWOjKA6DZ690M4nc3aJ7r7UnH05mGILzz3mk944ZKeV0vOBRQiE2FyR
	 dEAni0VfeywkfeGVtmlzRGixASfMcDrEti8TlMGENAp//uFOoXKXA7etvNxfnCqBJuRra
	 uZYype4qKBFnSAGZQSVqYsusdTXAMLFxryKee8ZkoRnYNlNnyH2TNbcwrXIubjdrFig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=J3qlvwBI7p5L5PTbEL9HBnChmDDwu7BnTIuZAlm+vpM=;
	b=OydTG7h7NAjfVvSPmQDK5rcHp+xMXJs5Rq8wYpZUkl6qeLIM5CmE+FGtY/QTGiNTM19Q
	 plHrws0T3ADobX5xPu2PNRiXI58y7eTptzLiBxb4Ct34AHDSLYBLjzgdSZc0ZrrH3LWJU
	 652R0n9g4qC9ED1pUYgxrH0PIyPUUKdw2xktV2N+xyhp2kQpRqj7fwQADQQFguQ4ykvU/
	 2G9L08c72U52PaZ7ZjVhC36BCnKO0bt+JthMNPTs7dxjjU1jP2O8xzvEubgFKqxbO0mfH
	 k3EaTGW3gR4X2a6G62yYJVdgs68awe5s9h95joB3EsZZILKK3Jv8vhEul9Royq5bK8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y/3Zn2yl";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7D160A2602
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7D160A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/3Zn2yl
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so1639709f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682922; x=1798287722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J3qlvwBI7p5L5PTbEL9HBnChmDDwu7BnTIuZAlm+vpM=;
        b=Y/3Zn2ylGkrxLX9mXjsY8bH64kAlHIN5F/uytvThbuSvl2MzoTgSq8YWG8Sn9DjJEo
         SydmwQTlk6uNxyYRQ7y25uNK4J/2Guw07RfJo3mlNdKJ2JaV/hbqcwDcUUk+JwSleAKe
         zA4rA6RIL5NIRlJKeTU0tBaOqnekfIJErX3e5Mbn+jz8zqq8tXrbJfEhgiwSP5pV198o
         0otoGf7vqwilIiUGtoq9wv1O2IgoOBlwEKpd/ChuDeAwzTcAk1rVtVS9rmZAClPz/PTx
         01BOxo+ySjTl5Lo6rXWHvwfj97UDBoMDkgHTqQMM91o0it2/5lkRz86JZ0/BbsDsmXVQ
         u90A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682922; x=1798287722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3qlvwBI7p5L5PTbEL9HBnChmDDwu7BnTIuZAlm+vpM=;
        b=TCkHxJkE60w0ZzpjJGZrLYKog1OXJ4pP6pPqlEGlQ0CYCTIEWtJEO7xywqzxlu9lVc
         UjV4kWjBQmrMszhL1roofGPVU4C2zlHcP8OQvs1+68YeFC67dUxBL+3nKhiOfXUhmWax
         1QkEBl149WLNqaPEaKG5mB8CuJ9L6ypXshIye7O3ETQ7UdrFH1TcjTj4HPgWiw0sQIAG
         Z3RXEG9AmZk/fy1+O91aYVRf1AS1ygTJh80YkoRZgAD5SaDwCTBpG5q/vPgPJ2R4PNHI
         sFb2lVLNvIuFrobmOMSuZHDfcIO0DX2h+Vfdma+IGAbN5+ADDcymLmiCKSH16Z2zdaKc
         hQxw==
X-Forwarded-Encrypted: i=1; AL+hErEbvOYhup8600YN08/kDH+5IZ2fUcqgLKU6KSK/482r2q1cgUkRRSsji3Xh7olTYXNEtOQTd9pt6k+jJe8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1FCgqj4i4g2Q3RbOySLmNXfyAaacajKcfMIhM1QNFht18ebAm
	09ogd8PCQA83FHXgAcXVti/4fQKCOTbzg/IIe5zUQaO+HAVacATlflQ=
X-Gm-Gg: AZFdTZcRpV8pog9+YsN4XVaCUiH/0Bd+2QOsh5QklWjLMXotxQkx/h9BTwpOt6uoHGV
	kuQs2+GeoPR2aZgXERBgmboiSecvYEdg/IeFGD03CK1O4+p6M165MNksBzDlpaIaQXHoUWEe1WC
	IIvc4A7lDZuzfAsLUbw5yEy3TxhPuXKdQibC4oOEjK0ywvGxrMQNFtxVfaLpk6vqq0lLSCebkGU
	q5wk4tYuwYkvRi0VtTekELcB/FgQQryQCE5G9BmMwzx89Ocv1GzLVTzOlUxoS9HP9X0XrL8bj0J
	8zrg/vKA1PNU23EurTO237SGsYpXWnJPCmtpyMhSyYfvEAhNUeKIYTsOwmFZJPIsH5Z/kX/NaqM
	5+JnL1VABjXdwo8N5Em1wFGtm1WcPHDOSiZaw+NbB8yPPD0j1fVkBsjE3xJVMPHW3R0xL+7DGk5
	UkZueDm8tftpxeBr0cwkzU1j0rDWW3+mK52bI52tRPDn8SwywAEeMq5oXt5rLO3L/j6lNZRm3Z1
	/SHCcMtePYgrSz4S0sxIl7PnYPa649BNbtkNV5gHORSQkbT0CfBRGLQnc0jWheByfaIdXRoRYJ5
	VOaU+2zUUtLruk6GgRV6mYyf9/lnkewNYXrKd0TCtG75DjGNtUEbyPtI/2Tr9CUYacvMWdCZShh
	Iek4XJ6pg+JxLcyh+E9xZeK2CDL9FVZmtgwzF1oRuB8MAfNnCi6hemQERkIr1ywnowmVq5H9Ex7
	C0/Sq9jwLSOcQ=
X-Received: by 2002:a05:600c:3b0e:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdb2890ba5mr22111785e9.10.1797682922116;
        Sat, 19 Dec 2026 04:22:02 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:22:01 -0800 (PST)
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
Subject: [PATCH ath-next 6/7] wifi: ath9k: batch the read-modify-writes of a channel change
Date: Sat, 19 Dec 2026 14:21:44 +0200
Message-ID: <20261219122145.2089392-7-nerijus.bendziunas@gmail.com>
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

ar5008_hw_set_delta_slope() and ath9k_hw_start_nfcal() each issue a run
of read-modify-writes on every channel change, and on the USB devices
each REG_RMW is a separate WMI command.

Wrap both runs in the RMW buffer so each goes out as one command. PCI
does not install the buffer callbacks and is unchanged.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/ar5008_phy.c | 2 ++
 drivers/net/wireless/ath/ath9k/calib.c      | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/ar5008_phy.c b/drivers/net/wireless/ath/ath9k/ar5008_phy.c
index 7a45f5f62826..af05dcf95a61 100644
--- a/drivers/net/wireless/ath/ath9k/ar5008_phy.c
+++ b/drivers/net/wireless/ath/ath9k/ar5008_phy.c
@@ -868,6 +868,7 @@ static void ar5008_hw_set_delta_slope(struct ath_hw *ah,
 	ath9k_hw_get_delta_slope_vals(ah, coef_scaled, &ds_coef_man,
 				      &ds_coef_exp);
 
+	ENABLE_REG_RMW_BUFFER(ah);
 	REG_RMW_FIELD(ah, AR_PHY_TIMING3,
 		      AR_PHY_TIMING3_DSC_MAN, ds_coef_man);
 	REG_RMW_FIELD(ah, AR_PHY_TIMING3,
@@ -882,6 +883,7 @@ static void ar5008_hw_set_delta_slope(struct ath_hw *ah,
 		      AR_PHY_HALFGI_DSC_MAN, ds_coef_man);
 	REG_RMW_FIELD(ah, AR_PHY_HALFGI,
 		      AR_PHY_HALFGI_DSC_EXP, ds_coef_exp);
+	REG_RMW_BUFFER_FLUSH(ah);
 }
 
 static bool ar5008_hw_rfbus_req(struct ath_hw *ah)
diff --git a/drivers/net/wireless/ath/ath9k/calib.c b/drivers/net/wireless/ath/ath9k/calib.c
index b4ab85bd7895..73c63ab32d53 100644
--- a/drivers/net/wireless/ath/ath9k/calib.c
+++ b/drivers/net/wireless/ath/ath9k/calib.c
@@ -224,6 +224,7 @@ void ath9k_hw_start_nfcal(struct ath_hw *ah, bool update)
 	if (ah->caldata)
 		set_bit(NFCAL_PENDING, &ah->caldata->cal_flags);
 
+	ENABLE_REG_RMW_BUFFER(ah);
 	REG_SET_BIT(ah, AR_PHY_AGC_CONTROL(ah),
 		    AR_PHY_AGC_CONTROL_ENABLE_NF);
 
@@ -235,6 +236,7 @@ void ath9k_hw_start_nfcal(struct ath_hw *ah, bool update)
 		    AR_PHY_AGC_CONTROL_NO_UPDATE_NF);
 
 	REG_SET_BIT(ah, AR_PHY_AGC_CONTROL(ah), AR_PHY_AGC_CONTROL_NF);
+	REG_RMW_BUFFER_FLUSH(ah);
 }
 
 int ath9k_hw_loadnf(struct ath_hw *ah, struct ath9k_channel *chan)
-- 
2.56.1

