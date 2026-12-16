Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465094;
	b=cp3olK4fKQqYa1AQeH3x/9sqNUN8H43qtaB96tVRlul5h+xKW8Oayp//3AqkRh/ejbCt
	 M+Fzzd2J+0srw3zsAQygUpkSD4mepPGqkj/S3zQhPHr+DHc+mCtZ9RntwGXA+BU4wN35W
	 G97OwEFF0HSSRR2pkGzQqRWb8e33lwuZj50mAlX0DCd/B4ipa92bjMhniFetov0Ftz4qZ
	 2utP1Z82wqInk3QxUAMIEG2CalauRShYVDHlbE6REOxh/Gasrj8sKFvSZm16ZXLNmAFIZ
	 COtAZjEF585xvyPiK1UmlS+s9uaLYK6otTLkFoKOZNms3biwtOsFOxq2+P3BeTUxCJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7+dkO6ZGuyyfvA/a0wi1Ac3BGE/mTi2MUM1VdQlmMFo=;
	b=n2tRNvt3KctNo/llS3UXeOJt5sMyWBCnLmjOKHdVCGQl5fvY/pT0yzU9UjsLwMbzOmF1
	 VtKoTqJ0eVBatfimuwByn/dKFlXuYC7QYA7suSUliVCyOS6s7XAp8EfYMBvXbag7oYQVq
	 eoUzQFL67grHDRU76/ws9Qn+xRRq2myVEPoQJWDTPj97GwuT8x9yfdczD9kZWvS4lnHTl
	 DIuGbD3c382JNGNJOgfWpboBEH8zIZyHIiBLvlJl6djTNfZe9VTzKSuQLCqs8Wv1fiVab
	 m4iwh5FlaxkAVcWDPDYmSUqQUVRBCHliCfOYAtyjJJThASoY4cZNqUNsKoS2WK5dwQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQngtSU+;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF511606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF511606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQngtSU+
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55ece5e9717so2281401cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797465093; x=1798069893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+dkO6ZGuyyfvA/a0wi1Ac3BGE/mTi2MUM1VdQlmMFo=;
        b=SQngtSU+21PlSNX2NuBAJLMc+pcKCnYzCndXYtV6sjAMsfa7+fp0ritCe7yAyREMZt
         hssRGCvXzEBxze0FV5etxqnGv72h1Xocu9oW6/jGM7aMcZFSRw9Kpr8PwO61jdC5KxVH
         gVC2REobkUHAD8Hfsox1lqxnCkPG1PvzVlnANOTfVoKBIGwshkEQ/JGZMSFtMrJMsBRW
         HjYZYsMKBcD+9PQH5F8y39BI4hYmRpGu3uTRS6l+7JNQzVf0JLIeFl++aoO/YmETyeOY
         p3kzEykS8oAehSaE2Y8YFiBp6VBtcG4KvEOGa73jYISraTrKl0WxKDwvxB/i2a47wyVE
         KAaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465093; x=1798069893;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+dkO6ZGuyyfvA/a0wi1Ac3BGE/mTi2MUM1VdQlmMFo=;
        b=13vWeEJtwcl5Sju0a9KrdCQiUDxmUCo5Kc8dHV50lOx9VVCBH5b3oI7GHbCL2S3LkP
         Wb9LZ1Y4zuSma4u+ykAMZpXfwoxZRnKt+It/bV2SQRswscq3c0iCxYVTNj5PfcgwgPKg
         Pt2E9+Tk/JCiW95GHT/Q5qQg1X/lWtJLmMYjNVKEBDfKMZ4v0Hdhy3i0QX9e4p5EQOrj
         hg1Z5HEo/Awal3AYqi0JCAwXbQbVleiyZoHL/DVcTJJ88JD7gkT9yCZQRTpuEW8FckLJ
         3lGrojxIZTw2f6npWJNk4EJAvV5+8ia+l/rkIW+pVEB00VG/H4fCr+13suQp4SqjfqHp
         xn8w==
