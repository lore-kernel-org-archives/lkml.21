Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374351;
	b=Y4L0JHULkspGn/167qarnKohr83+uW9Z2JBwfypa45WHGVi8GZWr96AbwW/xlr4dzrzu
	 e3lTJZNFPE6981brW+8Jamr0TUIlFHmXGz7VF4Yfx7y5AK01VvcVmnEJyc09xz/a5H2eO
	 LI6K0r8h6MtrbrlchoNOtsiGbrY0GeQLZipqgwCQBEhmrfVXMPBvQBf2X/REK8NrhyXJ/
	 vJtyygPKClQDtMHRaM+V1Q/zlq9DjgXAJelcJMGT5t1OmR886tF1SeoN54L0WphLno7NN
	 NzVUjmx2rqhglHHLTW+Iu6PhjQsjE7qC2ARkdGCAtPgqLUVn0U3zSAX1BuePhYE8FNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iIR6jEg9ZddbaoPjxDjsHtL7gLDmm9qBI2E4JxLg/To=;
	b=JV6NzXbiHyZjmfTVMTpvp9vDxwDN4yms1vAlNC9mo3UPT5qpnhi9b6QlqzazKredGUHn
	 E/EYLYgiDkEvLPuGFijzFzQ7gnt6qBWwxkNscEgwuFFqaaGnNxORr59kQo2x7cpqz8Yja
	 b8CDmrGRAG8eBgh3nqALQBz37xmyIk+aLnu+oH8U57S6wreH/R4a8dLoZ/1+MFoctpUdK
	 afKSS3z+fJE1bdEFSbEXeHktyoZhRzXRMD2TPxr/DoK8rp5ZYP/qp/cNNDGkH0DyrYGLE
	 3FlsNw7nS43MmjI5ATnqx+RrHf5RQQ/Z9I2pMO2+RdqRHRLhu/Q4zS+mkfdgkwC0buw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJjyVb5S;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7043D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7043D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJjyVb5S
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd84544573so9704825e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374349; x=1797979149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iIR6jEg9ZddbaoPjxDjsHtL7gLDmm9qBI2E4JxLg/To=;
        b=GJjyVb5Sl2mx8BqnWkn3f1jRIwGsEKJAKM7DvtMB/iG7NVJPLvX1MqludinSmubS1S
         +IWq+vhgqrvIaCqJgfe5ZgwqwoxTInzdPB5bkS2OrCchZvDOTdzlVYflDQZ6usljX/qV
         hBdPt/PnOBbwnklqWJtNB/xPze6ZEcGP3PODXQoR6IRMx9Tnph5lBpudJbEdNqqt7IWW
         GEt7rKhv8AzKTQsLkagYg3VMjwVyJcWumUV5R2yha5h3Y0ImTQxWFa+wuoGBGTr/Sopf
         f+ZQ+6kmFGCykZJJt6OOjyK2q19SA3vQuwHQ4Lc4EwWbK5SKH+7aljnr5NM+fzdZPbra
         rbvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374349; x=1797979149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iIR6jEg9ZddbaoPjxDjsHtL7gLDmm9qBI2E4JxLg/To=;
        b=rusZ7MGbgoRocXuMkrm3VUe0VhcUyUyN93u6sFA4tSrpI4eNNHu04fhv0+/K8afCk8
         Kd8+XqSWXaAtwKI2b0e0HdgfZaPcp5jOm3s+Ml4aFL2rSJ0+fK4mZSUmhKq1K9Eu+R16
         FrfOWtAylg9DJuyu+bjNUiUydYbeRcVkuoR5EveuGVFTwuDfuF67a4Exh1WL1VD2q6pl
         Whazrlz0UnanCTERpRbF8g8N76tlWpqUyIBSJh7gdYOcOB85sk+iX80PBbYpmHBBn2lo
         U5tkHFcZQjwxvAh8Mb6pyjO0RIQ4VWbXjUz5nxlaxTn7K29GzI76Lm0/d1orA7VBqVk6
         qiIg==
X-Forwarded-Encrypted: i=1; AL+hErF8SxI081tlr5FIIVkdQ2ups4Gb6uAnHI2/qAFHoB6IQFzwVRrqc4hxoidbGnMyQ611ihT1RJUhIBidfGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgDdA4rw3wj4+KKF1mZc3tpaRA/32bKEYMH3ptu+X8xKij7cL0
	xNSk53Ug+YXIHHJyZGoBR14pF+n+0T1HtM8aTUWjo/cDhIEDKPUnXV5D
