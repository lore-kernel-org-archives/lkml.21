Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629060;
	b=uV2NMiRHA2P71dtYnqZ/OQwuy6apgXB5BlOL0LjbIdD9Z6bTxz6g/5VwUIO2yhsiv+FL
	 MG16WdK1pgjCWmGMqYS5qQ6A9Koppae9uHffcJ5ihoHrky8D4WycJFzVhGoeM0c6mLsQa
	 Z4RAaVGJOOZ23SN9qUS1NHfJaHRwzd0uPF7foC7orQsUL/d426V0UnuVtzHwmC4HQ5wi7
	 zVndkg6vh8cWcfFLvRJlL6KDpFfj8n27NGrR7+IA9l7bnRcUWv880tCIe+PL28C7RZQRt
	 NmghQrxDKCA1knuvNfugikbI3jurCLr4VYtvvzRSq5jzpRFvEXfKG+kQuKi1vexs9cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ciT8m9O9wu/AckoZdETuyl/KKZ6lZk32nGWxNFlcSkg=;
	b=h+vx62WaL1fvj2Ov1tVEWVrw/cC2YmpdkPGkNuYRMwGMKuyj+4xT2Fa9thHAGeK+qy2u
	 rHUNfSITT0ejHOA/ZykSi++jPYZjaraangjpxdsN6cT8dF1qXqiezIpCosy3VB4+J4tk9
	 fhON0RV3NQxuPVxt60KQQMeiXBhmPdMofm33E3NLe3+6S6/BBBmAjwf6UnW+RgCy/S+JX
	 FrYDOtPARAvyPJ1sY/0Z3mCsBnYUIcc8g8Og8VXj4/y0pVqtQytLB91rj1g33sifqdoqb
	 WNA0R9gB5Hds45OpcNKNrPb0EUz66Yx/SRHj2Qi62ySjViWyWBynrgPYdtLuJWFQykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seobrien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="i/0Op6t3";
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5923C606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5923C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seobrien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i/0Op6t3
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so506872285a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797629059; x=1798233859; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ciT8m9O9wu/AckoZdETuyl/KKZ6lZk32nGWxNFlcSkg=;
        b=i/0Op6t3bQOsmYsy4ZjcbVjrScXHQprDjSfXWwI/X6mrmEIJ0Hy9RFlNCeIigQyAAL
         w6eE/1SSkUEMSFcJnMpWWne+st2jDivaUC1gxIRPyLVK/N2WMz5TMhb5ljy9FPPr7MHQ
         mfnFmfC4EZtS3V2A2VeRPrR0+2TbE9dvsB/A1il3qh9FbM6sO3jgYdWZ77xaxQJm0KRG
         2G2VDCMhRZvSm27XmsxaS2DimSmR8OrTaz8M2WlNuSvUMOzhMbspQlGyqJTOMEdAJ93B
         e9Vkc/zV4xBIkY/6k3JwIJbNVn392l2iAs4MhIIErwmp43q/35/3i1KMMKKGruiMMxTj
         eMTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629059; x=1798233859;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciT8m9O9wu/AckoZdETuyl/KKZ6lZk32nGWxNFlcSkg=;
        b=uZsGEej+fWv4lB8cokCIFC/pf9GJrUYLQroW3zdFG+Jfc4dSlPHFK1MAGJSe6JDEem
         olaHNHZysOF2+77PrDB1xjP8MVcTZ54ymT/HFi7FZvL741rKQucgZw0gfGyWfLmYLdzG
         wZg/4IAvTXhBwHN5ulZAyT9OSNRJVSm2liOpiW+h9gO1b3L/TWoTpXgVi2tNh53zcJhK
         c7lGd+DbEaEj6/K1K68ncYUL12nvefberjPNqFkdWijSAGRcKk9qfqlAvB6QgrAyRQbJ
         O73Yisz81Yr+tY0gG3F6DeHj5jecYKMPOSyk/4Zrih2O8zOFkYJ8mRRTFCKcKPi624if
         MqIA==
X-Forwarded-Encrypted: i=1; AL+hErG4eSmVku0B+mtOdXc13QD5BwWTy+Ylrn7aV/4qv0CzvDM4kPap/T9K7FgyHPWQpV8KSACbgpJ1bZfMgV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6PDo4FhRXYeD9AiZG+1HMrx2s5+TUHdSRODoo40AwAxxsH5pg
	h9X4zNtYx4LqlTLxnpVjX/Bg3i/ZgmSGZaU2V9SQwleucielVbnlXsW8KVI5p8B/QhzAKcEfsxh
	HAXsPYBvFrDkEYQ==
X-Received: from qkbe14-n1.prod.google.com ([2002:a05:620a:a40e:10b0:949:b6e4:de0e])
 (user=seobrien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2888:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94f116217demr1222705285a.34.1797629059015;
 Fri, 18 Dec 2026 13:24:19 -0800 (PST)
Date: Fri, 18 Dec 2026 21:24:09 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218212411.2729790-1-seobrien@google.com>
Subject: [PATCH 0/2] HID: haptic: fix returning to autonomous mode
From: "Sean O'Brien" <seobrien@google.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Angela Czubak <aczubak@google.com>, Jonathan Denose <jdenose@google.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Sean O'Brien" <seobrien@google.com>
Content-Type: text/plain; charset="UTF-8"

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
   switch_mode(..., HID_HAPTIC_MODE_DEVICE) in hid_haptic_init() so the
   device starts in autonomous mode matching the driver's initial state.

Based on hid/for-next (05d8c8475bbbe).

Testing:
- Compile-checked per commit with W=1 on x86_64 and arm64
  (clang-r639965, defconfig + CONFIG_HID_HAPTIC=y): 0 errors, 0
  warnings.
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks on
  both patches.
- Hardware tested on an ELAN2705:00 (04F3:3377) i2c-hid haptic touchpad
  on Linux 6.18:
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
2.98.0.rc1.278.g4ba0cf19fe-goog

