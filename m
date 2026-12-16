Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429942;
	b=ALui73W+gjotupYRUoaOA8b6EaZP27qTC+0OaiGOAHGhk7Qdyc3HuCttywn/DCp0Z1Gw
	 kgaJeeMSg3ktKRalYPZKoQ2d2xVVeq8+M2po20mLIPUtzX1H4qtjesuMqglWxZ/4y46Gk
	 Y59UQmmnAlJ/WThj02BMiWChFMNDQ0C5T9PTn29PCmYQGDvR9VhijwPKN8SWsZ9PGq540
	 vKaAxmtmZXyDHKrWiC57DWit4PK5wyUHxONsh+zk3eepezE4gUj8FfvXtvNrmthBhdiif
	 cw/bLFkXf4+Nv9Idb8OROmIsoEYrsuHfvbRQIFG78Ct2LV8f6FHDdL+OsTD8kDbSQNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
	b=cwTvRlBmbHvfaV7H+9gm1GEyfGSlu7VMPliulZye7zI+odWE+mu3rkRMLmRx9X05x7Hv
	 zw5ZQ1lqex/tSK1S9wE1/K9jU89n18efsPIEUyb8+GbqhJclt5fHGK2emUt6BCx9A0kPK
	 Jsz6nAOSffaqbqysz/S2gwPGKGmRATN0Gx10LzuYsiag5TWy4nB7Uxawjr08WQrUjuLTA
	 Dv0gqVZej3hCGLn+l9viFceNxnqv+Qk/ZmLxZ9TxtTqv3RimOXlSRFGKMqUX4/GQLJvMs
	 AQS1a9YyGVoxl8llknTSaqJic/Z2IM8ajPxC60Oa9yfHxwuVP378IH3vLpa7TPqhJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osO7m9by;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72D3606A693
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E72D3606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osO7m9by
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71e0105c82aso869748eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429941; x=1798034741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
        b=osO7m9bycTSsIRB2RAkRKYg5ioMvEffs+5txS0fsm8nN0DG1xOym55l3caqnfmN5pP
         GKhOIOmESuYyGE7+khn+xznOm8QK4QQl8GVJF3D/rVOxIJIbe/zvPsz3qTs8RZ2XL0rG
         Rzg1GH8kFCBO8Nyiy+/HTK7SLAa4HxXzkBEKk7juRC6kzUYTAk436kyfw3c5hx3wXBM+
         3E/PR2Uc/VHFsPfea9f7Fa56H3AgQbMWriSEY/IOEoLTDYhaQn+3nRc3T1VGsG2TEn0e
         QJpjefJEUrHyYK+yvVDj/0jTUIrfWU22UqMiwSmdbNcAtzaGd4BPBAgoMaLsUJIqFDBd
         9xBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429941; x=1798034741;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
        b=ampqJExWf7yESbmmBpCIW+2IdeJm/EQr83tlqA8Rk9V+lpIRxj5Rlu3KVlVCsq92U6
         xONFdWcWarOm8tyryVPez9tfiHdw0y6SG8uIm7cTfcD2QET7QVQmDO4kzF74dulFiPRU
         ZCg55zUUwU6CvfyN1aIdKoFhlaUE4+dO6VLwizb5UzNJ6/QGgJA9B/0FgEna1wheCUVz
         jCAgS+gR5c4GF0g+aiFaqgR84MCjyb4Po+xKSqE9uQjGIYXilYQ+CdLwA3Y58m2pJgGH
         2QzPSsa+US7Sp2duMPEhfkqeYaQo2+PCIuarI1GTdOzlLnZk6ZNj0SapGo6gm916unEB
         NayQ==
X-Forwarded-Encrypted: i=1; AL+hErHSjAIIdSBi+bC7LHc8HHeU8ZxboonR7bbU9tCWiRg2uxVF+rlgA+AHnYNu8NeXJ2HCywaSwB8KD/qB29Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTLRfXonJkvkHPZj3BT0OCjXrmOwVvVlFjHx4wVzFfnleh+fij
	GPOVNKyqcM9y9SCbfx/UcDlgab/LSYTulREalrBOEpbDOnYdrDkGqnnb
X-Gm-Gg: AZFdTZd0LYCmz37IERgCq/rDAEuInLe2+S/gwx3WxOyZ7Q2gTWNp7oERkuBGFXiGomP
	mwBERZ049+goekIIe1/zzyzpR24SoskELQ03O/uyuYjfdGsBXF55nTpMzowQHZBRcLItU7fOfFg
	brlfWnuuPRcfbwUmE6QkRdd8/zA7hTm0MgD+zaSHaZJXGWpmB1Ar7qi+KpnEjwf7ac5RCXqhHdP
	h5fxpNZE3dY4E4TdQhOGy7dcurXLWb9ziDPVD0bb54/3Vwhwat9WasPSKPWBXYNkTr8QLXbYWwn
	HZzWVk4YKGxG+bVg0cH0OqHRYF8BlscDbfVWBZ9i77WhBCsM35RvcnXCaqPwdPEO4eRhEjj6N9J
	SHg/RT+/nDVcUJWAc38nmHwbUx9g56LZ1Fo/8AOxcXz47sOoW8QgEdB+cmWAMa7Xd7CYPRxumiB
	1tJ/lp0YNLrl4MsdXJbUtQD3LY2bT2ywnFhXqlMuJJNM+LY6ct7K1EpSfeMf42DS0uwgFIbae9D
	5pwHjQULgw9wM9DWr6iPqma5rIem8hyKGUpxCEv4GzEY+WAWNxNHLhf+MH1H4aA23SbB/Zsft0D
	D8SnJbZbnT3m+s7uMf+3Y7Uzhjh7l4qyhS9vhQdablK2Ys3eXRXiKEblULySkM6eLVI=
X-Received: by 2002:a05:6820:1e8c:b0:71c:5a4f:cb with SMTP id 006d021491bc7-71ff7ec51cfmr1392052eaf.87.1797429940709;
        Wed, 16 Dec 2026 06:05:40 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:40 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 11/22] ALSA: mixer_audient: Add integer range checks
Date: Wed, 16 Dec 2026 08:04:58 -0600
Message-ID: <20261216140510.908450-12-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

