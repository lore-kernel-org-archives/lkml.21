Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575590;
	b=KYb06eVJzfoSBBwktcZIp8yLsIGlfLrbt41j91d66Q6orsK0ySNsTKwBXnoLKk9nXDJG
	 DBlkpooPVrAgDgoFoP2kbv0SqNyDwhmMbW+c00+WSXzYJdzcQ2Q+AbC82wYu3tlHOcktc
	 4luFjiSuVPWoP/jqxlQ7xhjz3CW4oTXtCPiKwWyydrjNOGLDCdnU4lKM2Unb5R6Lai+xI
	 BXrFiX6yQGKBVgoo5FkOV3fEa47a/Fs7h/v+sVX/0nlEdywkUQebZakzXDj6rxb+F6lh7
	 9dHsc0lVKZirOVP7TEuk1ZQEuTupRQZTvTGRzanjRDW+v4ObZy4huOSEogQOU79/cMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
	b=SD7DkasUDC/bDBK6crcPIokl8xDn8ntGYlkPJzbQkCloQC42/JjI+qxj2wSvmu9tHmTb
	 JWIatpOP09wkUg58DrKaHY/af95nmUhm43RmtayiYrBhHCtkvravox8E2NJXEzVHFDdNK
	 bgPwMBRroIaUo3mW/8C97tj6eD0Zaqf4QJPND/px9qZq2HCC2OFYQM6N1jW7vCRGMs/dz
	 bz4MZRhKIJQuppOxfYZyvnbZgJXEXJQbqhfENEHXwp/cJB6sJ8J5hIyAmzF8s8LFMKx3y
	 ngFDx5snX3rB3anwBW70i/orgqAyQgDcm1+QvoXSllAmrpTcumD9n8U1SJBZDxBAQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPnh0C1k;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08526606A335
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08526606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPnh0C1k
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6d68de53053so1916689eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575589; x=1797180389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
        b=mPnh0C1kvQMMN45OOAEmlv9lx2ZRsIQOnc/TKgpM+sIOj2TRompB0bOALObxVzSTuG
         6PDUcWuZ2yCbzNnyz1xawLd/pv6KBJDst0JTty4hi7d8RYW89uK/drEIliFl4xoVXrDV
         Qc8CyaWFHsCnULQ1IN2lgPYE1pY3KsyV+ZTqc10uFQwXWghUYZeZImflWPuo2Xm8wuEG
         kA2bEqnWG8/RFJ3UUSHiC7aSH5ebGk+MGntWdauS6p5/e+62zY2+a9Sw0ZMED/aNVeoj
         GO96sKinwFqFhwMyEO2SrFhvVot1Vd/3ts+7sB1zB3QhCX829FUp50ZB0zx5JqE77okZ
         ebaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575589; x=1797180389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
        b=W7umvM8CcKQp/slNQP0ECCzALOg53egUgMqen+YVDl3JnenTTL5izAbcOxN1IRVEXk
         sfWALqqe5vzizgPV3JZozAJL/aagTk59ycFvoMP4dGwaxX9VtcJN2vU+rOCkz92gDEkj
         4/vFLl9udbtpwLgh6bzuxV6AUtaJZ8BHTpixiElE4Fx1N6rH4limsrqIh3Ubk3y9ksZv
         ewxIgucKosfXqhg/I091rN2X67Ggpxa99u7FwKnfEIo5GrSfj3MAdR6qi4f5eZWVofgQ
         oT6XuaZVFtgST8CKQQvc5BTL4Oh78HGSGZ88C8D3AE02FxkMrfxVua4efOpo437bMURT
         rAIg==
X-Forwarded-Encrypted: i=1; AL+hErH9MM/NZdz4IB47N6i0swks74HYz/COeDHvWSDNZGXniNpZbB4WmuzuOgiaqUGDdcH9DdppJFQCBUvW4Qg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H+hKHQ4n0BFL4QUkkn6tqWAszsO5HjkAwLF0WlCsF56SIG0g9
	A3F5h5afl46tLZZovQp/6/1z6g14DCiLE+kCrudampKEF0p4P7cE+upaD1tvBkx5fIA=
X-Gm-Gg: AZFdTZdQzJLt5XUSHVl9yMm7VrAh2ctWsnlr1I/QTirJIKbUqvrRSurNalhgwcE0OFf
	8LKPTFtfHaT6yDEt0prqjKRKzdC+/w+c9en35wrhP8px8Wu/1RRvuiIBw5eEARt8Ka50LGoDqf6
	AVxgPGIXDANTEQuPPCXYb69xjCDVjI4T7Vma8AMUN4Ch5HMuiZdsgW/WR3k8XhNY3oq/Uyl+3zV
	/tEoxxtEjpsm4GuvpPWQ0f9+ik58MyrFmx8Ep4hvjYb1LFLHAl2JqReIwiu3/EZnKaAqrrQ4elD
	QOHnjw9xn7zgzJTn5yo5mIxkW4AuhwCJJQKxbsJTaiDC3RzXQpWGzNxOkny4YHieSq+KBr8PLkK
	RP0ieU4LEgm8RNr4BWd4B61Q6PfQyedjiFslc/j1MkTUhZvK0PkokQ/7xHluamixzfyBdPOq5KG
	PyxhwonY/1fEnUWBEY/EDEmBUxkw6CFhKuenGTYHCrKlwwcMX08oZFkM9BRPDHBYW3RJeyt1JP4
	gQ/jncA47DrOzfaXCcAEq8dqul78pVsG3abGBgldWp2igA2mucgr2YORtlEFvH3z4j72kG5GbHs
	tWkslOz9V22wFDYTq2icKbLIy8y3vyhaZxze39wOD9UByQ==
X-Received: by 2002:a05:6820:3399:20b0:71a:e7ec:1cdb with SMTP id 006d021491bc7-71bf20a447cmr4680938eaf.47.1796575588970;
        Sun, 06 Dec 2026 08:46:28 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:27 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 03/21] ALSA: mixer_evo: Add tlv for mixer channels
Date: Sun,  6 Dec 2026 10:45:47 -0600
Message-ID: <20261206164605.3509988-4-mrwillporter@gmail.com>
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

mixer_evo didn't declare tlv for the recording mixer matrix which seems to
confuse some userland programs. Add tlv definitions to fix this.

We still do not add tlv for the crossfader (generally labelled "mixer")
because there doesn't seem to be a way to declare this so that userland
programs just keep it as linear as it is and should be.

Signed-off-by: Christian Ruppert <arc@gmx.li>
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

