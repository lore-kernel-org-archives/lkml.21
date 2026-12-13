Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138244;
	b=hZXUERf8bJvtMjNivlXfMLwotXB1DacsBA8betLIe3Ke9V5fg5OMecIe8tmTOT+5mKXM
	 wegEtmxXt4wTCvxWv+AyundpkDWUAcs+iivjLCktAtif2nhZXGyz9Gljh+JCFrdgGBiJa
	 ipOI3EuWnPv1s7jNvwvtFHZk0mKYXR0QEJlA9xk6ZlATweU6EDdOswfcLIi/OjB2AZqKy
	 IVt3hjUsre4G9L5/lTaOUFNDCRrTPVfiR+cmM7WkarW6/LmvrfHJ95wnydNCfBDUWRl7q
	 O/EE3GV8gBw/wuC2DiP2JT8cKvEuftP3NV9l8YoRuNvIh3NhGmtnvOiZNQW9xvAYK+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q95/LFWtrhbIiduuTtRSHu0b3jrGhRxCevafeeKWSLs=;
	b=KOKj6/NqitVTBm71IuL0CQYgsHkvIYbRJ1qLBDHrZV4NbyI2bpajdfSVGhsFeaCDohTc
	 tSY5hJF28+Cg3IfzX5NW9/TnX4UBpRo6l61bdXDsIFatwCJ7G0Zd6Oc/iba02K6UXGi7j
	 vVWe17nStoEiVtR8VZH5xj1ueJCH2vy8OvknwkRYwYMyqGOipYaGeQytMDFdSAT5JiPrg
	 hGZS6gVI4++pZzKxZ5XT1i20inC7QvH0O44FAddlMPMMImDQ4lumLBIvC8SQ4DZStQSld
	 cPRaURo1Tl/iF7njrKkWDpJprkRxGfLs6wCYPnFEzDR05AH+t+w/I/+gyduuUIRetEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRgEkQMl;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA102606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA102606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRgEkQMl
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8629c7cc36eso1333524a34.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138243; x=1797743043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q95/LFWtrhbIiduuTtRSHu0b3jrGhRxCevafeeKWSLs=;
        b=eRgEkQMlohnwWOuj+0WR82x4yk/1k18jmNNPwgkuhj6dP+xL4OFHZhVNvvlP7fpz1P
         FzRIaKc+l3zllzFgxA0gFulmdxmJw+y9PH+GeIVA1jJIvox8jTheIIV1wwICAm6+cmz5
         I1UYN+4DMB/U4y1iWA5/JD9U6aOt2enZGtiyD2EXehCpsE8A8Q7x63AwcM9u3YYoZEgL
         mqj4wswO3dth7abhHOEJGbse0iPDtqqAdQrR/k4oLGsIJRb15wTCWK4i1qwi7M2e0bCf
         T4vRqQld2bq34FSjqsPodC6mNtSMQ2WfLtSZEZG/m4M5xQ3Ytgbt4TC/JDy2vo3u9WoM
         FKCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138243; x=1797743043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q95/LFWtrhbIiduuTtRSHu0b3jrGhRxCevafeeKWSLs=;
        b=rZ91yxolWA/Cax7N2r1p9JlY8xIdjdD9UukCv17BruR/1tPRtoJs/nvo4HBtgwU1/9
         KVMBQgfJ+8t0chZ+lv5Rw7lzvPkYXfWE1fZQy3IDuBkWqoqVytVcIUPzdT0FltpxomTA
         NVWx9+oX/ibI1n4Oe7vJs0wKekeOxP9LpRhTPZ4Ajm5wffOYQTBQa0C0rGjDXWd8X4mp
         3SWizsxRa42OopSvsgKvTAPXvwkjJRDUs2TxXAlHaPu+eRmVEQfqInB/WPNliskCBce3
         ZYFheKScvAF7sQRgljpCWqJNUu8WhExNiagbjIkLZQyQsAHO/Pl8Pi0PRAthXRoOUfLg
         xqOw==
X-Forwarded-Encrypted: i=1; AL+hErFhxjrm/3tuKA6pTahg1oOqJ4Jq6uV6zOteD5XJ+6bEjNUSDIpxbIMj+hE4FHL/bTQyeBh5kVliUvBaRSw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zmaDa7weyGBDki0u0b3d+SgmwhoBFi+9Chf4LXxFqA6NbPsx7
	3pnewdsL1F5at7kdZ04veA59RW6qwB7hhOcHTTEVLijxcGgiMXLhUbXE
