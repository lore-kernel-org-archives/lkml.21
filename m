Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496026;
	b=LochWndR2F4UMVhyjxcKZp7uZc29sdbMbFiAxPdMYyqJbc/k0WQuEOx/eJOnhNgAno6t
	 sAmq6gtZFWoSUq5RUyBUbjT04agEvHjuZCpxncDuYNp+63fBB4XjbiXaSxDnT4FBtdiNY
	 HoPoeZdplSek4Xo1gUppCha85uyGqiY+TSKb71sCnJWZ/ihwbjN4PYIgCH4mBifocr47u
	 wi5lmb4YB0APn0XhW2PhFzwGSmiAppriOXXJ0RlLjaQnWOU3Z3kcLRVZecK7yiM/nbKL2
	 Lh95dMPbTd9inTPKdMIyJyijbIMvtBjo+7MLBKm3Uhk3Kz2QDHR+9GCcrupZvvOJQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496026;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=FWNVVx5D0nhHW5DjxGfxquOGPRAIcCe3nfG1E17/8sY=;
	b=GU+TVVusF/k8Ig8qsUoTSnKng0iTgguU37rUhhCp/3fuWMjIgTNrCsJ9cj8AOEwMOPBL
	 cN4feIw90NkV3SCExEvOSZXavwrkeHgcdm4Z/czazVE4AZxkdNKgKXZsfUk1kPGGaY4ug
	 bxLAAo9OBPUvUR0PICv1RGzy2AMFtAuDuagDEwRDpio5dKDhdTcNxfo2HCSuSw7p8gpWa
	 KFoDul3kgOq/18aF9DxjD/ZY6DLmHXyoXK9U4ruVgkm1ywt6LmGrXtEzGatVYh1rdh9PA
	 /kWlmULq9L055cd9EQSQhFs1abpWY+Rl2VlZH+KuQ+HmybgjAMq4RifMMJeN16KugjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wb7BWelS;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E7E606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 18:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wb7BWelS
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id ZaNxxtlnP4vCDZugLxuHzk; Sat, 05 Dec 2026 18:40:25 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZugKxCBI6YsqSZugKxQw8Y; Sat, 05 Dec 2026 18:40:24 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b145a98
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8 a=3su6n6Lk4VHeWCuWlqsA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=FWNVVx5D0nhHW5DjxGfxquOGPRAIcCe3nfG1E17/8sY=; b=wb7BWelS0tJdUZuMSBeOPVmlYx
	s1KA4PwDAvlzm5AsXQ7KK4oZGsYm5vWEhTvYltRRQl1FgrA3+lL6aV9M4n0qvlxbkXsaF3Fc1FLiv
	gzCw1DyTYkfVC5SRElIfVu7Uvyfytb/yyVeACOmWeelvtSrsIXNIMC4Z47Hd6/HOH2bN/l2qvafGJ
	dpHp4kFUR5Gl6iifXqE/N/lbOF0snWyruuOfNNlOPNcEysOJ97N74pt8R/5b8VxGDjqQV8xuqWdkb
	EeSYGTWTEm4CJBcptMrdhdjsJ87KjCVZLH2uerB8npzusi2uydoFscI/RMrPXFj0lfq6wuTakZH/B
	Kv2RyY6Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34672 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZugK-00000000y8u-0OEM;
	Sun, 06 Dec 2026 00:10:24 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] hwmon fixes for v7.4-rc6
Date: Sat,  5 Dec 2026 10:40:23 -0800
Message-ID: <20261205184023.4016737-1-linux@roeck-us.net>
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
X-Exim-ID: 1xZugK-00000000y8u-0OEM
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34672
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 37
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfF7U/s6FRl8G7jhBo5smAj1BOnYlZfunGqUujpC+4HHY0CUL/8cx+ctv/p3MZfbCJ1Vz+LXIykT8KVg1vCYOC+i0/lY5tTzc1qu453uhS3opHvL98Nc3
 8oAaDarP/ZeX5zQAkClboXbWPq3xDw+kXqJ4HF6Km6XwsBODIwa2W73TKzOkV3sy6sdeHMRrrvGfQwn+rkwBpRcMJe7g4Ac+vm461O1vKBPo/6iturDIOivD

Hi Linus,

Please pull hwmon fixes for Linux v7.4-rc6 from signed tag:

    git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.4-rc6

Thanks,
Guenter
------

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git tags/hwmon-for-v7.4-rc6

for you to fetch changes up to 19ed1ea2376ae7b3b36b96c0965ec1c918060360:

  hwmon: (coretemp) Fix missing sensors with uneven core counts (2026-12-05 08:40:03 -0800)

----------------------------------------------------------------
hwmon fixes for v7.4-rc6

This pull request contains 11 fixes for hwmon drivers, all confined to
drivers/hwmon/:

- Runtime, locking, and resource fixes for coretemp (uneven core counts),
  tmp513 and emc2305 (divide-by-zero), it87 (missing device lock on
  sensor type read), da9052 (tsiref regulator lifetime), vexpress
  (modular regulator check), and pmbus/max34440 (legacy ASCII revision).

- Kconfig, modular build, and OF modalias fixes for lan966x, ltq-cputemp,
  pmbus/ltc4286, and pmbus/xdp710.

----------------------------------------------------------------
Arina Kharlamova (1):
      hwmon: (da9052) Tie the tsiref regulator to the hwmon device

Aveline Noir (1):
      hwmon: (coretemp) Fix missing sensors with uneven core counts

Pengpeng Hou (5):
      hwmon: (lan966x) Select the MMIO regmap backend
      hwmon: (xdp710) export the OF module alias
      hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS
      hwmon: (ltq-cputemp) depend on HWMON=y
      hwmon: (pmbus/ltc4286) support building the sensor as a module

Praneeth Balasubramanian (1):
      hwmon: (it87) Lock the device while reading the temperature sensor type

Shirong Zhao (2):
      hwmon: (emc2305) fix division by zero for a small tach reading
      hwmon: (tmp513) avoid divide by zero from rounded-down current LSB

William A. Kennington III (1):
      hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as MAX34451ETNA6+

 drivers/hwmon/Kconfig          |  4 ++--
 drivers/hwmon/coretemp.c       |  9 +++++----
 drivers/hwmon/da9052-hwmon.c   | 44 ++++++++++++++++++++++++++++++++++++++++--
 drivers/hwmon/emc2305.c        |  2 ++
 drivers/hwmon/it87.c           | 12 ++++++++----
 drivers/hwmon/pmbus/Kconfig    |  5 ++++-
 drivers/hwmon/pmbus/ltc4286.c  |  1 +
 drivers/hwmon/pmbus/max34440.c |  9 ++++++++-
 drivers/hwmon/pmbus/xdp710.c   |  1 +
 drivers/hwmon/tmp513.c         |  9 ++++++++-
 drivers/hwmon/vexpress-hwmon.c |  4 ++--
 11 files changed, 83 insertions(+), 17 deletions(-)
