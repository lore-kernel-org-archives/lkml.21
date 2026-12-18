Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629064;
	b=QPAosIpmM4+2x34JD+2Bfwd9dG/+KfQu/y/9bhhIJaweveOjPiBnn0TOYtSpt1OOq4vJ
	 WNmjqqXbUJwug9Xzpm+Ze5M6+0qW969iZa7LzvbnbKIZeALiXm9355frl8wn/rcQRKIjJ
	 kjuCfH2zJAKiD2cuKPFVwr60lnrjjTDIcAqV9toifj6vQud0Tk3vIlcnZ7iIitvVMOvsJ
	 D5youn3wvvEkwJfHvKs1aVrs7emS2r6IbBcDpOvQby1HIeGhWdn56y22ffjYuwGzRRI2G
	 SrGQsK1FFgtj56qObeXBKl02xIjGIQ2w9Y42SH2vRKTSyN/2SjGXN/VJlbmg3Lx59Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
	b=xgv/CrksZBQ2T6zofdmBr1ghjUjt4lY0zcu3M1T8rPGICXLZWPbWsi0sWnIGhOgFuGiI
	 fORrJqF/pSQ1HSvDSgz4Fwgj2sUgiuHbIhmqISyIpUC3hZPp838VLk7qcKFEDyk4FI68V
	 3Aq2ZTz1/kxf8hNq+9Uo0SF6EIEhP3hZwao0M/OrjQuA1QIrSROGq4BFSz4iYPnShsZ49
	 ncR+MkR82niGL/XRfh7Whx8VMcFeAwF2VZ28QTl6Aw1yyDr2/VJN17NxsXU9SnjTBw/Y3
	 VCW0dsgHkAN58SKOiLr5zGhuzP/FGYf1txnH6SN/fyHwHA9dbOyGgLFDFh1UOoXk/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seobrien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GP8ANa4+;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D5C606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D5C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seobrien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GP8ANa4+
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363763b556so43965181cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797629063; x=1798233863; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
        b=GP8ANa4+Dx37vrieDu3pntqkuqMCRYanoqXfjKJFOq0yy0elTJkUhe7AY+2/6qWOoa
         1Sm5ZsT1qsvjUX6Up91xeLbY3/FM0c0lL62xppfSGCGoRvNoalysIrBAw1OL6wmJGOAe
         FzpFfsKOWpQL9sf6Bz6UfTIpQBKPMdwqJBbbokYpMiLKH9jIqBDrNaNG7J67wh70lC+O
         uaWUmaPZODEkdpGlZdaPSxuy3EGY/ooLZ0ML+/gFCxwQJB/IdctIYzQZH+/4xYiLE2+A
         Fdr4PWQUGQ3mCvrTkVQYThcRuh3GBEe4m+BS6v0jxzG9Qrp5RyFKX3eiV7eJxadyGwmb
         6f2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629063; x=1798233863;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
        b=deevNQSkAiWBS2XvGX2bycH318thllO+TcZSsdhKD1I8aWHP5OUFAl3nYsuusdt0/V
         6+EMAW0OafnaF8dAFog64alHzfbAMW4DYuaZ3kf/ElhEzNUq58RrSipuyOgWe0VJEORQ
         MxopyIpXvApl8BwIEFwGY1Hv0/PTp5+DTS0h8Qbh/nTBscV89HE8ZfGLSbnjdoTlEynC
         7MMe+yQ2/thVtGtk9AJhJSX/hc1RDHfj1wKro/KZecmLyMZEh2JTi5BK1OpBbKqby6F8
         JSOioVV0MyQvI+yInZ7caUYFdLV/dCC+LL4qJsM1MHyLvGvLmrMbWa84zcL9kzKJuShe
         iKaw==
