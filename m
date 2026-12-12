Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095732;
	b=ey92yffDMcq3pfZJJd02SwkemRvuvOKf4mc21I6JC2iPHUbYts3PZsCQDLl5cTLDhsIw
	 6mdCPoyQQu3Idv6r0VLSBQ/Rv64VHV4ZKa5apORP7BaasZP47aEPRvYc5mOrABTNpLBYQ
	 ReZLpi/qXIotwUQBde6DiL4V6WdtkwXdrXzW4JqA4LLpJKhC6hVR9AMDujodnMygyv9zB
	 XtgUZJY0SdOVGoMYgBkhzoWcIdqfcOoEqk2bOod3oYkpvEYb8jvwsIq9iC6J0wzZ/0FXI
	 cA3qWo+1w7yoC+OIP+squUe+dQzmDVBCXVIxvgXD3bxT9Se8VTcydak5HL+2Q7c0WKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095732;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=3p3zO6knPgchGU8ztT/goHQVhKA3n/fv4ae34fzcUkU=;
	b=wCDaaAAae22jDBUEsUInvHXbQWBNVnjy9XKCugIdJATAWOF/hdms6yC/x7cENXj5BLi2
	 /jUgp1CdAQE31NZqblGeVtsrvYaj7SMxDTthQdbFRjUVXl+I8mbDzabM517Rr+GWeI8+5
	 KMW35BLvJlDpzuwd+ER31O86K3QrpUYfu/nSZ8f1deJf2NXzb6ndj8yfkjs69p8iNqsAG
	 MzUFHcfXJtqm6l92+Fhvr296jyrb8NkQLl8gdRAIHL5yBGrRyJZ7I58ao6C2FoS142k5W
	 kJzadOB7aemJyPWEUKh8TVD+PDUOgjVLkf2BC+fxBCOAW37s/SUNPyA8dezKvCYrDgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=d1lZGEji;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622A6606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=d1lZGEji
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id cQI7x9WuVOOJncQh0xkcL7; Sat, 12 Dec 2026 17:15:30 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQgzxqgtQZHbucQh0xYbUY; Sat, 12 Dec 2026 17:15:30 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1d8132
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8 a=Vz5oU3PLIFWRNkUn3DUA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=3p3zO6knPgchGU8ztT/goHQVhKA3n/fv4ae34fzcUkU=; b=d1lZGEji7j7VTrwE8qyLjeNF4P
	OKecNuuNpupbe+Sbg9aO0mq4SNQsGX5gPww9NerPr9O+SwtGLu5sdjVK0NjjM4WwXaY2HTNd3QfZJ
	9P++zC8ok06QH61vuOeAQIU0oC9CBZjQR5ZFT+lP5ILkqAqlI28SJXIn5GKfj7G90k0ifVJik+5hq
	Cd5FQI2v2YbfIr4HpASU8Wf0o15FTviS1KylmzSiusjmT75lJDZpfue759ZSyqwM9YqYjqErO1lIv
	OrMjdpX7VhRZRnAo7/O9+NJevcr8onFcBCd7Hhry521NlWeSe5AxgAqmAnKa7Q5p/2YDtSaMAhv2+
	8uKEYXvA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:37432 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQgz-00000001DWD-322p;
	Sat, 12 Dec 2026 22:45:29 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] hwmon fixes for v7.4-rc7
Date: Sat, 12 Dec 2026 09:15:28 -0800
Message-ID: <20261212171529.3870636-1-linux@roeck-us.net>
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
X-Exim-ID: 1xcQgz-00000001DWD-322p
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:37432
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLMZ9KwKd8KF3SyhbkOgjChjMA40L1Ozd5SUeMMRVPOmLt6HJdsOfXn1e2TTA87xTsc2xcinM45VNG/du2bTkzYPciBdiomBQHSn4YqHk6WSaWvU48cb
 0SrzcyE5Dt41HF6wT5O74pUsdFn7X8MoVSAjUiiHTC+R06+Typ83xGMilOtoUWOJP4RzVk4llpzUXNR060b4PJynGvKKiKQEkswsy3upBcpt4uMmHTxj2mgm

Hi Linus,

Please pull hwmon fixes for Linux v7.4-rc7 from signed tag:

    git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.4-rc7

Thanks,
Guenter
------

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git tags/hwmon-for-v7.4-rc7

for you to fetch changes up to 4bd63e904a2b8871eecfce5b96fd73dc5e607f96:

  Documentation: hwmon: (gpd-fan) Update Duo and Win 5 documentation (2026-12-11 06:34:35 -0800)

----------------------------------------------------------------
hwmon fixes for v7.4-rc7

- aspeed-g6-pwm-tach: Clamp duty_cycle to expect_period before scaling
  by clk_rate to avoid multiplication overflow.

- scmi: Keep sensors when SENSOR_CONFIG_SET returns -EOPNOTSUPP instead
  of dropping all sensors on platforms without configuration support.

- it87: Clamp voltage, temperature, and 16-bit fan limits before
  register conversion to avoid overflow, and fix pwm4..pwm6 automatic
  fan control channel indices and visibility mapping.

- gpd-fan: Add the missing Duo quirk entry to gpd_module_drvdata so it
  can be forced via gpd_fan_board, and update Duo/Win 5 documentation.

----------------------------------------------------------------
Cryolitia PukNgae (2):
      hwmon: (gpd-fan) Allow forcing the Duo board quirk
      Documentation: hwmon: (gpd-fan) Update Duo and Win 5 documentation

James Buck (1):
      hwmon: (scmi) Keep sensors the platform cannot configure

Rosen Penev (2):
      hwmon: (it87) Clamp limit values before converting them
      hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes

Weidong Wang (1):
      hwmon: (aspeed-g6-pwm-tach) Clamp duty cycle before scaling by clk_rate

 Documentation/hwmon/gpd-fan.rst    |  3 +++
 drivers/hwmon/aspeed-g6-pwm-tach.c |  2 +-
 drivers/hwmon/gpd-fan.c            |  3 ++-
 drivers/hwmon/it87.c               | 43 +++++++++++++++++++++++---------------
 drivers/hwmon/scmi-hwmon.c         |  7 ++++++-
 5 files changed, 38 insertions(+), 20 deletions(-)
