Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017380;
	b=vTErcYSOgM3RlFtpHhJciBmik61fq76tW4WaGQBrMLT1yqqz67jhJpJRtn8Y8NzwkHAN
	 lboRdUi6oa+hdIPWQ+AkdejzWpZbJiIfJlLDT4O28dZ957Azb94W8b+5I7DWZt65xl1Hr
	 Pp349//02wkKJtU01CsjkwS3vucK1sjTC/NHTS4OgQXvzxqYC3/XtHg7eQMod6rVd+KXJ
	 9l8mW5kb+KwDz7zBS/O6sFMKLaP+LrwxqBtIUK/qgoOCv7q+7BH5w97TokYnGXQv986Kv
	 9fXEonX0B3Tyi3ts3C5u/18CK4OCUgWVa2Q12D1K4iBSqg0hNFVNgC/Zj0IQUdtlKBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KUpXpzdASVPiR/wSVOilTRMmcJG2SWQrnonDd92R0+E=;
	b=BEXJMbJR4tbA22IQ/3e0iZTiTYWjSA0OimsFNy0e13RUacXuibbAgxxyZIuo+UQuYVcX
	 T3K89bEmr2XJaIkpqyzCtTvn5fFoJvlyyy8k+9VKa16V+DnX6PjCou86EK3QlXBXPiBw8
	 Jml1YV3qeLtc3tis9aTQvhncEs1eRw4kOzyu+xiSTNdV7HbqUokQPmyqWbV6OcJFTbKNu
	 OuPcaTcOoAoCfE/yNBgXbCtdRgIwdPC9/071vOgLCmOCdAh7bBX82RHG3MEnCXCcSc28U
	 AqYgl1pQDdGEHEWC6yVqWWMFjoxX66CQTB/c1MjrwL/n94fM7w8mAUMN+Xc1gPe461g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DlYyylgk;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E8F606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E8F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DlYyylgk
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so4440520a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:42:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017378; x=1796622178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KUpXpzdASVPiR/wSVOilTRMmcJG2SWQrnonDd92R0+E=;
        b=DlYyylgk+3j5dPY2xUGVrQxj6YhbHupB2PSriPNQmu+eyg479IP3LmQDihaMSenX7U
         FlqOdXqBPkFBKB9n32V8YxKPfhhVI+45Zyfadc4pCRWzMThJyqOinKJ6sDvfHxvCGFfl
         +Mip0XYcssp3kgjUO0e3xzLBP5Oeo6JRwWAa8fSlioAhfamHnLr554ZtlKeJHGuVFLko
         cIoYuoOs1xObOxF+GAQhG1sUlEC31IOqgEG+gzJE/i0pl+B2E8QOaGcNxJyJq9qb0cie
         0SMo7BUlCfYytF6GnKyA1EKRzRkIsXhIthl0KWCoTWbaIhHNBA4jE1hZxVaGOlSD+6gA
         +QWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017378; x=1796622178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KUpXpzdASVPiR/wSVOilTRMmcJG2SWQrnonDd92R0+E=;
        b=PMxDwDTYoSMvyVTCgBgMysYY0yep8NcZ/4p23L4kWyiFyCyo17Wf2z6BzKRNYw7f1L
         GCTDz04/G1LqWCzsxS+OoJ65N6U99aaWC56W94wJ7BvHhvsm9uBtb8GIxP6JdEjkbW1B
         dPSV7Y9E4NoE7Bg4BXoZtP182KO0aZDIs0tvCDzpOK4yXK+lY/lMHhqu/Z3PDQOgqOaO
         8PWD7aOFXjjfXTrcQ6jJJyKW5SXnnXrcWYh8U1aJV5xtLE0inODgV9f+SaDEc3fFzpNb
         w/Leku+VW15iiqXYv8gi9wp81jXsW8h5Itu6cKvsGgSRp0V+yXXgYs3hIKWetGpBqP6R
         KWmQ==
X-Forwarded-Encrypted: i=1; AL+hErHlZby2XQB31HDq03Sp9BfmzbvIsKb8tKdcqgd9LvhE/maGKiY9kTt39pT2Ci014Qzt1RhnvkJTBoZLC0Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WeacXeCsih3rcTsrVX92xjqcL5eHFVuPaQ5vf7BTGjXLUpVxZ
	4yitoCfZ8Tct+ZfgAbtoIPlg8MyV1Iepr3d9PNqEHhY7SLsI2LmFOvNdA7kH2w==
