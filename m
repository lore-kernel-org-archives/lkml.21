Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865467;
	b=XXRCfq/IMCVw7rc9vr6aZadPZ1BERRdKxEzxgfZ3Jt4hLXljstURpg/eH+ytgwlAP3Ez
	 jr9AJ0IATQnuPeq++SbI5UvPWmvewvthaAx3h7VimdvNwFmFW+rMJIOEfx1BpmDg7mvIP
	 b5B/5EnwbXTHhwCy4wJB+mzoQjFpBj14Hrgoj5cATOG8Y0pR+Rk37gyXYTCAuPyZKH0sB
	 6UFl4SecvzcDrBn2hxgzUi1M7kzd5nCzonosbjsXmP1Lcxtk8HcTh4Sk1Ujj2aybi+JYz
	 YdSu5xbqZWHWS7Vcx1Wek6gJebKb7DgPj439HvNsCpuc4AVFGSh9CS2jsj0xp0cwNsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Pox5IiaKaVMKHZw1lh1ekpyMjynDpru9bW0hoT1hywE=;
	b=uPKMrDB4ouV2DBmG8LnBsCYsiw1ItmsbRRuNAhvNTqKSFEXyqWfCD4drHv5OAQmShS9i
	 zo0nuEqgoUu8V9+SGEFfVVmdMOjvD0db4+HpP6QZuI4/yxX3P0idvqlNGRsSHcvSkBDkj
	 16UeLihre5nLKOi1BpOMgl91x4M6rsO6XgG22PDOgjGVto7Itj1P2ijLcvzgrA/GoTnae
	 zlMmnOhj20ekL8F6tENeeuw1A0BVF4nXU0KoSIJDr5GzF2174r8BuUhtX/LqlfZqxTw1s
	 aa/JCGOCHusd/+2z+Piw0tZqIsLNjS4q8cx7PKnQaIt2p11tOsz2tSZ7xauXPqzacOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DOi2kJCA;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6FB606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B6FB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DOi2kJCA
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7dbbe2c9569so1314800137.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797865466; x=1798470266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pox5IiaKaVMKHZw1lh1ekpyMjynDpru9bW0hoT1hywE=;
        b=DOi2kJCA/q9tYYfwXnM6NKmuasEbRE9FGlSI12iEAK+ROhpnB8C2yyHHGlUtd4MTz0
         vwdFeF7nEvj8kDMM354hYB3yTJS5sKhT8YCcV9URvNfA2j0JCadX5TuJ6z5seyZkYEgA
         ghuJjwfNERYtW+IsolYtSI0VEhfm9OTS3jVSc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865466; x=1798470266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pox5IiaKaVMKHZw1lh1ekpyMjynDpru9bW0hoT1hywE=;
        b=d9FJMRwCM8yllvgKG4LRtJNVnPykunFLv94uFnMkEpu89OdKtsaHCoXp54GauzLFxK
         OjqMR7t+c+JiCZVncnKbKBBtFn7Dnr7ZLooAu+dWTfx/UZUW1GjYupxIi4ma1dDfnShn
         Iiuod2i6HCd4SQpC70z8hzKl+Fnz1wa+VihFzPjvoowNiM42Zmh3y6wBXCPexhL9hMOR
         9NF83FYIToUy6ZZSYqr074etvwovJVYS/d9avnpNoF7BZsEerTWcJonnb04SCd1nHw8c
         39nW5AnNeHhQuYpazhmRjoN/kOTcayE51SZIgeKa6WsCDR5CfZU8Il37H7uCrk9kIJWH
         b4Sw==
X-Forwarded-Encrypted: i=1; AL+hErHt8rAfkwd77Ymkwj50rOeDkstNq1X7StYR4aUCWQzxgtSe/jwusnBvBIcKrG8i7dnrFWfIyW0L5vyy0YE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnaIUyumgT8aGBw3CRKfEH/AOmvZZjyDyyrymwNA0Ksi53qVq4
	6MmmdZT3BFmYcy73wAaLN6WRN1aq4IDecuTL0LpsJ7kSJJUSV2ps8YnqmAEUhaH/M6GFQVqNE0f
	ZbUBBx/m2
