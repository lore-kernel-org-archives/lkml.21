Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544685;
	b=MeKKmAXM1FXpfoHRYMR2j4i0LkJYI6Tfyc1NTluJKjk3xAYx0WHPReEVQJ/nE/5HC2QC
	 EoRJlg6fH7aRnMoKfT0WI39KGlTI+tKMavWJk521jM38MSKVVBBjaHSUBBf2n77d0A7uH
	 2ZJUlsj+yIsEA4fBsbeka37KjrwDt+cv4V033ajuH1zO1QPSCARF5hxWNURltkhWM1zfK
	 cZkcblU7abNXB+yUtrFLqSGp6Q3TvB4C3YtoVRB1ok/5tL4qxN+cIooqbWOtcsSIBvimm
	 nLR/B0byp9+Axp8xtk1pEk3rtHbbPD90ORikQNWpZyPAcq6+AYZkCjVlbIK7ng1kQvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544685;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=8JIMNnpE2TFxdqvMehnTRwfJuirRRn5vQMEMKFz71tY=;
	b=T1iFK1CaPlrRocPbV3UluQXk2ovfY2J0aDFnOtfHH5FOQ8aUhY/2Xp/W/3J4cDl85aMa
	 0ZkCNUCUdb2+onJUaqM8YqRVgYKaPtoNJEoS2cZ4towxpEE4qJesAD8EeTDdRgevaL+I7
	 LOD6Un24GlyTauspWYl5TxF+KAI2f8brn6OfxtVzN5+DNALEzCCT2gTB9l6QYovtZ3o5J
	 zFaClkUkdq4RFusS4kiezupzjw7UnJNQamb1A4fuV8GE2Ezi3KZ5U7ccqMElC+g//VipK
	 qV/mDi9A0X/I3R/wlqr28Amkb/RJTCHEZK5/io9BZAu6KeqvirI9UeR/ZZXyE2fepIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=YZQ5HKT2;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F17606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=YZQ5HKT2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797544678; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=8JIMNnpE2TFxdqvMehnTRwfJuirRRn5vQMEMKFz71tY=;
 b=YZQ5HKT2lf+H7GmbAGg4iEE1mivOHAWPZe7hGd/W9G1dkJVrSmZGkbX7uoABtC5aR3n0p
 VzFDTQwXEphaVG9693lwcEoKGs9gfu1Id5S6dYhwW65hmmpS66VszBt0oe3D9vEPukv8pzY
 4BBXXJ9YLOhdlUJ7twwDnMzD8Vw/iniQIEX6KeZ9zdMIBPA08jDfAzDr3+3KBKYbE1a6mMB
 bdHeB960qcXLsktiHnxBXkDsmfRXaRNTrAaqb4iJtw0AhxU7dh9h0QBsEBJARyNjMV5R9JE
 jsreVQGnEvEErTnA3fDyboZbW2NEgRSIyryuzKZQ3WY4Y9d0GeNhovo3LBEw==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xeJU4-FnQW0hPymoy-JUmP;
	Thu, 17 Dec 2026 21:57:56 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v3 0/3] HID: hp: Battery naming, validation, and suspend/resume fixes
Date: Thu, 17 Dec 2026 18:57:49 -0300
Message-ID: <20261217215752.707057-1-sofia@schn.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sksXP9BU4j
X-smtpcorp-track: AeM7W_C6YF9d.i3e7NOvsRPXU.7TQoGQijX3R

This series addresses three issues in the hid-hp driver on top of
hid/for-7.5/hp:

1. Use hdev->id instead of hdev->uniq for the battery power_supply name,
   since the HyperX Cloud III Wireless dongle reports a hardcoded
   all-zero serial number ("0000000000000000").
2. Ignore out-of-range (> 100) battery level reports.
3. Pause periodic polling across suspend/resume and disable work items
   on removal to avoid failed raw requests during suspend and races
   with concurrent resume/reset_resume during unbind.

Tested on a HyperX Cloud III Wireless headset across system
suspend/resume cycles.

v2 -> v3:
- Patches 1 and 2 are unchanged.
- Patch 3: Add a NULL drvdata check in hp_raw_event() to guard against
  reports arriving during hid_hw_start() via hid_pidff_init() before
  hid_set_drvdata() runs (reported by Sashiko AI review).

v1 -> v2:
- Patches 1 and 2 are unchanged.
- Patch 3: Address Sashiko AI review feedback on probe/PM races by
  calling hid_set_drvdata() after hid_hw_open() succeeds and checking
  for NULL drvdata in hp_suspend() and hp_resume().
- Patch 3: Regarding Sashiko's remaining report about hp_suspend() /
  hp_resume() racing with devres_release_group() in hid_device_remove(),
  I am still fairly new to kernel development so I may be mistaken, but
  from looking at hid-core.c and other devm-based HID drivers it seems
  like serializing HID PM callbacks against driver removal would be
  better addressed in hid-core rather than in individual drivers. Please
  let me know if I misunderstood and this should be handled differently
  in hid-hp.

v1: https://lore.kernel.org/linux-input/20261213075115.553207-1-sofia@schn.dev/
v2: https://lore.kernel.org/linux-input/20261215193546.134076-1-sofia@schn.dev/

Sofia Schneider (3):
  HID: hp: Use hdev->id for battery power supply name
  HID: hp: Ignore out-of-range battery level reports
  HID: hp: Pause polling across suspend and resume

 drivers/hid/hid-hp.c | 46 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 40 insertions(+), 6 deletions(-)

-- 
2.56.1

