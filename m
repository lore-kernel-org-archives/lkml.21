Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575610;
	b=gI0QoUPAXWYVjPAQ/k+/1H4XcncDSEaHKfg3g+30EX7Ty0ppOdUpJXPFWcAabB14HAa6
	 dNWu/HBhlI3fvidQ9v5zKDI4TOF4HyK0VpnFimSzfMBMqT/2G4eArL8/szDwNMclN27xk
	 4tyEEQ+N2Ck+GCa9xNRTtLGwPbQi2+1d6FrBrPBdWes78JJWmn1tJ7TNEhn+8Y9sZhuen
	 0f5I2Bzx0WIifmk5jsudIA7EFZwyFZ7QMYRPsa4IPmiCnBvK2kzhKeTcaF5/E3FkAgTlJ
	 FVFU3omhIe2j1ZZEHnWFsouUGPPo9y3XHoCczx3xp8kZncZ+8laIXW2LUZrbmXqjZfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
	b=VrxkaIDau+NArAjU+cGf18juwedOAWI9KSZqiKOYdzNSWhtBZKafOEOylPuvd/Z4vGyq
	 nXZgdxYe8OJCv46/8/mBV1f9UokRptMn1b666g5YTCfExTAlGTPD2LK/BTUyKK061jrRH
	 g+UF0aE/r1NQwDa4DTborQLczRj640+VHg+UHkoPYy3U1+8DSLUdHdVDIQNJ5QBkQN0Zs
	 SzynBgl8GcuqOWw+C1dILOG3/CLxxkb8z4wwfn5MRtvgzlaZmwKqRBKQizinaY6l+90ft
	 mR3cajKrjS3EglperWNB9lTY4uvupwoEzVuE2rjHXb8kk2RPZKwV85u472Zp3TsfxFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg5D8rwn;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC401606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC401606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg5D8rwn
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6df5e315bd1so2692072eaf.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575608; x=1797180408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
        b=xg5D8rwnKko87GFB0pELiTyzOHGLBJzwQFnRGaPtaLZyhPpUvPYUqHPCz2xaiDjkth
         Cos9N9knD06x7ji6A2/lwNWDRC1GoYvmrduW2jTz4tqQYUbTfiMOHnY6+9+6c6fOS0YU
         wBflG5eM9MuM3reZzzz3G8LYDomd5k0aVKjtUhVKYMdWO42vKyg2n5GpvECn2Jx4QNRN
         PeaWw+Ex5jF0SWiGsq/SwhLSxbZrCwjHQa7Pe9mRV0nutX6V/ZVm9Zl+TDDkHK2B9uj/
         61oaIggijbuvzD7sIfgGN4MmddU4dwcqF6NhgyJZ3wHJLw7BDxL5qytJwIg2EE/mg2jQ
         EhMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575608; x=1797180408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
        b=w98tBnB+i1qFL2jiQl4GNRwLDj4KvTGt6vgf8DAYDjjXv7SMf0mSJTZju4b0onEBc/
         gNan9ZsFgbrbKCTcZmYsdIXaIr5tHu7VGf/Wwq0dLBy42ZDpr9Gw74BOBILxSeDXehil
         vgT+m6vgLQbmfeqS6WdKkBKQx2ZUG9f3Zd4t0IRW/YAj9kJJW9UWN8qQtybaOvuYefdZ
         ZJ1wETZDaqh5UYmjwHiXnJ/e/zQ6A2ZoLeCwcngOViNqwilVDDlHQHv0td16f92RF4oY
         055fs5+DQqqxkJqUdm9PncrHgUPfqUIGa7gePBjB1qI4kkvIgP27kK7IsDG2USeouXub
         TTxA==
X-Forwarded-Encrypted: i=1; AL+hErEDUnmO+xjjvZ+4DUaKjyfjZbt7hJEYSIFhX8sQgDiZGA0/n7EdC0PtPw1BJf9p6RFpjA3Jwj7TgF5XbNk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3N5wRY9mvRn2I9My7RG0ceMafkU4YHOvC9W8NYuXuSiP5k2SU
	Zb2d6mt0sabUCZVWW9BUMCqRFqjf/cHxI4kbnNDMXW1RbYpCPUcmofgL
