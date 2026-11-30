Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057110;
	b=MeCSyeX3BnVDKHCQ1mvUHZ/dbvvI9Abnc7MjQLC5yq2XHPtU1Kl0OjfPuE8forcS0tMh
	 azdcpKJ14CivDU1UttxaGUKQVjikwkMxdDP0JVzzMsauDaQJfFiEBWCIKNuF3hXAkBg1I
	 YypiSpBZmE31cY0wEI5biVrkAmUMH+DwUOwrwVXJRTe/31UDt8vUhMhxJVhWeTZte7TYY
	 /HJzsrjXbrVgeCOmyA4Vk7zgM1N8mWP+ptZOfa4hAIsJ4A7D9Pe6FuC6Cweq3mdZn8RpK
	 gtmPDJlNbEOOXFrUbfQ4W4PuLcmS8s8YaBieTIeNdnNNFIJzhdOj+nxAmEOPVvR1u+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
	b=Bp/vj1n4FutBMzFyqP9HyOvrJ/QA639PeUHlv3AsEbLCxyFnAUeRPOQbYFUVTuiT5jx4
	 xl3pmpqWC3px3LWH5nACu7HcnRWiuTJESGd3xr19+n7pZ+XmzWmYS+BTtVSOz12neGbTj
	 H7uiGSgngAgeL399ntHZOsZHeOIyP9gxB253m4NMPT9fN8V+Bv2p3fzEm46BSKG1NM4Mt
	 iraRdnfdGV7lK/jww1BJechENOMMtwct5T0e0/qN9SS794mFl5oFaLuyRrG6AXJhAtwg7
	 ZNJ1OWpxCqKWltjNDxJRCmRdwVFz+YXfo5Ssvtd2Apmhw4Fs9K8enXasX77pccbp7Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmbXmsnt;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CD3606A687
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CD3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmbXmsnt
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-843cf077f10so14694632a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057109; x=1796661909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
        b=qmbXmsnt9paWPgdwLwvC2QA/bZuqZlAKIashhkW3lwAha3kKTtRalezgwGroa1qHJl
         Rgs66bH+s7Lko1mVS3RSz7IPh4wpXZGwYoUzCnzg9Y1AG+zuqzYuAY7n4Ri7LrLFtzbM
         JBKo0XIGSGlBMYqzLypDfUJvNB1lLz0RpNJRTjxEz3hUZYC1j27G9su5ShN890jPLYPd
         8LBxfvtZKunSk0EU4CxBxpBs0CZvitzbiSat8EwOZG6JcYH5xDCBa5Gv6eDG3kVdDWz/
         eDrD10v4N4k1TIuuopcMHKwOcAOkMOoSc/exgMDZPbtaOszTDJtOCt78SxLXJm73gzFS
         o00w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057109; x=1796661909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
        b=WdhMEWTWh5gxuiPHphGDTo7aS7ZUQvbj9NmmZjRjx+D+YBgyhBWm/xF6JIrzVfszyb
         2Ms4KEp9P+vAX7xQhYyF9Q8RhcVRvg8J7Hrnb636AFKvZE4XYwPx29F+sqhsy4HSD99P
         BbjfmjMEk5/dHwXtSXXZjKxgJkUiwaAEiVSQoQR5OMHromemftW1j3mC+bHepzNjujO5
         nwibSfLAmyCucAYn475rcWMOw3upu6TgF2gbu0nigpA6byNLUz6+8YKr940MaTlvvcni
         wXttojhP1vlAUhBnWEgvGOgjKUlN2SzJ6gtN2dJI5TQE5HKU1n7zYXgavjwhBEdDBTJ5
         vYPA==
X-Forwarded-Encrypted: i=1; AL+hErHWTSyJFzqhzc3vnuKLh+TrhVcpXyOKVBw4TlQhbuJC4tw/mUH9RR5/z75kRkC6SOqXsRe+DQ3zi6n2uuc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tsNs+RICDcD/fHPK6FNd7blJAIzzNDD2krnLHkcdbX6NjFo1A
	jk+htTOiLppCeJA0CS0dJx4aCNiDtGWuQ2UgjUZiVwrshHSYk3jpsP8vsHOxi7OG
X-Gm-Gg: AZFdTZfzEgDm6bmJoYt7aMDoJthws3401rEi0lxzHKAZgjlCTk7qeN7UxEjRhrJC6F3
	TMbJ4s5QDDW3DoaSxCjj48uWbmotHv6nORuedyZTYHXC2qfOLM0EBzELxpsqshqEWgVNN7jtGt5
	5y6MGQAbNxLZkmAHkWTphlk72DQecG/fOl4kykzOi0rhG6Kldk7AjkfybGmb7Q3aDjrZUUv/rF6
	EkNxzYlkk9T0+LN/rTXHqSal83JHqes20EgwkOYyKfewF6BZBwJdURKW91sHaEDUagdU73xsZCF
	bEzesdmsDW/gr6l9y/FcfPfkxBQOxDsJLLcVGoUfhBTRf+JWZ9NEFt+oO4Lsy9TzdHEJfnt68lz
	iwe7V1Pw+abOOKMTX98LmndHhoL5H3Eb9v19OQnpqAXQmDo2ntX0sjuqLHnI9vsqYGv1UqGzx6s
	4SRC7W8baF5SiiB1ahiIVnnTG+wZhi0aDNoK1qtnBecRmdO/cuWLE6QdMeO7hVVEFadwKpz4Poi
	nmDrjYL3qXimyzkqQ3mP44TJ53UNoLbtQdWsT/DX1HrGkTYu02hIw0k+MXMZX8FtxcbDL6p0MI3
	aYgFnqduoVP+VKGzt2OZy3JBO/kE3TY/2Ssde3aKeHAJ6LrVC825/hTXK7UIrDsLdig=
X-Received: by 2002:a05:6820:1354:b0:71b:c012:2953 with SMTP id 006d021491bc7-71bc01229f3mr1175510eaf.66.1796057108888;
        Mon, 30 Nov 2026 08:45:08 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:08 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 06/21] ALSA: mixer_audient: explicitly define full control names
Date: Mon, 30 Nov 2026 10:44:13 -0600
Message-ID: <20261130164428.2930348-7-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

