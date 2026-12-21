Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865461;
	b=jimaPBPuxdRcue7dt/8IkGBO9uDNVKDFBrRR1XPlP/eMxuhjU7I0NjYF8kIr7VJSuU0j
	 KjIB6TvbDY9rm4m/dkwki7dTtvDyo5jMF6fzN1FGRFMbidK1FO525NE8RMKWgYXzPtqBx
	 gMn8+Y8CIpayJ4N/UjBYZQam2+Yp39qjQrdP3BsEFIFL4G0HSU4qrH/1YCEn3xCo1sXLC
	 qEfAcayTpSgyg21/6voTEbuxD2J2IuEqy73BiSVJjLTNTmT4FlczlQTjWMVQ1x37b64dl
	 ao7eaGBSsVnLNTjrNhxrFWceM4v3KkNX3f2YFto+8NNZEXw3p5/oXrB4cizdZyvqFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1UiOoBoUlwB4Yrn4bhiqZ6JVk8MNuAAGszSNaPmiVp8=;
	b=3Pzi7yxrD5Xd2K5BBAha1AJDIm3WEGpRM82tS5BdE+3pKQjuEYF7AaIrPBHSg9GelvyH
	 h3k8CtvGopZgGagXam2t75EGG5cplN/xWw0VDUSrrq+4t65IQGoIEPkwIypm9tuoyYcA1
	 es/nkogSeGE/gQHeDreIyHFVg7oBAKdbPdriBI13y4bFY7ELFDc8DrNtwVfiXG3nh8q1g
	 T0sgz4x6jAQkUG3M2YWSjPNLF9Uct+KL/77SVrWB0UGuxkh4DlUJJUpI3UmGlCmBL6/As
	 LoP/CJbkNjroseYlA0b/CgVRfA/gQ2hSMoRYEFYtFrF7lBW9fJm1ay8Qiq6dtH6lOIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=iyLNQQnz;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCF3606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=iyLNQQnz
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-9a38e42427cso116332241.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797865459; x=1798470259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1UiOoBoUlwB4Yrn4bhiqZ6JVk8MNuAAGszSNaPmiVp8=;
        b=iyLNQQnzzYEYwK9yBXPn9bPkhIH8HXrTnVIP8RSM9/1qS+0bHCShC9vps5V8JvxXWg
         KRE6h7aJllRxNE5kNoj/eaNFZs3d8w5gECZvHMNz5dk6MZtKZWCDa1esiTqB0yhbmpxI
         VvVhl03fin+cVNlXEUTbkkRzP+xgwfp3qljqQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865459; x=1798470259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1UiOoBoUlwB4Yrn4bhiqZ6JVk8MNuAAGszSNaPmiVp8=;
        b=XHV3/yfh+YYdUaDo3vVhpmQraO8/Sh8vBR2iGctmTciJcfFSULfcKEOrHsYzmg97+h
         fHY2lab+0WrpIsPCmvvNBaaYWlLUWKWH9OfcxEj9sGvpO3IZKJVbfuHph4Da+Y7yNFLI
         yBkb7qEZpk7J0Q4qZOxgxVm8VEGolJFIM1CWYsuoHgHbhUXUqfs1HWma95CKqQbaE+Zw
         bEapclWBpWIRySGgsjyeae1asSoH70kaoIs9fEAuINLq+CO2hYm1kz+yc2vrMEwRjLNm
         Sv/duSOGyznWrgmTmqozsvnHwdLYGc+m0EmKVqoo8jrZQKiAUSld6rhhs9YEt7m0cI6t
         QXOg==
X-Forwarded-Encrypted: i=1; AL+hErHAdMi6TtRxQrwWwqz1ahowKynyykI062SDJ2WyJJtgHkOtbeT8/WGPE2nuNNLZ1uh1ACGNhtnG9WpZzU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjHSWrpV0cRKLeHHjuPC3BeSao0rvJYqjNWWuGC2wLwZkmeyd3
	WJ/ncsiTVgTd4E09An8xE7jto4HYx3JKRmbZ5igGj3RjAkOKh9qn03irFN9A9xfUhA==
