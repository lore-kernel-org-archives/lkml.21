Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650415;
	b=s8MErbDyOs+j8byQQ9Pvs80Cc7fX5ah7CnKAgYyMA71l9cy0L2YZ43SpR1ITC4WIf/tK
	 eegJ/SiIpoodP30mwK1nijB8Ch0y4ZkJpM+meVeSP0Kj3MoUUB7rV56gNvzpayQqnJIjz
	 2aihvN4d72qGUzyfE0HRmHLxo7k+ewGx6SfNgs/66qX+PudVw+aUqVQsQiiMD6L6TbYcf
	 Vhikpulv+L26vwKUSO0WjGQgO32KnOikGqa5PUzqv7fpT+YoBzUU7OU3SungHpNp0KdUC
	 yMxgJ7SB8HhwFbZJKMbdc5bsPp8L5wL9ehAyRGqNrCElIBBifAYSbzDAZH/739fp8WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650415;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=035XILCr4TXD4gad6wPkiCU56wL/ZMb0Uk/aJ2ivhOA=;
	b=T2Rb8PqRtoDyMJtmUfFWMdDIw4xivsmV6ii54Xobm/xc4V+8Tl4cMC4YrS39xZgrvaEn
	 rW8+Ryhbzhl1trlZjVy3v7w22jCXF9kXXyqDy39serrWOSDRsrNEhNiGvLXEY/OdoWyyq
	 kXyniw0ARr7tN+1yh0P5YEYvH31wXW9jzCDo8N4JLl63UL5sDR24WUNwUIfApYlcCmHvC
	 QH1lzKURPrW9SEANd63DcUZ95vND5WeT2L+2DDWO66AwNNKboyDNrdlWSqnh8b6aAcDsS
	 UhL075niwFCV5gthMzE+sJYE5bfMvzUWXBSUm97G2YcGiWa4R9x2vrlrKYS+ITnVelA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=QmdhzjOG;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E0D606A32D;
	Sat, 19 Dec 2026 03:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E0D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=QmdhzjOG
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id AD49440E015F;
	Sat, 19 Dec 2026 03:20:12 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id UstMnLPo8lhE; Sat, 19 Dec 2026 03:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797650408; bh=035XILCr4TXD4gad6wPkiCU56wL/ZMb0Uk/aJ2ivhOA=;
	h=Date:From:To:Cc:Subject:From;
	b=QmdhzjOGnmceJoYf8p0Gi08WmmYz/DWA+KjWN210Q8tejQf8Kk0vHBZrVL56k688g
	 /zxrwsfWClBPJDirc7Wm3WpIXkLstjjtoyig2dRGX5+KO+ZRPUdcI+CkbwhOhA3ssr
	 7kl6zytqUBW6UEf1efBLzu14lA/EWqq0Cd/lvXEBH4EIv2aT1U/+/9Cepl1r80mEh+
	 U4v2w6cMK5OKQRu/NgIbKEiNCe684PxaD/c6DutnjIxN6hOBjlOX9QRTRdmpTc19G5
	 7fq65A0Z4AkraIneJF8Cv2JU/GH5en6i1d+X6teEyaQmGn6/2Mlg6w2OOELZmCj0WH
	 nwbZTkhnJGPV+2KNe1j+iuKYLg/te7nwa9HoPdfu4pdVNpqUoE6Q7zhllNtcRiNCDf
	 xoU9hpJz8AAEoK++m9TM7EdzGuhlyxjJXP68IEmKofBpSYr3LoeYyRfThe3IAYPKUQ
	 ZTs/5xfblKbQxD5rf0gDzfxsPH4gxTLNU0ud78yOdFvIQ8CQj88M06Mua5aSG0y+s0
	 s65l/92HRXoI8ZkF6DY+/edB30rnYprlHSpL8r4NZNlJO0UZctvZZlKsHkZbWF0Zgd
	 usPYdpAMhu+/Am6zkiNsC59VBp837uaiMJQ7LRdWHTJ3/H+YW9rNLkFXFZShNyvuYF
	 1lLLhIVBYJVl4TTQF1LH/lgQ=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 632E140E00C2;
	Sat, 19 Dec 2026 03:20:05 +0000 (UTC)
Date: Fri, 18 Dec 2026 19:20:02 -0800
From: Borislav Petkov <bp@alien8.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-edac <linux-edac@vger.kernel.org>,
	lkml <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] EDAC updates for v7.5-rc1
Message-ID: <20261219032002.GAayX34hh9u4uAZUVj@fat_crate.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

Hi Linus,

please pull the EDAC lineup for v7.5-rc1.

Thx.

---

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/ras/ras.git tags/edac_updates_for_v7.5_rc1

for you to fetch changes up to 411645b950c2b4477cef07946332083a157c1285:

  Merge branches 'edac-drivers-loongson', 'edac-drivers', 'edac-misc' and 'edac-drivers-aspeed' into edac-updates (2026-12-18 18:58:34 -0800)

