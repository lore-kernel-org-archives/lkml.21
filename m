Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174029;
	b=pNLZvCnUhOnxG3Gh9NuEBN2qzEKetkLPsG/EoRuaqve9Ut9ilxDooRXFDXZpg7FptMBh
	 C3yW+nyX+z+wwzvk/xmZpYbrKJcuNl4Y8fu/7Tr/ubOCuaFx/pVC3FMnn6rVLjdFBZujR
	 5kPeKatJXun8FL7FGUCNDveGTjv96fU/1Leamxw2034Wfgf3uE+NglmZYrYdJiYNF3GtR
	 CSWHbge1cQq0zrsamdN8Ii/g+BiKqoOkbViq6CWJvZfM5h7XII1JokEmkSGq1B+vMAvDf
	 +v6U59v7JCzSbUAZXB6w8Mqg1FWGGNZuI7BFPLtDsnUMEIqWWTraQdxefErV1u0y95w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tv0OkKFuR+GJZOwuHmA10dxHy+wzyPfrcHyawHGyHpc=;
	b=QgirW8+XekX5krTAvNv5orj6xNyQV6K3UzeyRo12wnqWf8sWpdVmVI0YQuQeb+IgQtdT
	 m2NvsGbF1WN+0ILAlgv3SK53dOOFBmePpUQPrzIjQiU+BPyfrrs5riuPNS8GWd7Kswans
	 vY0MBpHA6DXRsc4Q9jmLTdiPrJneO3svmZI0n9bij9cWNPSheL7L6iSfh3d5b6HgPy9AQ
	 7cIByMAG7xSLyRuDA0U4pdBD2Vs9Pjhgv5LpLemAJ+dwyPR5FeyDDNy37fOfkMdDl3kjL
	 Mj5KFE+riE6iechnNPUcLKW5a8Br/2VA3vt2YyGkwDxuhiEZDa8FXSV9FxsEBEVgXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6GLC5bE;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB27606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6GLC5bE
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so3806688eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174028; x=1797778828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tv0OkKFuR+GJZOwuHmA10dxHy+wzyPfrcHyawHGyHpc=;
        b=p6GLC5bE7kjqXt4BfgtJPK+KEqUL/+3/ptHtEKhwRHu8wmVlBFjQQsa/fJ8n61R2Wm
         xIXy+Yr1ftnuJ3rNXyYAanR+9fpAG3Uc78qLwqqZEFjBPFdGM2eZ7iMDp6Pz51iSZuSv
         7AYQ9EZoNv6SG0xsbsVK0PE41c2UrNnYgge2ijvAeUWozUq0tmfRIvU0OezriWUNy5G2
         EE155+H4jlQcPfOYXq7zxFhu9n2nOL2x0l5Ce8csFju9lWxwCXaj9HCbM9OChYl8oqER
         9zaG3AbNkBrc0uTHjed4AuGmLJV5Ih3cIGqouDtL6CbNnogUGOlHAb1gxA2gk3+vuZ/X
         jI3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174028; x=1797778828;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tv0OkKFuR+GJZOwuHmA10dxHy+wzyPfrcHyawHGyHpc=;
        b=WUQz074HJEvkwmM6jJmcQ0+Y3coj48yjYCElgvMUOfkO9wy1AltbVl+Npv3gL9b7qx
         n7xcNClEHCP+keCELosnIkVElEDgqGsrgDgRgffmXp3KlFP0X8vdWzrU4eYM7LHQSODf
         yuq1pUijk4QhGeX4ZO1Qp3cr6FhuEfkKeOIezAZ/BvUU4T5sKnWDaNwFFRYYccD9MdZq
         D8HBabHBqU5qVv8NnzyuH2zSl1Ur+2yn+isEhbcoN9apSFjs9QFzT2m0c16wJ0o4UPz0
         MF7Y/TYnNdGjoH1iBWMVAV2HCnoI+2FTnVMKCbDnhYmFke24MqCilCrzCfCrw5WOs1EU
         KlcA==
X-Forwarded-Encrypted: i=1; AL+hErEKrdk9M/g4rEs3XtZByyPbc/UCnGigxJK7Jzi8XeOMnHwEUuyuuZ42LmueYwA/dZ9TJRMgvizLMVeUm8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy/xx4TzpOFGlW+mcN8PR4QgYmBZhAzkcCjkI4HdQmzXFi/pQR
	wdPJHFKkSaJVSB7kIhf834/QRcrawnfsK5SXm+LX3zpJoFAigfnJ6I7BOzlS0g==
