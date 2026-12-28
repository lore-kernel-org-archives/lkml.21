Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477462;
	b=RnOSnxR51TzP4ZTVLyoDXggCtDtqZrBXPcsj6snqmSwpiNkjyrLk9QVClt/C5LnYnpjH
	 wzCGuXunDICRdoBFosMIzN3FoMr4SfEjyC1auNizu7wRfQZq4gU5+EgFeNBmEn7ovrQhl
	 rLVSdU9ooazBV9k9KegqYUNXnVlBqQ9EaAHTmMuawmEgAC4OF3I80RHwsWBK8lxm31+fM
	 UkRMTrio9IlkB3HptG/g6q0X1ZdXna8FRQ27q4VIY45zPXEpT/+zVe757K5ZgidImv78i
	 CSv2TvlSO/lzu/WDmfgkEbFoXlh+g4ZL9Skwhg55UXo8HDfDprVhjNdx5FhMptBozuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477462;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=erOO9L8vrrZ829ZJtQGIXQ3krkB7Wxg8n0c3CzNDEbk=;
	b=lT/mye9QF/J68Mu+pSnFRixUy4caHmAf0lcfhCQpOwcVYVl4JJ++1+ZVDmpahQCVGkKd
	 nSapOMvs0XGJGoLlu5EdXXkFh0Nj0/2I4FEj4WskAevT9r7h8yEAWjO6Z+YzhloKbpz46
	 54Wouvs8NlgzlVFdQ4prxoLUk9QgIKPIUFfr/224eRqM9Tc/mquEKpBw2/jzk8S8CkfKg
	 dQtYvDXnGDaIACj3JlAcUADsprB1UDLmZwSmIfWy5tO5AypvOhrEmz9+kyUeCn080b745
	 T4bB6XsOq6/vTTMk7y2v1ebRiWJ9wRtonaau9ATwIyz7S9hZZnA8UmIEuQI575p61mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqrWYwe3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB03606A31F;
	Mon, 28 Dec 2026 17:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqrWYwe3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798477461;
	b=Krrcx/T2t4wrCzOPdQfZ70yvUsTbWmfyw/HzJgJuolWh6GoDHvwgosHRx0zNagZhvhy9
	 e1PIV048Waids03XNa/npJM/zTHBOfNy8ntK8CnSEYN31azSCDrEj4j2OwKp78EoRlhld
	 1/KIcJHob1Hu0iuEye5Q6BdH7p4ZeqzDes6nOtEEQfFGfYjyaKtZToDqFyALutiqxd6kp
	 LC60XeGP4lwWZLT7gnzrcUts+fRhvM1nu0gb7YsZqE3foOZ5EyRpN0089PKvhNDqmL1v/
	 x6ePoXicwkDKFJdta+dTEhbVpRvaGD1iMzFSZ/XRxWtMiwEplLNkKM7ia/n+lRq+QAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798477461;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=erOO9L8vrrZ829ZJtQGIXQ3krkB7Wxg8n0c3CzNDEbk=;
	b=lt/LrR2031PgaZ0h6ImVz7kYWpDuBvAaylDB2S1vOfM677uZNHo64R3UrUEJLD+5gydw
	 pacOdLlgHnjRntiIeiXA0zA8VBDei0/9h6LbotLNmvTyuVrBTufcCpK8lBqpHpUO5AN5O
	 /qqyRuO6nrga/hZP9I/XGMe/Qta/xMuR6HkhLh+Nt27M9fvSaHE+ATQcJOAa4Yirvx78Q
	 4p5nzoJcjdSX8UPon8iw7CW4Z4+n6je4pv21j+Hgh0+qbynrBpwVhlkVbPhRx51GWRPDW
	 2OScDihArP3abkIdluJH+W/D0DkHUHKXqWvetrbQBrD7UZbwB4tEpOt5U1cQeKwZSeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3787C1F000DA;
	Mon, 28 Dec 2026 17:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477461;
	bh=erOO9L8vrrZ829ZJtQGIXQ3krkB7Wxg8n0c3CzNDEbk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MqrWYwe3pgvZShKwB/WZtZHZvYz9PeTQiRMyHUnqHZraTXCPz/18ijFH3ETIiZyTf
	 zkPqOij6DKU8nE6W01XU1OiOBSBomKE5HrhUGYk2fN5awJyLKH6EucUlwATu4Y2wet
	 Foco/YnZHheyaDtE+YXFD7+9C6sioWFkBNGT7Jws1tzTwyynayDulycQx6GrbSK5sX
	 b70v6mY+sh2Gc3CyyhfjwMVugCRGagRjaEnxbLB7tdVmfcHPdngjqvtih6tK8YMxfZ
	 ycf+b7hZOzekPf/WOHWSoBh20FGzkEvA49hRFNuGMjQfGfZ5Vnp3EgcuUOsUHN/Pbg
	 2q3PmS+Ka2lGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8C8E58401;
	Mon, 28 Dec 2026 17:04:20 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] regulator: isl6271a: add DT support and register
 fixes
