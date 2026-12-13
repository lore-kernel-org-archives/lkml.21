Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138249;
	b=UsgAlRtLGv9bCJ0adM2aoANJelFMzJ1LgNVbKIwBY0sfl2UHLrhk1mNRd1KZ2TDcyeGJ
	 H+wpsN7Ia2NFWwjGUgjPypnHw21otLEbGovCkFV+haPcq5Zgeki2HtXpjAoNiURHhZ4yK
	 nWaZkQdyhRqyqQ+zVpTGuyJE35tz8iRYuQIwlZtYZKZHzDbj1WMMug3cFTgwp+6XqKoAy
	 L5G/jlJjJ7s6rEbzvodT4dGTPDdo4l6h0un8w5zukKtkn2OkhlqTJLuaBhoHX4CzwG4Jo
	 ewSg1LctUvtqVxfOS3dWu1VqAH0r9Oh2+IdwlTSiwoNUcMiCDepTwslZgdLNgoo7SYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
	b=z86WC5+ubq98WRzuPo4AGMe2eQ1g0nxHuVLVqQEN2HBcPH5AWxbfuDQyit7KAHrj42k4
	 GHGRl4sMfD5WWBpncI5bwe90LAc8v7mzdmLg23wqCs97gxelPKfMiHMR+Gxi7Dhjw82vH
	 G+abwXRL0Pvn+BIKbfUmG25Ylh21XuiTTADWvROkCMdWk1qx2uzRr1MIoiQY5/oXbBwSi
	 f5tjchi/lyc0TAKPFE7cKGG+G6lOphWTV8hpXHIvpOAjXVS4SJuk2ccBfm3+NZKVPT/ty
	 mjRZESeJVXBxxgapEZD5PJQAeqGdsmoIDiSpHx+ngqb7DUb/rYST3ePQ3lWnx5Q9Asg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s3/qBBWF";
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECD8606A33C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ECD8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3/qBBWF
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71b945cc4a6so1485226eaf.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138248; x=1797743048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
        b=s3/qBBWFLthLbe8C6OjIWZd3Qy0WvdqeMS7SHhjGaULwsMEWyR5WZFxSkWFIg/9nMS
         VKKt3OxcHPwAf+H4ZmlQ4tsqLcM+rt4KHTslGwmPPbWbKNBjrrccalApn9V//9klATBH
         ddRlCW8FZzPJ7sRnrH6Lc6bkOMbZ9u+vcivK7ZzJuO5FzSCdcknrZquzYLxz9gpVu1Zs
         EhOCnFtGuTfx5oaIAv+XrypT/vU+2wcMmhvCxpe6JgOq1Ke91tKHC8y9q+GPeSmJaVfg
         CIPP6Bx2mSArHpT/kENHxgTGQWbDzuskyMtAO4+/+k/C4lZJEZk8Q65//kTDFwTX+4Fi
         zEPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138248; x=1797743048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
        b=WOXK+pzbb/2Jui9UxOv6vHXbTCgb1X1eCi8Yi3pirR4PvnqP3ckxpxi4oyUK9CEcrp
         svi/pLVOeJKEsBA5cjppEzGzfwa+boLg36hDCD2vXzjN+rWbgWAtN4jBOo11etuBg8DZ
         VPXxe8Yt8YU/ijOaDYgZGsXZhqWDXMHQ/f2S3stsV8U9KmQgXFnwSaYiSpRzNMBxDyG+
         n9/mPZSG5jGkNfT7Ljq/L7ttsM9RBbjPg4tETq/8I5wMg4R2LNsEhIDf05MRoGE5H06e
         4kDXcg5/EOwwDi4+JHnRtOJOv4of69snH/CYzfF8GTIb0F+iqSDo5x6TmByzQam/f17P
         sJYg==
X-Forwarded-Encrypted: i=1; AL+hErF5OhQD1+ejrTp/3mFn6lu9m/DmXaxwOCKpfT4vP54inRRrXxaYoIqsbqVVL849x2azAY4e7R7RnsAca3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NlHW29PlJiYoG0JDkLuyOwvUbiA7iWV1jDJgCJfDF93g2EETB
	Z+r5I9JvLNEKQ31AVTFV731cdiMihM+gHYY3KTLf6gXGnNtFMHJQ7zOEOEIHDCCRqzc=
X-Gm-Gg: AZFdTZfwG6IL0Kv676B7OZxL68uqoMO+d/40vzJGF0i2K3kZ8gdj7CPzcXjiSeo3NSn
	G4mer3zULHg7mrCay3Pcc9fhwIyWcUbohO4XP/eZi2EDdrPJgtTQLs0EaPjftXnG56Mwjm3X0T8
	2TZyyjnRkuvP40fR5BHsIQhmNWWXCCgmPUkAU06/vJuRPEC2StlJDOAt1vGXR3WN481TU7T84qz
	58aorcc8fotq7M9nHkNuskqRPS9z2xByftj3+qIZqra40Zt9WdHuZAL6/brMSiEQB35JFyteadT
	hOb/3pKwOiXkZvA1Wl8bE11Bv5I0gVxA8995lzfXdGzO6nars/sg7ydAkTjHytImLkSluwCZWs6
	D6lEMxINSrfvJ/7YV59RaOyGo3PnY39UYa+YyxGPDurVmzLWjPt8rV7/P4kxroHq08qnNNfl1UQ
	4fBzmVcVE4+3R5I25qleVAcn1i4ghKM8XBY5zL/cY/tBP/RXtVnmeKv7WLg9GuunhHKxIi1S6aK
	eeQfIEiO5P5dnZSwEBcRWP9cS4VUJ+Hda5bUgKPdI3cxxSQ1QPWa8uf7sOm6g3MM+zXvi/qxQjd
	Ekcm/4a0PVYa1LtX9aB5mLw98loVgSEzaH/nGMvgH4GzGArC0UCZrNjuVDyiGGEgcMk=
X-Received: by 2002:a05:6820:1502:b0:71c:5053:27cf with SMTP id 006d021491bc7-71c5fc5c773mr3216207eaf.46.1797138248040;
        Sat, 12 Dec 2026 21:04:08 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:07 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 06/22] ALSA: mixer_audient: explicitly define full control names
Date: Sat, 12 Dec 2026 23:03:18 -0600
Message-ID: <20261213050334.4145299-7-mrwillporter@gmail.com>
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

Previously, control names were dynamically created depending if the
control was an input or an output, a volume or a switch. Get rid of this
logic by simply defining the full name in the control structure.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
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

