Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682925;
	b=jhlBfo9UcwFYz2W9I0tB/alWcqpVxsfPg/t/hYnJ4KdqvncqXmhw4DL8SZynRZD6Yl8K
	 HKv8tJB17dmaAnjN0hw7xLuvb6hPpBKTWCsIeOBB+hZOROoao1jYDNoJacZp7M8J03LJK
	 /hJxwBWgK6ciGhwEzidFrouvmYyr/x/RAkai3NviirVZXhmS8k/NQCVOo5wpnArrnevLs
	 fqCq4bsODmfnlBVl33nXT6mDTHlt/iMRMYB5/6SK1Sw521aFGO6YSYEFI2A+lx3Uv0Z95
	 WWB9B+X99itph+xUQCvI37jlEO8rVwHOnB+SElexE3mIKuk9KscCA9ZuRQHxVpD6pZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7Y9FPinDjR42O3pcCcknLFXeUhW65Cf40O4AB3zYjOc=;
	b=120YCgOhl3VVomfginWT2VytMcCpX6xDE+dwLda2KOznX5+xqNbQ5q9Ac1qJVBlau0WX
	 mQvWA/kHA+BVTl0CLxV17MTryb0J+SXqaHq3Hc1Zvyh4NMzbisqj72SLkT3lxe4/Wh8LS
	 uqDK2Ga1xM0JUvT61M56J31wkI1pNcAw8M96+ZOAK/1mi1vfm8+KMZDF5ggV6D00Npq2Y
	 Da4VgKban8Jtqj8e3gbGL57/MXkZUvtyKvSAX9q7Z0kWGfD5dG5gjjm7iA3Yynn/DhWHC
	 iUdz7mvxJhfDftRC10Vp7UZH26oLUngVZuDr1EfgR/aJd/vEQFE813ILWEQVyrl+3iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyRUJwVG;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B349760A260C
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B349760A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyRUJwVG
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so11207795e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682923; x=1798287723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7Y9FPinDjR42O3pcCcknLFXeUhW65Cf40O4AB3zYjOc=;
        b=xyRUJwVGRNSAiPj14ib2JTQujeARHsn94jQqcWXxCdPO7B9Meatg+pjYAURiVyRmjP
         2BOgTG5bKx2nQRhca749I6eRRfXu3txUmZKCjfmp0DRNKuD+jAeo9m+Vhfxv8tW2/9+A
         yeL75OwyIQFMnugSjtejzHQgOOlvJzOuzxEk83lUTH4nJagGFP2fc1lmk9lB1ALaj1vO
         cKWIaulQhnh9HsSvx9RDskW9FffOpgyr1hO4Lm9d8VoIj96Tr8Zo6BvVswsNwCkNDjRY
         7GqCv4rQ/3zEOwzUZJ17JsnwoAPYdw88+xmGyQvNpfEWMSxRbfuJ89cChFb9h1J7X0Yf
         eQWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682923; x=1798287723;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Y9FPinDjR42O3pcCcknLFXeUhW65Cf40O4AB3zYjOc=;
        b=EykbbZ8bB0DFs4ihme1RcaM7leBIUZ1TWPGwAI9dFISRSBjZ18jG/21PEgTNoLu0GU
         zDKKbXQyJqlUzv66odeiAaJ3WyIva9sMFEFxzFdbHb1uKILEKtadfOMKN8uBe6jlg/XG
         LJ/C/aizrhga1I88CTJwMbJdlLqig1Sp+mK/sT/7B+s2W/uSZbx4yHTGZ8gCn6pC9A9P
         pc6v4KzTKuKlL5tLj+CVztwWySlCOSqWhehD7pJW+/tOlMsNIOGpMeWBkYxZjsvz0JHF
         o7LiTHtbxXtcGtz8fKgoVhNqiOkjpjjvVS7T/S8RGFbX4G7NHKRjhapA+NnWglWwRF1d
         VUCg==
