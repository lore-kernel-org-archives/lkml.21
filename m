Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496724;
	b=GS+xR+WLK8Lk0aRW0dSRe0bWeE3Lwjf9OJ0KpaniIvFsYuRwAHPAu4d7yXgrZUke1tf6
	 4Rjtf+Npe5MDYhuW/Q25xitwsUkNySAUKLjYU7c6lDw4BBuVwCVwC8CNirCgiQn31Ils/
	 roAz9coO0oP8UwGFA/TAqPtPD/ZL0di3FgGNZmxl+FAK9H1s7Q2QwE5PTvBJUq5MTwjGR
	 EAZsO0biX4rWm1F2mw8APfcWb7M/g00sstz4fsjrJlXonhhNmD4TObsqS9tDFyMv86nlM
	 YPEdjhHAWVvBriv8nyp/Rn33p7kxQkmHdy0vOobVGmUB3FtiBo5JbbBWwwhBSvghTfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496724;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=cjjL3La8Et72z5OUwgYsehksVsKi/BjP4DJP+OZbgsw=;
	b=EYX0KJx+eQNQu3zrj0NYGT7pPryVRCdIAgAm8GZKCKcbp6Xpqq6cEQp3MT0eNU3gJPv4
	 gaBaVZFwl1xQDhM5tQjSs0Np0JweamW4Jc8wZ0Amg7Wh4zGPd4hTFwPqnATxtRd9hIAgL
	 5ruw8EAMWhH/Wj/2ROTaYlo5LyN4DOh8gIivTzfkhhjhjIL85DwKpMkZvDNER9s0orb7X
	 wf4i5lByXBlF4pIB3CwfrfYKn566NBGzqnZVdpfCyZjDq3WBOORfOQtogDnv4tY2EsQvU
	 YV2nEZc9zNRtfR2HzEDJRZaVyn4rWzxwGOcepdz8JMoRYve4JrGSFTjpdT3lubmtOpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Kxzbdeiu;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED392606A681
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 18:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED392606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Kxzbdeiu
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id ZumvxRl0lAR1iZuraxI3p8; Sat, 05 Dec 2026 18:52:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZuraxWfLXI1BWZuraxkQQG; Sat, 05 Dec 2026 18:52:02 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b145d52
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8 a=3su6n6Lk4VHeWCuWlqsA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=cjjL3La8Et72z5OUwgYsehksVsKi/BjP4DJP+OZbgsw=; b=Kxzbdeiu5TkovXN6hdMqt0k21b
	wQ32A0iPlZJwTlAeUD+NLTN4Fk2GQOkbwPkBNZU9uYcqM/P/uDn10vOLBrBeij6jQJDMdSrdWM8XG
	LsqtlK+csQWByoxUgv6I0TGKlamJUEAw2DMwHXUZzd+CpVUEj9JpKRjBy1tvE+wJTjCtDtXxFfuTu
	ZBQclXNmR1DSs7HdNsVaGoxSWc+ky0C0KIWVslUjE35mi1EM3VZrd7b/viHnGWxhjB1uHfnU4ANmr
	fXMfBcPsZ/G2/ytWHmPe2Pltm2/g9bf8/iKPBLZOZjzm53cmWKJT5XOAehcev8zt85gUfgfeWi/w1
	kg6iASwA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38526 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZurZ-000000015Wt-3tmQ;
	Sun, 06 Dec 2026 00:22:02 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] watchdog fixes for v7.4-rc6
Date: Sat,  5 Dec 2026 10:52:01 -0800
Message-ID: <20261205185201.4018247-1-linux@roeck-us.net>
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
X-Exim-ID: 1xZurZ-000000015Wt-3tmQ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:38526
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 52
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMY93lK8OisEPxLfOu23HB3Cqz/PjaKSwGSkOYv7wbERUXWI6IHw7r204OQESYpiuMU1d+s5DzeAgIVWfLGgfqiysv8swsBe40bv5lP2e5AMptxe1MQO
 PclrdjgD+dH3q4ZIdVEgKdlIHqCBR+bBXtbv0aVEtQvfH6nurJvVY+vRgk5RJbPW0tOqlBbuR/IHFMb5Od8/i5EX7QzsWtav5dH4CW8EIvH6F/IXCX9hadro

Hi Linus,

Please pull watchdog fixes for Linux v7.4-rc6 from signed tag:

    git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.4-rc6

Thanks,
Guenter
------

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git tags/watchdog-for-v7.4-rc6

for you to fetch changes up to c1d35f712ec3984389b44e518576c845452bd818:

  watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms calculation (2026-12-03 17:04:01 -0800)

----------------------------------------------------------------
Watchdog fixes for v7.4-rc6

Bug fixes for the watchdog subsystem on top of v7.4-rc5:

- arm_smc_wdt, bd96801_wdt, ebc-c384_wdt, max77620, meson_gxbb_wdt:
  set .owner = THIS_MODULE in watchdog_ops to prevent unloading while
  /dev/watchdog is open.

- atcwdt200: select REGMAP_MMIO in Kconfig to fix build failures.

- npcm: enable clock before checking running state in probe.

- sbsa: evaluate MediaTek WS0 workaround after IRQ fallback.

- rzv2h: use 64-bit arithmetic to avoid 32-bit max_hw_heartbeat_ms overflow.

----------------------------------------------------------------
Ian Rogers (5):
      watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops

Lee Jones (3):
      watchdog: npcm: Enable clock before checking running state in probe
      watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback
      watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms calculation

Pengpeng Hou (1):
      watchdog: atcwdt200: select REGMAP_MMIO

 drivers/watchdog/Kconfig          |  1 +
 drivers/watchdog/arm_smc_wdt.c    |  2 ++
 drivers/watchdog/bd96801_wdt.c    |  1 +
 drivers/watchdog/ebc-c384_wdt.c   |  1 +
 drivers/watchdog/max77620_wdt.c   |  1 +
 drivers/watchdog/meson_gxbb_wdt.c |  1 +
 drivers/watchdog/npcm_wdt.c       | 17 ++++++++++++++---
 drivers/watchdog/rzv2h_wdt.c      |  6 ++++--
 drivers/watchdog/sbsa_gwdt.c      | 30 ++++++++++++++++--------------
 9 files changed, 41 insertions(+), 19 deletions(-)