X-Forwarded-Encrypted: i=1; AL+hErGKhlV9Qb6+vctWl2yH/cmOlf3up24b7gnv3Py7lsAAzo8dg9SIMCLOr4R40jh1JCXhrbo9rvAkn0D9CT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfrVZdzohovqlmYFYNGLVYM+OjmLJQkMN0w6s8pi9i70fe8dAh
	cBUkJFQCXxnLZoiug+Hi4yixuiyI8JsqtJdbslOR0HUwc8myrBHUS3GM
X-Gm-Gg: AZFdTZcrpAtMTpFWsIS0pHteirDxR94f8Adybx/bicHByV7+n6FJ0kNwU3AEx7HKrR3
	fnpVFXHcx+tqSAx9LcUsBX0gOGXVTkeg2gBCXB1JhV6f5TBfEuHvwbcGnP7WNDfIPiSVeKm8yWQ
	Y0kt5UJ6DY7Vwo4oeCbLbm0sjn8+HsB249oo6OcD4F+LS7RzcCTbZ0Xskvxc2N3ehBva8ag03oS
	qk7wfSlLFboqdddfEhKkmXJoca58foQf4CTMx3NRrSiZ/aS9+NDCEnoFlimX485IuQS/cgxF5ze
	583m8jWZ2tIjEs6oRJsWXFDolB81nVg/MkO1JrG8WM8MIGWOHb5v2eZa9KctxoV4SSCEKDC5k0o
	u1gDPWFVIqNSrgAkPG24pZewGv/af+wWPsR56SbVtA8nSf8rOe2k61zz8bvu7GCu3aucnDgPPe4
	F8Y9sTr512hnCIT2Zgt0WjEIgx//L8Wtw4jg80NekE0TCKLyV7xVzgpiLtf7j8WP3I7fR3+rCey
	e/YkjqUtC9AR3wgZWov9UWsews/fPyrVRvv6fJ3ni2aT8+rvCmtqRjfEylgcHBlCF+a2lF250xG
	CkEywR9tMXZjtsU57RKA9RI0sA5AqtrZyWMuOp6OJREs3i/PDWO8XfTrF6Ea7tzrfs/OXnw95DA
	Bmxao7J+TjyNGH6fU04t6//It89SCcEgWINebOivF2QR696H2i2k=
X-Received: by 2002:ac8:5f09:0:b0:560:1f4d:d469 with SMTP id d75a77b69052e-56048db5059mr30269291cf.38.1797465092838;
        Wed, 16 Dec 2026 15:51:32 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243587327esm30954376d6.45.2026.12.16.15.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:51:32 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH] ALSA: hda: beep: Cancel beep work at disconnect when beep is  disabled
Date: Wed, 16 Dec 2026 23:51:20 +0000
Message-ID: <20261216235127.69506-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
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

snd_hda_beep_event() queues beep->beep_work for every SND_BELL and
SND_TONE event, whether or not the beep is enabled. The work is
cancelled only in turn_off_beep(), and beep_dev_disconnect() calls that
only when beep->enabled is set. beep_dev_free() then frees the hda_beep
object.

An event that arrives while the beep is disabled, shortly before the
codec is removed, can therefore leave the work pending. It then runs
after the kfree() and reads beep->enabled from freed memory.

Cancel the work in beep_dev_disconnect() regardless of the enabled
state. The input device is already gone at that point, so the work
cannot be queued again.

Fixes: 4c8d695cb9bc ("ALSA: hda: beep: Simplify keep-power-at-enable behavior")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
 sound/hda/common/beep.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/common/beep.c b/sound/hda/common/beep.c
index 4cb21ec9035c..f2a5a7767505 100644
--- a/sound/hda/common/beep.c
+++ b/sound/hda/common/beep.c
@@ -178,6 +178,8 @@ static int beep_dev_disconnect(struct snd_device *device)
 		input_unregister_device(beep->dev);
 	else
 		input_free_device(beep->dev);
+	/* the work may be queued even while the beep is disabled */
+	cancel_work_sync(&beep->beep_work);
 	if (beep->enabled)
 		turn_off_beep(beep);
 	return 0;
-- 
2.34.1

