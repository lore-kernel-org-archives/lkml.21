Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263814;
	b=zPTZhZoU9Mtx6ZyWccpGowoir6AO/iLBVy53o7rVwektxWqO+k9hK/1KlE8PraVb73Xp
	 LAClBGuwnsnwgD4q4UhaJ7AZxC2O7JRljJPUoxhJ1TPUzbwYCyAVQV2alRjLoXhTCaSWR
	 Ny05ukdroxoB01nalt6exmgi/FchMAujRNdFbmsldIFFZ367bSXOWo49QfPSv6JyD+Ay/
	 z9QPVIXuoTz1PtZURPDWcvEuZFTlNsUXOrli2T2oR8QpTfoEM6GIJoYkJpinqbbLB4omX
	 gXtp4DokFaFuJe4Xg52xOosVpG1xEpCujvYpkDjq/oJesnJj+6AX9D9b+2hb9PgorXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=i/CFWqEykz4bbekqMJ3FrwuzmWVsUCaRzUqUQuZusdo=;
	b=C8I28coU1fSw6mZjXSt1dkiymPAKebpAbj9TKiz/MqiuhTWdm1Siy4LCiUyB+1BwZLlf
	 NOOLtLQuZQkb+lNLvek5iSf5wCg4fshZpdg2gb94IvF3UoO+gJ/NkieJcen/hYGSybczN
	 GwwUlx6T88pQw8WtPteEo86Sjmlamk4p4jq9oEeNbK1CGgFxQw8i1IZBzWaYVdH4so0KV
	 TtwwmB5QYTmXFrMfdQxlFtijqBfbyzYCzyMfOS1/sZnqh+9ztYmR6MdQIVM8Aqv2CnYs5
	 uEWlocbvB5JEF3YabGPE9R6vzUu8ctcFZCoZXS7clM54pCsWp+GoGrmcOd3hY6wJZTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--svv.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="BOD/gbnt";
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6D8606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C6D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--svv.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BOD/gbnt
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b587ffea77so950733c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796263814; x=1796868614; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/CFWqEykz4bbekqMJ3FrwuzmWVsUCaRzUqUQuZusdo=;
        b=BOD/gbntOUIVBLQyScQc7wR83615Y2D6E2ZdpKt/PG9IkO+xdDZ41CC+VJd2mRe7Eh
         yAQeJo7z9jxebqFy4n6lCgkEg4P3D6UZ4pzKdCgTZIc0GfH7bPekzaU1zmJZWMp7K80R
         uYCpz2SHlBIPAO+Ce4Gnxoka6bakqLawvRQwYbBFrZ8PI5GalUw6RJ/1ulmSNwoNfPjA
         oMMAtsraxWInSOYj8nHUm2i7ebumNZ3ycr2EK41JteFbGM6tD4CdtsRR9yxhHsAQXaAb
         vqTOifGEuYNkxOwxe3ny3N9Iz6J9G0rsinMsqc9Q/SxiFfdYFwRUhWnrrsCcK78On2DO
         R6ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263814; x=1796868614;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/CFWqEykz4bbekqMJ3FrwuzmWVsUCaRzUqUQuZusdo=;
        b=IWPP//V/vd2lremXouAu9bGeyz72gAhSrE2MfmfrTw3A1TJ1zDHqUik49NsxIN7fNo
         Vmp4kct0qLIuC3UzQ9WXIODIyYEaMdXUEWqQvcFtey4jGDuUO5wZSL6PswEzO9Rzl7Jq
         iTdubgsHYMijlzVyjBxR4pEdteAcnGS/vk5UY11kvC8FFqmaljmBmBXosVkuJguutqv1
         Wz1wcJjKqzhM14EttdduKM5tR5aCE6qMIiHbQy+DISv4J2whA6jNzdsAXo0JqR8GRrUV
         VRiCenkwgf/V3bwLWXbkEUP/RGo78KVOaA//ChUBnPAyEsJUHok9/szmpnjuorlvavAN
         CMoA==
X-Forwarded-Encrypted: i=1; AL+hErH9cFy5odEm1CgX0GN5OSOSva2GqNW7FWH25mAaHFLbkWd66qOoZU/Hamp+HTRWoGihrp762VLJtztEXyc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RTpshxubjBEr3//ZR3/A9yU7JxQRu30/olQfgqobFnTokhId3
	GZ5sghyI0+SwbZW7G6Kajf8e5IMAcaj7aH+olZdarxw3hfzn/v5ydiWyWVyrewSmhHvu6g==
