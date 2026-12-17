Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522774;
	b=UUYvQVLDV+eX2reYUT3eqZhhlJOZnfUGhezUw81rBaEOZ+KiXDG5KQDoTHkEc+Hj2Cau
	 G8mMeKF3WftkNBo4pcHzakOYY74hWrhDEqqSlzqPhwy1R/zSpdfbMm9p6VdxZZDQyaLuz
	 8YDtEY1EvDKHlOsFrq8UzvGxMwFc5cUOT/uv0d6OoXhS4TcLthZ7nE4Eq8Hw7Ja0wEgvB
	 LR0AgMzxEVLIAIRvIZGNOG8CS5qxdevljbcXNyqk+0X3ZzMVSZIYU0w5xP+7scp+rC8kf
	 jbX4Ruh2bHQXcuQzghQFgy7lCVueTdFTTLGsRkdpu6ZyMvgiz8c2+I/6N04liuSmdeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522774;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=VLePsBLgOyL4nAyqlLF1eU9FUX29a2sCaWG9xsIRudk=;
	b=AIKE+5iJMpVv36oJ72a0w6fJQEWOwtufAQCdQ9eXTKxcOUiH3MqpI5PApglcoOS5JxEo
	 ByKG+l298xZLJVrsdydkQJmQGUXGDEM8HjgDi6FlmVD1obtE5aSM9CPKJQwQ2Je4niD4S
	 wN6zJmJ0CeTpR53aP0gThpZbe/MWwLE6FFiFPlWlHyfabrwZguCLbPyeHE03Lvhhv2KcQ
	 HgTLIJ6x/9HmfU7WbjYXVgtfjDc/eygH708HTZ8LBFSF5T6/xjKNeo9hf9Nli0tO5EGDr
	 Q0kWfBcFuNUuB2tJuBamh06+eHh9IR/63GNcW4vRXnmc+OpBporFRJYlaI3Q+sRDHZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=WuuAD0hb;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0431606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0431606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=WuuAD0hb
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id e67JxFyBPAR1ieDmnxqowU; Thu, 17 Dec 2026 15:52:53 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eDmmxE09ihDA5eDmmxUKC5; Thu, 17 Dec 2026 15:52:53 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b240555
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8 a=ZjJxt7rv3QUw0ykIgyAA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=VLePsBLgOyL4nAyqlLF1eU9FUX29a2sCaWG9xsIRudk=; b=WuuAD0hbcfF6kQ5lE/pW8Yv/bP
	QOew9BrKEDBsj6bwJnDfjF8MgtFP2lMYn7ZliRLvUwjzsnxYzmIJ0vKaSCTjD6beu14pSvkuth9EI
	OTJP1B7syr0/prwXFJZSNMK4szGg4H9+ADGfDyti+xft1+fkTQV2Hj6bAwvpZEat0OqULQ5rwvCFR
	OdoRkmakEp+BSluXww3tiT+mSHVorgw3dEt9xZZAyLF5zN00rsRGpqCvgiGVJxSZhA8LoLT/3aXQi
	8s5LuMaILusb77Sy4RzDAJVc/msgpyN25KWXnf4j8mgByNncRq504yGbgsdi6NwmuN9nQWFEeAvFG
	9C0PlsCA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:59024 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeDmm-00000002EUo-16eH;
	Thu, 17 Dec 2026 21:22:52 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] hwmon updates for v7.4-final
Date: Thu, 17 Dec 2026 07:52:51 -0800
Message-ID: <20261217155251.2474614-1-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeDmm-00000002EUo-16eH
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:59024
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 16
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBkrA4EgSU2b95b6Tu1nCAAMjjy7keEuqAfF7Zf2BdeQbGIOIm8dJwHibI/qT5xTmqjgeD7W27mMT/MIP3mkHyeaPJzBHgUpbX7ZwyJC/q72q+GIQV1C
 4qBt3igw33+LQOFpqD+x92hNtAAXCf6Gz6cKjGQ2ZldCMWoFvDxedM3Aij2FgoEirFmvJZMggjMyt/RknXC9zyvTv3bKTRVdpQNZ/1fqFTBhoVB7oQpu5Cdk

Hi Linus,

Please pull hwmon updates for Linux v7.4-final from signed tag:

    git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.4-final

Thanks,
Guenter
------

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git tags/hwmon-for-v7.4-final

for you to fetch changes up to 50c9c7edca13087158c7df415d27d0582d989c89:

  hwmon: (yogafan) Drop nonexistent second fan on IdeaPad 3 15ALC6 Ub (2026-12-16 08:36:13 -0800)

----------------------------------------------------------------
hwmon fixes for v7.4-rc8

These are small, self-contained bug fixes submitted after v7.4-rc7,
confined to drivers/hwmon/ and Documentation/hwmon/yogafan.rst:

- hwmon core: only set sysfs show/store callbacks when permissions allow,
  preventing NULL dereferences if permissions are broadened via chmod.

- adm1029, lm93: fix out-of-bounds array reads in fan_show() and
  LM93_INTERVAL_FROM_REG().

- adt7462: use READ_ONCE()/WRITE_ONCE() in fan_show() and update paths to
  prevent a TOCTOU divide error and data races.

- aspeed-pwm-tacho: initialize cooling device fields before registering it.

- max6639: set I2C client driver data in probe to fix NULL dereferences on
  suspend and resume.

- npcm750-pwm-fan: allocate persistent IRQ names with devm_kasprintf()
  instead of passing a stack buffer to devm_request_irq().

- yogafan: drop the nonexistent second fan on Lenovo IdeaPad 3 15ALC6 Ub
  in the driver and Documentation/hwmon/yogafan.rst.

----------------------------------------------------------------
Ayush Kumar (2):
      hwmon: (lm93) fix out-of-bounds read of lm93_interval_map
      hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()

Bart Van Assche (1):
      hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names

Guenter Roeck (1):
      hwmon: (core) Only set show/store callbacks when permissions allow

Minase Ray (1):
      hwmon: (max6639) Fix NULL pointer dereference in suspend/resume

Sourajyoti Basak (1):
      hwmon: (yogafan) Drop nonexistent second fan on IdeaPad 3 15ALC6 Ub

Syh-Xiong (1):
      hwmon: (adt7462) Handle TOCTOU in fan_show()

Yuanfu Xie (1):
      hwmon: (aspeed-pwm-tacho) init cooling device before publishing

 Documentation/hwmon/yogafan.rst  |  2 +-
 drivers/hwmon/adm1029.c          |  6 ++++--
 drivers/hwmon/adt7462.c          | 14 +++++++-------
 drivers/hwmon/aspeed-pwm-tacho.c |  6 +++---
 drivers/hwmon/hwmon.c            |  6 ++++--
 drivers/hwmon/lm93.c             |  3 ++-
 drivers/hwmon/max6639.c          |  2 ++
 drivers/hwmon/npcm750-pwm-fan.c  |  8 ++++++--
 drivers/hwmon/yogafan.c          |  2 +-
 9 files changed, 30 insertions(+), 19 deletions(-)
