Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429952;
	b=Nw80F4Xq1VCfxv3G7V+uw2ONYhzVh/psCA1KPmYYZVGqkkeyYDz/jZTLHRYF87O/YqwL
	 Ivl2g4pbOIkHJ2vnRZ5YkrlMx7O3fxJ8GGv92v/db3L0JU+HuIYpfPxjgxFKewkADKEAn
	 YN/m9BVPlHqbsQr+rZ9wb1a1wG+9Gd+yI8VFxfNWXkMA2rTnSFXxsA+1jkIGhFPe0FZ/W
	 AlTw9C00Mlree1U7mzTu8GYd+XCWBbc9BHIc7fuXL78+MgD/B8yDj5DgFEt76qocGqmFD
	 V6LoeXUt+FSmjBX9s6fd4tEUPql7MYsSvOJP3TfMKk86Qffms6V1xm0hScPCEgYMtYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F9AJHAQBsw3/ru/XFu1IeMyOiOIvOiYVauPyaU3DRv0=;
	b=jOg5yd7dEb5mQBC7fkKGMFlQYrnDmn3lnK/VPc4JLomZ074x+ojntMHpIn43iwPjNXn4
	 auePzaKgNuuc6XVTAEgs094U1X/YDp8bKJ2CIY3ZBn/O9i+iNLsbuop5HcGFDQ//Y72Db
	 JH49axzlxrjoTnD8doeZEqfBKyOro6VjeAfOFwwpT5DvRQlntz0eA8tLVr4xfXwVgjV1Z
	 t2xY84MnvIyWSftMz30kPGzry5hcD/tmcN+6vl3+BHR1lSVnD9gPg3RByi2YVQ3zHUazi
	 Z/mtaRtczDBNRaeqXep1m5y+Efdb+V0aqQN3IVEGbHY06+MuYzXH5t6jhdQRunyF3/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLshdUmD;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB322606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB322606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLshdUmD
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8652e4a214bso53829a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429951; x=1798034751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F9AJHAQBsw3/ru/XFu1IeMyOiOIvOiYVauPyaU3DRv0=;
        b=gLshdUmD9G7qHy4ZZiQVaMKFhxalqiz/yCoDfWAEWldjcUlTnkDFH8f5Kw80PQ6YeO
         J7p9+fiEdIU5aLng49eYhjUTLSvjn2QHCICDfin6wG03LD6jWhFIA2x/0xg1j/0yoXxe
         GL57p2a+GeYZSQBINsSU/lMpccgAKEE2oXl2EwPJPSR1YfAtG2+DaCEGCFZc4UfBw5ss
         e64bhvo+C47PfuWX9RdJROjOdIL18MruzKKSKR1s49XwcWge1MJfLEFEzcUC+a64i6FL
         NAkzd20zye9a92cv9ak15BuT9rUloGznU5xsmgsDV2lB+kATnWGPP7txRO8dbYs9EDj5
         Aq5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429951; x=1798034751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F9AJHAQBsw3/ru/XFu1IeMyOiOIvOiYVauPyaU3DRv0=;
        b=mSvHvs+O3hdiZ86W5p4uqtaQuOIvEeBKKIya69KZfpq7jNUZzmBuZuBnuPzBVCf6xO
         tx86ujxU2JNGfM8zgzo3ARW3ltyp9ONQASxieWiR3IggMmspzES5XCvd35PhZy8yv7vU
         KNSFEkQnJgzQ1fyjwUG8t2Dely6K9LCAhXYMzb1Z29CY3rys3Gb2EwlSD+b1Yt29iHwr
         gff6Ga9sEYAC5lb2a0TqndJNGsiGctbvqpE5zdJjutVaS3wkuSgsv2XBjEj/VIZc1cLu
         UEwdN6BZps9njMjnMdLMhvgTqfBKawpG9IFF9sHIgvDlByto/Mr7td48RnDKP6VNjsn1
         vlfw==
