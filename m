Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.107.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928577;
	b=47u3XxRID3N+ocx3V5IslSaOLC35JL87aFCVTee0Qpne1zuv+F3fnWK5WFruFEqoTKkq
	 DGzvIhFa8zf5Scow2hM77fMvd8a1s3Yveb4dPdU8d0q/M1qXKab9QttRp51SZ+03G8c1B
	 VnzQAcnpmqFZMYzHDP0oaqOsC36xLJLNE47MuzMQSLSVPpFPwm5Cwmd87lyDUxtFYbXKv
	 Yi0ziL9PhizfnEDqbx4ImOJc7ZktLa8cC0DsSc5dbMn5+8Ydul+na9m9P/okJMUUGy4dB
	 gYqv2sMT75oTCinPqDoDhz3I8aa/jU0/t01yYL32Vr7c8k7phbbBW/YEX1Y709lpoFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928577;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=Ta6mJXcARdfHApaF8AMyXmlZd4w/9/yB1XZTgEvrvSo=;
	b=fCJndQ9syFrXZ7Qd2+r8/kT/8lz4yWyROyt06/MAI6qRG6dXm+Iu/tLOsKrz1AuPUuNV
	 PuX4HTTwv7JLE9SHXS529TzcCye7b1HV4uVhSLxHIBHF3/nZtJ6hm4HS2p7AcS94Jy+46
	 Fn2gxNVhdS3W1xqFmw4GYBuFeytnaVLZkymV8N9OxGJgis1oL1MfPXE0rl8FZjCazpZYZ
	 bn4QY/NSmZ9U7rsZ5hFo3QEj6HEZdNDkjIbLjaUYsMdDg+TJLZYfXD1Uc0mUz5H6+jyI1
	 AxE/Z4NiINPvHKHwUEX45KAyallDToaQpOkKZoGM7T4nUjpUjrDznyXRJ9y8JqrSomw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.33.107.29
Received: from 15.mo583.mail-out.ovh.net (15.mo583.mail-out.ovh.net [178.33.107.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77519606A687
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77519606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.54.35])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4jlhZd2Q3yz69Vk
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:49:29 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-6sgp6 (unknown [10.111.174.226])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 8BE6FC237A;
	Thu, 10 Dec 2026 18:49:28 +0000 (UTC)
Received: from axos-project.com ([37.59.142.110])
	by ghost-submission-7ccd8bbbb6-6sgp6 with ESMTPSA
	id jY4vFjj0Gmv4QS8A3IVX6Q
	(envelope-from <ardox@axos-project.com>); Thu, 10 Dec 2026 18:49:28 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-110S004e0121900-06d9-47ed-a6bd-e5eaf1c5bdea,
                    6D0831E5C9A758DA2E89FBCDFB80E6B5C633EC0C) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: Adrian Arjoca <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Arjoca <ardox@axos-project.com>