Date: Mon, 28 Dec 2026 12:04:20 -0500
Message-Id: <20261228-b4-series-2-isl6271a-v2-0-f2a5cc874aec@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAJSWMmsC/4WNTQ6CMBBGr0Jm7Rg6lEJceQ/Doq0DjAExLRIN4
 e7ycwCXL/ne92aIHIQjXJIZAk8SZXiuQKcEfGufDaPcVwZKySiiAp3GQ0FCiZ2hQlksTJlmnms
 iLmFVX4Fr+ey3t+rg+HYP9uP2tS1aieMQvnt3UtvuT2JSmGJe5lpnxmnr8mvTW+nOfuihWpblB
 9EDEpjKAAAA
X-Change-ID: 20261227-b4-series-2-isl6271a-76803cef22e8
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Xingjian Du <xingjian.du97@gmail.com>
Cc: Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798477460; l=3073;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=5UMc2gHkFBTns121WqWMOb+nreNr+abRbRae81pCODI=;
 b=cK4v21HP2nfY/lXpUdNfSYDqbL05eBxn3ZxnyCh3MUSa3juY25jzV3qz/71ZG4YJ9M9xhZF8X
 vBqY8WM/0mSAqtJlD3mVIgqVqb/a95l7cq2nO3oiHfm/0Fa4PZSkGWs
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

- Patch 1 adds the binding (isil,isl6271a.yaml) describing the I2C PMIC
  node and its three outputs (core-buck, ldo1, and ldo2), along with a
  MAINTAINERS entry for the binding.
- Patch 2 adds OF matching to the existing isl6271a-regulator.c driver,
  adds the driver path to MAINTAINERS, and fixes three issues
  encountered when pairing it with cpufreq-dt on Zaurus hardware:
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
Changes in v2:
- Patch 1: Change subject prefix to "regulator: dt-bindings:" per Mark
  Brown.
- Patch 1: Simplify commit message, drop unnecessary '|' on YAML
  description, remove redundant linux-kernel@vger.kernel.org from
  MAINTAINERS, and move the existing driver's F: entry to patch 2 per
  Krzysztof Kozlowski.
- Patch 2: Drop redundant <linux/mod_devicetable.h> include per Uwe
  Kleine-Koenig.
- Patch 2: Add Fixes tag for the get_voltage_sel() mask regression and
  add drivers/regulator/isl6271a-regulator.c to MAINTAINERS.
- Link to v1: https://patch.msgid.link/20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com

To: Xingjian Du <xingjian.du97@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Xingjian Du (2):
      regulator: dt-bindings: add Intersil ISL6271A
      regulator: isl6271a: add DT support, mask readback, keep slew rate

 .../bindings/regulator/isil,isl6271a.yaml          | 74 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 ++
 drivers/regulator/isl6271a-regulator.c             | 43 ++++++++++---
 3 files changed, 115 insertions(+), 8 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-b4-series-2-isl6271a-76803cef22e8

Best regards,
--  
Xingjian Du <xingjian.du97@gmail.com>


