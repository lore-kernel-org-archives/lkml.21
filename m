Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798432732;
	b=Qdc/KRi78si0VQMyLxaC60FVUpicGo1S3HkfmRk1FQiWQEiJYCUwU03bHYJBeIoeSJ2a
	 ILOebH7j1NhHJVlB1o29l6WYstcanPxmJKApBlF3h3+NrveH1LR8WlqCvPPBe7+kkVpts
	 I3ZRT28ID6hTfwnYnDJYfVdLX+WyUwev+M9sgIh7a4Z62/UzusQFtX2O33f3q91frQsZ0
	 P0OQX20h5GXH4Ki7GAxloRO2rPwU2kvSAfY4OrX9EXoUaJiiCIjqOQ8Lv8MvWAoOXbNRe
	 FEczIcyNw8aSAbQLDD9070g+ByDY36OoqSLTD2vDXp/tocnf6bc0sG2wPpfvVoSSKnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432732;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Y1IjV02gGOUvY7fcskdtWMdz5EhiUuECFJfataONq34=;
	b=klfZy+1x4v9nL5RXg+eNF8mRQlN/YXovyZV5ki8gna56da5W8zi572awgpvFkMavT6Aw
	 W9YOSlzVX//G5zvheAVIiGoSC0kOfVSwav1EEFT3QW69ySj++wOPxU6kugt3HEGgRSlx9
	 NsNX4UwvfY7lkhD7QolmB3qtfOv4ND7neavSSsxPcSuFcn4WKGd27pA5ttvlNywF5kKVI
	 RLLJJ0LdlXFh46cSdzKvPgQgMoE9ryBRlelb3MlfHZnMCTe8VcvvGpdGB6Xn3fG2LzyFD
	 emAqgfWFVrfoolr9WLhGCrgnluJXjVvsFr0LMPN/WXHPe0YnuUN5G+pxFKWbYuk0MhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNY91zAK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F85606A693;
	Mon, 28 Dec 2026 04:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNY91zAK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432732;
	b=Y4VtbWFobdVAWt1LvHaTeN91hPhPG+VCssqfo9kdO03KK9FrpWZCQsWE3Pa6AAMdCMt7
	 /bvplBxHhKZ4LHIa2ANLD9p3TM+5EmvvNpWfXGYmClHDaqW+oR2qx8sNXE8P014xyKD5a
	 p72gQIshSpnmQe2vBTMcCF3M1rKUBCJvodElumqrYE+j7ZmtgQfystqHkeIrR6eHqRUoX
	 aG4D26gC9Aq2AJhLhHRDftnnVTDupFmR+Py+YM7b4yRRcaa3N46w2xspZS6+z2Ff+86n7
	 XkaBgmTHZWelOf57jkcn48/2LDRHWOZVfp4e3yaLWFjKc1iZocRqRKHBrobc8upBu0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432732;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Y1IjV02gGOUvY7fcskdtWMdz5EhiUuECFJfataONq34=;
	b=lSTDyGxaqOwuCOoSKEQVPQtsmTzrpsB54T4pZCSSHKvyPLAUMFnuWjzyrK2JOn0w1Dcm
	 Lk29248boDpH386nP9eIPsJchqvm9WC3ZgeoxY84qYvjQ5Q3Oziq0iMoNPq1MRGlRNhJ5
	 ue+wxDXUGxqPFr4EN2cqWV2Kc5apwqtaTiZeOwxENFVuRMpug2tBPDnwUcG4Ij8G8th1D
	 Y+jDKx/y9huvpUThzXTqM0JEBNjenpiw6zX72/H5Nwt5XhlvIknHN+osTIXAwyDcGsBdd
	 jgAiRISQOL8eyVfAX+dlmzUfuF21ri1sbAgFZrXuSnzwQXvUr8K4yf//7DLazJkDOVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC57C1F00ACA;
	Mon, 28 Dec 2026 04:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432732;
	bh=Y1IjV02gGOUvY7fcskdtWMdz5EhiUuECFJfataONq34=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KNY91zAK1ZMlon7TyUes5UyNA6E/MP3mhmrgY9w7WD4izsZDS575wATfsQXq57aYO
	 I5anFNl504sWQF/JLp9AziEx0lbdi79YhvD5kew/z3SqOCqYkRDAtTk/y45uO9Wm03
	 HeQsBrAzTx0ec9LrNxUSsvdWp7IpDC7STaEJ/BX5EJu0sy140xB7X7TDfSKVpVf5J9
	 a7HyDRKhn954U9z30hrgpapCCAll9quXeg/XlyWIqMLe2nJmDDX88SirbwG2KYNtvs
	 H+5eVt/2NnEjUXrZWVI14Fi2woBqo/Cm+m4HkRxSPUBqzgRJbnAxMHTsm7kdcmP62X
	 6qUsmhqZbMA8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C7405828D;
	Mon, 28 Dec 2026 04:38:51 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Subject: [PATCH 0/2] regulator: isl6271a: add DT support and register fixes
