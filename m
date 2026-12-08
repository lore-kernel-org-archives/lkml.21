Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742116;
	b=HEsMm4RPyX2lTObBgf2i9Ueo20rnruRP59/tqQIL0Fu/WulQda7zfaCoOA3mXBiXmX8/
	 UdeLxjO62KXdmIhes8uBFCyZNWOoW3IMYwvh9BPykCKoVXTM1cJ379qRes27zCOs6VEMy
	 /ICK0+l4HIbmKyHYdwIKlVc72BDwnrWhyf5PXKPDEgcBVuukp+2+bcSverxBTSuVz7MVT
	 obKlzI0civZE56zOdl8uTyFKL/5JZmhh69cS+6GbDdwrpMZnSng04+OVHGA5G8YqhwNtG
	 4gnFvEIZGp02gy7QLF48XN1OvpD6F/E7GrrcP8r1PrxwOXqdyXSslsWCeMbTCH3+1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
	b=icdTakzsJRNUcHQPrUO1rtx9rY9O5g0qNJaip7MiHnAfvcXwaLn+n0pZ8pM9KzyLEwCN
	 j3rdxrT1V18V9UdBGUzeHtgrNHnVZ52vZr3QMZeuPo35vcqc8Fy4C/pR4vijikknmxn+t
	 wO9zU9gEj3Z/5m6wozY0Ch0DDmudHmDEx5i3+3uvZ13KAa4RyqkPdybTKYSFdgPpgjmFp
	 nhYlHIvw7/rmEuqBpM/9Mkf5a0r76ZHuVDjWOOBQO81sdCS3tEWi9E+uHkyvge2A470B4
	 cubJrM/V+loze33kkwpoSx4cqtZV7OKVPb/tlSw5GLL0mAc6o6zHiMY6LXOcAfpxV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZP95jGQ;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6721F606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6721F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZP95jGQ
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2625058b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742115; x=1797346915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
        b=KZP95jGQCHnD2dRJi2lUXlA6dEc1Fsd8bPTXmwemMrfTqdtHyoy7jns+fe9xCrpFiL
         aOhkb+xWXy1tx849gCFLgCoj+vhn9Idx+oRWaW2vDcGkZjEterY5L6x6gJs303bst+UT
         jOlpUcNIm1UdlXi7WBd9fdk2c7OEgXuiMZM22Yqpb8Y+ghCqY3CLkTDbJmH4fk0GzPIy
         UVY8LIecGqGIkk8NZ9TCL85iHnj8PMQoZIB0wQHVTiOtFC3rFEcas5WbszMSx8698RkG
         v7tqI2y8f17bdP5XX0tF1LnxSwWINXcR3+VnKFFnxMm+Cj7FnF5mQX2+Jh4RiTLfwaRE
         ZR2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742115; x=1797346915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
        b=I73695VO0iNkwUm+eXPR69xkpr8fPngU6NM/vu2ntJWWBEwZhzaDifwxPn6ah9IM+i
         o5FdlQAM/YcGPM9Nd5Nc1CZG4xboZGQJEyTWIP0UqQeEQpxNzB9bHL2dWHBsm5DS5JAz
         Q0LdWJDtfb1d2L9Q1hcDO1Vds97ATc5VzU24HMoSEKXYwaHFkucglAz+xjGbfXWBvdil
         Z9k0FtRKm+cwhRFf8r2HC3aV3XAsErazg/ZMB0HUa8dCyFGhDKJh6Vli4+bC/g/kJSXI
         4Bd+UlAWF0znljh6PyuY6r4yhhQz9ProrXCdzRAfhcjktf2wsKW7DWs1wnSy5+FoEHNg
         hM9w==
X-Forwarded-Encrypted: i=1; AL+hErFdREjU+07tEM9QrE2izM8M0fLRS1CGOKRnpQ76GyAXmI7pk3TF/zakH9a5FOpM8TMDHn3J+P2+4HKFSxw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NR81daGd2J8cS7G1hhPrPd9TsZDqjMYQnfKw/gQeMr7ADXLC+
	hSuPDhGC89HSOz/tEfKQC8nZ6iq5eEHThc/n5KA6m5jDhLs15qpC14CL
X-Gm-Gg: AZFdTZctN40yiVzlDaPFE20ekOI37ikQCyVQ5jXNEdPxbHlRng4np/SdTJphU4gpmKO
	iyOda+RGrRAjyTfHUFpE86ouh4tNA+9zPesqoaUIHcm6mmc2fprYDF7KPvxbXnXJ5A5oQPK5xQS
	q2OA4vc7YQJtDGkbj8VZTiufad/lpVdamwPRicrEFGwjtw4zvWlypv6h+/9DjmLA5hfvW80nRTG
	etWZltV2F+hTzx7PkA07gZFtjCgJ3MV+HVKViB+cCND1OHq6rjofw82WH2oSjAgQ4ks8sWxdvKQ
	e1IgWuXlC7iQiIekm9zI3aMEvkrVTNTnSlMdF+Qqsxw+FvdX1yn5NnR8NdMT+z7wXTL3dMfoZC/
	5SWrgBvALn+oyYPrmX84B4b+FU8YTD88YzmqF/JqN52reQM067lZdl/53NCcwogf7fm6fXyixUC
	PGW4nIrt7yZYNCdhY3s9vmmNXVhZUNupASDEyJKYK9/S0qQs9+zf50RuQN95iF4oYeVWaqyVALs
	4Vn29HlemxGS3MxM3C3HK0CxRugCupfZxeUE/qKXvk21Ga9e5Ar5yNN1oITwT/nJ6JL3Usd6ro+
	eq3DXmjbimeBrvC4M666nln0GcbwkP0wZqNhDhoBl7DdVRozTok48G7LvwPHI9IvzjO95v6p14S
	6JGxCpo+/DA/ulYsH7w==
X-Received: by 2002:a05:6a00:951c:b0:8e2:d40a:b3a5 with SMTP id d2e1a72fcca58-8e2d40ab45dmr4788195b3a.3.1796742114159;
        Tue, 08 Dec 2026 07:01:54 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:01:53 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/8] mfd: bq257xx: Add support for the Southchip SC8886S
Date: Tue,  8 Dec 2026 23:01:38 +0800
Message-ID: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The SC8886S is register-compatible with the TI BQ25703A battery charger,
though some registers differ. Its charge voltage DAC is 12 bits at 8 mV
per LSB instead of 11 bits at 16 mV, and its OTG voltage DAC has a wider
range with an extra range-select bit.

The first two patches add the Southchip vendor prefix and the DT binding.
Patch 3 adds the register and type definitions shared by the sub-drivers.
Patches 4 and 5 add the part-specific charger and regulator selectors.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886S can be told apart from the BQ25703A. The last two patches add
platform device ID tables so the sub-devices are auto-loaded.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf

Jun Yan (8):
  dt-bindings: vendor-prefixes: Add Southchip prefix
  dt-bindings: mfd: bq25703a: Add Southchip SC8886S
  mfd: bq257xx: Add SC8886S register and type definitions
  power: supply: bq257xx: Add SC8886S support
  regulator: bq257xx: Add SC8886S OTG voltage range support
  mfd: bq257xx: Add support for Southchip SC8886S
  power: supply: bq257xx: Add platform device ID table
  regulator: bq257xx: Add platform device ID table

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  31 ++++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  42 +++++++
 drivers/power/supply/bq257xx_charger.c        |  74 +++++++++++-
 drivers/regulator/bq257xx-regulator.c         | 114 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  23 ++++
 6 files changed, 282 insertions(+), 4 deletions(-)

