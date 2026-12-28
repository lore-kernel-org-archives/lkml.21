Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498830;
	b=ZgtkfBHNYh6uquOO65EXxEc5RT5mmhlrX9VQ+R0BzCXwibyZv/+SwRaCXX1Z9r9HB95U
	 N9nE9JLMJHpmvv7dBkuR8aQOAKKhF067s3RmaC/za17LhYoXGSFGNo531LqaT3D4D2ihF
	 zBb70ZS8/2FnzuSR5Dk4UEIgegOq1btD6Wrp8NvtiQR8/6fZaKkKr8Tfh1sxOvxSilNUS
	 h9GB0/nfYvU/I3d1CcUg/58X1wjE9PN+faHqqZyYY3aed3KVUypSMU6wRmoDU/Oaffa66
	 8uVNfAOq+gXbZtcUF5toJwn3xYtSLB9UmV5nTtDs2WnenFZ7hQQ1iQiaFXHTm0u1Hpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3qf3ky+LZfYsgSWbwHWDgRt/YUCHsDAs7E2Hi6gTKMI=;
	b=Hkfbxh6/eFPplrwXCYiIm2BYc2osvL73YV+0sRmZRFi68d9IOmLCb9wTXZcOy0SzHfvJ
	 itcpQu5ls7Pojh18fFI89IKvAO9pYQKBdXPRrLcxmCJelK2sLcvokIjE9dkyyJiuWieYT
	 BrPi+52XdcvzYuOga8bsBESYNL/Up6//avKOx59kDQSrY7TLCmG7f63yvJLIYaVD60bvh
	 A66/EwUhdyqN985ddi7zW2PVBVpQ2voF99OEjXUZdGTZr/8ARgjbt9HSrMHiRGDtJLPbO
	 0Rp1gETgvVRvPo9PLjB/cRLEz2MNcI9u6Dp1rvgQOK8codzbxoVsfqVoXRvUT/yr29w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdGTENzJ;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAE4606A69B
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEAE4606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdGTENzJ
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c5a77c202aso3960145e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498828; x=1799103628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qf3ky+LZfYsgSWbwHWDgRt/YUCHsDAs7E2Hi6gTKMI=;
        b=cdGTENzJ2UiIj+ijG3RDoaEnac1Sqmbhs3h8nYjSO1Vp5eanHd+bOLMI7tXz1hk0Mj
         akJ1FMPDZx5fMP9uUoEGoebyCdTfNMxa9cOSfPAx6Gsfpdvy0rJxYM3f8FIbXubRXW8h
         7KJHSho/zruNsHkKMUpr48MAqqmhGlyTeuGWO9eI4alMeF87Xos0KkdwPMZ5xAycbkQ0
         l1bgFcYRWY61lexpiQY5FSYfsduatUY2bVq346dQnmTQmpIVRB+eI1glaujMqZukGCIe
         x/lAjfOi/gf/yVpPseSoiEFmmDPFtbLTT/Vih7fNG/TRhHnMouOeB/lnNbkR300vZQWS
         5nNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498828; x=1799103628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3qf3ky+LZfYsgSWbwHWDgRt/YUCHsDAs7E2Hi6gTKMI=;
        b=kNKm7GqpYaKGN0HZLbBLhqLtqv5fLVqH2ZTbgdT8ImgD+csgKhrfrh4pwyPQg4TkkV
         4QDPYjAaU23t/O6p3jsCnAcY6gfz+fnlGniQoYNniFeQ2fvGSW+DSY7c4Gxq+sA9Rj0u
         fudjLCPDZx+etlGssJB4wiC5eWScX2e+dJ/C79o45bWBa0ALZcbbOORR2Wntxekk/CPD
         c2t03zoqMd/FKPH25tfn1JhvnQ7lqSqi6rXM3cr1X/jYgGl1cOdXdATN5MPLQGk8nx9f
         VCQypi6p0gcZ/5OtH3MvFNi/QZEqecLUXAm4TcLBcUgLr/ol9u+no+7lPxvCpLUjOcvq
         wW9A==
X-Forwarded-Encrypted: i=1; AL+hErEB6IFaf93VZhxVe3TMuWG4RDCMB+4p4pS5zuxT9mjXZvaLaFKesq30XXW4dOCOYxxe+Yta85Mjs5rhXYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnknwCWoBZvkDwkVQZYonQfJNDRjIJF6OakOGSwruPXycPkcFr
	yznz92u2NEl5/Ucpx9MAF7FGkAkLKPGdOlm/2fhiY8W8L6OduDe9EA9d
