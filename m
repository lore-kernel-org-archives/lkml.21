Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634681;
	b=kdTy3hmfyQ6gpYP9laqWoW5XcCWj8o/hBQ/w2pmkpmA/7gEq81dPXzvKGcknlut942d+
	 Uoe13mdCWQ8gkOb6hPf93wrxcmkMXXIpg8GzWgM7n+6XkyyV/EwSYky0VAqISOhpfRQbH
	 MFJ+Vfdvcd6vmNa2cJQbbshl38Xkbj+0q7pyFmgAOHaDZCI7l5eCnfG/nLwMLMEWCa2QL
	 9YoaY3FmYGisMbYLKepfd5uUFx72YP0AVMLrsYBud0vChJGiUqcGLhelimBGyqT6anoYP
	 HDTiE+cNEYfdKsjTGr/9GMF2HfmDACxsGcLXDi3XXMfUTawWfz4YcFR82SFgU0/urtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3RZckXKy68+KCPqqfFcgiO2QmEiBOf7Zm4h2YO4jlSQ=;
	b=fm/EIIO2RI1IN9YlbogF/qfJ775oGHRRXMs8zatkodDx9OOyC35RO7xXr70mQnupTrF1
	 lhdRtNKAPbEWB4ogMVbqbwgrG9NpSM2Z7Ogvdu8HbK//pNYr8EvZKzZP/rgKscSzXhkVB
	 LMPZXfSn4gk81oeYViReO1m12d3APg6q3hmxrsFLNNzRrj7t8tGVWZt+02g4+zR/u8Cpd
	 eMO0kjqQ7KL7b1WutZI3mPFRT6NljHuHOyTuPpOUloQTrCzzEWjCdCmLld1z78P4ZBjUU
	 riIhBnnei5Isc1XOLyR7S7Dc549Qxg0DtAL76ub0Ks66CIxGVLDM0Bal0LlwS/xNhbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yw504nNI;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFD6606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFD6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yw504nNI
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc0ef5835eso7192183a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798634680; x=1799239480; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3RZckXKy68+KCPqqfFcgiO2QmEiBOf7Zm4h2YO4jlSQ=;
        b=Yw504nNIkbwLwer300cR2t3sLOfNT/64gB3mBLUgL6KlBvoLn+UR0CL5YOOLHk/CLm
         WmHoQaBfgX9w4+aNcXwrLxlPYrnUxKCW7EtE1l3W29oqbP/J+WOq272Q32xldnCqF+Aw
         J2AxTSWJoa586oCrVSiZMP0bSEzo6DkjGzpoRQKv75Ynrqsi2vaOQYUVByAIJgf9AdzM
         5+wGN50Cjvs4yQmIWuf7ItWdbdprw6pjvEaDLqod8BcB+4zjgShCeWCRiKjYgKTgUjkw
         8J+eTRu41u28zEcp8VOwTliIc53vTktEzPA+hR30kLMU5Um1aSQTNI6zX5sFL+HFgSTi
         wErw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634680; x=1799239480;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3RZckXKy68+KCPqqfFcgiO2QmEiBOf7Zm4h2YO4jlSQ=;
        b=vumZPW4xqiivUolbHTVY9s4HK0XOApqd+PwjzmltP0kyACOisqfV8KGOxKok3G158n
         1L+cXi3np3hrqwmSUWYbXAiDLtZcVp3wQfYz4oXL+XgevncTUpfd0y3D1qntNILodTNk
         hnQRZR29+tj2nygKwwTgcLrDNMp4vhJUz0eow9/zTjqKth06Uln+kCwEWPfJNhVi582L
         GkbjEDrf1tXueBoUSPHZOnlDhqI6Hxjr+THh2GUGXw4mzBrKuFZl5qxutP5sx7deVP6F
         paMhAlQCdV/ZTJ3oBVsDdlrkymRQ04/WSJQnKRWvb80L4vmGEAulid88/fQgtk+q5WTH
         nAxA==
X-Forwarded-Encrypted: i=1; AL+hErEl8NqJLzejyzQHqZ12m8yj+E5doDMobMLX//ywaAjKCqCa5zCRb2I0Ls22Lg9ChWUioTGEu0+6sRjnHYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO1cUyjJR1B9QST4oVutr6xtGhOIogldILeSGIZqOWoYUaN0Nj
	35DXk4bUmxtExFlowyFE1R4tK5lKayjfw2onkX7p+GfhG6QXVyQTEis9EkbVMAwDPGePRybus3w
	UK6rnWTnpo6SSqtMhzBLb6l62xW4E4Z6tH6ZyDQ==