X-Gm-Gg: AZFdTZdpp9XcdOVFQSo4Af4MQZ8K5yuOB2xwJyjbqQYHoNRCJf+hADKmXdnsR7FQ9l8
	9cr6Xzrt9M7LMzdlOTw+l5KgicdJDarl8eE63x2SXy86JxWObE/2UDE6hEEXnNcL4DkZb7eOvIa
	TDVwY1ILEMO26U6bap5dHZUe79WqWe1RrgwFaMZ1Z/c9Qt9PrbpBWvLKhmHrE6/AVMFqHzzlMMN
	W8rZA4DyOZeUjzkPIa2ijDxwcmMkS7040b+Txon7uPO90PdZ1WroE+usyhFOXn8vxARGV4P7fjO
	WkEIsaFyubUDHyGYrQWyRnqxizIa73ackdPxd/JDIkbaUDoLFoo1hlb7DBoMMITMp+KSUBMQQIB
	dg/OrYHi+xnqMWa/HfQevxN0GlIkTeuvYrM5Ur5zNO7BDCV/bJpvQz04XQnDbZQVdNDxxsw4GWk
	rChuVXt6fVJ5q5kedSxciYWiJnSLL51CjZWPzu6PWKgC3VEXOwu4qOZ9B8gTyNhr2J1r0Bb76wY
	94zMU5AAsCElESG3sgGZccboQ6A+8yB17+kEsqzjzY7t9ZnJJyXkNQy/7kmU16hhxXMKELTb2SV
	7tD95l9IRsADYZ5mEUxZJV88qeRRUkmdLfl1CUJEGckRgQ==
X-Received: by 2002:a05:6820:1f8a:b0:702:6977:34db with SMTP id 006d021491bc7-71c5fca2e18mr2388993eaf.72.1797138242781;
        Sat, 12 Dec 2026 21:04:02 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:01 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 03/22] ALSA: mixer_evo: Add tlv for mixer channels
Date: Sat, 12 Dec 2026 23:03:15 -0600
Message-ID: <20261213050334.4145299-4-mrwillporter@gmail.com>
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

mixer_evo didn't declare tlv for the recording mixer matrix which seems to
confuse some userland programs. Add tlv definitions to fix this.

We still do not add tlv for the crossfader (generally labelled "mixer")
because there doesn't seem to be a way to declare this so that userland
programs just keep it as linear as it is and should be.

Move the access flags from snd_ctl_evo_info() to the control template,
so that they can include TLV_READ. This also fixes a bug:
__snd_ctl_elem_info() replaces uinfo->access with the element's access
flags. So the VOLATILE flag never reached user space, and with
CONFIG_SND_DEBUG the assignment in the info callback triggered a
snd_BUG_ON().

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index dc1bec71779ca..29b41c9ce1c4f 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -14,6 +14,7 @@
 #include <linux/slab.h>
 #include <sound/core.h>
 #include <sound/control.h>
+#include <sound/tlv.h>
 
 #include "usbaudio.h"
 #include "mixer.h"
@@ -31,6 +32,9 @@ enum snd_evo_type {
 	SND_EVO_TYPE_NCTYPES
 };
 
+/* Mixer matrix: -128dB (mute) to +6dB */
+static const DECLARE_TLV_DB_MINMAX_MUTE(snd_evo_tlv_mixer, -12800, 600);
+
 static const struct snd_evo_ctrl_type {
 	snd_ctl_elem_type_t type;
 	bool invert;
@@ -40,6 +44,7 @@ static const struct snd_evo_ctrl_type {
 	union {
 		int integer;
 	} max;
+	const unsigned int *tlv;
 	u16 wValue;
 	u16 wIndex;
 } snd_evo_ctypes[SND_EVO_TYPE_NCTYPES] = {
@@ -49,6 +54,7 @@ static const struct snd_evo_ctrl_type {
 		.max.integer = 127,
 		.wValue = 0x0000,
 		.wIndex = 0x3800,
+		/* no TLV here because we can't describe the cross-fader */
 	},
 	[SND_EVO_TYPE_PHANTOM] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
@@ -80,6 +86,7 @@ static const struct snd_evo_ctrl_type {
 		.max.integer = 6 * 256,
 		.wValue = 0x0100,
 		.wIndex = 0x3C00,
+		.tlv = snd_evo_tlv_mixer,
 	},
 };
 
@@ -415,8 +422,6 @@ static int snd_ctl_evo_info(struct snd_kcontrol *kctl,
 	const struct snd_evo_ctrl_type *const ctype = snd_evo_kctl_type(kctl);
 
 	uinfo->type = ctype->type;
-	uinfo->access = SNDRV_CTL_ELEM_ACCESS_READWRITE
-			| SNDRV_CTL_ELEM_ACCESS_VOLATILE;
 	uinfo->count = snd_evo_kctl_channels(kctl);
 	uinfo->value.integer.min = ctype->min.integer;
 	uinfo->value.integer.max = ctype->max.integer;
@@ -438,6 +443,10 @@ static int snd_evo_add_ctrl(struct usb_mixer_interface *mixer,
 	knew.info = snd_ctl_evo_info;
 	knew.private_value = snd_evo_kctl_priv(ctrl->type, ctrl->val_offs,
 					       ctrl->hwchannels);
+	knew.tlv.p = ctype->tlv;
+	knew.access = SNDRV_CTL_ELEM_ACCESS_READWRITE
+			| SNDRV_CTL_ELEM_ACCESS_VOLATILE
+			| (ctype->tlv ? SNDRV_CTL_ELEM_ACCESS_TLV_READ : 0);
 
 	switch (ctype->type) {
 	case SNDRV_CTL_ELEM_TYPE_INTEGER:
-- 
2.47.3

