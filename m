Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138262;
	b=QI5jXmbz5rWq/S4HQJ/ovXndefodtsb5f1UQoL34H7rb31vva/ouznl4WgcvYQB5xl0e
	 BSxWtNnDilspRmok14u6Eqz2AsoRj9RmpVQFjBJpFGEDvQHuzhgDF+yD2UR/kF3tAWGge
	 2i7kmHaVbBuGMDnjIT6mv1jNYLhEjjwwHN8qKhTYEtvcDFhQqEjxY7Dib7cixbvT/0pcX
	 5ykgZsSij7V/xapcLuwe58iPy58I3D7DG9JozBSQev7y7a5z982Ej+MtMmOXuzg3XinoR
	 qRKwE1J0IkodKBh2R9W1J0MOsRvl5HBSs5xJ+tliR+QObM81C5DGRjDefcPhaQBN0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
	b=f6swiQhYd584LozTg5loOzIOD4bnLXuGLMinpG2W+hDNDOdyk+D2g0DKeW57p6iIIKkt
	 nuPJaU0iITyUDDLm7tkkDvmurk6eCaXJHiyd6wtpNuHTDfmbamuUvCwKUCg0WZGnlh4IN
	 4Rr6MMi9qFdz41BmGy625P+UWIX0fhRbU6xDW7ppEytToXL1VkEmHOpbFxENkZgK9E1pi
	 qFKlAbqAY48XSNIulpMVCzsqjFMxOLC5ye/w9aI4bXNbBjH/kJeUz0vVHz3LJsuMru+xq
	 Pu1nJDWtjx6vKcMvEK94TKeEb5D/2QV60QqJk5q5uSXDy7BKd1WPY2aWbRXY27pJg3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBETtsOX;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7C9606A336
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7C9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBETtsOX
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71ad5f20016so1439948eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138261; x=1797743061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
        b=YBETtsOXNmnFQXw6fnH//DoGiBgPJYSfbM3vnUqrLT/A4hAbxngvNjoc+OOzEyfafm
         nl+HcmGEnN/uZqSCE8LT09zmYv4ISa5D0AKVi6HMFqUr5iOwvUZ1lXq2YzFwoJLqDrrM
         snrUte5L8kqsnxezfsjohfbOuu33F6RkXp6nhUq62ftMkyuRoMwlqpQKmYv6xQ6TjhuY
         5qMqpKbw3sKb1Qkdu/YFD5TIGUVgwYacN5DTIqBk94WojnCa9e3fQYbmaV7azNwSFjpU
         a8TZu8QkJ6lFMnLw0MDw6ICx+gMPoqqi6zF0sIgar5d/wegMOLyBHid9Nu4mwV5+sS15
         tGmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138261; x=1797743061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
        b=kAYSYRzPN0su/OB4Gl5Zk/4O01g4+iyTaW48hn/ZgNOwL9DP9i+jF0icYVaWzG3R80
         fWr5DLchwxaT9b04VZ+Xhm7RQ3bsFpd7tWcu0jMwcjvzvIFJ183VxSShOYqxuF0QGZq1
         LnVTgNxFTDuR/3qhgnSzs3z6ZMUlEzqN1uGj7QflwWfMbMTuyoVAtz2sb6tWwnz5BS4q
         cN20Odv0B/jwK0Qar2f4BKi5VSI3V+u30M1YuvdPCBNPPonm/HCjVM6iRko0FmucKkn+
         /ek11Ni54fQsfc+qgWF0EwgjEruDtCaIOY7ZsXQAcFrC1TGhuN1XOOonrzFtwutaAz6D
         1tug==
X-Forwarded-Encrypted: i=1; AL+hErHwc+7rp/bVOl0xpqANk5YoOR5yaSUiT7e74HM/hk306EzoDYHwtt83coI79FHpbCqWmRAyIGWWGAE4nzc=@vger.kernel.org
X-Gm-Message-State: APuU4Z81LlnN3yuvsJGXU4IQdthU6NXDYHVm0vEecn6fKJLI9tnsjTXI
	/IUvcKczd7h1GII3rQRSOLnOfNs9uf6ErAaodAiXmZc8oYsZvpd0M9OC
X-Gm-Gg: AZFdTZcIAGwwLSb5tXOvGpmVXThf75kjccvy+mZXjHpBQk0QACH0hm2c6ex6Ig4/bay
	DADWct+srgIWVo2/ESk0wbSAjGL7v0G2rgrBLzg7qg27keXcAXwMe8ARhxl0MlSbuEr8IWO3JjR
	moVGoXukNe5IH/yeBMHRrsselyT1w9eVs01Bu16om3pq0iChdqQmMVEPq0qEJ3cBJ07kLfa2N/L
	BEliWVKxxoLK+vJmdlz9R1z7FiTARqmYkneWhuNcG9usBVmh+1W22pN5jpTCWK9TQ3bAzKHP16u
	8nUPihs5L+Wzja87MZfDODhZGLvvXy0GIveNA1I0vKYD2WoJDvwJjK55cdNe8skIIUcvxfxbGKb
	GwWqejmXTUw5fb3XgN4yNdxgeQvTYGdZgj/jCyMsk+fr5CA8qca2FYAsFeNe3XZqfh/cqvxAp0b
	SrRq+JCYjVWTleyiM130p3uUd5UiqDm0XjZZ83qhzzSMYLDfYOzcI5h0og5m3OPortkwzQXjHt3
	RCZPmdTjs2c1QX0OyPmgnNpShLuM2l05I1kuL9D+COTypZFprQDk60CvU3g6X+RDsp/LMg3UFV8
	tODS9haH3oIY/aRVfszAmvnsAZxTPk2OBZUFsOhvxNbaqg==
X-Received: by 2002:a05:6820:1505:b0:71b:3f6d:6149 with SMTP id 006d021491bc7-71c623d1914mr2518677eaf.62.1797138260904;
        Sat, 12 Dec 2026 21:04:20 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:19 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 11/22] ALSA: mixer_audient: Add integer range checks
Date: Sat, 12 Dec 2026 23:03:23 -0600
Message-ID: <20261213050334.4145299-12-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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

Add range checks to integer parameters to improve error management:
- Reject out-of-range write attempts with -EINVAL
- Prune out-of-range values returned by the device to the range limits

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 4b20db9a82e24..433bb5479d8ef 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -44,10 +44,10 @@ static const struct snd_audient_ctrl_type {
 	unsigned long flags;
 	size_t len;		/* datatype size, can be 1, 2 or 4 bytes */
 	union {
-		int integer;
+		long integer;
 	} min;		/* for booleans holds physical int value for false */
 	union {
-		int integer;
+		long integer;
 	} max;		/* for booleans holds physical int value for true */
 	const unsigned int *tlv;
 	u8 unit;
@@ -425,6 +425,12 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 		if (ret < 0)
 			return ret;
 
+		if (val < ctype->min.integer)
+			val = ctype->min.integer;
+
+		if (val > ctype->max.integer)
+			val = ctype->max.integer;
+
 		ctl_val->value.integer.value[i] = val;
 	}
 
@@ -448,6 +454,13 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	for (i = 0; i < hwchan; i++) {
+		long val = ctl_val->value.integer.value[i];
+
+		if ((val < ctype->min.integer) || (val > ctype->max.integer))
+			return -EINVAL;
+	}
+
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
-- 
2.47.3