X-Gm-Gg: AZFdTZeamg/v0d0j4ktQdr4SsqhpfOKIakuyPnxGCOQoOXZWjAo6X/Nged2mBFBnUQK
	kLIUlSpF+bxJRs9ysxuQmlsq2k0oPJ4BWsjvFUsBZLathIEpFwH2nRs+YIabHBxFyyOHwO8dCfl
	QSuIQohaPklBG0y3/f/b7OMMUD2nzzW9FoY1QzAQY59IMap90j8sjczqvqt+hyVTizxsIfuTy99
	Pg5J0adTczeopCy5Um0CJiy793gfxKCupXIKhcJFsNGg7eHxHrrAIttIrHMOJm88MZe1GQ49FZZ
	sCBhWJbqkTfazuLT6uTTmEbiHNwZLBvv4e6rSDngrnmqGAJhw9YAQo5HfTFNEcOyS1YO8MZMr8O
	GFDBML4IRbQKWTd6yWxGnqti8ji/CAh8PjkUKeD2xXPZZ+x3fuGnu6xMYxK5CdjQtZ4xRvpqPgo
	4UW8sLrOrLtXlMhfTtbOk/3fRu9FIB9q1OaIvcfEDjUBB9kNsvv5V8TYKTAPcCd3E4fU2U3H4hN
	shj0Xk5TjJpCmxgLL/75aTZGkI1F7RNCpp9jIV1MBxX2Ib1eeqatHM36OqNPtPoH6Vxlhb3VFwM
	cMoB4jw/n/ov9ww22eXMxB9Eny8M2qCjbCbIlQyMdwII2HRg4eGQZlbMQ4PlI2Wtfw1Sb5RnE+B
	FoceNgz+kA9YxnBfJGBK+62CbVWgnvcBkWxBpeUR5IfFTRyHD87MdC0spvPmyn/UyGo65W5zCL1
	YsBtfHEkKwz7vzkL7k
X-Received: by 2002:a05:6512:2246:b0:5c5:8672:f6ac with SMTP id 2adb3069b0e04-5c5a3d07c8dmr4346901e87.43.1798498827865;
        Mon, 28 Dec 2026 15:00:27 -0800 (PST)
Received: from nitro-v15.taild78ab1.ts.net (28-74-201-46.pool.ukrtel.net. [46.201.74.28])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a040sm5551209e87.68.2026.12.28.15.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:00:27 -0800 (PST)
From: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
To: tiwai@suse.com
Cc: perex@perex.cz,
	kailang@realtek.com,
	nguyenthanhnhat397@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] ALSA: hda/realtek: Don't restart HP JD at each runtime resume
Date: Tue, 29 Dec 2026 00:59:28 +0200
Message-ID: <20261228225928.17700-3-oleg.kucheryavenko2018@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
References: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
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

alc2xx_fixup_headset_mic() restarts the HP jack detection at
HDA_FIXUP_ACT_INIT, which is also called at each runtime resume. The
headset mic pin reads as unplugged for about 700ms after the restart, so
the microphone disappears and comes back whenever the codec wakes up from
the runtime suspend, e.g. at starting a playback after 10 seconds of
silence. On Acer Nitro ANV15-41 (ALC245, 1025:1758), the jack input
device reported this at 4 out of 4 runtime resumes, and disabling
power_save avoided it.

Restart the detection only at probe and at S3/S4 resume, like
alc225_init() does for alc285_hp_init(). COEF 0x45 is still restored at
each resume.

Tested on Acer Nitro ANV15-41 with 7.3.11 plus this change and the
previous one: no jack event was reported at 4 runtime resumes, recording
works after a runtime resume and after s2idle, and a headset plugged in
while the codec is suspended is detected. The other machines using this
fixup were not tested.

An AI coding assistant (Claude) was used to analyze the problem, to write
the code and to draft this changelog.

Fixes: 097bfe692361 ("ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index c1ea5093462a..4a331ea60138 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4076,8 +4076,16 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 		break;
 	case HDA_FIXUP_ACT_INIT:
 		alc_update_coef_idx(codec, 0x45, 0xf<<12 | 1<<10, 5<<12);
-		alc_combo_jack_hp_jd_restart(codec);
-		alc_wait_headset_mic_detect(codec, 0x19);
+		/*
+		 * HP JD restart makes the headset mic look unplugged for a
+		 * while; do it only at boot or S3 and S4 resume time, not at
+		 * each runtime resume
+		 */
+		if (!codec->core.registered ||
+		    is_s3_resume(codec) || is_s4_resume(codec)) {
+			alc_combo_jack_hp_jd_restart(codec);
+			alc_wait_headset_mic_detect(codec, 0x19);
+		}
 		break;
 	}
 }
-- 
2.98.0

