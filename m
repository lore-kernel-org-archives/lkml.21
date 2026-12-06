Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575619;
	b=meAStm5Ea/ax/5qxyXIUHumm0JxIHE3iWawFtoghME8Db0yC/BJaL0uie8WS/fVQD4oZ
	 l/YGQ7TLmgAAsH1CJYeWib5FReJ8eleJjjpSPGYP3R/p/MPjWFRalKCNnutdzyeWJKWxh
	 6uC/LWv7Gg0yUpJ9I8ZBSgvwmp4ZaEViYj7bvFByMKBodoh1iKBe3cKPXzRJm2oYvgj+y
	 ztZTrOMa/U/rFb/87VvMRw1ZAU+jn6xtND3VIPBnbwf7aNU8+pxJ0cdHUr+HCGrHaOqqn
	 eqICTODuLKR2A0k2kOGBozRbPaDUdpgRzMo28wyfUAJbGltg+8pJumss0OTpB9KsUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
	b=QQup4c9zWcQ0Ae/eia7hZLm1Y2GQeDmZTAHf/2ckYBCKaQWPjN/1wko9TQwLncFL6dXb
	 MG6n5xTBCY7runnZtuSKZnrf1K8QmDiRbm6+DRONXr06oDTJf7fTx/2Rk9TqwM/HZhJ5H
	 iS13y67oLdkhKW7eMaD2axhQqPPFgoJYHPcnMhySCvIkWfZY7uVUZV3Lwf5wPaho+WMH5
	 E9BeCgu3dAh+JszitH0cCD+Gyf6WY87eu1iFuIaL92GlWKht3L8kJ1IQJmVUtSQyoLxiY
	 oZCHZpWycn5kD7kCJ42ztIXg1EMvL4ctGocuvYAOLFZZrSqPJUaHTWpxF6amLULctBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+2+J5Gi;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B757D606A680
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B757D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+2+J5Gi
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86408192288so881805a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575617; x=1797180417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
        b=l+2+J5GixtTXJQ8czYz8lCP3kE4BGi3la8b4FwiDX0en4ZS3B2GARcgLn5NE6Rr9lr
         aVzKjWV5COCTabstAYx1T5Gog1KAPJM3G5jsD916SOxL94BQ+1zfTeV1KZuOBsVVELOz
         6PNpIxxz3ehY8Rons6wDUZcHrH/4C0jtKlfoogHWg5CyoDG0JamIk4N5YvOkdG5B/h1h
         GMLYVIi5XFAoL1FT3FQHbcxXIcSXCsX8//finxaNNwYiI8YY+MQ3M41fNl3FHierIZnb
         83NLAZ14oqoNwIZJP91Av8Gwv/hurhtKFtdXjUW8AOMG06uAJ9U51SCtp3Qc6or9sKTQ
         YV0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575617; x=1797180417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
        b=bbng3D5EjZtLTSPGrECYrEdCiGlq6SZZCtsYz4hw4gcCInwjKORxtJPevBSYxlB6Sp
         ofnrSFmaSuHS5UYuR+1asENUT+v3un/zzhWJimWbAN744M7RVbR0BSc1KTMPfnRxNcfU
         gxuRE3gQ3dZfT5S56NScWyxg7qYBxgWQmPXphP/bVMInWaWCtu8xVy0pj4gaXB1Choh4
         97QyRmiOnKizGc83EMuR9Jc6JETtHxeKKnfTv9HXyoxB+JhFoTH0VJiwqONh3X/YSUyu
         gjxKD9LrUWguVSrzQqb+gu4lvgt/zk4QC+pIEnfTnKOMbfOKsmwIZzaj/w/o1RSGQl2p
         qGkw==
X-Forwarded-Encrypted: i=1; AL+hErHOSsp7vTz5wcutlrAhKaqObwqH4xQ8VXZ+dOdsurc1VUh0xCJOnJeNGz9gLz8Ud8zHRIfE/nm+7ZlpXqs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ydt+cMREhvaQZLNCIzfyGhzvsYzP/DyIk30gEufij5AGiKX5f
	f/Cvo8dSQT/cN0IsaYyOmipRuIA6spXxEpHct6YaBSHmVAecdfO0ixnl
X-Gm-Gg: AZFdTZdPRdq8uk1sNdlXIwewBTiSv3dCL1HfpOekGIyyGkgf/3x6RbbOQ7koRiPQ0ec
	sk+tdL1Hsloz1lGCEAhfrDQmsnOFThrOUuymV1JaK6Ei2i3cjgrTMtu9lB81vetvSN+/ZZPRu/A
	3CCfOXDxfHDY+t7DEYf3sf+9KCW1ZatYFZ5Ch65f9VVnXk+HR2nErfuRrtT11d54xzy87d21bRk
	PKy90+hPRLU4f5bXFhNrvBDGpnbH97toLe4XyV3OUi6ZmNFQq4NIo93776xWLjpUh80+naLHzQH
	zMGKVsx2ESHmriSCwBLHikdNgatwJFo52SAn8QO7kkYs+T2KBiV5l68Ksc7JygwihVeibtBrfOV
	69hJS30AoGVSGRz0rrseQeUc3z1R7DQoGrvsxztBN4qMO/JAt1UxR0q7Mho8+NkIqpytVK/BYGd
	cCY8cYfcVp9FCaahP8rfCM3Xxrw1wdzRKxX7izaTmaBQmTAV74wki0M2X/ZJMaJCWwFsD1ITed8
	9qB2Gt5RPMgldzMCCmDjIUC/FgCkXplLexM+g9gd16oKc+UCECUmltGVo7JDD4weAQ4XjZqwOaj
	DK5kBG15QiaBaFeh+Dk0Lv+x+uAAwQyCvuE70XbFu9Tlcw==
X-Received: by 2002:a05:6830:2690:b0:863:ef90:21b4 with SMTP id 46e09a7af769-863f89d9aeamr5640510a34.14.1796575617412;
        Sun, 06 Dec 2026 08:46:57 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:55 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 13/21] ALSA: mixer_audient: Add readback-free parameter set
Date: Sun,  6 Dec 2026 10:45:57 -0600
Message-ID: <20261206164605.3509988-14-mrwillporter@gmail.com>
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

Add a flag to systematically force parameter writing without prior readback
to certain control types. In preparation of the id14 driver.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 70ec3274a5e4c..bdfcb7fcf531b 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -39,6 +39,7 @@ static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
 #define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
+#define SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	BIT(2)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -313,9 +314,13 @@ static int snd_audient_raw_set_one(struct usb_mixer_interface *const mixer,
 	int ret;
 	u32 val;
 
-	ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
-	if (ret < 0)
-		return ret;
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
+		val = !value;		/* just make it different */
+	} else {
+		ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (val != value) {
 		__le32 buf = cpu_to_le32(value);
-- 
2.47.3

