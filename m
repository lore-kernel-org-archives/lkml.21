Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958010;
	b=DsFgJYAEBZnutOZUM5kEVfVoqQErePbRlv2gTxp9I1gaSDebV6HaHQRuZG9F3TQy9XMh
	 HeGL4hE2zxf1M9qiOnYG5GPD9zrKRK7unnm2OwtyF2Ycez+7lzob8KD/jx6r3aIyqPG/0
	 N2qHB2oD8oiMFzQMoyzdZg8icijjzT9+kLIyklxOQVR8QDtdUQXMWHIuOse1zoOn/JoRn
	 S9DNrBpWUIcZ4YPzFPQwA1vHruvGsxw/rhCJk9NNbI2+pgqohPFa8p6iDiDF0UCDuvMA2
	 SD/50m6Xnzz02bIebXzJdDJiW6qghdOj3DN4yhM9p8Z+b2v0sc7q/yn058m7ea1htlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vg0VKoyaC4aRi5wceddn0scopwSaKD0yfWGp9A1Vr04=;
	b=TzGDyLybhxxHfwWH6htKZ/SOJz22t+rhCCs8qdypEtLFfSIgKsIMIxzt0y2mbLaYM+XM
	 Z5JSKKtffjator1rDZq5lTnTyd/RPCoM9E8wDYcfhTsNpCze/tdSeu2m+PuPFNH6T/o5Y
	 hJ+dQwbQM8RQNx5d+y6FyMsBd/IZCBsNPqR9pAb0chSaGKqDjiTsdnhYhksMfhnDctQpI
	 BvBkSbiFxgwpYhzVAdBAmcsfht1sXrsq+HDqf+EL674YQBaP5WZepbyDCESDFfIDSi+pa
	 lEAMEO03MJNltI73jYdErMKtWV7LZQpaQbNLhvyZFlrhz4xxEF2wCydMzHUCpSSKx0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OSZHc4c;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970AD60A381B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970AD60A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OSZHc4c
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc48670258so64261a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958008; x=1797562808; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vg0VKoyaC4aRi5wceddn0scopwSaKD0yfWGp9A1Vr04=;
        b=0OSZHc4cREFlCK/1KmfU6HnlJwQvfgSvGnSPgWLADkxtDooG+FLyHG+mJRrjJX0KOV
         KQEvnr2iDiEtB9MS1bdPd5kYFdELgz3OoaMuM1D1Tm66I3VlDZVJ1tA47DclDCQo0967
         sM6utpXe+pg6lrJ9/8L9xACAGoYzWckyLMjMH8LGENSIYhNObj+9klC7yQq6QAIIzvJ9
         v4l7217cYCATT2xUbWgkQEvmGlISkig/x+fzCHrO7mhQeWhx1Mgoh52ZnSPq1z6lW2vZ
         lvxHW+NjszMzMQSaz3SgfmhvyQ/uS1i9Dq25mr5ZMgJBOp6q+MyXHaD7jBMraXdw1V51
         IJ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958008; x=1797562808;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vg0VKoyaC4aRi5wceddn0scopwSaKD0yfWGp9A1Vr04=;
        b=NKbkttTkgJG9Ey3GUpFRk/PxIlc7ayLNbLc+pU2lptnw1vUMRbtShs6V8+G83lliOA
         in1A9OHqJSF2xRF/oedKN1o5zjAq946VR/EGcqgqL1foO9RCwAX4JmNUhy43wPZ5TZmy
         aelIm9TtO0uEcupXGxVCB4MGBCkRpc28PyeVxxFyr6eEelmW21ZwDh+bm6qXZUyHjiYv
         IKdn4ljgRl/pKN9+rQSW9njzsXi1aW4aB5XpYIIasiJW7aPakCoABNgF2wQGuhQodzoT
         UsO2Kg6ZAkhYGIOZ6Xy23kJNyCCYgxiP52w9tiR3N03/a98IXzt0bZ9E/1weOUTjVNkV
         OzxA==
X-Forwarded-Encrypted: i=1; AL+hErHhOx6zFrUPKT93X6DtvIKg4zHY+K828/h7+5IgJA11FtfLIl/TwK9GzlycBN/rN2IDW5MpglbwiDczI7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkDJ1N8/xiXB6zmCmt3QIKXKVNwHPySGV/MO/Ffan/ecRvUttu
	Y/EqsT3GDA5WK1rdizjH5c5SCnN1CsixGZrDmZtvr4Z1LYktivfT9gv5Tg78DA==