X-Gm-Gg: AZFdTZdK/yNFb/kpAnoOI/bJFpO3GECA70uBIWzhOcSMMVqy++SIhwVLg/M09GPCF37
	wXygALkfpF1eokezoLTYiIZz3md+UIKKC7nqEFPMp2WHV6W2UZkSR7zisdg/x/mWj7kId2nnQAX
	du7mx3Yty+iZjXv1SnRRyShTeVJj8urrgRrYjXZEas+QhQzI9gER0Ngp3W4zRuEyh8mHLa2QXYn
	6GF/jfSOEYPCg3Fn4egXFV0XFc0ZK3O9/IPUprM1u8L77QKDjus4xvZPlKlQh0TlTBXW0A7Wo5W
	zV7lrCr8Vt4wy+rw3HntCBydnkRjUB/lV1SKLiZlm8M2p+wTqyd6XoIr0uVDnXG9wR6WxAu+L5h
	hsUco+40L5LD70G33cpv+1fZsHq1POSwMeAv04mFXs6Dvhu+xTjL/lV7aGb+28mbfqTFcpvZuOt
	WEfpL8tefdwJAmRBa8otQbMp3YP/dJBp/JoaNAz0/DkXi8ZU2fiRlPuAAggq/wK/1mFAG2QilBT
	q/Qnj3/m3+PO0bfXFLscfvQZU/hzJy9szejvoLMG1FE81boM4poGisFz3mfEk6u5yZZapw+RCkb
	YiqtOXoWF1ZWayIqiAIkZLN7N+fl1FaHgAFFgB4vdfJ6reOUPH9c8vrgpy/Tl1MFTBzFxQcAyZ3
	LJJz7WUWXlZ1eMsyE
X-Received: by 2002:a17:90b:2c86:b0:3ac:9c37:9430 with SMTP id 98e67ed59e1d1-3b41c9b2bbfmr32925039a91.21.1796017378218;
        Sun, 29 Nov 2026 21:42:58 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:56 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/8] Input: adi - use dev_warn() in adi_id_decode()
Date: Sun, 29 Nov 2026 21:42:43 -0800
Message-ID: <20261130054245.2215181-7-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
References: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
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

Convert the remaining printk(KERN_WARNING) calls in adi_id_decode() to
dev_warn() against the gameport device, dropping the manual driver name
prefix.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index 34febfc54ae3..6eb8dabda4e5 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -362,7 +362,8 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 		return;
 
 	if (adi->ret < (t = adi_get_bits(adi, 10))) {
-		printk(KERN_WARNING "adi: Short ID packet: reported: %d != read: %d\n", t, adi->ret);
+		dev_warn(dev, "Short ID packet: reported: %d != read: %d\n",
+			 t, adi->ret);
 		return;
 	}
 
@@ -373,7 +374,7 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 	adi->length = adi_get_bits(adi, 10);
 
 	if (adi->length >= ADI_MAX_LENGTH || adi->length < ADI_MIN_LENGTH) {
-		printk(KERN_WARNING "adi: Bad data packet length (%d).\n", adi->length);
+		dev_warn(dev, "Bad data packet length (%d).\n", adi->length);
 		adi->length = 0;
 		return;
 	}
@@ -382,7 +383,7 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 	adi->buttons = adi_get_bits(adi, 6);
 
 	if (adi_get_bits(adi, 6) != 8 && adi->hats) {
-		printk(KERN_WARNING "adi: Other than 8-dir POVs not supported yet.\n");
+		dev_warn(dev, "Other than 8-dir POVs not supported yet.\n");
 		adi->length = 0;
 		return;
 	}
@@ -411,7 +412,8 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 
 	t = 8 + adi->buttons + adi->axes10 * 10 + adi->axes8 * 8 + adi->hats * 4;
 	if (adi->length != t && adi->length != t + (t & 1)) {
-		printk(KERN_WARNING "adi: Expected length %d != data length %d\n", t, adi->length);
+		dev_warn(dev, "Expected length %d != data length %d\n",
+			 t, adi->length);
 		adi->length = 0;
 		return;
 	}
-- 
2.56.1.839.g22a8290db9-goog