X-Gm-Gg: AZFdTZfpDABOldGioFfdflZWlTr5dHSHjq7RpJNVL62kvW6JBJDDibI7YuFnEvJmbog
	QtQ5Sd+0+fIuaKy4NCvCYfTK40F3unbjfnkdtoQwAjqY8my4IoWA6i2rYV/3SKcS1vm8xGshxKA
	PWjb3HwEppbypN3qfSBcnsazXRW4VONPnyjxzuo1yQvHy0I72jEcK/rc6q0TQdW3xZNCYI6YUt7
	O18hHkRJzGFl/F1/VW99xBwRxaedMmNS5QgsQCKb8KYfB75274xu1H1zmxBDkue9V3tkQkxhL6u
	Dfm9zBEmQHfrjYbfmbmKhKoHm7KMVLewXUoRd2md6M5ZXNqkXA9Ymy80fDvKscS87AOmpuwGJBJ
	T1MGFYuU0XyC+yXGdO7cWuNbT1gNGrZjsEY1sBVVrZTXq2253tE/jGNfIGbsLjG2B31oKLNWvds
	2S8U98ofjRe5PUXBy6YZxTyAFxQRtrbOzeeW8TYSSNlWN7cljijLWIvXgq/qY+Q8ddiOgfo6OmQ
	e8w0posGewYBOGMGiudxrqih0DkENHy0UXxxUpipgv/w6B/+LtdDBBwygNGWS+N7kzQoCpkoYVI
	MhbOn7JF8LUd21yHIRz1xQ66S0Z7VUe2yWoNzlUcPrJJOKu4rIfk/aONEPQhk2OnGZSl2lTfbcM
	gxYyl6LuJMBlWTttpOfFSJwv6kKS9UqA4gU0SvFqq7U7TfwAm0p0qxRO0vas=
X-Received: by 2002:a05:6102:e12:b0:7d8:70b0:6b08 with SMTP id ada2fe7eead31-7ddbbfe20b5mr113161137.8.1797865459519;
        Mon, 21 Dec 2026 07:04:19 -0800 (PST)
Received: from seobrien.c.googlers.com.com (217.179.85.34.bc.googleusercontent.com. [34.85.179.217])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm2324730137.9.2026.12.21.07.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:04:18 -0800 (PST)
From: "Sean O'Brien" <seobrien@chromium.org>
X-Google-Original-From: Sean O'Brien <seobrien@google.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Angela Czubak <aczubak@google.com>,
	Jonathan Denose <jdenose@google.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sean O'Brien <seobrien@google.com>
Subject: [PATCH v2 0/2] HID: haptic: fix returning to autonomous mode
Date: Mon, 21 Dec 2026 15:04:02 +0000
Message-ID: <20261221150404.2791769-1-seobrien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

This series fixes two bugs preventing hid-haptic from returning a
haptic touchpad to device-controlled (autonomous) mode:

1. Patch 1 fixes hid_haptic_erase(), which currently inspects a freshly
   default-initialized local ff_effect (WAVEFORM_NONE) instead of
   active effects and therefore never calls switch_mode() back to
   HID_HAPTIC_MODE_DEVICE. It also handles updating an existing
   press/release effect in-place and waits for SET_REPORT completion
   under auto_trigger_mutex in switch_mode().

2. Patch 2 handles touchpads whose firmware persists host-controlled
   mode across reboots by falling back default_auto_trigger to
   press_ordinal when WAVEFORM_STOP is read at probe time, and calling
   switch_mode(..., HID_HAPTIC_MODE_DEVICE) in that fallback branch so
   the device returns to autonomous mode without touching devices whose
   initial GET_REPORT failed or was skipped.

Changes in v2:
- Patch 1: No changes.
- Patch 2: Move switch_mode() inside the WAVEFORM_STOP fallback branch
  so a failed or skipped initial HID_REQ_GET_REPORT (e.g.
  HID_QUIRK_NOGET) cannot overwrite the Auto Trigger feature report
  with zeros (thanks to Sashiko AI review).

Previous version:
- v1: https://lore.kernel.org/all/20261218212411.2729790-1-seobrien@google.com/

Based on hid/for-next (05d8c8475bbbe).

Testing:
- Compile-checked per commit with W=1 on x86_64 and arm64
  (clang-r639965, defconfig + CONFIG_HID_HAPTIC=y): 0 errors, 0
  warnings in drivers/hid/hid-haptic.c.
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks on
  both patches.
- Hardware tested on an ELAN2705:00 (04F3:3377) i2c-hid haptic touchpad
  on Linux 6.18 (v1; the v2 WAVEFORM_STOP fallback path is identical):
  - Verified Patch 1: erasing/flushing uploaded FF_HAPTIC press/release
    effects restores autonomous click haptics (Auto Trigger returns to
    WAVEFORM_PRESS).
  - Verified Patch 2: booted with Auto Trigger persisted at
    WAVEFORM_STOP (2) and no userspace FF_HAPTIC client; confirmed
    hid_haptic_init() logged the fallback to WAVEFORM_PRESS (3) and
    switched Auto Trigger from 2 back to 3 on probe, restoring physical
    click feedback.

Sean O'Brien (2):
  HID: haptic: fix switching back to autonomous mode on effect erase
  HID: haptic: restore autonomous mode on init

 drivers/hid/hid-haptic.c | 87 +++++++++++++++++++++++-----------------
 1 file changed, 51 insertions(+), 36 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