X-Gm-Gg: AZFdTZd5Pua492wTFKDhUzN77ua9RU3/nmt2dl9+/a/Wgwh442Ezw1RUneyXVeuQERS
	ViixuhBSaTZsNhq/o4YCbuX76GS6FPFHZpA+IIFtVp2HY+atxf1r1bBQyD5SRuyKZZaBTAB0UYl
	vpg5cceGEZARYIpFGre2MlK9qCI5SYIVoCEjP1W8DMBLpssZGsAYIUP3/V2GPpUIk6g8fjvEbCP
	kUksslZYyFSmtqHtuf0y0X+AtKj0TakGdK1okaN+f8GY5if5prVgT+Egd4ALYPRKtV1/+wSFbms
	+l+b59qoBJm5aahBqmnLBGDJO9fACf27MF0Z7WY40LsMr+30a4hZI0Oytw//CvT2pl17a0C6O6+
	wFnefl34YKArj3Beb7P10Wi1mnp9CSmlX+JlVhXdVtmTNUZ7E9i85vWNG5E/dPSrX914KqXkC7b
	VOx9K1aAUcDx59netLsiopaD4RSVFVJgCk3t6bKnWIOaBoJ0KHKqbTYc7r84YJ4eG5zmJRMuVPx
	WJwMM3mxm0EZQ5ebv7z+X3GIQQenycGOihsJzN5M0zFhWZ04kGPjfq7nC/U5prisnNSKiOiqHaD
	pvEq4QuvEVvjxLSAj/CLKaM3ihs=
X-Received: by 2002:a05:600c:8582:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd92d0cdf7mr9947325e9.9.1797374348853;
        Tue, 15 Dec 2026 14:39:08 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm70770315e9.5.2026.12.15.14.39.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:08 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 00/10] bcma: Support the BCM47622 WLAN bus
Date: Tue, 15 Dec 2026 23:38:57 +0100
Message-ID: <20261215223908.177979-1-wafgo01@gmail.com>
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

The BCM47622 has two WLAN slices. Each one is a bcma bus seen through
a 16 MiB window (0x85000000 and 0x86000000), but the enumeration ROM
uses the internal addresses from 0x84000000. The cores have revisions
of 128 and above, there is a core with a slave port at address 0, and
the 802.11 core has two master wrappers and needs an FGC pulse around
the reset release.

This series converts the brcm,bus-axi binding to DT schema, adds the
BCM47622 WLAN compatible, and fixes bcma for all of the above. The
ChipCommon of this bus has no flash, GPIO or SPROM for us, so bcma
skips them.

I tested it on the ASUS RT-AX56U (BCM6755): bcma finds both buses
(chip 63178), the WLAN driver from my RFC binds and runs on both
slices, rebind works.

The DT nodes come with the WLAN driver series; the power domains are
in my bcm-pmb series. Jie has similar bcma fixes in OpenWrt; we talk
about which version goes upstream in the RFC thread.

Changes in v2:
- binding examples: gic stubs without compatible, no pmb node, fix
  the order in the required list
- out of window extra slave ports are dropped, not the whole core
- interrupt-map uses the bus address, like ranges
- more checks on ranges and EROM base, window check includes the core
  size
- slave port at address 0: skip at once, do not try it as bridge
- bcma_core_is_enabled() checks the second wrapper too
- readback after the FGC write
- BCM47622 match data under CONFIG_OF
- Fixes tag on the revision fix
- split out of the WLAN RFC

v1: https://lore.kernel.org/r/20261213113411.2139181-1-wafgo01@gmail.com

Wadim Mueller (10):
  dt-bindings: bus: Convert brcm,bus-axi to DT schema
  dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
  bcma: host_soc: Add support for an embedded WLAN bus
  bcma: Translate core addresses through the bus ranges
  bcma: scan: Fix core revisions of 128 and above
  bcma: scan: Skip cores with slave port at address 0
  bcma: Add BCM63178 chip ID
  bcma: Reset the second master wrapper
  bcma: core: Pulse FGC after reset on d11 rev 128 to 132
  bcma: host_soc: Add BCM47622 WLAN bus

 .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 ------
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 152 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 drivers/bcma/Kconfig                          |   4 +-
 drivers/bcma/core.c                           | 108 ++++++++++---
 drivers/bcma/driver_chipcommon.c              |   7 +-
 drivers/bcma/driver_chipcommon_pmu.c          |   3 +
 drivers/bcma/host_soc.c                       |  51 ++++++
 drivers/bcma/main.c                           |  37 +++--
 drivers/bcma/scan.c                           |  79 ++++++++-
 include/linux/bcma/bcma.h                     |  15 ++
 11 files changed, 416 insertions(+), 94 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
 create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.1

