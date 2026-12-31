Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726501;
	b=iT0eRpuZQQ13Ax2N2x8E95v9/FBGT46wr4ss582NhcpNOJPQkMzqzq0oQiH3cVcdwtL7
	 C9qEExS8UV5iQxEq7lUJjjV+Cp8P85mFd2jfKDSSs10ADN7W4XJTNisfYa1o85KcA0m+c
	 TaYjylRdVQ9f0WV2/L9JNCNPidhOk3MplWtM/Ukzobalhmqn3KBTSJ0rOg7ireOMz7oFC
	 v7nE506uLQUZjqrgThsp4U8u6xZaOJGCj2Wr7KVKSKPY8XyxfBK323I+fMSUUPKuhb8+Z
	 sWXxoQcQBoQt+slR5JrYUONTNSpy5PofLFOJmG6BXy5r+POMSAfHwLC4G9P9zYE6ADA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=;
	b=PwZfK5RTX1oGmaXuyhkzVWKnglwI3NZktBxnhInXGVpeXoH723VAA18fBfg6DShCUHVp
	 c6WrrE5MXNdWqoIy26SPm5PbinVNnzXT0sctbgxF6BEcaD2vQ0whB2kfiHFpgc7JpL71p
	 kb88YSojRqHawz+JgLbEY/RWEhlnzQBg5/98o02OhE9TFlGIkurKPh4VFqicQM9H3d+9g
	 xH11nEE95kabpgR0E7Bl2gnPwyQq2JdqZMOCo6ZV8PmvKkWor9wawNwvCYxAL3GHoS6HY
	 lM7QJHGIkvFLQZQSmGYO1DRLaIzyRg6fVNINt9BHUZmaLt/73wybeIvecasD3+gi84g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK5x2Xec;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE3A606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK5x2Xec
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so3712608a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726500; x=1799331300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=;
        b=zK5x2XecHqGrz5Mo3FE6Gv0KWXYl3KmSwv5kfkO5oqX26Os/no6huu72vSTG6E5XQ2
         tUSuxIF4Wb2ykjK+NfxJl5cLZSTVDPT+dWcdr7+OdLDpr0ytaFZZAWaxtNNWH8uu6Dez
         hkyRa2LOBG3yzAQ/DvXEGkhMhmbcuHIE+B8FEo+1XjbbMdSGbGlq/4C8UBMUbqtd71us
         A0fF23tuqcFMPnEM+IGE8qycWNMKjUW9Kqde+KUIH5IzrdXfNH91CPquN+kVEcuYMM1E
         PUxWfYjjkplOCNb/rrdsuZCJBJ5KchJhJCY+rdKx7j+q9NGC3aZTRVktT3oEwOR1nlzu
         S2JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726500; x=1799331300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=;
        b=Oe5tBWqISJDkt1OoxWUj2WNxf5x6KcopaC9pV2hfgZZYeDgDa/+MVS+nDyEtjSKr4I
         JRTyCPIh0Jw/XMUfAN3DxdhOJ+kOEzG6w9ybgSxvuL7MiQ3hGupsiSJ7dayJxWd/rylJ
         hCuVrtU85Xm4xquYUCzYoxXBJT+K3qvC5GB2eY2TDVo9rL3PxhY7vZ3Savdw8FKBhj1l
         Mnmm91wcAeeQqabRPTga1Fwqbe5ZjCOH7idGMJw+BeVJyBq3LVsqst2RBFI0BbaNtnQa
         R+eH2OYqNn/xI31dk01JQu2YjHnZQ/DQMSNdMtyJPxb803FzkB7Y9rz/CAq61qgoMRrg
         oq3w==
X-Forwarded-Encrypted: i=1; AL+hErF5VtTft2IZttDAwQHwxWUP4TQk5WNQZ1y64LQROzWsEuZYFPAsfd7em7nQqAx1/cvoQCsWTAYxVzscH7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz/m2y374Y08/qBZaJk+yJkXXyQHNH2kVzAJ4My0xVPGj4EEhq
	L/lZuIoGtktqyvMn1wOMZ24X2n4pZ0n3brI5zucsdHv6Ku06fiwV9+uk