X-Forwarded-Encrypted: i=1; AL+hErHTF9d2UpzNM27j55AGoE8DfSzQ4qqJqvbeSzZDHyUR7+g3/Brk3dkYb0WF+6PsnfhcHMjOd4uGzrTjnto=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWG7XvHaL7cSVtcjVuHIKlt+Xo+dynTSOXjoF/sse3MczoYnk3
	b9LeN98DyFcYAKsyLbIslsTZECpCnzvxfpeoM97AyV/U9lC3ZAIqFPAWG7rG8deQmdM=
X-Gm-Gg: AZFdTZf82q4z8VdvHhvsclLW0v+OQHW4/pakiojx/w7e5J7w6bwcZ4XotOtZCiornLX
	RQ7TrEi6dC1wQWf/z1i4JtWvbu57CeqOdhgltSohyMWMOO8D1KsryHsOdpcw8wuPqwklI1qv/v6
	x+CvTLZ4hklVFlMZtGRhv8PnemYhpmMb3wzOhQ2Ii1pAL3YWuA86JgcOMttE8ehJCdv6HwfmPHC
	vge4CTrNvg/eOke+FoUW4tcegOYnuM2SiAXbpJGjNYObQLBA/B+xvvs5mwElCHQWM++SKylvWfe
	8sjNbz21PLdb33gAfSno+JMk7AYEELG/Kjr0/WPyiYYnlymiCB5WfItKJ5NM0MoVXXDaTLsXEyi
	VKuuVKIOu/GDjg9ZCQdDhWmN0tpSvfYt9PurJGfbRLoaf3yN/YjhaFb1y//U4C0eOtH+wINHROI
	AP3m6ZQ7PQZgyBC7nACyH+OcNuBjHxHIfKNZa2buvbT3ZujhrqGqXaos9axqoyF+yUeeEcFCvco
	PgqDznMEyS4bB+dZyoZv965hd+1fJ+IoSwpOWRqUj/0cFIYGdX21EGjcLkNgJm1bHLdkWi7qppo
	O3d+zdMFNbhEX/cOFzh0B1dqrGbGstZRvqx80y+UYOqLRg4N/erUtYC2EXsb4cB52Z8=
X-Received: by 2002:a05:6830:680f:b0:862:c9e7:2d9e with SMTP id 46e09a7af769-86627fdf3f2mr56256a34.2.1797429950484;
        Wed, 16 Dec 2026 06:05:50 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:50 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 21/22] ALSA: mixer_audient: Replace the Audient iD14 MkI FU 12 control
Date: Wed, 16 Dec 2026 08:05:08 -0600
Message-ID: <20261216140510.908450-22-mrwillporter@gmail.com>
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

Feature unit 12 sets the level of the mixer outputs: channels 1-2 Main,
3-4 Cue. Two firmware faults make the generic control wrong on the
MkI:

- GET CUR does not return the FU 12 value. It returns a reply buffer
  that the device shares with FU 10, MU 60 and XU 51. The buffer holds
  the data of the last GET or SET to any of them. So the generic
  sticky-GET check passes, because GET echoes the SET just sent. The
  check then writes the stale value that it read first to channel 1.
- Main L ignores its level, but Main R applies it. So any Main value
  other than 0 dB unbalances the main outputs. audient_id14_map already
  records this asymmetry. A loopback cable measured it: Main R at
  -20 dB and -40 dB changes its output by -20.0 and -40.9 dB. Main L
  at the same values changes nothing. Cue L and Cue R both work: Cue L
  follows the set value within about 1 dB down to at least -70 dB; the
  headphone residual hides lower levels.

Replace the generic control with one of the same name, count and range.
It is "Monitor Mix Playback Volume", with four values from 0 to 127 in
1 dB steps. 127 is 0 dB. For Cue, value 0 writes 0x8000 (-128 dB, one
step below the GET RANGE minimum of -127 dB), and the TLV declares it as
mute. On Cue L, value 0 gives no output above the fixed headphone
residual, about 76 dB below 0 dB. The four values keep the Main L/R,
Cue L/R layout of existing saved ALSA states.

