Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525110;
	b=cndO/5gvYJn4Qq2fNb8zrIJd5M98JCUBtF2fbqZAF7ERG+WDnChrjnAK8I0gVRxsm7tl
	 Z1SLmR9SftdMKhV2D2UmznGPmiAW6BR/+2lWYEdOmWf0w6b8HjHmDEQHQUfGpWeq+mKjj
	 kfFUjf1Ym+FKFoqxaJP0S78L9FUPCA5NnJfxOyLYAFqbr5rDYGSB1av9Nd3zLRdlLgeJJ
	 lew2crtOJyUyJcFjyycIr+VChbIEGY3dTdJLIQCmQwsrifOFtpw16DLUDalv3VthJss+Z
	 AYpP6fesX2yzNyi+sFpSwUZikvF27p8N8yLaEMSECY1VzZGDDTh+bOpFBExdOk9Vvqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=718XuSCfqAYL1wnTQa7lkhkuJptQxVyC9ASF1pgd45E=;
	b=zqSQrTJu7+L/2C2RvGqRChwMx/8r9rJHXBdMv3EK83Vk2VGj0BJgK1XN/RQgkNuAWuxc
	 6mpo6Q/keb8cSaJE9hUne2duXnxj1eHBLDlH0J+odwm6rualnfMC1ByE2u7pBgCMsS/m6
	 d/8BxL779NlGv5CjxfYIVCtyS+R3jgWcnZbeeK8wIb1k1C5J2CqX4Uiu1Pq+2t2oOM7pM
	 /1SNdIZTTmqrxYD7B9IxVJUvq5oqEdRCemOHMfIgt9MEAYExr8NZ7PJ0OhOR/Jkthqt5G
	 9wa6pc0Dh0s4g/e/HRTPxTFzE5gRlTZwH04+mPAJ64yXiXlZzsLO5dqelakl/PDBeyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0KxIFMV;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E300606A680
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E300606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0KxIFMV
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf7625cso2765223eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525109; x=1797129909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=718XuSCfqAYL1wnTQa7lkhkuJptQxVyC9ASF1pgd45E=;
        b=K0KxIFMVC14xS6cmMcnwnVcdn7BCXbdaVxO3q/I8x3bcjzFIqPNowBftwPbD56uj9f
         VbAGdWx9VCPK2H+nklMFnaiNamOh6RJ/gtMojFyqyRGmKfGk9rX7NN4soZZNazvq0mdd
         VoFFY8AO78/ITDuDrnG6UH7+WbXaCp2k7fjgPznKwvtT8coUCuhXH+k0ysT/jkPk7a04
         tI4OLveXwwtJOP6YSZhmgHfNfDR0X7XNVYMxjIAAbZuMcCdBtH6Po39EbFydJ4SF01Rg
         GdABw0ZvzL0D4YJjrhUzqc5QiN6zr8/5YadqV4ktThM9F5lS27jFGiGzyrlDpmTcJP7k
         B/3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525109; x=1797129909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=718XuSCfqAYL1wnTQa7lkhkuJptQxVyC9ASF1pgd45E=;
        b=B6Cv+EdwQ0UVgiQyr8+7m45f2S6p9o9p9GwsTGIL+mSx/S7RL8iPbuwO9Bm6IGEJF+
         j/gR+SLzZbGFPid154Wnst3zVuVlSZZbT7hTEriJKh/hEuRAvmnHPw2f1I8qCCuJ8QYS
         JpoYqzKMOpeEbIJ127DDXOwH4QIUDCD30VKmzFhEiFFJAi0gL20bavtgsBcnMHFyqPzz
         heJMBxr0HSYOD5LP8TAZEfnPfuyinyJU5QhRrR+UKSbotcW3HVs59qBhAwKsb/mIjlBC
         fZzWYUsD/fsXah8Fr8ViP15vCQgVhCYCdEEutr6aQSQ9zG2pQrEkWCKtitZrQQpf23zY
         kiQg==
X-Forwarded-Encrypted: i=1; AL+hErGC7TnhvSJbNROtxRiQzFbgNxwvJl2f91aake7y0vYUZGkO1V3Dm9POJI7pryopnHZPeQGNJvV2hzO6O5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDBnKd5BoZHCg/qJ2dPx59nErPTN1k+QWpGdQXNpDNA7H0wDV0
	S2fLBKpVU9xIuDVZGmlUAzq4C1yle5scgJRSEnpGiPrZ5LtiTIEGTm2X
X-Gm-Gg: AZFdTZeMI6jjxY1n26s/AeZX5tooN9slfNw/cDznJ78oW9uEO9lHgxLR/+fddp6gZpt
	m8cSyeAhlKn7Ani2t++d10D59eXq4BYyspL9z4w2+DxbMzOnGwv36fFtwcqtGkA7eLjIrU9U8Ux
	jtRTg6mT2dlfQJkFDNNxcfArud2YaonLBCPU3U37dhXf6cIokeBztutePpt6vTW0FEr2FGt91Np
	v63Q8WrsBFgky0e4UY4Z1rBlcAc5UcQafYI+2ZQzBMXmu5AFLjqMsm2JwRUN2FHZ+/k+La6XwkX
	H5ZdwYIiJtxrw5el6d7t7EbFaTDLLBu/bovqnNHdBM3PxVPy1APl5MThG1hguG1vB+adoJIbuIB
	G3M1bxNOpddSPxh3ckbg65q11L55DLeqE7Fxdfmaoge9FibjlPNKA8V1pMtfKzuH8iXHY1maPOm
	hJW3c/T4LkK6FlIPXZwYkF34+gSp1jsdHLQ2DxW2dWMCCEFnlIiAXuxmodVeixXAM45dwibk+9p
	j+jLunfRxLjaZSDv0nzJJSkeJbD3frUOb2UOuperTTR0j+mEW+DDgsxbXlv7zxVmAdj6VpJh/+8
	QBpx9ORP9PvP7TBmvKjifxkYu8osSmN788b/DbqkgMPj66xPtwB4vE452Ci3VR3u/g2cXnVjz/2
	0CTWNB7w2NjarF0dZFdiFb7QtXOFPm5EvBExkCyucv48jNOwcsmR+Ol+i0C85ec8cwH+ZtW5ATK
	WNChkHY+kj9fQaDPDHhUeGhbI=
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr6873161eec.41.1796525109326;
        Sat, 05 Dec 2026 18:45:09 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:08 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 02/12] usb: apple-mfi-fastcharge: Use pm_runtime_resume_and_get()
Date: Sat,  5 Dec 2026 18:44:46 -0800
Message-ID: <f18e16556ca8f533f4455443b5e9e24089095bc6.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

Replace pm_runtime_get_sync() with pm_runtime_resume_and_get(), which
handles the pm_runtime_put_noidle() on error internally.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 133dde848dd1..81138e9df9ad 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -119,11 +119,9 @@ static int apple_mfi_fc_set_property(struct power_supply *psy,
 
 	dev_dbg(&mfi->udev->dev, "prop: %d\n", psp);
 
-	ret = pm_runtime_get_sync(&mfi->udev->dev);
-	if (ret < 0) {
-		pm_runtime_put_noidle(&mfi->udev->dev);
+	ret = pm_runtime_resume_and_get(&mfi->udev->dev);
+	if (ret)
 		return ret;
-	}
 
 	switch (psp) {
 	case POWER_SUPPLY_PROP_CHARGE_TYPE:
-- 
2.56.1

