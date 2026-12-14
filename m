Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247640;
	b=XLPt+LTFCLp97vRLbB3DMVC2sWTmWz/YYhh6oHA/MP6WaltT8Ap5yNGTw+SaAb4dlT0l
	 zD9ePSDANDNooTHOV7HoTMU6e0GK44JkF2h5cpbTMdb7rhDfi9LdYZRIgLwv8JpSLECJw
	 im3CC3usjtZuDtXQJqh1vLcQLjFcQeVRmxslrsOSZtu917WQKrbJ4lv4ScZxMvfuJNcTA
	 UT6Sja9DtTKmatHJYBq8fhLU06e+VUopktDkNqaJtkw+rtuF29XFSu15lZpFU14BCLPFs
	 CUDWPByYTvoGaZg55EVT81xondqEEYOgeTGNZzB0NaVkPdF0L6+tqPY9EhSmtw325lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qjwKVGEmH59z/7k7iWFVv3vTZCbBVgjkhXfwSLoHAUo=;
	b=1dYouXYx/s33NxEKcpaop9Iy+OaIbHqpqxlKSQe+STo86TRBKORkNIKJzY9QSBwEdFIF
	 YLdejgqrnGkiEXELoK0pnlTXrtDH5EfgDJgiGU7sOIJGNyDF/I04uLy670u7LczIVhsYA
	 YQDGEKDQlubgwLV0zxLfvF03N9GRCn0J5bdtxTb8umTx3SdkFfta96kHMdtR3Uj5+8h2A
	 HtxQJMGzQOSWqr25+qh5I36FYv0mnNtXFFPBn7Yn+YLE6rcy1XbTSJjISh/LY9q8iuwS6
	 rP5OWEe6lBHou81hLIwNg2CFf3n6rWxIP3yZ8LFFkJrXpNF3YvYGU8tZ9NuoSgpXw3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8QCQ+8o;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F39606A696
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F39606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8QCQ+8o
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921d2f3d65dso33348176d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247639; x=1797852439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qjwKVGEmH59z/7k7iWFVv3vTZCbBVgjkhXfwSLoHAUo=;
        b=L8QCQ+8oZUt3YuD/7y3tVrmhoOPai2YHNhTReH/oKfQKz+hl4gvhtMXJD3QMD4m3WY
         kelb0XxP0gqWOQTYygXc/650TpVdAR2TX2FSKrU3jwxsrBkuNOBHUFaCkORQt9fkJL6e
         UZbBCAM/ikHn49I1cXJ0N/d7aU93B1i7gTvEUgj6QGln+ZL5MtrudNTwFrgRjs+dZFuK
         A9rW/NT/uxb+DvinP5IjMHC4DVGOx7XBYR6SRb0yd0a3CZLeaSNbv883iaA1r/u7Gsqp
         0zslvFABYbg8MlIqVsOAZsi69YGldq6zIoFkqeRgqkv72lffx5scHg3os8H/7cEXE87b
         BMbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247639; x=1797852439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qjwKVGEmH59z/7k7iWFVv3vTZCbBVgjkhXfwSLoHAUo=;
        b=mkUTOMvPiPvfy7ASNQxnCQMMmBWb3OCxYzBKhTnlGrFMPXjX9covCmm8CGTTBTDdaW
         nd0QzG09SR2JaLl94XgO7tewnKkX5k7LtOeSAmkG1XssxYB0THzCA907REYEKMypGQFc
         ltm/wplHpafCdZbe+Ud1EQ6atI1XjaUFW89Uy1O0M1DBjARNGH4tg4EWjZkD1dKr1Hde
         4I7XJ6NRcsZsYIMdzvke1nO+5NwhlfSHyassPAOHxjeDkpOhySsbPUtSwmM6H1dsGXtF
         nuIYch9teJVV61YMcvqdYACzrk34Mi7f5QSfJn2LITyEG6N2Go2vzdMu95g0auH8yZQL
         06kA==
X-Forwarded-Encrypted: i=1; AL+hErFERe/TWvHu2WBLEQRB7aaT8lZK7fGrT35AqrDJIdvbuIBYbCkyhwAeLcsZBTI5Xjofl1FqfEuTTpSfhH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7zV8wNDhNlSINhwEklio6bPgP71OQqeWxTfx95kNVoQO63Por
	fGxZ7iT2eUcadBv9rIRn2wX6KeznDvKpudr/+7eYfsfCzI/fBwP6KJy7