X-Gm-Gg: AZFdTZfqKlMj7kRa14wOjnyhd+3Ox7OSWxCCvhZlcaYwqEKSMZaQw+RTLI4UcPlhd2q
	9KzuljOMIG8WIpCr2/P4fCGaUA4cjE/OYTMvp3tcVnHr70sRncBfvIqSwmvFHTfyRS+55nJFcDd
	EY/8G15Ry2WjunJERxYodrZEDYRWjPtNgG4PSgW7fYJEwA77A5bQxD9NykO3TjbaeTEoBvgu8i2
	iRohchfygTF5COJNliW5sXYHNIbvFMMciu/mDuGT+IDanFymbLIUnMVCGfp6RKyvfEjdWUubAu+
	vJq1FcYT9Bu5HbNCgrIWZ+6vHGPZJNJb3lvCkz09ZqslB7sKZNcZ/GqWUVa+hD2cENb4bkl7//I
	mcREjVVdTNDehKb5C2CLgdWnSzL60oe2+l7vJi63+N6JHhKZ18yx3jk/AwvfP5/3IIZnaU+yKFu
	Kok5hHKaKO6kR8KcYaASLEsngD9lSFFLTUdZHlj4ckKGXxEWukZkSyhK0YPwYJfjzusDRJkfjYD
	u94WFGd6ggT56DaPfDiW5Y+1YGSPQ9M3tklPTG5c8WBUAkTp9aePZU3VrCkY/Mt7DY0yeVaWcB+
	uMigbf7JH1MEEC9sHxvOBLHmwFcqilotXIST4GuNbkj4XQ==
X-Received: by 2002:a05:6820:c608:10b0:6b1:a812:987b with SMTP id 006d021491bc7-71bf203dca8mr4736700eaf.14.1796575608702;
        Sun, 06 Dec 2026 08:46:48 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:47 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 10/21] ALSA: mixer_audient: Allow arbitrary boolean control values
Date: Sun,  6 Dec 2026 10:45:54 -0600
Message-ID: <20261206164605.3509988-11-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

In preparation of id14 support, allow arbitrary values for true and false
of boolean switches. This also rids us of the tedious invert flag.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 43 ++++++++++++++++++---------------------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 57d856d252716..4b20db9a82e24 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -43,13 +43,12 @@ static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
 	unsigned long flags;
 	size_t len;		/* datatype size, can be 1, 2 or 4 bytes */
-	bool invert;
 	union {
 		int integer;
-	} min;
+	} min;		/* for booleans holds physical int value for false */
 	union {
 		int integer;
-	} max;
+	} max;		/* for booleans holds physical int value for true */
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -65,7 +64,6 @@ static const struct snd_audient_ctrl_type {
 	},
 	[SND_AUDIENT_TYPE_PHANTOM] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
-		.invert = false,
 		.len = 4,
 		.min.integer = 0,
 		.max.integer = 1,
@@ -74,19 +72,17 @@ static const struct snd_audient_ctrl_type {
 	},
 	[SND_AUDIENT_TYPE_MUTE] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
-		.invert = true,
 		.len = 4,
-		.min.integer = 0,
-		.max.integer = 1,
+		.min.integer = 1,
+		.max.integer = 0,
 		.unit = 0x3A,
 		.sel = 0x02,
 	},
 	[SND_AUDIENT_TYPE_MUTE_OUT] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
-		.invert = true,
 		.len = 4,
-		.min.integer = 0,
-		.max.integer = 1,
+		.min.integer = 1,
+		.max.integer = 0,
 		.unit = 0x3B,
 		.sel = 0x01,
 	},
@@ -359,16 +355,12 @@ static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
 		if (ret < 0)
 			return ret;
 
-		ctl_val->value.integer.value[i] = buf ? 1 : 0;
-
-		if (ctype->invert)
-			ctl_val->value.integer.value[i] ^= 0x1;
+		ctl_val->value.integer.value[i] = (buf == ctype->min.integer)
+						  ? false : true;
 	}
 
 	for (; i < nchan; i++)
-		ctl_val->value.integer.value[i] = ctype->invert
-							? ctype->max.integer
-							: ctype->min.integer;
+		ctl_val->value.integer.value[i] = 0;
 
 	return 0;
 }
@@ -392,12 +384,10 @@ static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 		return pm.err;
 
 	for (i = 0; i < hwchan; i++) {
-		u32 buf = ctl_val->value.integer.value[i] ? 1 : 0;
+		u32 buf = ctl_val->value.integer.value[i] ? ctype->max.integer
+							  : ctype->min.integer;
 		int ret;
 
-		if (ctype->invert)
-			buf ^= 0x1;
-
 		ret = snd_audient_raw_set_one(mixer, ctype, base + i, buf);
 		if (ret < 0)
 			return ret;
@@ -485,8 +475,15 @@ static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
 
 	uinfo->type = ctype->type;
 	uinfo->count = snd_audient_kctl_channels(kctl);
-	uinfo->value.integer.min = ctype->min.integer;
-	uinfo->value.integer.max = ctype->max.integer;
+
+	if (ctype->type == SNDRV_CTL_ELEM_TYPE_BOOLEAN) {
+		uinfo->value.integer.min = 0;
+		uinfo->value.integer.max = 1;
+	} else {
+		uinfo->value.integer.min = ctype->min.integer;
+		uinfo->value.integer.max = ctype->max.integer;
+	}
+
 	return 0;
 }
 
-- 
2.47.3

