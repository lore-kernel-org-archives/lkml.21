Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100342;
	b=MivgPLs5sl3cgQgEWoDLAcgy3WUhRCV+VU2DWZkFRXTF/vIxMYFDn0rqTZh7KMiM0AbO
	 3xY2dDoIeBSXgjcnMtX53wIJmKH6FOI06/inM+QuWn0xHzRx4a/Id4RdeCGfmgMXQg3KO
	 fhtXXAVhHN+bluBJE1GZLWwcj4gjbubIDcBgnZ/oTHp9aaTZuZjcLy2HiKx7UHhyi6G7/
	 4YhbFOG1ahg+4fUZpHytrj1jwXeUDHOspAWoRxfrtmDU8Ws+xFtkaD+0BZVRNkfHAfovo
	 2Eat1FTVaqktB6LMQ1oapt4B7Q52U1nyeRvtKYFTtArR4d47uBmL5Sdi6olglVphfLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sM+O2rl2ZQASiuBPnq5asD6GdpAKm0ntlY83R85NCCo=;
	b=BcuF3boTyTnhWoeHMMcr6pH/t3jNOfLSHkdfhuKwKo+Y8ct17/aOFW+P2h0xvG9A55d9
	 VLl1v+iHDHBn9M4WjKBTqlPxxZaXktKQ3iBlwFOG8chtz2eB8RGu6BvU+wTQ6f0u8a0MB
	 kV0OmpP6pQCJg5VTdbQGza5tzXCrKncQjGh1wAJKy/DXwt8rt7iZMXjhRHUJwqRDjQ+Hi
	 GN75/IkCCsbO5Uc9YaHaRU2RjsAbduhURm3txes62vHZOKdxW1A4uCYA+oZM89Ulzfwbk
	 ajm9MHaqsi+uTwkVuuiF3sseiNZN+7mm8wktRj+xN9/a372z/s6ePkT5fOqLcVOGu6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Iy0fq6E;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C89A606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C89A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Iy0fq6E
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94962d80d34so134331985a.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:32:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797100341; x=1797705141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sM+O2rl2ZQASiuBPnq5asD6GdpAKm0ntlY83R85NCCo=;
        b=0Iy0fq6E34MZ3EW/vsXRSCAlSYtfbvneyuF1ZyH3bw4g8PvOkKa45sFgijpBO0w/JA
         ELHFr1sXOOB8Xch8FVXplFrgY0CrOCvSlcutMPCfuSIL5CjOE5NjC9cKTUKPYmw894yw
         CE5C5rxG7ESLyabza0PWjw9QhQCB+yTw4g2tMPm1Fq8S5FoLVb+IVU5mtt1AqECNd0X2
         1kQxJMDKssC0cCG2sxHDJIassH0NyD+NbBKRfvEyDztUXg5z3nH/2KT4fEWJWyUWwKX7
         fXsUlZsUoszYNrvbTXNVoYQkUuICPXLYCQ6XjuAM44GIBXDL7If36p+wuDqw0trsbQFN
         BZjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797100341; x=1797705141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sM+O2rl2ZQASiuBPnq5asD6GdpAKm0ntlY83R85NCCo=;
        b=eOncRE9yBVy/GmMwl5FGwMQVaQ//0KE3iwNDATK+DcDsqcke1mrCI+BioB5FRnV06T
         y7XjstPkaHLBZ55xWpYnaIZo5RC+/nE+L9G5PMij3BQ8NsgLc5BKjaaPMDQN8cPnzxM7
         ObSNF34T+gzBIJIEp2ZJB1xU2b98Numtyix7Dz5Wd7cwnj3zmQ/sd4ETUi8UeohEkGwd
         Eb5tR2Pa40qKfirsH+j8i6eC8KEjm2A5lY1WTi02TAK+g7uQx6xInv0ebaUJqYNs0sx4
         ET/1Pkuym8CjoaaEqAIAggditysWs1GNdVll8jbg2Yfo8E3mLDljlqfKJEZola2Kt3f3
         /foA==
X-Forwarded-Encrypted: i=1; AL+hErEstu/1/01ig+fRmj3a5haHuGeYgpdDCydJ5EthdUcGZjdfGyjB2+wX/DjCkX/ADwUOnaMR0wpDuEBp8xs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aX7NFDgViBYPk+3Sb67XMIQjVH4IY4GlmfXAjD7Hm9a3/ciSm
	S+aekONYnLhbj7GLcAMfuxFfWPFES2VQ6T3d4X2M8PS1Qx/pb1cqauYV
X-Gm-Gg: AZFdTZd/WGiiYYd1RdsnKI0HOsb0olT+JlvoRBO4OJUv2r6LDSEoxC8U4Vac1wsSkpk
	6fEoSGp7bKkSFWwINtc2L5IssAVVSxeV8rLc7rTXgMyRW9siwuDy2Zl3+Qr6Ekjo3ZZzi+kPgG2
	9soAn/vZt4qnjYX93AoKdO9amf4bPjfSFbX/mkoV4CapEM8SIX0JFTEGrrimxX/2baVihiFuPWG
	UNKtw+9s2PI9lPh/d/zOGc7BdJYplRRxswGMKFMnKdDD7mDigeIxXunGhxK6pZW6eKCBmNSeYTZ
	y6AicH+iLbn6FdaIclTnMxkH2Y5Dw3Jj9AX2tjfsa3cdgzcIyI23auAM03jeLw394Vl3mULO0cX
	q+W9kifXN4CaZCYgzeHYxDXvgSoc0gqbbRUxA9sx/DmjmMmGTzVUgauJ8nip1TcIkMWMwSo4D8Q
	qQiRTpjQHCb/TId4XT3tYL82o3cSUeFvJHKTmlRA9cBBw3zLHa6FlWV16Dawis34ICi0QA9K6It
	d69vqBPEJl24ucu3upIPBmYnZ+EfNCC+J4cEoPwX9EivwHkFxHZ/VMjQY6jQi/0ppeW8rhCXDjv
	Qc73JBbdYh/zGgbnYIy7sZp271xfLXT24OZ0plpM0GXuG4KaXWhCs7czkTe6Z0fxsXQkBe6h5nL
	NrO5+gewA9+dC6CP5G89qd5diEAzEJ2XyTg9GsQQGmzEUvVgMQjMBmdILGEuwk2kbVgywxGZguQ
	==
X-Received: by 2002:a05:620a:2808:b0:94a:ea8e:5379 with SMTP id af79cd13be357-94b0033242fmr313453085a.81.1797100341052;
        Sat, 12 Dec 2026 10:32:21 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be2555sm528667685a.12.2026.12.12.10.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:32:20 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH] ALSA: hda/ca0132: Report the front headphone jack after a plug event
Date: Sat, 12 Dec 2026 14:32:10 -0400
Message-ID: <20261212183210.3119608-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Unblock both jacks.  Cards without a front headphone jack have no NID
set for it, and snd_hda_jack_tbl_get() returns NULL then.

Seen on a Sound BlasterX AE-5 Plus (1102:0012, subsystem 1102:0191) on
kernel 7.0: the codec sends the unsolicited event for pin 0x10 and the
pin sense reads 0x80000000 with headphones in the front panel jack, but
the jack control of that pin stays off.

The code was written with the help of an AI coding assistant (Claude).

Fixes: 63177afc98a5 ("ALSA: hda/ca0132: Add pincfg for SBZ + R3Di, add fp hp auto-detect")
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