----------------------------------------------------------------
- Loongson: Add improvements to support topology of memory controllers spread
  around multiple nodes and read out memory controller numbers and DIMM sizes
  from ACPI, along with a fix to handle timeouts when reading registers across
  nodes and thus not report bogus correctable errors

- AMD64: Add support for some more family 0x1a models which have ECC
  capability

- Igen6: Add Intel Wildcat Lake-R SoC support

- I5000: Resurrect it from the dead, Andrew Luebke wants to support it

- Aspeed: Dust it off from oblivion, clean it up and refactor it to receive
  support for a new Aspeed chip - AST2700. All work by Ryan Chen who will take
  over caring for the driver from the original author Stefan Schaeckeler, who
  decided to step down

- The usual cleanups and fixlets all over

----------------------------------------------------------------
Ahmed Abdelfattah (2):
      EDAC/ie31200: Give each DIMM two chip selects again
      EDAC/mc: Convert the poll period to jiffies when it is changed

Andrew Luebke (1):
      Revert "EDAC/i5000: Mark as BROKEN"

Borislav Petkov (AMD) (3):
      EDAC/loongson: Do some more cleanups
      MAINTAINERS: Add a common entry for orphaned EDAC drivers
      Merge branches 'edac-drivers-loongson', 'edac-drivers', 'edac-misc' and 'edac-drivers-aspeed' into edac-updates

Dmitry Torokhov (1):
      EDAC/amd64: Stop allocating ECC settings separately

Ethan Nelson-Moore (1):
      EDAC: Replace GPLv2 license headers with SPDX-License-Identifier

Haoxiang Li (1):
      EDAC/igen6: Fix error handler teardown on probe failure

Jie Wang (1):
      EDAC/igen6: Add Intel Wildcat Lake-R SoC support

Lee Jones (1):
      EDAC/i10nm: Acquire common PCI munits before DDR and HBM discovery

Qunqin Zhao (2):
      EDAC/loongson: Rename driver-local symbols
      EDAC/loongson: Add CS4-7 timeout filter for cross-node access

Ryan Chen (14):
      EDAC/aspeed: Set the DIMM grain
      EDAC/aspeed: Free the interrupt before the mem_ctl_info on remove
      EDAC/aspeed: Clean up whitespace and include ordering
      EDAC/aspeed: Free the mem_ctl_info unconditionally on remove
      dt-bindings: EDAC/aspeed: Add AST2700 SDRAM EDAC
      EDAC/aspeed: Add a driver private struct
      EDAC/aspeed: Replace regmap with direct register access
      EDAC/aspeed: Put the differences between chips in a table
      EDAC/aspeed: Don't unlock the interrupt control register on AST2600
      EDAC/aspeed: Let each chip provide its own interrupt handling
      EDAC/aspeed: Support chips with a single error address register
      EDAC/aspeed: Allow error addresses above 4 GiB
      EDAC/aspeed: Disable interrupts before requesting the interrupt line
      EDAC/aspeed: Add AST2700 support

Sherry Sun (1):
      EDAC/layerscape: Allow building the driver for i.MX9

Stefan M Schaeckeler (1):
      MAINTAINERS: Step down as Aspeed AST2500 EDAC driver maintainer

Vishal Badole (2):
      EDAC/amd64: Consolidate Family 1Ah model setup
      EDAC/amd64: Add support for Family 1Ah models 0x88-0x8f

Wang Jinwei (2):
      EDAC/loongson: Encode node and MC info into mc_idx
      EDAC/loongson: Get DIMM size from ACPI _DSM method

 CREDITS                                            |   8 +
 .../bindings/edac/aspeed,ast2400-sdram-edac.yaml   |   8 +-
 MAINTAINERS                                        |  49 +--
 drivers/edac/Kconfig                               |   3 +-
 drivers/edac/amd64_edac.c                          |  57 +---
 drivers/edac/amd64_edac.h                          |  25 +-
 drivers/edac/aspeed_edac.c                         | 333 ++++++++++++++-------
 drivers/edac/edac_mc.c                             |   6 +-
 drivers/edac/edac_module.c                         |   9 +-
 drivers/edac/edac_module.h                         |   6 +-
 drivers/edac/i10nm_base.c                          |  27 +-
 drivers/edac/ie31200_edac.c                        |   2 +-
 drivers/edac/igen6_edac.c                          |   6 +-
 drivers/edac/layerscape_edac.c                     |   6 +-
 drivers/edac/loongson_edac.c                       | 117 ++++++--
 drivers/edac/mpc85xx_edac.c                        |   8 +-
 drivers/edac/wq.c                                  |   8 +-
 include/linux/edac.h                               |   8 +-
 18 files changed, 413 insertions(+), 273 deletions(-)

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