X-Received: from dlxx13.prod.google.com ([2002:a05:7022:408d:b0:1b2:4b00:1331])
 (user=svv job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4555:20b0:1b5:2988:eba7
 with SMTP id a92af1059eb24-1b556947286mr42507328c88.41.1796263813311; Wed, 02
 Dec 2026 18:10:13 -0800 (PST)
Date: Wed,  2 Dec 2026 18:10:02 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203021005.1106826-1-svv@google.com>
Subject: [PATCH v3 0/3] Input: add ABS_TWIST and support it in HID and Wacom
From: Siarhei Vishniakou <svv@google.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>
Cc: Peter Hutterer <peter.hutterer@who-t.net>, Jason Gerecke <killertofu@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Siarhei Vishniakou <svv@google.com>
Content-Type: text/plain; charset="UTF-8"

Some styli can report rotation along their long ("barrel") axis,
commonly referred to as "twist". While the HID specification defines
this usage as HID_DG_TWIST (0x000d0041) in the Digitizers page, there is
currently no corresponding evdev axis code to expose it to userspace.

Because evdev has no MSC_SCAN equivalent for axes, drivers and OEMs
currently work around this by mapping stylus twist onto unrelated axes
such as ABS_Z or ABS_RZ. As a result, userspace input stacks must
maintain device-specific workarounds to know which axis carries twist.

This series introduces a dedicated ABS_TWIST (0x1d) axis for single-tool
devices such as styli and wires it up in the HID subsystem:

1. Input: Define ABS_TWIST (0x1d) in input-event-codes.h, add its name
   to hid-debug.c, and document its semantics in event-codes.rst.
2. HID: Map HID_DG_TWIST (0x000d0041) to ABS_TWIST in hid-input, compute
   its resolution in units/radian, and add KUnit test coverage.
3. HID: wacom: Report un-offset pen twist on ABS_TWIST (zero at top/-Y)
   while keeping the shifted ABS_Z axis (zero at left/-X) for backwards
   compatibility with existing applications.

v2: https://lore.kernel.org/linux-input/20261126024337.4168845-1-svv@google.com/
v1: https://lore.kernel.org/linux-input/20261110020632.4003499-1-svv@google.com/

Changes in v3:
- Patch 1 (Jason, Peter):
  - Clarified docs on how to properly handle restricted angular ranges.
    Also explained that asymmetric ranges are acceptable.
- Patch 2:
  - No changes.
- Patch 3:
  - No changes.

Changes in v2:
- Rebased onto v7.4-rc4 (8d7fe9885c62, including hid-for-linus-2026112301).
- Patch 1 (Dmitry):
  - Moved ABS_TWIST directly below ABS_SND_PROFILE in event-codes.rst.
  - Expanded event-codes.rst with precise value semantics: clockwise
    rotation when viewed down the barrel toward the surface, zero when
    the neutral reference faces the top (-Y, north) of the surface,
    support for both non-negative [0, 360) and signed [-180, 180)
    full-revolution ranges with wraparound, units/radian resolution,
    and the distinction from ABS_MT_ORIENTATION.
- Patch 2:
  - No changes.
- Patch 3 (Jason):
  - Added comments explaining the forced angular resolution_code in
    wacom_map_usage(), the order-dependent double-mapping in
    wacom_wac_pen_usage_mapping(), and explicit ABS_Z emission in
    wacom_wac_pen_event().
  - Emit un-offset twist (zero at top/-Y, matching ABS_TWIST
    documentation and HID_DG_TWIST) on ABS_TWIST across all three pen
    rotation paths, while preserving the +1/4 revolution offset (zero at
    left/-X) on legacy ABS_Z.

Testing:
Hardware-tested with a Wacom Intuos Pro and Art Pen 2 (HID_GENERIC
path): verified ABS_TWIST reports 0 when the barrel button points to the
top (-Y) edge, increases clockwise when viewed from eraser toward tip,
tracks ABS_Z with a constant +450 (+90 deg) offset, resets cleanly to 0
on proximity exit, and exposes min -900, max 899, resolution 287.

Note for Input/HID maintainers: Patch 1 has Peter's Acked-by and Patch 3
has Jason's Reviewed-by. Patch 2 still needs HID review, and please let
me know how you prefer to merge this cross-subsystem series (e.g., all
patches via the HID tree with Dmitry's Ack on Patch 1, or Patch 1 via an
Input immutable branch).

Siarhei Vishniakou (3):
  Input: add ABS_TWIST event code
  HID: input: map Digitizers Twist usage to ABS_TWIST
  HID: wacom: report ABS_TWIST alongside ABS_Z for pen twist

 Documentation/input/event-codes.rst    | 26 +++++++
 drivers/hid/hid-debug.c                |  1 +
 drivers/hid/hid-input-test.c           | 87 ++++++++++++++++++++++++
 drivers/hid/hid-input.c                |  5 ++
 drivers/hid/wacom_wac.c                | 94 ++++++++++++++++++++------
 include/uapi/linux/input-event-codes.h |  1 +
 6 files changed, 192 insertions(+), 22 deletions(-)


base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.56.1.911.g883d8bcb20-goog

