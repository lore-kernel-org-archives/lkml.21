Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522869;
	b=pTlnIN01GVLKLneTtjsNnZy6CuqPXsTLPoWlkJRbSuYtvwKhlDYJoamAj2sw5nOzWpsK
	 hAiWeMsk9JkS2XDwvaO8yGg3GzWV7F7fM3MkYo18Ra/7tZLSL7AkZgdDlx+vSeMRrAc3E
	 VCNWZyeTUXkphkesDhW8M2C4z6u7B9JZAUBKffYuWFvtcRHsM7HR7/azZFLEYF+Yd/Wbi
	 FSJgzQu/vfOASG/9PaaVk+WcvURJpXH4pcT688r6f35gi3q+tGgTOdrYdAVC1gLyU2sbw
	 EkJZTsoJ9ZXZ4mQSx/mrREB/UjsWImtEILNbnEONdtwHP3OJzMk5cfLAtQplwuDIaRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522869;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=prviGzqwKLfJ8cFtwdGkbOWe6td2jwFY5El87ZF1DN0=;
	b=kELxNj8r/7kjTA/7K1uKls3PLSfGZhf90cWgN1nfNFbdsQGx+Mb+CkRpkShbpXkbYtSg
	 jkzX6055xMR5Nq49oQbumwPlHIyfFDDGveioOUCDNIhSQBSayNmrRjTCGJNrBGsarpuH6
	 FEmFwCJiD1k8vszYcmH6QoACEy/GrBO/6rG/W9M0fdLQ24gc3ChJaIp3HSIJwxMLVlgVk
	 nTVkJO5cwKYWJLDc0SkNIMR5F0PgtVHIfz0tM5GZ77QESkfPjorvZtbDXDy8oU+gXOLUo
	 vFUTnl61fzQmWA3ULy1rfUlKGGQdmWv8ECOfNsCXeBxK657OC67HFcQUv8EtT7mOhGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=jrMFsI+4;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFE5606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EFE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=jrMFsI+4
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id e67Jx13qxVK9UeDoKxErlG; Thu, 17 Dec 2026 15:54:28 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eDoHxUQzt2M28eDoIxPj7S; Thu, 17 Dec 2026 15:54:26 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b2405b4
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8 a=RJ7Ei054EHUv2YkwaBwA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=prviGzqwKLfJ8cFtwdGkbOWe6td2jwFY5El87ZF1DN0=; b=jrMFsI+4Mg3iK0o6ZuzJQlopxv
	BbfUVo/52bk3z7iqYdNlGRm43qwSKWmXjatrc8kwEgjHQG+Ip/vKDdPRuES3tqAmWmXhV7uiyTqTX
	eSj2AaGvLljWzLW3uqM28bw6X+ABRJLO+lmgKnzG2gQ/pSQOCkhfFSpKuwn5f8rXCSUGR34hNSyno
	uFNcKm6V6qxBu81VCSfLgyvMUMj242fN4FdYc6r4lu4f8I/tv/jQldQkOUItZ5sAidQRE9cxjgBW/
	mvG2E5nuFFKeqkgXCaT+fE9VcjXsF7SqDUWznZsxbtBryBg0qHgPUAk2z/uVHG+JxnoFgW/SDcopK
	0pphQ+MA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33588 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeDoH-00000002EtC-2itW;
	Thu, 17 Dec 2026 21:24:25 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] watchdog updates for v7.4-final
Date: Thu, 17 Dec 2026 07:54:24 -0800
Message-ID: <20261217155424.2474917-1-linux@roeck-us.net>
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
X-Exim-ID: 1xeDoH-00000002EtC-2itW
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:33588
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 19
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFiUZLuo26fDvLHw8dXOAXk2bUxxEmkSNDra695lSIHJVRW5qsLm4RZphYM6MPbMwtjW2uPi2Iz/QXrsR5oJhB2glmdTVvIfG7G9H1OnJI0PfDnZkeGh
 ghONYpgutg6IntSFYvIu9hN42I6W5kXVU8sLjAd1HI/cYLrTyXTma5RUIc6I+TmLCiM5VnfnO51VDdx+EGBSEuoJOMkKPepUjnNu4PXVS+WS2KddLdEDFScT

Hi Linus,

Please pull watchdog updates for Linux v7.4-final from signed tag:

    git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.4-final

Thanks,
Guenter
------

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git tags/watchdog-for-v7.4-final

for you to fetch changes up to 7707bec0811b883e0147b2aba628c69b492e3a59:

  watchdog: imx2_wdt: Allow deferred probe (2026-12-16 08:41:47 -0800)

----------------------------------------------------------------
Watchdog fixes for v7.4-rc8

These are small, self-contained driver bug fixes submitted after v7.4-rc7,
all confined to drivers/watchdog/:

- booke_wdt: avoid resetting 4xx boards when stopping the watchdog by leaving
  it running with WDOG_HW_RUNNING, and wait for all CPUs in on_each_cpu().

- imx2_wdt: request the pretimeout IRQ after setting driver data and enabling
  the clock, use dev_err_probe() for clock lookup, and allow deferred probe.

- orion_wdt: clear pending Armada timer events on stop, arm the pretimeout
  timer only when a pretimeout is set, and apply pretimeout updates
  immediately via set_pretimeout.

- qcom-wdt: map a local copy of the memory resource instead of modifying the
  platform device resource in place on probe.

- realtek_otto_wdt: use disable_irq_nosync() in the restart handler to avoid
  sleeping after secondary CPUs are stopped.

----------------------------------------------------------------
Alice Guo (1):
      watchdog: imx2_wdt: Allow deferred probe

Anup Vishwakarma (1):
      watchdog: qcom: do not modify the platform resource in probe

Kazuki Shimizu (1):
      watchdog: realtek_otto: do not sleep in the restart handler

Rosen Penev (5):
      watchdog: orion: clear pending timer events when stopping on Armada
      watchdog: orion: arm the pretimeout timer only when a pretimeout is set
      watchdog: orion: apply a new pretimeout immediately
      watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
      watchdog: booke_wdt: wait for the other CPUs to update the watchdog

Stefan Ghetu (2):
      watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup
      watchdog: imx2_wdt: Request the pretimeout IRQ after setting driver data

 drivers/watchdog/booke_wdt.c        |  33 ++++++++--
 drivers/watchdog/imx2_wdt.c         |  30 +++++----
 drivers/watchdog/orion_wdt.c        | 127 +++++++++++++++++++++++++++---------
 drivers/watchdog/qcom-wdt.c         |   9 ++-
 drivers/watchdog/realtek_otto_wdt.c |   2 +-
 5 files changed, 147 insertions(+), 54 deletions(-)
