Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575598;
	b=pmXkrZTFqEJUbE+eCe1gyLeL2vzU5dcZeUg5fqU6HDvCmmut3QrwnvQcGTgUcmmYM1yh
	 x7yOlgtw0tIxv/qXm3SDjyAKlyFzOWOY0NK33ddkmMsIlNN42Xi7F0xBCAzraOu6VyyVw
	 NYGIoJbifyA4dCzxj33VeCEolycg+huu3WPyqWTkF0tDKxmQ7whem9TOfNUEMAtBfpCYj
	 gI36Xm+IlfC6CdTgUXu1zSFixgqtqbfr1EbwI2lO8P1n7FogKJTS9r4VYWy6EF0oBU33S
	 GQ7aizV3/UVGNjyc/b3pTuv2m1GMxSQpVvnEYpH5ANpaTDTzbPLuzYwF7YOyVRTAe8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
	b=UwWhIxpjqnNC0WdM7mBvYFMi3I9H9uoJJDouxeJ8ferRzA2oEOG0SEwfSwqNrs8aQSWb
	 5cM4keCLJ/bQ5Na1kGMYbOWgKLRtou6rqxEGtqdfjK+i0V5pUSQhZV2pUwEQaZfcyVoeW
	 UJUlcfopiN6BgXjIG+UhQXcP48CCTTIXdoLPsoXXJg3UEuHVQxSdvfSrZyG20PUp4sgDW
	 Lxv22pNf63Wi2+I6wnlrWg32SpcTwWyl0pFsLTLCJMXLR09i06wYeq+O7RuLAvS5cZ+0B
	 EgV58HCffOeMXw2eXrFOgeIKOARvDsj1UOKi7uBjdcchWIO/QmmwHNa8zE6evyYsYgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z5hg/53C";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DD5606A335
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DD5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5hg/53C
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-862a19300b7so850236a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575597; x=1797180397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
        b=z5hg/53CSQvVDZB7VO8RnZ/USSLmR34LRDpBnf6PTx6qsbESTqeTmY+ula3imuGKF2
         +/VYILaAXXprZyf4OZwJbPYeAqNyKLqSaH1pOA74wVTPOWQD7tmku173w4BWERjYaqsy
         c+Qx/lg8SZc9wwhtYfpISmFubHpX6WRQYJ5gcPybVeXPc/tSJQABwEGOBL7HhWhEO+xN
         y1WDBBIdHBhMZtCemgWQcPCpGb3mvpDvN+XRitBY52/DEmZDRG5P3C9uTwfaQ3M/GJry
         XltwuCJP6K0gGEKKR/dG9omT3yh1IpIyrglnTYBPkuruKYokXgeap9t3UbisWVJljAgk
         p7Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575597; x=1797180397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
        b=cw10HXPxci+1tK//4vvbCgpH9KrVmatBcckaWeblM8bkX0detb7x8HazolhMhcBaNM
         gcc5cjQUP4CnNr5Wd8Yx2v7U17aE/LkkTaVTssa/0hpmgS8R81QzdLRlXV5r7iRFajY+
         sg8Fe+fKPJ3vuH7nupRq5KGZS6JwV+oM6Beb8I04DG73gdvYvpShjYUrXDsmCaDsV8I1
         EVa9E5H/ghDI38+uac0eBkTWZ/bf3N331YDVYdmtBmXHuZ1EHrrZulIzm9VusTojv9I6
         vudzXt5v9uK78mKIjJsQzTRURIWk5Ovnf04RsYE+uxFwUCxilLEQAJDhdGn6yOBA+aUK
         KugA==
X-Forwarded-Encrypted: i=1; AL+hErEkH7mNfA2dKanlAG1Y+kTh5u3BDaLjg1+Rp7XLCXSWFKsDK6nQabwdpx+UweJzKiMZ269s+VsBdRKnsOk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P8/aglrANAtzYw4zKz/mKhZHzXvsZQKKnXyuuz8WpU8FRE4TB
	CnQwYQlcXiTcEt/E1NzX/ZqWxqnOPSxsoSZt5Tv7+qjocJJbOlzxo2tW
X-Gm-Gg: AZFdTZdGky5zEO9d6flEtvTMn5HDk04Ro55fQ2SG+msJzErFYUzNCLMTmcGyo4KxaH7
	EcQ/dzFhBGBU1i4jIepGhUgXeLPdYsKv2vCFPKTk8MKvDdC4goStIgRQ4ITWwXpM2e1jOkeigDB
	SZ1HAelDpm6GyL2yZseuBI3jl65icRUauP6xWLP+AGqBEBZEf+h0NkGt0haxqN3EbfFAdDwxKdC
	0F2PNUSGBFH7ZLjpqaynC4YIEkmwc2OTLmxTULAUIrN2oHkIJDPGmSvTeZwRUuw71e9RGBB1bJb
	i2mqCU4ReuBdt+4VXRpeO/iViAMU2+4IGHmH4PrIofDixyhizuG6GHOq/Ha4IS5NDfok2rkdgfj
	NRmivQPLOt/ixV6h7vmuIrhn5+x0CJoVG8OZecfC9NynWNs43WQr2CpEyzzVTxK8zbC0pxxkBkj
	yAiW/jxIcuc7C/hAMjQyqApgwlJPjbRrShzYBW5DH9ZEWxyUaygMZ2y20y1rSOiG8O4r6QLVKsX
	7aSevvXbMqZxkiNB8D64y4OqU6u3zXHr74srTdktzNAX3Z9kdZ/CnfmUDF/V5fhccoU4ANfuPNr
	kHDD42cJxAs3nJs+UbNRsp+X/zgMLEdhhPQlm+RtdKKgPg==