X-Gm-Gg: AZFdTZf172G5Gw1BUzMLgvx23eZzNPAWSRU1Fodyu3H+uDpcYcUiyKNAz5G41WxpEHT
	eoxh6edeADLkfD3sdAz6/dI38vkqTfb4jNbkK6JFh+w3CT0vJsENg3r2IIulbAD2zI2wKmSAFmk
	1VJ5hYCVrnwU/dhTYy5OqezuGKeAidH/dPui24yPK/v9tOvOs0OkuWA/9ooeRKgTV/dSUo3z0ge
	RclAzDWy3d0MPcbUwlV1JKBUdlOlKPQo/31Jm1ywEipvsHTyCwQnvzUcb0/PcUOjHWctq4t+r4N
	B0e8bCVebyWpUI9dtW5Xz+LGmopq4xrwdhXDgGB/yHqYoCGrA2q3CJ3ZujZ+Kilk6/l1dl1oUzw
	x75c2Fp/M8fmsGNenlj+7vSZGoKxgboR1jKz7PMSAYDbatAETR0VmHY8u9cL3Ra6b30zyHAR31g
	dcoBQmGnmT2JWX+F2BKOa0Skm4epk4kzTnxYOUMq8BNlzsvhAzr+TxECceMSgjA8p4LnBefUM4M
	Qk3knyVEGLLYmfJM92H8dxrjdl16qpLz2GjUtZ7gT5WXnmoZAcubo3g9c/YK6x57u/K4jasqzhY
	JHXZqlRH9sZlSkijJNybtqV8y9xpGtzkRqrzt6tdWmmyYweTEda8k4H6GinZZb1cGZq0DshhjLy
	WvbMUzwI9e3p6RROEjUMq/2VewbCe
X-Received: by 2002:a17:907:ea3:b0:c55:908a:76ff with SMTP id a640c23a62f3a-c55d10eb809mr81988566b.4.1796958007914;
        Thu, 10 Dec 2026 19:00:07 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:07 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 37/44] HID: pidff: Refactor upload_effect
Date: Fri, 11 Dec 2026 03:59:10 +0100
Message-ID: <20261211025917.2662277-38-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index b611e1be23dd..980b124c8f4b 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1115,6 +1115,8 @@ static int pidff_upload_effect(struct input_dev *dev, struct ff_effect *new,
 			       struct ff_effect *old)
 {
 	struct pidff_device *pidff = dev->ff->private;
+	struct pidff_effect *effect = &pidff->effect[new->id];
+	struct pidff_usage *bl_ebi = &pidff->block_load[PID_EFFECT_BLOCK_INDEX];
 	const int type_id = pidff_get_effect_type_id(pidff, new);
 
 	if (!type_id) {
@@ -1122,7 +1124,7 @@ static int pidff_upload_effect(struct input_dev *dev, struct ff_effect *new,
 		return -EINVAL;
 	}
 
-	if (!pidff->effect_count)
+	if (!pidff_get_effect_cnt(pidff))
 		pidff_reset(pidff);
 
 	if (!old) {
@@ -1131,18 +1133,13 @@ static int pidff_upload_effect(struct input_dev *dev, struct ff_effect *new,
 		if (error)
 			return error;
 
-		pidff->effect_count++;
-		hid_dbg(pidff->hid, "current effect count: %d", pidff->effect_count);
-		pidff->effect[new->id].loop_count = 0;
-		pidff->effect[new->id].pid_id =
-			pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
+		pidff_inc_effect_cnt(pidff);
+		effect->loop_count = 0;
+		effect->pid_id = pidff_get(bl_ebi);
 	}
 
-	pidff->effect[new->id].is_infinite =
-		pidff_is_duration_infinite(new->replay.length);
-
-	pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->effect[new->id].pid_id;
+	effect->is_infinite = pidff_is_duration_infinite(new->replay.length);
+	pidff_set(bl_ebi, effect->pid_id);
 
 	PIDFF_SET_REPORT_IF_NEEDED(effect, new, old);
 	switch (new->type) {
-- 
2.56.1

