Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914819;
	b=SeO61QXw7jW80Q/bmA9olhg3F2BohlesxJmQv5oWoDq27/i5mUgq8zXzQaRm9/iqi+TZ
	 KmXrWvNuKHUU/anU+4WbjmjXCU7UVSYkYvZd+/co6461CuNka6RytwiRhpp6Ch/X47POe
	 8LakxZAnaHx2EVz/jySQguM3FlvQUIACwb81VilowsmpVqWJNSyAkZ4fsM9pLFLibARuG
	 AOxJda6yDM1cuGkJlgomXasPGSfqiEHjUFvyDjqwQ8Iso6iIpaeH3Wrhn8LtOdGCQtctT
	 tBPSROeXeJtqnBWuYxVt30aT2sb6LeMVyvjlbklQZLq2VJIf72svfMSsJLWOiaXQU6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
	b=UUHK+m0LlJGNzjcnbPjq3y6dgiD/4PqLvONlJ0tDz5hwt6OsKBcxh5OkEpYv4MliuZgu
	 /Kb0uGtJPaIud5s+e5JuHe2RqzC9czU3lgRFB9fF4f2zd2PPNGyO7q08+H/7O8dPZtDyJ
	 8iRJzfuDun3IPJC4QEDwr8Q5FYwC497wxYXt0BLqswsaJTg3eIC7ONAqygyqLTzH6VBD4
	 qmKFCKqxXfGe2G1IM1pcnlgJFmn2+3wneTBOtJkXhaE+AvSCtgpHysSm8wYsQ7bRueRmA
	 jMtf7RoUhIA+FlP79a4e9ujBg1VId4T6oCHlA9DTir3DEHV4rbW3n5Sn7p37HLSHGGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVEvDnTc;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC7660A381B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC7660A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVEvDnTc
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso314550a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914818; x=1797519618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
        b=zVEvDnTcTZjlyUH5OGBhrxnCksrlMjH9AmUXRvKKQb2vFnK5h+cBj9v6WI0PYH0AnR
         QPTYGAWLTxWjXKouDE15kZo21JehVxmAcUrBf9qXxTdMjgQg3OH/3bXi6Vx2RG4QcMd2
         a4GKrVpwmGr/oWPEDapLVurvaT+KYxiNJOWMn17kc0XeZQsQSladUbn1RcU8ip8+OUI9
         y12UK065j7yLDgiZm6mvvAjAijrj+sLWSuF+Qi4aAUTZMCttC6LLGrclc8HH8xPYeTM5
         mybAelbwWhZE19V4T7nwRmlAe3/hNZnBHp0UYZq58ZmgYurW1au5x/204TrzEvDhm5Y5
         PNaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914818; x=1797519618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
        b=VaYXYyk0/vV1nxIM1bt5+00+LNtL0XHuX9mKHx+LBIGkNkcqPp76fC3XILGPM/3g25
         AHRSmtMeZU8eSZPfN/urdScQfy+CWk9c58UJCqNe/tO9yNWa48LSAqTq2j56B3U7pAa2
         I2/n2ZgfUAUAQDToWvmSwwJ/JolzcqUS4r6QF3ui2uxazLtnbSCS+CWlicgiZlz7WeVc
         KKA8HvRK7VBjH0aZjmXoZ6rrWhEmyGrd4EE8diEurOuilcJzwyFp7ZG4TPe8G1x4fhzh
         YiVFURKfSDsqjuPTJ6G4mbd3XRRtZrH/NUui2ukuvmN0RcvpMJQ3itCNnQ52QzQhzh2X
         pqoA==
X-Forwarded-Encrypted: i=1; AL+hErEeRYVoxmq1V8gtc8k4r+A82wBYYRPWlt184T/cMFFXoFRlFGzbSf90sYOIGulyd0908fP9RqNBjnPm9Bk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFUmElP2ul/3Snn7ed/Dnw6rXkvmeO2JV0Wv3njmi5hc9a/8t3
	s9s5sv+yvPtlvsDzD1+1pD1TI/gH0qeYDPIc8rBcjdpg2XBUEUGg30cL
X-Gm-Gg: AZFdTZfFsL457iLHRqnx1o01sIHHVOhC5Xy4BBsNHaG4utn9MvGcW4eAXp+0sCTV6ot
	2Mm8AIZ2MZnPxCmCYYJo8RfLn1HBWG2vU1pVPC+3nRVtqOWuTWKNj3U8imhFfdXWOK1zUr/hJyr
	rwZ1zj8KuKHyYnmEePJyhyNr0NHw8c/h1MnqY3LBgb/11G8eqaypXhAE5pnaNgdxyygpj9k0YWk
	l5SKJUtjPbVAKza8zleQxd0yJZTroDU6yPjQZ5vnMQNuKLBKFvrMXR/Iymr2ojs+lOvfLTkonus
	IEW3MNdUW6VyQPPN8ajzG0ql51ADM4rizY2NTjyelddPZXDFfD5cb3g48KhQbwrYMEOfpEzeClc
	tg2ApL2oRnusA8x+nxIX59vDZSa2TPVphYKNkVGf23WPAyyXbFMqH8W3LuCsPWafWpwgv/3GBTF
	ItURCBR3KRKYTbU3Kp6uI+yyIyfG/55qmXKHheS7kP3PjySM3yyIyzVtBLdQGjPm4I5VrZzxD/U
	qmEZpK6xdPDczfmiL5dkpBGo5oY7tKVjVoa+nfYdpFZqJyYQKMBAAU0DLzoSYozf3xPds7eFkne
	v+T5eFYQMF8wxT5xg850OZADDZaKxdWbJKH5LpyX7cPITxPd7TUiDQ1wntt7xj31V/7JHe+zyaN
	gdE1udvDIv1MF70+Dbkgw0WrkFcvpnh/HUwYAVMs9
X-Received: by 2002:a17:90b:5646:b0:3b0:99f8:eba8 with SMTP id 98e67ed59e1d1-3b86f3b71famr6790900a91.66.1796914816624;
        Thu, 10 Dec 2026 07:00:16 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:16 -0800 (PST)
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
Subject: [PATCH v2 0/8] mfd: bq257xx: Add support for the Southchip SC8886S
Date: Thu, 10 Dec 2026 22:59:55 +0800
Message-ID: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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
Patches 4 and 5 add the part-specific charger and regulator support.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886S can be told apart from the BQ25703A. The last two patches add
platform device ID tables so the sub-devices are auto-loaded.

Changes in v2:
- Report the OTG output voltage through .get_voltage instead of mapping
  it to a regulator selector.
- Keep the current OTG voltage range where possible, and order the range
  and DAC writes so changing it cannot overshoot VBUS.
- Document that raising the shared maximum voltage does not affect the
  other devices, as each supported compatible defines its own range.
- Add the Acked-by tags from Conor Dooley to the dt-bindings patches.
- Add Fixes and Cc: stable tags to the platform device ID table patches.
- Link to v1: https://lore.kernel.org/all/20261208150146.591931-1-jerrysteve1101@gmail.com/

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

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  31 ++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  42 ++++
 drivers/power/supply/bq257xx_charger.c        |  74 ++++++-
 drivers/regulator/bq257xx-regulator.c         | 183 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  23 +++
 6 files changed, 351 insertions(+), 4 deletions(-)