X-Received: by 2002:a05:6830:2e12:b0:818:56c:a8f6 with SMTP id 46e09a7af769-863f8a18b64mr7981762a34.26.1796575597021;
        Sun, 06 Dec 2026 08:46:37 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:36 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 06/21] ALSA: mixer_audient: explicitly define full control names
Date: Sun,  6 Dec 2026 10:45:50 -0600
Message-ID: <20261206164605.3509988-7-mrwillporter@gmail.com>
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

Previously, control names were dynamically created depending if the
control was an input or an output, a volume or a switch. Get rid of this
logic by simply defining the full name in the control structure.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 50 +++++++++++----------------------------
 1 file changed, 14 insertions(+), 36 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index e2700b08cf803..2afef52a12d9a 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -90,107 +90,92 @@ static const struct snd_audient_ctrl_type {
 	},
 };
 
-#define SND_AUDIENT_FLAGS_DIRECTION (1L<<0)
-#define SND_AUDIENT_FLAGS_CAPTURE (1L<<0)
-#define SND_AUDIENT_FLAGS_PLAYBACK (0L<<0)
 
 struct snd_audient_ctrl {
-	char *basename;
+	char *name;
 	enum snd_audient_type type;
 	unsigned int channels;
 	unsigned int hwchannels;
 	unsigned int val_offs;
-	unsigned long flags;
 };
 
 static const struct snd_audient_ctrl snd_audient_evo4_controls[] = {
 	{
-		.basename = "Master",
+		.name = "Master Playback Switch",
 		.type = SND_AUDIENT_TYPE_MUTE_OUT,
 		.channels = 1,
 		.hwchannels = 1,
 		.val_offs = 0,
-		.flags = SND_AUDIENT_FLAGS_PLAYBACK,
 	},
 	{
-		.basename = "Mic",
+		.name = "Mic Playback Switch",
 		.type = SND_AUDIENT_TYPE_MUTE,
 		.channels = 4,
 		.hwchannels = 2,
 		.val_offs = 0,
-		.flags = SND_AUDIENT_FLAGS_PLAYBACK,
 	},
 	{
-		.basename = "Monitor",
+		.name = "Monitor Playback Volume",
 		.type = SND_AUDIENT_TYPE_MONITOR,
 		.channels = 1,
 		.hwchannels = 1,
 		.val_offs = 0,
-		.flags = SND_AUDIENT_FLAGS_PLAYBACK,
 	},
 	{
-		.basename = "Mic 1",
+		.name = "Mic 1 Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 0,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Mic 2",
+		.name = "Mic 2 Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 2,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Master Left",
+		.name = "Master Left Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 4,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Master Right",
+		.name = "Master Right Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 6,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Loopback Left",
+		.name = "Loopback Left Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 8,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Loopback Right",
+		.name = "Loopback Right Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 10,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Mic 1 Phantom",
+		.name = "Mic 1 Phantom Capture Switch",
 		.type = SND_AUDIENT_TYPE_PHANTOM,
 		.channels = 1,
 		.hwchannels = 1,
 		.val_offs = 0,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Mic 2 Phantom",
+		.name = "Mic 2 Phantom Capture Switch",
 		.type = SND_AUDIENT_TYPE_PHANTOM,
 		.channels = 1,
 		.hwchannels = 1,
 		.val_offs = 1,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{ 0 }, /* sentinel */
 };
@@ -458,13 +443,12 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 {
 	const struct snd_audient_ctrl_type *ctype
 					= &snd_audient_ctypes[ctrl->type];
-	char name[SNDRV_CTL_ELEM_ID_NAME_MAXLEN];
 	struct snd_kcontrol_new knew = { 0 };
 	struct snd_kcontrol *kctl;
 	struct usb_mixer_elem_info *elem;
 
 	knew.iface = SNDRV_CTL_ELEM_IFACE_MIXER;
-	knew.name = name;
+	knew.name = ctrl->name;
 	knew.info = snd_ctl_audient_info;
 	knew.private_value = snd_audient_kctl_priv(ctrl->type, ctrl->val_offs,
 						   ctrl->hwchannels);
@@ -486,12 +470,6 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		return -EINVAL;
 	}
 
-	snprintf(name, sizeof(name), "%s %s %s", ctrl->basename,
-		 ((ctrl->flags & SND_AUDIENT_FLAGS_DIRECTION)
-			== SND_AUDIENT_FLAGS_CAPTURE) ? "Capture" : "Playback",
-		 (ctype->type == SNDRV_CTL_ELEM_TYPE_BOOLEAN)
-			? "Switch" : "Volume");
-
 	elem = kzalloc_obj(*elem);
 	if (!elem)
 		return -ENOMEM;
@@ -524,7 +502,7 @@ int snd_audient_controls_create(struct usb_mixer_interface *mixer)
 	if (!info->controls)
 		return -ENODEV;
 
-	for (ctrl = info->controls; ctrl->basename; ctrl++) {
+	for (ctrl = info->controls; ctrl->name; ctrl++) {
 		const int ret = snd_audient_add_ctrl(mixer, ctrl);
 
 		if (ret < 0)
-- 
2.47.3