The control holds Main at 0 dB: Main L does not apply a level, so 0 dB
on Main R keeps the main outputs balanced. A put always sends 0 dB to
channels 1-2, whatever Main values it asks for. After a successful
write, get reports 127 (0 dB) for them. For Cue the control shows the
last value the device accepted. At probe the driver writes Main 0 dB and
Cue muted, once per channel. A channel whose probe write fails reads as
mute until a put succeeds.

The iD14 MkI profile in alsa-ucm-conf writes 127,127,127,127 to this
control at boot and when its HiFi verb starts. The new control accepts
that write: Main stays at 0 dB and Cue goes to 0 dB, the same result as
with the generic control.

Differences from the generic control:
- Value 0 is now mute. It was -127 dB.
- The control holds Main at 0 dB. A Main R attenuation stored with the
  generic control (for example 107, -20 dB) now restores as 0 dB, which
  raises Main R by 20 dB. Main L never applied that attenuation, so
  Main R comes up to the level that Main L already had. FU 12 comes
  before the monitor controller (XU 54) and the headphone level
  (FU 10), so the volume knob still sets the listening level.
- Cue starts muted at every probe. An output routed to the Cue Mix
  keeps that routing across a module reload or a rebind. On mains
  power it also keeps it across a replug. If the probe writes succeed,
  that output is then muted until user space sets the Cue level
  (alsactl restore or the UCM boot write). On bus power the MkI returns
  to DAW Thru when it enumerates, so no output is on the Cue Mix at
  probe.

The control is a new type in the device table, with the INIT_HW, CACHE
and GET_BROKEN flags. GET_BROKEN, because of the shared reply buffer:
the driver sends no GET to FU 12. The unified get and put convert
between the control value and the device value, and hold Main at 0 dB.

Co-developed-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 124 +++++++++++++++++++++++++++++++++++---
 sound/usb/mixer_maps.c    |   2 +-
 2 files changed, 115 insertions(+), 11 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index ce123a2bfa004..de076f3833b17 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -55,17 +55,45 @@ enum snd_audient_type {
 	SND_AUDIENT_TYPE_ID14_MON_ID_KEY,
 	SND_AUDIENT_TYPE_ID14_MON_TALKBACK_SRC,
 	SND_AUDIENT_TYPE_ID14_OPTICAL_MODE,
+	SND_AUDIENT_TYPE_ID14_FU12,
 	SND_AUDIENT_TYPE_NCTYPES
 };
 
 /* Mixer matrix: -128dB (mute) to +6dB */
 static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
+/*
+ * iD14 MkI FU 12, the mixer output level: CN 1-2 Main, 3-4 Cue. GET RANGE
+ * works (-127 ... 0 dB, 1 dB steps), but GET CUR returns a reply buffer the
+ * device shares with other units, not the FU 12 value. So the generic
+ * control shows stale data, and its sticky-GET check passes and then writes
+ * that stale value to Main L.
+ *
+ * The firmware ignores Main L (CN 1) but applies Main R (CN 2), so any Main
+ * level other than 0 dB unbalances the main outputs (Cue L and Cue R both
+ * work). This control holds Main at 0 dB: a put sends 0 dB to CN 1-2
+ * whatever it asks for, and get reports it.
+ *
+ * It keeps the generic control's name and format: four values, 0 ... 127
+ * in 1 dB steps, 127 = 0 dB, 0 = mute (0x8000). It shows the last value the
+ * device accepted, and every put sends all four channels.
+ */
+#define ID14_FU12_MAIN_CHANNELS	2	/* CN 1-2, held at 0 dB */
+#define ID14_FU12_MAX		127
+#define ID14_FU12_MUTE		0
+#define ID14_FU12_HW_MUTE	(-128 * 256)
+
+static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_id14_fu12, -12700, 0);
+
+/* control type flags */
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
 #define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
 #define SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	BIT(2)
 #define SND_AUDIENT_CTYPE_FLAGS_CACHE		BIT(3)
 