Date: Sun, 27 Dec 2026 23:38:51 -0500
Message-Id: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANvnMWsC/yXMQQ5EQBBA0atIrVWii3SLq4gFrVAiSBeTScTd9
 YzlW/x/gXIQVqiSCwJ/RGVbI0yagJ/adWSUPhooI2uIHHYFvgkSii6WnGnR2TLLPQ9EXEJM98C
 DfP/bunmtZzezP34vuO8HU+y4O3gAAAA=
X-Change-ID: 20261227-b4-series-2-isl6271a-76803cef22e8
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Xingjian Du <xingjian.du97@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432731; l=2058;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=fewqlfX+wPm96yU32YMwsb2FJmXnITi0emhu7DiCfEc=;
 b=XDelfbavxWop3GSRs3SyoXoeBpFXa5SM6TcviXnYOwuTZXRYJrTgh7aFZqu1ORbOIeGAQyYnh
 RjFuUpvcqrtAJEbs4Rl+UcbS85I1hNvKcW1TDNqq5LLk01D+aixD+eh
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Reply-To: xingjian.du97@gmail.com

This two-patch series enables Device Tree support for the Intersil
ISL6271A I2C voltage regulator and fixes its register read/write
handling so it can safely drive CPU core voltage scaling (DVFS) on
PXA27x devices such as the Sharp Zaurus SL-C3200.

- Patch 1 adds the YAML Device Tree binding schema (isil,isl6271a.yaml)
  describing the I2C PMIC node and its three outputs (core-buck, ldo1,
  and ldo2), along with a MAINTAINERS entry.
- Patch 2 adds OF matching to isl6271a-regulator.c and fixes three
  issues encountered when pairing it with cpufreq-dt on Zaurus hardware:
  1. Masking out the slew-rate bits (D5:D4) when reading back the
     voltage code (the chip returns the full command byte such as 0x1a,
     which previously exceeded n_voltages = 16 and failed).
  2. Preserving the default 1 mV/us slew rate (D5:D4 = 01) on writes
     and declaring a conservative 500 uV/us ramp_delay so voltage
     transitions finish settling before the CPU clock speeds up.
  3. Verifying that the chip responds over I2C during probe and avoiding
     a NULL i2c_device_id dereference on Device Tree probes.

Testing:
Both patches pass make ARCH=arm dt_binding_check,
scripts/checkpatch.pl --strict, and ARMv5 W=1 compilation with zero
warnings. Runtime probing and cpufreq-dt voltage scaling were verified
in QEMU's terrier machine (with an emulated ISL6271A returning 0x1a at
reset); physical SL-C3200 hardware testing is pending.

---
Xingjian Du (2):
      dt-bindings: regulator: add Intersil ISL6271A
      regulator: isl6271a: add DT support, mask readback, keep slew rate

 .../bindings/regulator/isil,isl6271a.yaml          | 74 ++++++++++++++++++++++
 MAINTAINERS                                        |  7 ++
 drivers/regulator/isl6271a-regulator.c             | 44 ++++++++++---
 3 files changed, 117 insertions(+), 8 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-b4-series-2-isl6271a-76803cef22e8

Best regards,
--  
Xingjian Du <xingjian.du97@gmail.com>