X-Received: from pjtf14.prod.google.com ([2002:a17:90a:c28e:b0:3b9:5476:bde6])
 (user=miguelquintero job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b88:b0:3ac:b2e6:317d with SMTP id 98e67ed59e1d1-3bbbb4ba889mr22709047a91.35.1798634680004;
 Wed, 30 Dec 2026 04:44:40 -0800 (PST)
Date: Wed, 30 Dec 2026 12:44:29 +0000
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
Message-ID: <20261230124433.755319-1-miguelquintero@google.com>
Subject: [PATCH v1 0/4] platform/chrome: cros_ec: Fix parallel boot probe and
 init race
From: Miguel Quintero <miguelquintero@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	chrome-platform@lists.linux.dev
Cc: Guenter Roeck <groeck@chromium.org>, 
	"=?UTF-8?q?=C5=81ukasz=20Bartosik?=" <ukaszb@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Jameson Thies <jthies@google.com>, Ivan Chen <yulunchen@google.com>, 
	Matt Davis <mattedavis@google.com>, linux-kernel@vger.kernel.org, 
	Miguel Quintero <miguelquintero@google.com>
Content-Type: text/plain; charset="UTF-8"

When parallel module loading is enabled on ACPI x86 systems with a
ChromeOS EC, an ACPI child driver (such as cros_usbpd_notify for
GOOG0003 under GOOG0004) can probe and send host commands while
cros_ec_lpc is still initializing the EC inside cros_ec_register().

Specifically, a colliding EC_CMD_PD_HOST_EVENT_STATUS (4 bytes) can race
with an unlocked EC_CMD_GET_PROTOCOL_INFO (12 bytes) during
cros_ec_query_all(). Because cros_ec_get_proto_info() does not validate
the response length or packet-size fields, a truncated response leaves
max_request_packet_size and max_response_packet_size at zero, shrinking
din/dout below the header size and causing every subsequent host command
to fail with -EINVAL.

This series fixes four parts of the race:
- Patch 1 holds ec_dev->lock across cros_ec_rwsig_continue() and
  cros_ec_query_all() in cros_ec_register().
- Patch 2 initializes ec_dev fields and IRQ in cros_ec_lpc_probe()
  before calling platform_set_drvdata(), and clears drvdata on
  cros_ec_register() failure.
- Patch 3 makes cros_usbpd_notify_probe_acpi() defer probe until
  cros_ec_device_registered(ec_dev) is true when parented under
  GOOG0004, matching cros_ec_keyb.
- Patch 4 validates the EC_CMD_GET_PROTOCOL_INFO response length,
  protocol_versions, and packet sizes before reallocating buffers or
  updating ec_dev limits, and adds KUnit coverage.

Sibling ACPI child drivers (cros_ec_typec, cros_typec_switch, and
i2c-cros-ec-tunnel) also read dev_get_drvdata(dev->parent) without
checking cros_ec_device_registered(); those are left for a separate
follow-up.

Testing:
- KUnit cros_ec_proto_test (ARCH=um): 70/70 passed.
- ARCH=x86_64 W=1 build with CONFIG_PM=y and CONFIG_ACPI=y: 0 warnings
  across all four modified drivers.
- ARCH=x86_64 W=1 build with CONFIG_PM=n and CONFIG_ACPI=n: 0 warnings
  across cros_ec, cros_ec_proto, and cros_usbpd_notify (cros_ec_lpc
  depends on ACPI).
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks.
- Runtime hardware testing: patches 1-3 verbatim and patch 4 adapted for
  the pre-devm_krealloc cros_ec_get_proto_info() were tested on an x86
  ACPI system with a ChromeOS EC running a 7.3-based kernel across boot,
  reboot, power-button boot/wake, and s2idle suspend/resume (4 boots and
  5 s2idle cycles; cros_ec_lpc, cros_ec_ishtp, and cros_ec_usb
  registered cleanly with no -EINVAL, -EPROTO, or invalid protocol info
  errors). Earlier runtime hardware testing was also performed on a
  6.18-based kernel. On chrome-platform/for-next, the series has been
  build-tested and KUnit-tested only.

Tool-generated content disclosure:
These patches were originally drafted with AI coding-assistant help
(Gemini) from failure logs and root-cause analysis, then rebased onto
chrome-platform/for-next with AI assistance (updating two additional
KUnit mock sites for protocol_versions). All commits were inspected by
the submitter and verified with the builds, KUnit suite, checkpatch.pl,
and 7.3 runtime tests above.

Ivan Chen (4):
  platform/chrome: cros_ec: Lock ec_dev during init
  platform/chrome: cros_ec_lpc: Init ec_dev before drvdata
  platform/chrome: cros_usbpd_notify: Defer until EC registered
  platform/chrome: cros_ec_proto: Validate protocol info

 drivers/platform/chrome/cros_ec.c            |  12 +-
 drivers/platform/chrome/cros_ec_lpc.c        |   4 +-
 drivers/platform/chrome/cros_ec_proto.c      |  27 +-
 drivers/platform/chrome/cros_ec_proto_test.c | 258 +++++++++++++++++--
 drivers/platform/chrome/cros_usbpd_notify.c  |   6 +-
 5 files changed, 273 insertions(+), 34 deletions(-)


base-commit: f7f3a34dd8db7dbb19b2373f30a8704997a22a57
-- 
2.98.0.rc2.307.g244b56dba8-goog