X-Forwarded-Encrypted: i=1; AL+hErGFEwiHN6hX7wXDzuU5RxN2z1G97fen90ulJmPxYF7sRIcQD61QrlPE4AWlLrpJU7HzSZ6vnVdy+Lih5dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj3F85kkeA1NN+q3mAGSkWlJJ38Uj7hV0SqyEV/B5aCcNwLSUU
	6xLHT3z0uMBBJt1WVYxaINK9Acpnul/k/gE9e9Kfyp9WGl+n8cB836eGSqMS1esPX08wdtOjzjQ
	gII6hvQpD9o9Pbw==
X-Received: from qtvf16.prod.google.com ([2002:ac8:6ed0:0:b0:55f:3788:df88])
 (user=seobrien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:178a:b0:560:33bb:8b49 with SMTP id d75a77b69052e-56050b0f2a5mr123122721cf.58.1797629062760;
 Fri, 18 Dec 2026 13:24:22 -0800 (PST)
Date: Fri, 18 Dec 2026 21:24:10 +0000
In-Reply-To: <20261218212411.2729790-1-seobrien@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218212411.2729790-1-seobrien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218212411.2729790-2-seobrien@google.com>
Subject: [PATCH 1/2] HID: haptic: fix switching back to autonomous mode on
 effect erase
From: "Sean O'Brien" <seobrien@google.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Angela Czubak <aczubak@google.com>, Jonathan Denose <jdenose@google.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Sean O'Brien" <seobrien@google.com>
Content-Type: text/plain; charset="UTF-8"

hid_haptic_erase() calls effect_set_default(), which sets
effect.u.haptic.hid_usage to WAVEFORM_NONE, and then compares that same
local variable against WAVEFORM_RELEASE and WAVEFORM_PRESS. Both
branches are dead code, and even inside them switch_mode() was gated on
!ordinal, which is false whenever press/release waveforms exist. As a
result, erasing or flushing FF_HAPTIC effects never switches the
touchpad back from HID_HAPTIC_MODE_HOST to HID_HAPTIC_MODE_DEVICE.

Reset the erased effect's report buffer to WAVEFORM_NONE and check
whether any other active effect still uses WAVEFORM_PRESS or
WAVEFORM_RELEASE before switching back to HID_HAPTIC_MODE_DEVICE. Also
handle updating an existing press/release effect in-place to another
waveform in hid_haptic_upload_effect(), and wait for SET_REPORT
completion under auto_trigger_mutex in switch_mode() so back-to-back
mode transitions cannot race on the shared report field values.

Fixes: ff66b8eebbab ("HID: haptic: add hid_haptic_switch_mode")
Signed-off-by: Sean O'Brien <seobrien@google.com>
---
 drivers/hid/hid-haptic.c | 78 +++++++++++++++++++++-------------------
 1 file changed, 42 insertions(+), 36 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 9e50276c2dc56..9497ecc8361af 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -234,8 +234,30 @@ static void switch_mode(struct hid_device *hdev, struct hid_haptic_device *hapti
 
 	/* send the report */
 	hid_hw_request(hdev, rep, HID_REQ_SET_REPORT);
-	mutex_unlock(&haptic->auto_trigger_mutex);
+	hid_hw_wait(hdev);
 	haptic->mode = mode;
+	mutex_unlock(&haptic->auto_trigger_mutex);
+}
+
+static bool is_host_mode_usage(u16 hid_usage)
+{
+	return hid_usage == (HID_HP_WAVEFORMPRESS & HID_USAGE) ||
+	       hid_usage == (HID_HP_WAVEFORMRELEASE & HID_USAGE);
+}
+
+static bool has_host_mode_effect(struct ff_device *ff, int skip_id)
+{
+	int i;
+
+	for (i = 0; i < ff->max_effects; i++) {
+		if (i == skip_id || !ff->effect_owners[i])
+			continue;
+		if (ff->effects[i].type == FF_HAPTIC &&
+		    is_host_mode_usage(ff->effects[i].u.haptic.hid_usage))
+			return true;
+	}
+
+	return false;
 }
 
 static int hid_haptic_upload_effect(struct input_dev *dev, struct ff_effect *effect,
@@ -245,7 +267,6 @@ static int hid_haptic_upload_effect(struct input_dev *dev, struct ff_effect *eff
 	struct ff_device *ff = dev->ff;
 	struct hid_haptic_device *haptic = ff->private;
 	int i, ordinal = 0;
-	bool switch_modes = false;
 
 	/* If vendor range, check vendor id and page */
 	if (effect->u.haptic.hid_usage >= (HID_HP_VENDORWAVEFORMMIN & HID_USAGE) &&
@@ -268,15 +289,19 @@ static int hid_haptic_upload_effect(struct input_dev *dev, struct ff_effect *eff
 	fill_effect_buf(haptic, &effect->u.haptic, &haptic->effect[effect->id],
 			ordinal);
 
-	if (effect->u.haptic.hid_usage == (HID_HP_WAVEFORMPRESS & HID_USAGE) ||
-			effect->u.haptic.hid_usage == (HID_HP_WAVEFORMRELEASE & HID_USAGE))
-		switch_modes = true;
-
-	/* If device is in autonomous mode, and the uploaded effect signals userspace
-	 * wants control of the device, change modes
+	/*
+	 * Switch to host-controlled mode when userspace uploads a press or
+	 * release waveform, and switch back to autonomous mode if updating an
+	 * effect removes the last press or release waveform.
 	 */
-	if (switch_modes && haptic->mode == HID_HAPTIC_MODE_DEVICE)
-		switch_mode(hdev, haptic, HID_HAPTIC_MODE_HOST);
+	if (is_host_mode_usage(effect->u.haptic.hid_usage)) {
+		if (haptic->mode == HID_HAPTIC_MODE_DEVICE)
+			switch_mode(hdev, haptic, HID_HAPTIC_MODE_HOST);
+	} else if (old && is_host_mode_usage(old->u.haptic.hid_usage) &&
+		   haptic->mode == HID_HAPTIC_MODE_HOST &&
+		   !has_host_mode_effect(ff, effect->id)) {
+		switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
+	}
 
 	return 0;
 }
@@ -342,37 +367,18 @@ static void effect_set_default(struct ff_effect *effect)
 
 static int hid_haptic_erase(struct input_dev *dev, int effect_id)
 {
-	struct hid_haptic_device *haptic = dev->ff->private;
+	struct ff_device *ff = dev->ff;
+	struct hid_haptic_device *haptic = ff->private;
 	struct hid_device *hdev = input_get_drvdata(dev);
 	struct ff_effect effect;
-	int ordinal;
 
 	effect_set_default(&effect);
+	fill_effect_buf(haptic, &effect.u.haptic, &haptic->effect[effect_id],
+			HID_HAPTIC_ORDINAL_WAVEFORMNONE);
 
-	if (effect.u.haptic.hid_usage == (HID_HP_WAVEFORMRELEASE & HID_USAGE)) {
-		ordinal = haptic->release_ordinal;
-		if (!ordinal) {
-			ordinal = HID_HAPTIC_ORDINAL_WAVEFORMNONE;
-			if (haptic->mode == HID_HAPTIC_MODE_HOST)
-				switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
-		} else
-			effect.u.haptic.hid_usage = HID_HP_WAVEFORMRELEASE & HID_USAGE;
-
-		fill_effect_buf(haptic, &effect.u.haptic, &haptic->effect[effect_id],
-				ordinal);
-	} else if (effect.u.haptic.hid_usage == (HID_HP_WAVEFORMPRESS & HID_USAGE)) {
-		ordinal = haptic->press_ordinal;
-		if (!ordinal) {
-			ordinal = HID_HAPTIC_ORDINAL_WAVEFORMNONE;
-			if (haptic->mode == HID_HAPTIC_MODE_HOST)
-				switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
-		}
-		else
-			effect.u.haptic.hid_usage = HID_HP_WAVEFORMPRESS & HID_USAGE;
-
-		fill_effect_buf(haptic, &effect.u.haptic, &haptic->effect[effect_id],
-				ordinal);
-	}
+	if (haptic->mode == HID_HAPTIC_MODE_HOST &&
+	    !has_host_mode_effect(ff, effect_id))
+		switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

