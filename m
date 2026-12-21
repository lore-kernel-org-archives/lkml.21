Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865464;
	b=IKvOh/YLbEmrQ060qm7b8EBJCcJ0U9JUUPx8BHK8MJIMDuuoyfAqPyleJP23nNqic2qJ
	 ybTuVyrK6CrBbcT/HelCk0OZUfEJf6CR9JqwQPy6IW6k0WqvtR4mEv95kBHGOTc4WON88
	 1+oT0KJPppaCH/XSbUwIEDh8ajUzqyNyRafIfO1c2i6WEBp1fTWTSvt6IDZwSjOMtwN24
	 lGOSmznn/zv0TZDkJKxSHvb6HH7euaVqoXM+zLES+22PuuiII3RfwzuDbTK4EyjkN96yB
	 be74l8jZskDr2XVDwpt4mcseMVCIrkfjDAhZ4oNer9+G9sxTMbyXNs3I+c3VYlEIJ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
	b=fZGGnZmQumGfhKoy+X3QVa4s6V1RYzorCV5leRTt5BD1ScJ5i1sG1YTWhlqJjH9Wi6sw
	 +hNk31DXBGKJph8T2r4aJf/a+47Q+DnmrBt0RZ4yJ1n+06h/MamhVwpnL6+5UluryOF81
	 k6nRxssb5/vpctKGCPKVR89so64Yo7xX3Ai3b0hVjY5IFFQXMgO99tKMgA20voJOs9G1d
	 vVpyBPgBGeBh5DtYHS9Tfnf/Osfwmuc41XNzUE4P9f7CZV1cOW3t+a++OoYyDVm1xC1PZ
	 rMS7QTpjnSP3JGgYHywwHZtk4ve5PVbqacAXAioXSknHyMUC3w7pKEjrFwyGv4Qmyhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aFu86pIl;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A11606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aFu86pIl
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-74ab99038afso2778125137.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797865463; x=1798470263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
        b=aFu86pIlzOoN39KvFZMkOQln4ATOLgnA4ch+qs3pS8mBs45UC7Ml++P1HU0Gbm0UaL
         kjt7smms9o4IPHXy+LnJYtvmE3XhasoT05O+eNO581zPF6y6E4J+X+5A7ux4W0uZogxP
         eMGyQMKR1JAZUng6ayhSZDchV94wpcArphq8U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865463; x=1798470263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kfrUvrjxXaD0u/mnASbq4TVMFHJsBWUFzp7qhI8OS/c=;
        b=bu9Es4C9eKB+HZYz8v6LrTZokr0hs+BvFT2xdPrvfFwgd5XfCywswne9Fx2I1yTnBd
         2sedxYQQGLBXYBrYW2lQfZdYZIlujrY2JvxA2C5jH1P7vrEDJ+6Be6JHpo48mt5Befhm
         4f6wGJyY46Rv9FS5TeIF3BxJS7UTJjGGFCdx/y3hGn+zX/jzMD08/u8BjpxWZo/H7dZW
         WBYjDMT0fOiKptDX3vR4tuS3GMJUzYzIFWqidHiwrIve61q/pnlWPSBgptNutF5qr+Fx
         Vc04k5x2+KR6doEGGzOLZlXN34NzYcQ4NeAIagsVMLos/x1sLfQhTvCRzx5LF38B1n4J
         Batw==
X-Forwarded-Encrypted: i=1; AL+hErH6HK4uWsdYrEf7amcwg9oIxNyUqgdRdux4H1o5o3pfam59Fslt7yNefM3mcN7mX0mvxEvwKzQXAByWqZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUqleV5I1jODwh1V5ryqBVUH+1IkoCdJuhhTGahshDTTv3L07K
	UeOSlXWzJvfRmuDRvbVV4zk6TE5CNWK2WrtmpQuPxSda7btpQXazp4vrGzhDt03fzg==
X-Gm-Gg: AZFdTZc4VGrLlOp3SJDvq9/q1UFfQSxkfyGjiuI7Hu88ISTIuOEsRNzNp9YqQ6qas7e
	nD8VjTl0VOGZNz9SXbOI2tI9PLmGJo/ghqnkzyjc4xpn6lJoLv+5oSVIpj6IMpN7hl+nqaYzyW6
	FInbNPo0De4IkPKoNkRb4RFFgwEsK9YMj0gbcyYnqKgbIEgHu5GDNfUaTNeW5Ldc2F23zeu5ucP
	7NunljRTVQFsXbHybG6uTXkD5lJzGLfnQ+sKoz/uD7P431TI3EFA82bhMuD/JZ2X5ZXvtxRGU/A
	Oo9oHkbM0npct+Q8sp228vNQAKCS7QEhmbtJ8aeV2l25J6ZOyaKjy7V4m/C55W9gN91g+BYQSkS
	+2V0e6Nn1qdN4tmPRsQggdO7SL6AXFgfrCM6sCnvncHtxBifPMbE4LkQjA8vbnz8ggsggIhwyTJ
	ORYf45UsUGTPcEro8TSfBXVZv0FZmpV7Iea6/Mejel1PvNe9hVcavDuMiqevMUUITnryrGdm3T3
	5hbNfJShMJRU38zdXaJQxBDJhgbww4ODk4p1lMLloG2JjnOK6t5e+uqwQWyP1msVSAuSrm8vsUy
	aplw7VQ6Rlds99pDGput/29CQIqEvomy1P8IMsKYYijVf4yhJWtcpK1GtdL5+ZmYNpK2RoVS4+C
	d7MSuTLuMduaGXJIbASG9OFIAP9Q22r5H1DDjgA==
X-Received: by 2002:a05:6102:cca:b0:7db:1611:4871 with SMTP id ada2fe7eead31-7dd9091d04cmr2485862137.31.1797865463161;
        Mon, 21 Dec 2026 07:04:23 -0800 (PST)
Received: from seobrien.c.googlers.com.com (217.179.85.34.bc.googleusercontent.com. [34.85.179.217])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm2324730137.9.2026.12.21.07.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:04:22 -0800 (PST)
From: "Sean O'Brien" <seobrien@chromium.org>
X-Google-Original-From: Sean O'Brien <seobrien@google.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Angela Czubak <aczubak@google.com>,
	Jonathan Denose <jdenose@google.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sean O'Brien <seobrien@google.com>
Subject: [PATCH v2 1/2] HID: haptic: fix switching back to autonomous mode on effect erase
Date: Mon, 21 Dec 2026 15:04:03 +0000
Message-ID: <20261221150404.2791769-2-seobrien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261221150404.2791769-1-seobrien@google.com>
References: <20261221150404.2791769-1-seobrien@google.com>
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