+/* Private control element types for quirky controls */
+#define SNDRV_AUDIENT_CTL_ELEM_TYPE_ID14_FU12	(SNDRV_CTL_ELEM_TYPE_LAST + 1)
+
 /*
  * An enumerated control: item i sends values[i]. A get of a device value
  * outside the list returns -EIO; it does not show a wrong item.
@@ -376,6 +404,21 @@ static const struct snd_audient_ctrl_type {
 		.unit = ID14_IT_DIGITAL,
 		.sel = ID14_IT_OPTICAL_MODE,
 	},
+	[SND_AUDIENT_TYPE_ID14_FU12] = {
+		.type = SNDRV_AUDIENT_CTL_ELEM_TYPE_ID14_FU12,
+		.flags = SND_AUDIENT_CTYPE_FLAGS_SIGNED
+			 | SND_AUDIENT_CTYPE_FLAGS_INIT_HW
+			 | SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN
+			 | SND_AUDIENT_CTYPE_FLAGS_CACHE,
+		.len = 2,
+		.min.integer = -127 * 256,
+		.max.integer = 0,
+		.init = ID14_FU12_HW_MUTE,
+		.res = 256,
+		.unit = ID14_FU_MIX,
+		.sel = UAC_FU_VOLUME,
+		.tlv = snd_audient_tlv_id14_fu12,
+	},
 };
 
 
@@ -470,6 +513,7 @@ static const struct snd_audient_ctrl snd_audient_id14_mk1_controls[] = {
 	ID14_CTRL("iD Key Function Playback Enum", MON_ID_KEY, 0, 1),
 	ID14_CTRL("Talkback Source Capture Enum", MON_TALKBACK_SRC, 0, 1),
 	ID14_CTRL("Digital In Mode Capture Enum", OPTICAL_MODE, 0, 1),
+	ID14_CTRL("Monitor Mix Playback Volume", FU12, 1, 4),
 	{ 0 }, /* sentinel */
 };
 
@@ -734,6 +778,31 @@ static int snd_audient_enum_item(const struct snd_audient_enum *e, u32 value)
 	return -EIO;
 }
 
+static inline u32
+snd_audient_fu12_from_ctl(const struct snd_audient_ctrl_type *ctype, long val)
+{
+	s32 ret;
+
+	if (val == ID14_FU12_MUTE)
+		ret = ID14_FU12_HW_MUTE;
+	else
+		ret = ctype->min.integer + val * ctype->res;
+
+	return (u32)ret;
+}
+
+static inline long
+snd_audient_fu12_to_ctl(const struct snd_audient_ctrl_type *ctype, u32 buf)
+{
+	s32 val = (s32)buf;
+
+	if (val == ID14_FU12_HW_MUTE)
+		return ID14_FU12_MUTE;
+	else
+		return min(DIV_ROUND_CLOSEST(val - ctype->min.integer,
+					     (long)ctype->res),
+			   snd_audient_int_max(ctype));
+}
 
 static int snd_ctl_audient_get(struct snd_kcontrol *kctl,
 				       struct snd_ctl_elem_value *ctl_val)
@@ -798,6 +867,10 @@ static int snd_ctl_audient_get(struct snd_kcontrol *kctl,
 				ctl_val->value.enumerated.item[i] = ret;
 			}
 			break;
+		case SNDRV_AUDIENT_CTL_ELEM_TYPE_ID14_FU12:
+			ctl_val->value.integer.value[i] =
+					snd_audient_fu12_to_ctl(ctype, buf);
+			break;
 		}
 	}
 
