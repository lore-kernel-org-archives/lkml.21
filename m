Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229479;
	b=CCd9k+wj29YwaH3eHOyKXafsbSoQe2qDhlIA/DUe2/PKIGBJBikR5pwnHkz1HqeWdXXo
	 O/CDQav0JbmghYoKiPcXAWyNA6XLeEpXI9u82aMpuccozF9AZLFyXeF0tdyTMsm3yM4gS
	 /muzix1FTCnAEaF19YgCJFPXVaELj6E0sZIbjR479b3a1nBT+iTEFH/F6oSsB7qNjRCZJ
	 cYdbQu1gMouTfKGKJoX4f3mK3jHqRLdJG5Cg+3l7cGgOcV+ct3Q6/wW9fdp1Zu0ZzFtfM
	 YBBUCEbtrByvyKkwS29XS92DWPNnUbVYueVy2ifhzx8Aab8+mJ5HBibVr1wVo6UlVPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229479;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=jM1LDGbNOHW90ReDtwdDZeZzH5i3D6BEA7Dr/VvlL2A=;
	b=A4rXDbBKcO2Y/Nh959OXInRSfFEBb0MK2LKMOp/yTp6Ujs5Yx1GyKDl2KV8icpyY/66+
	 g+GguUnqY5JLZy71qLWdjPBaP51unjifZugJy2yDuP0RDP8cmCVdcwKnu7Vb07k0siWDw
	 d0DQH0idUssY1Nv2HmH4WDQFzkBeA+Nqy0G8yWgQPnJYufie4TM4fdUA3YedOnh/+M82t
	 OQ/+/rAJO7i6Q5BOzUfbDeb0aoIqrycfS40Sgt+TBTfaa5Q/bsCC9eZXRlXxwiw6+Ig7L
	 PpmGe+UA6AUf4ggqzzLLOmhGj3soGVIp+PUpxbSFWI0hjVJ5WR7aKhoMr/9t4vySD1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d1aXaVNN;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E039B606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E039B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d1aXaVNN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796229478; x=1827765478;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=jM1LDGbNOHW90ReDtwdDZeZzH5i3D6BEA7Dr/VvlL2A=;
  b=d1aXaVNNbbEbl/cOOkfc3vvCHFSj2kFmGGxXslJ3+A7Jc5Fcu38I51SM
   v1TiiU92JOKYMO4o8TGNPYnRMI+CofRPCTRLa3FRLlPCmOEE/3tW5ytUH
   LytY9AFUxcKBm0Z3rOxmsFwFWa8CCrV7vIJzG37IornwMglDqGMf5oQmj
   uwfXl1m5fuxOJmk7dVyp1EvSR/lhUHD4+EPBiquRIIlm5O7bScw1F7dm/
   sg4/X9dV9rJD5GnnD7R6m+Yx+jrAAHBoGlbbpBkFfAujg33VLyMNPoHji
   OedbJdXVmeCCuPmrKl1vZJgfggxL1fqNlCBZePQqbF0iHNZQh/1Y0CNKU
   Q==;
X-CSE-ConnectionGUID: EzNxlF1FRsuTABs0njzIeg==
X-CSE-MsgGUID: MyWWuwJRTsODeflBIrMnwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5166162"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5166162"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 08:37:58 -0800
X-CSE-ConnectionGUID: cyE9Dbk5QGOgCyDYk0TpIw==
X-CSE-MsgGUID: jdqfZlNPTX6UpS4lszdvKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13591972"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 08:37:56 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Subject: [PATCH char-misc-next v4 0/4] issei: runtime power management, dma
 and in-kernel interface
Date: Wed, 02 Dec 2026 18:37:38 +0200
Message-Id: <20261202-issei_pm_and_itf-v4-0-70cc0f4613f5@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNwQrCMAwG4FeRnq20addNT76HyCht6gKuk3YMR
 fbu1l0Umbn95M+XJ8uYCDM7bJ4s4USZhliC3m6Y62y8ICdfMgMBRgpZccoZqb31rY2+pTFwL/d
 SOl8rdIKVs1vCQPeFPL2NxHvKjke8j+xc9h3lcUiP5eMkl9Z/fJJc8AYkgGpsVVt9pDjideeGf
 sEm+AaaFQAKUFtR6wpQGWF+AfUByqwAqgA66GC8AROC+gbmeX4B6DqYlUIBAAA=
X-Change-ID: 20261015-issei_pm_and_itf-d1911cd73ec0
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, Menachem Adin <menachem.adin@intel.com>, 
 Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>, 
 Karol Wachowski <karol.wachowski@linux.intel.com>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Reuven Abliyev <reuvenab@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796229475; l=1961;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=coLMJwahM4O3gfDfI1MXnZ6bUUzsJblB1zG9Jfn8O2k=;
 b=9D3XG7OHYyAK8eT8KG9lSlYOgCEod2WSOxrQgu6s97XcgJY06zWvJ/F7pX7ewTC4xrAUIE8Ud
 FFkvp5U5PxvDbDYjIYwGhC1cJWXbw+k7GS1p84c9wxAnWfTKy3B/SMN
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

Pack of additions for issei driver:

1. Support for runtime power management
2. Support for per-client DMA buffer allocation
3. In-kernel interface that allows kernel drivers to communicate directly
   with issei.
4. Fix for power down flow

Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
Changes in v4:
- add misssed convert to jiffies for timeout (Andrzej)
- rewrite commit messages to better explain changes incentive
- Link to v3: https://lore.kernel.org/r/20261111-issei_pm_and_itf-v3-0-4f4f6d626ff3@intel.com

Changes in v3:
- fix print specifier
- Link to v2: https://lore.kernel.org/r/20261018-issei_pm_and_itf-v2-0-7a07452e3606@intel.com

Changes in v2:
- remove the stub helpers in include file (Arnd)
- fix wait_event_interruptible_timeout return value handling (Arnd)
- Link to v1: https://lore.kernel.org/r/20261015-issei_pm_and_itf-v1-0-8212238a57a4@intel.com

---
Alexander Usyskin (4):
      issei: stabilize power-down state during event processing
      issei: add runtime PM support
      issei: add per-client DMA buffer allocation
      issei: add an in-kernel client interface

 MAINTAINERS                       |   1 +
 drivers/misc/issei/Makefile       |   1 +
 drivers/misc/issei/cdev.c         |  12 +-
 drivers/misc/issei/host_client.c  |  70 ++++++++++
 drivers/misc/issei/host_client.h  |  12 ++
 drivers/misc/issei/hw_heci.c      |  21 ++-
 drivers/misc/issei/issei_dev.h    |   3 +
 drivers/misc/issei/issei_device.c | 269 ++++++++++++++++++++++++++++++++++++++
 drivers/misc/issei/main.c         | 233 ++++++++++++++++++---------------
 drivers/misc/issei/pci_heci.c     |  21 +++
 include/linux/issei_device.h      |  31 +++++
 11 files changed, 560 insertions(+), 114 deletions(-)
---
base-commit: 86266f137b5c18d477a2df8168149203852b037d
change-id: 20261015-issei_pm_and_itf-d1911cd73ec0

Best regards,
-- 
Alexander Usyskin <alexander.usyskin@intel.com>