Subject: [PATCH v2 0/4] HID/IIO: Support Shinetech ASUS HPD sensor and harden hid-sensor-prox
Date: Thu, 10 Dec 2026 19:49:06 +0100
Message-ID: <20261210184910.14167-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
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
x-ovh-tracer-id: 17598097020010687210
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFD+JRPZI9yPqfRHmLJAotpYMMvyElEK+cOnNK3mwXb0lMfS/n/h+9QXTmu7i4ApvpK3ydKIrb6aCnM6QSNLPPUUkXk2s3rCTtTIEKuAk1gNiS+FgGtyGjVJiIi+ugeB6K/vintPfsTs2He0rtFAxOkmxbJukf5F0DfoJXyf14yIP1bfIE42w9Am3br6TU4PX2Ea+Ypn+JAk18Tg+n0LpUFgklMFOIfCXiJTwly8lVbgz9eE1NZBNVeLAOZh69rvTBgKgR54OTzeDJQKhtd3Hsu6Xv9Yl+Gxn5tLaoXXpQzIjEksnYZ7p2shhKeRHhR9uYD5BdRm8jBVX5WX6MFmcKvS+Qe5H1L4NDtIM8am8EScl9dbVOOP/OCuRe8Hn9TRMCu4Jp+VdXKh7KsWyzpCXzzhIpVxFhbSrJ56VJfSLy9ZAt8cppIblZMSWuQ3tFxBznyKMIswgnAAUpDqf7DW5krj19BNR+IdFudD4NP7Wlls+hr148X8aumfRwnSUKB3MhFlaOtf7QH0XTLnISi28oM841pDhsyD4k0JmO4HHa5Oj+OGFya4u30RvGpQ6sPlFS+Lo2mfARyEoR1ZzoLmTY04ZrIS04yarm79DeFFyaVd5vPSTTr9rKCPFDRp1MlFhdA1jVJi2mtNj24GIizF/A3qfX0ymr7dyl8A7ESUMRMcw
DKIM-Signature: a=rsa-sha256; bh=Ta6mJXcARdfHApaF8AMyXmlZd4w/9/yB1XZTgEvrvSo=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796928569; v=1;
 b=BLTDMaPGhSg4650cbGH8w8BsuM3URMqbTixk4amTBxxnZusGjSMt8Y86edO/ZyCUPPYa3lJy
 YU0fAJH5/RjJ+dgvGFuS3RC+HUk0FRf0J4Zf9yLWCtY9JEtSftOpLBr5zcoaJzvvEfdu1K6WOaS
 z8hlE2V7jvZdSXyuHsO3wDgtLZS9UqjIo6aFM+SaIz4kvufCSW6VvpXfAMT8ga50qEHw5EQunDO
 kUO2xP5P9s4vFZrQ4eZkcYRDdQpcQgd7SzejV9alXjW8LM1j4NdiPV1VGBBKEq/165RZCs5G7+w
 p3VQjJzBUSSV82od7RzDDKAaXAgHPpBYSDsOkZe4euCkw==

This series enables out-of-the-box Human Presence Detection (HPD) on
laptops equipped with the Shinetech ASUS FHD webcam sensor hub
(3277:0059), such as the ASUS Zenbook S 16 (UM5606GA), and fixes several
general issues in hid-sensor-hub and hid-sensor-prox uncovered during
bring-up:

1. Filter HID NullState out-of-range sentinels and fall back to Ordinal 1
   fields when top-level fields report zero/invalid values.
2. Patch the 0-based enum logical bounds in the Shinetech 3277:0059 report
   descriptor to match its 1-based firmware values.
3. Validate logical bounds, signedness, and alignment in hid-sensor-prox.
4. Initialize a default low presence threshold (1200 mm) on probe and
   system resume when firmware leaves it at 0.

Tested on an ASUS Zenbook S 16 (UM5606GA) by verifying presence state and
distance readings via /sys/bus/iio/devices/iio:device* across cold boots
and s2idle suspend/resume cycles.

Changes in v2:
- Drop the pending buffer locking patch (already addressed by Lee Jones's
  "HID: sensor-hub: Serialise synchronous read teardown under data->lock").
- Add Fixes tag to the Ordinal 1 / NullState patch and restore block
  comment formatting in hid-sensor-hub.c.
- Clarify in the commit message that out-of-range NullState readings are
  reported as 0 in IIO read_raw and buffers.
- Use guard(mutex), devm_mutex_init(), dev_dbg(), min(), early returns in
  PM callbacks, and express sub-meter unit resolutions in mm in
  hid-sensor-prox.c.
- Use full legal name in From and Signed-off-by.

Adrian Arjoca (4):
  HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState
    values
  HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD
    sensor
  iio: light: hid-sensor-prox: Validate logical bounds and handle
    signedness
  iio: light: hid-sensor-prox: Initialize default low presence threshold

 drivers/hid/hid-sensor-hub.c        | 384 ++++++++++++++++++++++++----
 drivers/iio/light/hid-sensor-prox.c | 287 +++++++++++++++++++--
 2 files changed, 601 insertions(+), 70 deletions(-)

-- 
2.56.1