@@ -833,6 +906,11 @@ static int snd_ctl_audient_set(struct snd_kcontrol *kctl,
 			if (v->enumerated.item[i] >= e->items)
 				return -EINVAL;
 			break;
+		case SNDRV_AUDIENT_CTL_ELEM_TYPE_ID14_FU12:
+			if (v->integer.value[i] < 0
+			    || v->integer.value[i] > ID14_FU12_MAX)
+				return -EINVAL;
+			break;
 		}
 	}
 
@@ -858,6 +936,14 @@ static int snd_ctl_audient_set(struct snd_kcontrol *kctl,
 		case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
 			val = e->values[v->enumerated.item[i]];
 			break;
+		case SNDRV_AUDIENT_CTL_ELEM_TYPE_ID14_FU12:
+			if (i < ID14_FU12_MAIN_CHANNELS) {
+				val = ctype->max.integer;
+			} else {
+				val = snd_audient_fu12_from_ctl(ctype,
+							v->integer.value[i]);
+			}
+			break;
 		default:
 			return -EINVAL;
 		}
@@ -880,25 +966,30 @@ static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
 
+	uinfo->type = ctype->type;
+	uinfo->count = snd_audient_kctl_channels(kctl);
+
 	switch (ctype->type) {
-	case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
-		return snd_ctl_enum_info(uinfo,
-					 snd_audient_kctl_channels(kctl),
-					 ctype->enumeration->items,
-					 ctype->enumeration->texts);
 	case SNDRV_CTL_ELEM_TYPE_BOOLEAN:
 		uinfo->value.integer.min = 0;
 		uinfo->value.integer.max = 1;
 		break;
-	default:
+	case SNDRV_CTL_ELEM_TYPE_INTEGER:
 		uinfo->value.integer.min = snd_audient_int_min(ctype);
 		uinfo->value.integer.max = snd_audient_int_max(ctype);
 		break;
+	case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
+		return snd_ctl_enum_info(uinfo,
+					 snd_audient_kctl_channels(kctl),
+					 ctype->enumeration->items,
+					 ctype->enumeration->texts);
+	case SNDRV_AUDIENT_CTL_ELEM_TYPE_ID14_FU12:
+		uinfo->value.integer.min = 0;
+		uinfo->value.integer.max = ID14_FU12_MAX;
+		uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+		break;
 	}
 
-	uinfo->type = ctype->type;
-	uinfo->count = snd_audient_kctl_channels(kctl);
-
 	return 0;
 }
 
@@ -950,9 +1041,22 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		int i;
 
 		for (i = 0; i < ctrl->hwchannels; i++) {
+			u32 init;
+
+			switch (ctype->type) {
+			case SNDRV_AUDIENT_CTL_ELEM_TYPE_ID14_FU12:
+				if (i < ID14_FU12_MAIN_CHANNELS)
+					init = ctype->max.integer;
+				else
+					init = ctype->init;
+				break;
+			default:
+				init = ctype->init;
+				break;
+			}
 			ret = snd_audient_raw_set_one(elem, ctype,
 						      ctrl->val_offs + i,
-						      ctype->init, true);
+						      init, true);
 			if (ret < 0)
 				usb_audio_warn(mixer->chip,
 					       "%s: cannot set channel %d (%d)\n",
diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index 223ea40c7bfd2..9980939d4c76c 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -543,7 +543,7 @@ static const struct usbmix_name_map audient_id14_map[] = {
 /* Audient iD14 MkI: model-specific control map. */
 static const struct usbmix_name_map audient_id14_mk1_map[] = {
 	{ 11, NULL },			/* FU, see mixer_audient.c */
-	{ 12, "Monitor Mix Playback" },	/* FU, partial coverage */
+	{ 12, NULL },			/* FU, see mixer_audient.c */
 	{ 60, NULL },			/* MU, see mixer_audient.c */
 	{}
 };
-- 
2.47.3