X-Gm-Gg: AZFdTZf6dRXcbeBT4ZibufcyZsGNOgC/GZKWrwr1No0Ww+PKylJrRnpFuy3s2boc5Wg
	htBkV8WwWPaxCCry/VA6o003z5VlE6hrPGlUnHndFYu0UlbVw5pCIKHrm5A0hQuToKjAHw8GgpK
	AlJfF5sRxNJ/pd47169hbQqHXUT8/GQgLHm0OTJ9J5cSgHsi2sIS+ECjaARR2N0AShcRt1MeAPg
	OlMEqvSoY4MqsYI1vsIzPG2FIYqLRtuemvAWXUsGm/NAEipcgeqmqMIQp4Z7DD5I9hBog9os+cf
	MinYGWaQsqotJfiMReIvTK2Ts1M+eVutRD8muwSMmyyIqot1yQn0Cgqe7CAb/3qhnnzreDjZMlO
	sljLc2WNpPCt9GfSf2S8KeCySUqD8kRh3d2M/rVjNSBGbsGRK2EyzZg3Rl45SUSfv8aRp1MEOSp
	3B5AwjpJrJ9goyFA2YIC1ntodyFCNc8uLewCnNnnKzWchG0V2bxcsA+S1tmmPvt53oNLOJ+njOM
	QyqLf4Z5vx56mtEjE6IZ3wwNEXp2fEXg61+T1X/gxDSdaqu7Cw7PGz0i86fQkl99V+QADnSgQcN
	FwwjwGH4pWckNwsIUwnfxF4kIuoR0f08EKazC1iiYUGMnANHB68cafKsnC0//DoVq++1rBkPORn
	8Zgs59Zrm/wZnOkIKU8pcGg1SmG7XSnS/vENe
X-Received: by 2002:a05:6102:161f:b0:7db:58dd:b9cc with SMTP id ada2fe7eead31-7dd908c4c18mr2142396137.31.1797865465941;
        Mon, 21 Dec 2026 07:04:25 -0800 (PST)
Received: from seobrien.c.googlers.com.com (217.179.85.34.bc.googleusercontent.com. [34.85.179.217])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm2324730137.9.2026.12.21.07.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:04:25 -0800 (PST)
From: "Sean O'Brien" <seobrien@chromium.org>
X-Google-Original-From: Sean O'Brien <seobrien@google.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Angela Czubak <aczubak@google.com>,
	Jonathan Denose <jdenose@google.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sean O'Brien <seobrien@google.com>
Subject: [PATCH v2 2/2] HID: haptic: restore autonomous mode on init
Date: Mon, 21 Dec 2026 15:04:04 +0000
Message-ID: <20261221150404.2791769-3-seobrien@google.com>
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

Some haptic touchpads persist host-controlled mode across reboots. If
such a device was previously put into host-controlled mode (Auto Trigger
set to WAVEFORM_STOP), hid_haptic_feature_mapping() caches
HID_HAPTIC_ORDINAL_WAVEFORMSTOP as default_auto_trigger at probe time,
preventing switch_mode(..., HID_HAPTIC_MODE_DEVICE) from restoring
autonomous click haptics. Even without a userspace FF_HAPTIC session,
the touchpad remains stuck in host-controlled mode until Auto Trigger is
explicitly written back.

When default_auto_trigger is initialized to WAVEFORM_STOP and the device
advertises a WAVEFORM_PRESS ordinal in its Waveform List, fall back to
press_ordinal and call switch_mode(..., HID_HAPTIC_MODE_DEVICE) in
hid_haptic_init() so the hardware starts in autonomous mode matching the
driver's initial mode. Keep switch_mode() inside the fallback branch so
we do not overwrite the Auto Trigger feature report if the initial
HID_REQ_GET_REPORT failed or was skipped (e.g. HID_QUIRK_NOGET).

Fixes: ff66b8eebbab ("HID: haptic: add hid_haptic_switch_mode")
Signed-off-by: Sean O'Brien <seobrien@google.com>
---
Changes in v2:
- Move switch_mode() inside the WAVEFORM_STOP fallback branch so a
  failed or skipped initial HID_REQ_GET_REPORT (e.g. HID_QUIRK_NOGET)
  cannot overwrite the Auto Trigger feature report with zeros (reported
  by Sashiko AI review).

 drivers/hid/hid-haptic.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 9497ecc8361af..fd6bafe93e039 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -456,6 +456,15 @@ int hid_haptic_init(struct hid_device *hdev,
 	for (r = 0; r < haptic->auto_trigger_report->maxfield; r++)
 		parse_auto_trigger_field(haptic, haptic->auto_trigger_report->field[r]);
 
+	if (haptic->default_auto_trigger == HID_HAPTIC_ORDINAL_WAVEFORMSTOP &&
+	    haptic->press_ordinal) {
+		dev_warn(&hdev->dev,
+			 "Auto trigger initialized to WAVEFORM_STOP, falling back to WAVEFORM_PRESS (%u)\n",
+			 haptic->press_ordinal);
+		haptic->default_auto_trigger = haptic->press_ordinal;
+		switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
+	}
+
 	haptic->input_dev = dev;
 	haptic->manual_trigger_report_len =
 		hid_report_len(haptic->manual_trigger_report);
-- 
2.98.0.rc2.307.g244b56dba8-goog

