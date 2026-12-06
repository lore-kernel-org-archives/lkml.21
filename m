Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575642;
	b=pjCyqNillEmrAhywYtk3l38OitUDxi9KYEAuxQtkVLE59ozN+asWXPIR71inCF4A4A35
	 JGaQ2RYQzl8w3H9JrHo2uO2hl41UA8LN485vQdPiA626FlDvYudUF7sNOAkJGjwnuzZnM
	 ZuZPmUT2SI7KfGRdD29N8rt0fzw2ifnl5zxVvr3IXd6OZ6wSqmG566Z8OTfl16NxVD59C
	 5bnLvDDcId10XFuWfW0xMcg1yIhV24emQDm9y51OhWIR0wdAZhmKRT0PrUdK52IH8XAqM
	 bqTwH3LmbZfX2XRBxm+lPSrnUCTPR7f6Eu/ZtQBkow9XvJuKLeegU9YJnp7cq0igjcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=afmQiTYK0zWEqf94GspeadtFd4T3s+UhTG8qNdc3BUI=;
	b=hxQIQCmmx28vm6sofSoZZ2fo4c10UzWmqSmM8xE7jNROOG3IQjZYGlEYgI0pqTM3AsYS
	 pw2K4tYICBd6bxmG7rHag6llGpB2KPltWYhdth4GzfKRr1bK6JaeR0jg85MkQO3xt9XxW
	 w8eF9Crn0EuOIAeVw0L0Jchd3GPq5gk7u5VrHTIPGKJB0nqTgmyZ4Q7jirt3VEI5reuDa
	 RqJuBDhtVHZQKlbbpl4ExOvgjOF5w0CauBLxNavTFP+4YXwUz/grFr/H1O7IwEWTBzzal
	 ECEcifA+oOKLX7uHSEAXZ3SfSSmlKgkUkY7fBjRdctnqyecnzQYUKTR2glxvXtdEYAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zs83iUd4;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2746560A3806
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2746560A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zs83iUd4
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ac798b8bbso1354813eaf.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:47:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575641; x=1797180441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afmQiTYK0zWEqf94GspeadtFd4T3s+UhTG8qNdc3BUI=;
        b=Zs83iUd4tXlbT6gNzUi57iwfglFXEtn9QeVk89J0wxwdsR7FstcaGunFQCuNwULa5/
         pVovsGU6meK7AcJhmFgnP1azTFvQYNx0vhY1U2ZWiR6phqrkBZjTJ00dETlgOm3cZ8Xt
         hjwtCME1J5GvugBsG3jRrQ0f6XijTnLiPFh7UTgncoWIsMQgwHgW9S2siuEzdBLyMX0W
         Hr6rrzEqdJniibstYsR49ompXOZ9dKX2Zmz8n6UASg3bYE3ZMmmEnRNzx9FgeV8dG0vn
         /WtupFF1aoDVodHtUrpIosOR0PokO8cSt/4k9c3iqBoB0AMXkfU2GYePpgGc5GIS770b
         Trng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575641; x=1797180441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=afmQiTYK0zWEqf94GspeadtFd4T3s+UhTG8qNdc3BUI=;
        b=pkoUJLQC+XNPumKreVuAVtKcFa59+wKDxctquSe7f+tgkmu7jZoclcsCdoovi9PZQf
         7m5yPeJCWzByYA7wvxZfMZQgKb825i0wWkTNKdWEQVjecS89bpJjsPaageDNnWKss3Gd
         n4KFPK2uiiPQdTiIcAQf8nwjFmDlfS9mb+S121OA2+Ba4ZSoCOIdosPgVRm6+UEfG3SH
         m9QU7fuyoYaRKFFkjC2oBAjv0fS1S0n0glNfAsiETur0j5ZJDCR0Yjh4/S+8G1Np6deD
         dgFohGtHynlipxUFPkY3BPD/yhebrIbKKeQPJaDrukUdsttsrAdlcY6mm0m0HuU1Lcr2
         T2jg==
X-Forwarded-Encrypted: i=1; AL+hErFZoFhPMLzE+F4kB6+do+7iOL3yyYkAMmU4c/YBmOVT9ELD+Kaeswq75bquo1RjS8N8e5RtDRWbfigHIbw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fG+TC5xBJw0NLTMZ/8Iml7s87KRKLaLGX+JjUixF/lPpQQxHd
	XFZB3vpvrFjUj2Pe01AeOpdWXgxu03yilyplu1pXEL7WSGMEB5aEvIcu
X-Gm-Gg: AZFdTZd3t3Ug0EYgWcNDD7bAPzZ+2CL2AvThtf7P/SHplOw4JXXVCaCxUtM0KIuB/Wh
	xVE4HFENMMa+2dq9a3LnFcA4B3tFvpjRbkmzzC0kYUok52l2DA0n7/AxC/27RLAi3HTsJYtiMBe
	Iy2ggTk5m12pHJUtWMErobgltf4bl1jqogTyJC0M/QE1AJxqe7HTlyoYSU9ffVEppv16qIaE175
	ESpCzAy6GJx/ryZVyQQGGSkbBdFzGa7ItgoKQlVA0TwhRv6K9g38G4BOe5mZBoHCOL3682iUewo
	d1AMB6UTYa90ex/xGaAPgB+1PEDopBeMJn5PZUVrxsOQLU0Km0BhocJgh8r/N1kKlZwqz1YXh8d
	vz6VCg3uTJrcWi/S6k9AOUNJ8d6snUTkZfbspUwj4ZEs6eUZDLmuw2m5Aq+G8sGYjdShpgKs9TR
	6ncnSzEeDPmaph8SG3Rl6hPdMJK305c8BAC9Z2PtvZ6CYpzhO5fMss3bbsvEsKgczW28V8t0a+v
	Lp6rzu8V5JDwSw08R9LQoSoeBpVViSgQOG1ir3+gZvWNOUlRJW8TDz50pMJJVdL6m5odqhsCJYd
	fNLTLihVocRQ5lT839XcNEEUA44qPCM2hitrAXHnPiWbkg==
X-Received: by 2002:a05:6820:8598:20b0:71b:d08a:504a with SMTP id 006d021491bc7-71bf1ad0f0dmr4638998eaf.12.1796575640849;
        Sun, 06 Dec 2026 08:47:20 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:47:19 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 21/21] ALSA: mixer_audient: Replace the Audient iD14 MkI FU 12 control
Date: Sun,  6 Dec 2026 10:46:05 -0600
Message-ID: <20261206164605.3509988-22-mrwillporter@gmail.com>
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
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 124 +++++++++++++++++++++++++++++++++++---
 sound/usb/mixer_maps.c    |   2 +-
 2 files changed, 115 insertions(+), 11 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 95bcc663eced4..f75388114dc5d 100644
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
index d5ba0e2d1b03b..bcf7acf3a1379 100644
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

