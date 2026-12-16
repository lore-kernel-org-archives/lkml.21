Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429936;
	b=spG/YSRyy75RTqdn54YSHTppknR4qXwYLPlBvMbosvHJf365VLLtNvHSzKnGvHSHbJF/
	 757Rj4ov2noWkxQB36+9kz6R3XryAvSWATpkiusH/SCjwGqvnbUi79mHlgerLSGs9b+jz
	 9mq6f69NYidNserp3aKT1PGmZ/UG9Jf1fgaenUYfB9pFENffz03nEeBwCtvefkWSe9IFi
	 3LbLJes2n4dAHYQgcgjhqTPSocvA7TUwKa8HbC5WaZez1AZvCmINKZ5AzE7NShrZteMBd
	 r3yckdkYWUUrpsEZbCissB1lfnBUytpHVCU9gfNCQ/E0z101ti24FyXhk/+d9U1xsZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
	b=0/RHagW2tmjF2gXu2mjyaHFrXbZUq0EzwogI4BkFKka2zOSnF7XQZh8v+3m3YCRlgTw0
	 cyLiA2gRZ+HuB7csiZC7ZrEQ1DFGJsnlheP62WIZqIW5D+twRGdQHPmpZrfswf1ibmdTR
	 YseDF8O4f18d/a2jQltnImfqlRpaNfepTXviAfwlnbV96QWaAapItC7pimDwugBoTq8bv
	 CmcmJLW0G12GxAhbya9cgxwEuzHo8XW+RU+pipzkS3SjDF7+aOrAgeLy4HeqwrMQINNi8
	 ezFkG0y1ocCR27ivtukmLr6YRPbIR9mu0llUiUliLoIgisq0NcGS8dpCq+e+DptOVWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+1NNvLU;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C874160A260F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C874160A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+1NNvLU
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866154e7ca4so668682a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429935; x=1798034735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
        b=t+1NNvLUztwaQ7trdcl8wYalEFrsARqk9dAOIC/39RJKNxZcwBi2WazAjkSlxMC1WA
         IS5zCCW5prcafWSyz5Zc2KhfWIE8K285ySNUU7NJYd74/NSGW5s+VKHjdqQZYgx5D/cu
         rxZ8gw33ytcAuD+8x0rrkQb1R5Y50laQTgVkqAwsERvv9pvDY1Gki8P6rfxcxnfkHHoh
         0qz3FXP8/9Ie6g+3FOSRPqAvBbv41Wm73s5rJldkRG+SGiIb+m/tBDvmHctexN0U01Nq
         phYO0PWGFMdCFUwS/ccZfmLLf8MKQ9w2ewkQ0dSQe9pkam2Qmhnkk04Q5C7nbZqJ3Ifa
         7kKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429935; x=1798034735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
        b=zUgLSkgLusOn/1C7DCHTinNrUdsjFjOxlfoVP/YD/877lx8pswnPYUaZOW+zSOpvOW
         6g+fOpnPfETsy4G7epoDc6cGo7n1SWAFOixu/QPkk2+bNzII8BtUP5zdLPVNxNga+VSY
         eB48JVIa7gkuo0jog3d3wa7J2eAglMYoboZ+/e/Db2THHMdaiHrEqndTRbw1M0hpKOSq
         8XY1//F3GAuQ41Y2Lxm4zYnXql+2HewnW3YGRXCtLRSUKs8iPOMl9eMgqs8wjFNR4VmJ
         yKBORB+P+2n/T7WCh7QDg+ojiGdgZNNX1Az6bmUv9yF0DdX1iLSbNg1dwdTt3i/lwgsX
         Sc8Q==
X-Forwarded-Encrypted: i=1; AL+hErEdM2QdOBNcIWm5++GDQbo8oQJ1teQsmqLjnWYc/nL/5qKemHYM5d9+aQ5Ndtf13yp+nac+cbDcQlVezU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uENdDd1cjUA44CXUSw83TgRN50cFhSdZYvz9gxBGeesAn9TI1fj
	BVeWqmugdGbE6iAB+VTa/dlAi4mgPz/9Vma2Xgp3mZvAs4HFBTEjWSUT
X-Gm-Gg: AZFdTZdEuBRFxuknfaevIVW5CLn8X3cAR2rzdETYLQmp4y5LuPOG21UQz3XQ55mqV2G
	yFmh9wZ1fy81/a1axJMAqRR41cbeTLCpTzVwjwDnc0OqOc7c5Gvab/Jow49E9W5P3EO8F4sktUd
	+WHMPj76qw3OqIQXNImAJIEn2SbeP2AzYVtiybLDoKbj9x4MwkTWcHNNU0kmga3Z2j4R8TolT/o
	qA80C9YHdQmfo0tA0xErD6bPgJypQfXYRrepWn49otHTOsIt8+O6sm8K3O87Jy3YqGv7+bd8Oz/
	q3oqNZadx/bMQoRtvujBAb4M5WGcoEpJIvsbOSyRm7jRnbtnxKe2/SGKqckXbeHyaC/BHwqr7E0
	GekwEz0tuv+xBwaNaGQNhk+wFIFc/GUm3Raewgsll9rCPr9fI9NA5nbXMVgM76K+2pqiYQSQMs2
	UdoikCXJa+XlexsKyL84/vi2vVWCNK9BsTPFksUKG3uxADo9I6VkflWpXJL0nMkzh8KYp0SBPXH
	i+hJCeZEvBEm/B3XrkA2Sf+GxF66/opxahbh76w9zgEgYB2ivMdUnhrnwPGv2K7vmjQeys3fhow
	uaHnxSddvmf4DWVepHWn/bzg3lXV2Qgws05aj6sebW3W0YC0SeWVQqG33lLg9APor64=
X-Received: by 2002:a05:6830:264c:b0:81e:b1d2:95f with SMTP id 46e09a7af769-86619755ad0mr2250122a34.28.1797429934554;
        Wed, 16 Dec 2026 06:05:34 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:33 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 06/22] ALSA: mixer_audient: explicitly define full control names
Date: Wed, 16 Dec 2026 08:04:53 -0600
Message-ID: <20261216140510.908450-7-mrwillporter@gmail.com>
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