X-Gm-Gg: AZFdTZe+EBSssQDgNmRd0nAqDlAIFTDsdfceXRqCb0+XIRf4AMTj7uDa0QRlpMJcXPL
	4nwyamTn8OXihO5mqDMqAFV0Krf/AdYSxd7covGQEORz8Njn4nVEMd5VLRPujW0kEwKHSFSRmcP
	d/gJczfjB9f5njoHk/Enl/7oSMxGVnE4prpqtn8wWe9i3yRaZ8JYbDuhnqvPNZYXq5yS1gvv27A
	XTu6jYo97Rc61cjGAT7+8dyoV00NZyIanvsCihCcLoKHC+Ay9djYY43TiJB1DKdKco/IzvIt6cK
	RCxuis+C+8chrEdTC5mfW4v8GohqWCOqCSr9YjxfE61Bg9Pm8N4hk9Bq6wnnbbIzaaHflLIs/av
	tvBaDQ13lWh/VBO2Y/su3HgCO9CS9YaDzJysnVfEGWPEVxGrIFt62hSIYq425VY41I/m92pJ1aU
	eMEZGG0JiGy2rPKIce/V5gw51uZ/OLZnOPbcbBLCsHg9vg+bpKXl5mWHjIDfNAFIQV1A5Ru2WdA
	G9NiLaa+Kmd3S/m6U9u0YYprN64FDsp8ThM4anZYoERmQj2RhbawPWD0TTdvGoRK96WSx5gQrCG
	RGX3IazfhCdqOySGqaxMLpHqH3w9Q8sxJ5c6SbW+OucjKHTnW39LPIA8TjapXry161SkyBDmqjU
	Go4EssKwN8BDB3SjXS1cVgi8SL/KlJU4+/7DV/lKg2wMD7g==
X-Received: by 2002:a17:90b:5210:b0:3bb:ec78:d09 with SMTP id 98e67ed59e1d1-3bbec783a45mr19302486a91.36.1798726500070;
        Thu, 31 Dec 2026 06:15:00 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm58087308a91.15.2026.12.31.06.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:14:59 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Subject: [PATCH v2 0/2] ARM: dts: aspeed: add Facebook Baliisland BMC
Date: Thu, 31 Dec 2026 22:12:52 +0800
Message-ID: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series adds device tree bindings and initial device tree support
for the Facebook Baliisland BMC platform based on the ASPEED AST2600 SoC.

Changes in v2:
- Patch 1/2: Add Acked-by from Krzysztof Kozlowski.
- Patch 2/2:
  - Drop redundant max-speed = <1000> on mac0 and clarify rgmii-rxid
    comment and commit message per Andrew Lunn's review.
  - Rename standby-power-regulator to generic regulator-1v8-standby.
  - Remove unused mac2 RMII3 node and conflicting GPIOC0/GPIOD3 names.
  - Switch i2c1-i2c15 clock-frequency to bus-frequency for i2c-aspeed.
  - Add mctp-controller on i2c4 CX8 NIC mux child buses.
  - Drop idle-state = <1> on i2c-mux-pdb to avoid mid-transfer NACK on
    downstream linking board CPLD.
  - Add linking board LTC4287 HSC (0x46, 100 uOhm), FRU EEPROM (0x56),
    and two Delta Q54SW120A7 bricks (0x65, 0x66) under i2c_pdb_linking.
  - Relocate fan board and linking board I2C aliases from i2c20-25 to
    i2c60-65.

Link to v1: https://lore.kernel.org/all/20261211102821.1874867-1-peteryin.openbmc@gmail.com/

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>

Peter Yin (2):
  dt-bindings: arm: aspeed: add Facebook Baliisland BMC
  ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC

 .../bindings/arm/aspeed/aspeed.yaml           |    1 +
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-facebook-baliisland.dts | 1245 +++++++++++++++++
 3 files changed, 1247 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts

-- 
2.43.0