X-Gm-Gg: AZFdTZen890ETgbsaBWj6UJhbZwjsUG+hJOzjgcdbdOqCcgfKJDWZRmYaZRc5hUlRFh
	fZaUxsFUZm6+ExJwZ9khfMF6kR+9C0lN3vgN6jeV4r8E/r/tu5cWaNYEB3ThsZ7ztqwD6858VS0
	szOJeiaSXdG+57LvEdFi/BpneB8m2tXDtAZHzmDLxxqwh/OsyT7F7Jdu5VApP9/3PEmFTUsUd+r
	eZOOgRZVoHNoJKkc8F0q8nwCvSVeB0IssXDxKc8zXyNjWJiu3HJqaiESu1Xyi98kicKxS9U0BU7
	JLniY9jTPl8SOXee+Xk6pOq9dLu2Q0+G8hWSR8ft5sPT8TT9paORzv35f1mAhFRXnP/b2uvZhbG
	UYJPzeZWQiPHxPuGukurwtc7AOLrDKv2lDtjdXyvVGr8ztYIbZ/vYvBuhKRFcZIDdpOLWERvA6g
	ZgiVhlN/xzkDLW23jY0nhqojjdDf5eFLtYta2xujGtXyeZey1OkGmpvf5+FevTnlwu0uRME/u65
	mNIUVqqviU0E850xluMwn6mLy00ANnGCE1g7typTZiIsonW4kLEef0be2weBapwLZ4uW9iMzmM2
	5UdIjCPMacfya5cp1E3a0RivpMSM36mdE2CNECY14oylb37VkvWTRYCrjIOIBXj57NDRAG+afWR
	TNDjKpoEpDGJPolzDaAi/wyTi0dreFQ6YborVL9GF2CgzCsgqjUdXQjgiDQ==
X-Received: by 2002:a05:7300:7c04:b0:386:a728:6c11 with SMTP id 5a478bee46e88-389fc93a7c5mr4149189eec.17.1797174027605;
        Sun, 13 Dec 2026 07:00:27 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.172])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm22422721eec.4.2026.12.13.07.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:00:27 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>,
	Gui-Dong Han <hanguidong02@gmail.com>
Subject: [PATCH] ALSA: usb-audio: add missing memory barrier in snd_usb_lock_shutdown()
Date: Sun, 13 Dec 2026 23:00:22 +0800
Message-Id: <20261213150022.1700396-1-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In snd_usb_lock_shutdown(), snd_refcount_get(&chip->usage_count) executes
a relaxed atomic_inc(&ref->count), which is unordered with respect to
accesses to other memory locations. On weakly ordered architectures such as
ARM64, RISC-V, LoongArch, and POWER, the subsequent
atomic_read(&chip->shutdown) checks can be reordered before the increment
of chip->usage_count becomes visible.

This allows the following store-buffering race with
__usb_audio_disconnect():

  CPU 0 (snd_usb_lock_shutdown)      CPU 1 (__usb_audio_disconnect)
  -----------------------------      ------------------------------
  atomic_inc(usage_count)            atomic_inc_return(shutdown)
  r0 = atomic_read(shutdown)         r2 = atomic_read(usage_count)
  r1 = atomic_read(shutdown)
  atomic_inc_return(active)

  Initially: usage_count = shutdown = 0
  Allowed under LKMM: r0 = r1 = r2 = 0

As a result, __usb_audio_disconnect() may disconnect the card and tear down
components while a concurrent caller of snd_usb_lock_shutdown() proceeds.
The subsequent atomic_inc_return(&chip->active) in snd_usb_autoresume()
does not prevent this race, because both atomic_read(&chip->shutdown)
checks occur before it and chip->shutdown is not rechecked afterward.

Add smp_mb__after_atomic() after snd_refcount_get(&chip->usage_count) to
order the increment before reading chip->shutdown, preventing this outcome
under LKMM (verified with herd7: Sometimes -> Never).

Fixes: 47ab15459382 ("ALSA: usb-audio: Avoid nested autoresume calls")
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
Found by auditing atomic operations used for synchronization.
A similar fix can be found in 9b4df0baa2aa.

 sound/usb/card.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/usb/card.c b/sound/usb/card.c
index 59979b793fe9..a3e61db399f9 100644
--- a/sound/usb/card.c
+++ b/sound/usb/card.c
@@ -1148,6 +1148,12 @@ int snd_usb_lock_shutdown(struct snd_usb_audio *chip)
 	int err;
 
 	snd_refcount_get(&chip->usage_count);
+	/*
+	 * Order the usage_count increment before reading shutdown.
+	 * Pairs with atomic_inc_return(&chip->shutdown) in
+	 * __usb_audio_disconnect().
+	 */
+	smp_mb__after_atomic();
 	if (atomic_read(&chip->shutdown)) {
 		err = -EIO;
 		goto error;

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.34.1