X-Gm-Gg: AZFdTZeJWjTnuHsDZYdHPY7KLEldZn5mASkR7xFOvQZ6xCaU/i/UDjepr5gQRbT0YLR
	FhkmwOl30ZMCUezDcf12xy8/dReIjwqlNqOaI/Qg0SKJPvsaAzVxUzMhGQqzlusZAFLDWzgIj3o
	PuAxsPEDn29Y5/vFFWjXHCJuXP1f0XT+ViPU5KXnLgkwciM3rI6chnhut9Xni3IoEbo4oPlkrod
	1B6NbaDuegxrEdrpO5LFGMUmf/9xzoiVjwPtQwn4S7gyUAWrxbqjDUguVjYTWQkqBvRQ0wxga1H
	3p+/9vDnuZDKpJdKXcv2Kf8TBcri7MVJ5PRMmd0ZvZz9F52AJ7h7l16zzd/RlVhvitdTeSlWyMn
	2GZ3OyUvLPE2gaR0elh4BIs/AGeKrRfVjv73sFaL5BcgCeuQOZswgntIlNHk/h8N72FLj1blbQn
	I4+Y9FbpXs8PVT1OMeAbqiDgGIDPZUIsUz7Duw5Qb3x+46qF1tEjDRFo4Eorf090y/ym9tsirtO
	IodJHJM5UNbhWnklF9qNFShNMf7rqdREu9JF0u8EJH8T0WnIMke2H87oshhS9RQ0CUsOqxADdZn
	IkOl5v9fyco7pCMWIFH/kXdR8orW280HS1LfLj5Jsl519ibjxHNAyorjGqweIXJIymo7d4Nd/bX
	gMgoR15OW4bWUYl8TOg28kKq5V85kQYSZGS/c1ESnsbleQmnxijA=
X-Received: by 2002:a05:6214:5014:b0:923:ead2:d728 with SMTP id 6a1803df08f44-923fc218eaamr116098826d6.54.1797247638919;
        Mon, 14 Dec 2026 03:27:18 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c9b61fsm33618546d6.41.2026.12.14.03.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:18 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH v3 2/2] ALSA: hda/ca0132: Report the front headphone jack after a plug event
Date: Mon, 14 Dec 2026 07:26:47 -0400
Message-ID: <20261214112647.1442693-3-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214112647.1442693-1-jdsangster24@gmail.com>
References: <20261214112647.1442693-1-jdsangster24@gmail.com>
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

hp_callback() blocks the report of the jack that had the event until
ca0132_unsol_hp_delayed() has switched the output, 500 ms later.  The
callback is registered for both the rear and the front headphone jack,
but the delayed work only unblocks the rear one.  So the first plug
event of the front jack leaves its report blocked for good, and user
space never sees a front headphone being plugged or unplugged, although
the driver itself reads the jack and switches to it.

Unblock both jacks.  Both can be blocked, as a second event within the
500 ms doesn't queue the work again.  Cards without a front headphone
jack have no NID set for it, and snd_hda_jack_tbl_get() returns NULL
then.

Seen on a Sound BlasterX AE-5 Plus (1102:0012, subsystem 1102:0191) on
kernel 7.0: the codec sends the unsolicited event for pin 0x10 and the
pin sense reads 0x80000000 with headphones in the front panel jack, but
the jack control of that pin keeps its old value.

Tested on that card with v2 of this change in Ubuntu's 7.0.0-48 driver:
the jack controls follow plugging and unplugging on both jacks.  With the
stock driver the front one didn't change in the same steps.  v2 cleared
the flag only if it was set, and is otherwise the same.

Fixes: 63177afc98a5 ("ALSA: hda/ca0132: Add pincfg for SBZ + R3Di, add fp hp auto-detect")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
 sound/hda/codecs/ca0132.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
index b7c97a0793bc..252e2c14dff4 100644
--- a/sound/hda/codecs/ca0132.c
+++ b/sound/hda/codecs/ca0132.c
@@ -4914,11 +4914,14 @@ static void ca0132_unsol_hp_delayed(struct work_struct *work)
 	else
 		ca0132_select_out(spec->codec);
 
+	/* hp_callback() blocked the report of the jack that had the event */
 	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
-	if (jack) {
+	if (jack)
 		jack->block_report = 0;
-		snd_hda_jack_report_sync(spec->codec);
-	}
+	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_front_hp);
+	if (jack)
+		jack->block_report = 0;
+	snd_hda_jack_report_sync(spec->codec);
 }
 
 static void ca0132_set_dmic(struct hda_codec *codec, int enable);
-- 
2.56.1