X-Forwarded-Encrypted: i=1; AL+hErGX0oRjOC0JjcEXjk9OGwuTKe2p+/SnqsNn0J1UV7cAPm0AibeeWmzGWriT6Bz+W7ve78e7dET93MFUQwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8Ype5uOJa8t2Iu1diO+oGtzBj7rkFM4JfYNVc0ZyAqvem19Ti
	YbK4/tZxy//V9Y7rhVcU+SRm9WU3KFDzKKjpCfCl+OoQeYiMxxMlrMU=
X-Gm-Gg: AZFdTZfhNxrS57ylqsRt0h8t2GO4WvBlTQQsFwJPsmQYC7AU7owgQJgA7EA8ghua+Dm
	k2bWHB10MwF8uHckmeNIQ2OYrgY7YP7/bEALjZ0veJID/DgiSaaE2uJPTrEGzxkaNJciZButghG
	WgC+7+LzRp9OaXWXVT1JF3h9L7LvESUGplDDjwwldzVYEnmzv+Iqjmz4vSgRQ6XGV70ziGjM2ZR
	A388pHDG6rI8+xPpXNG7SsQ71gOPOFLAC0cNX8gwnOqTYAhzyCYEuq0NnGM0NjFCOSil6mhjoKc
	wdgzM6vf1iDWMRbn5UTiWqKogkRMg/y7eLpQrkA6mZYlwQaTRFHWRejwKCmBjeH5t6dsUXTN/zU
	iSdCO75U8x+pbuv2cpEKADK/UCFYse8GqTQUankgK/PIdjv0gGbDvykEuyMkabOReIaENyNeLeH
	BgyP688DrTt86z0hp+mRBokRM7sU5D0qU+f39GZGzJ8gHPyH4y3uO9n5h/hmmEHnGt3ms8qYlx2
	MF5HwU6nQp96CVQ6AM5gK3vjJOekoRZxjGrDlIGPY0eWciZPpL8sSsOUWjB2WO0jeU5/jXMJLQS
	0cm+Dh99sKbPdMUAi21hwMQBps1a8hmJYLPrj3lQU3QTKC5Jb0c+gkHcJqYOX40Jba4R/rOqDpN
	n/Me3htJF1QdbrWtMBPQoBDvNx4uC0pGVwCC6jOtZc1+Y5P/LXsdbHIhbh8mffGzDrA==
X-Received: by 2002:a05:600c:4e91:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bdb24eee71mr24583215e9.2.1797682923153;
        Sat, 19 Dec 2026 04:22:03 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:22:02 -0800 (PST)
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
Subject: [PATCH ath-next 7/7] wifi: ath9k: skip the old channel's noise floor on AR9271 fast changes
Date: Sat, 19 Dec 2026 14:21:45 +0200
Message-ID: <20261219122145.2089392-8-nerijus.bendziunas@gmail.com>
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

ath9k_hw_reset() reads the noise floor of the channel it is leaving,
three register reads on an AR9271 and each a WMI round trip. ath9k_htc
asks for a fast change only on off-channel hops, where there is no
calibration data and the reading only sets the channel's noisefloor.
On an AR9271 that value never changes the reported noise: the reading
is limited to -116 and ath9k_hw_getchan_noise() adds to the default
only above -112.

Skip the readout when a fast change is requested on an AR9271. Leaving
the operating channel no longer adds one sample to its history. The
arriving channel's noise floor is loaded as before, and other chips
are unchanged.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/hw.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/hw.c b/drivers/net/wireless/ath/ath9k/hw.c
index 4dd042b45e7b..8e8d3790aca2 100644
--- a/drivers/net/wireless/ath/ath9k/hw.c
+++ b/drivers/net/wireless/ath/ath9k/hw.c
@@ -1903,7 +1903,8 @@ int ath9k_hw_reset(struct ath_hw *ah, struct ath9k_channel *chan,
 	if (!ath9k_hw_setpower(ah, ATH9K_PM_AWAKE))
 		return -EIO;
 
-	if (ah->curchan && !ah->chip_fullsleep)
+	if (ah->curchan && !ah->chip_fullsleep &&
+	    !(fastcc && AR_SREV_9271(ah)))
 		ath9k_hw_getnf(ah, ah->curchan);
 
 	ah->caldata = caldata;
-- 
2.56.1

