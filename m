Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837311;
	b=Q3ypPkmanC4/VRcQt/dGCwLqrDP7J8M8DJAxgmp6fjg4R3cqAxbGLednhNckymZjfZV5
	 qI1J7ZowWVSvjdIctxc+nbKP2XaBU4B2HXW86wC+Qs8jfx4JODkQAL0Z1DIzzQ1N9p6qc
	 WtUaGhTVWhzV9T+pndBlYReC7EmgDozExJyl/AgTtr8V3OhYYL4O5q7W8x7v7TzAsdifI
	 MrkZe2uwgYNVaK9Rh2fy+bBukiiieHcCuke0Emh0ha+KHJeTyJXylLDVJFY88oE1Qu8Xb
	 lBrOhR1yYA934vQxcHVVGF3WmwPQicAhwRa6Dlq7Tkvu19YmZgAzIkZaBAFkOs7ZfaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837311;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=bp/jYrqghZkeBwns0AS12OYO28+hetm3gzIjLIj0H0c=;
	b=AaNTnbGw8fIHIUND2Jpx0efU8Fz8dsKOwc0CrpvFVq++NFyVYOIToZSx8C2cwPrVQutc
	 dERgNRqKJHBI+nv+5vEn7kCrr11ZynnvcCZKR31BO1fu0swGVniuEK0VpY+0G3z9BjQee
	 cVLCc6nk0scHRnHTsEeb6pxwjGROjhOpjv7HzsmJC7zaqehL1URe+M8NAzBVjfGqH0nax
	 jaj8XBP+YiPUHt8uOcnb/aXeYEKE/hj25ytj2/bBpfRFn1yBUlYm8SmARvdwNYdW91zF0
	 7nSIw/WPvq9KHyU16yLISU4ZCplEFNE2SW3toAuA5V1S8UuRZOP5qs6jwChKewGc/xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lwo2kqWo;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49046606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49046606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lwo2kqWo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796837311; x=1828373311;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=bp/jYrqghZkeBwns0AS12OYO28+hetm3gzIjLIj0H0c=;
  b=lwo2kqWoeMHsyt71qRNRjwfk9t7stbgo8BSUR/PnsZXKJeNMGd9LLcGj
   aPCMk5mPbIfYYXzUXpL44vsdUPpRKHU/2THBqZcovPSkmVD7toYNudJ1c
   LgNAZbPnnnYOX2ynVJhOJrZpwN3OgvhYOIetsXXA8lX6doy8zMssOhP6R
   AiMuLavTodUzqvfH1qsyUYrOiThpUsIzstCzXMYB7KR1zP9R47Wrr/3mR
   meSsO/vmzwmZk6qn7OCRIm6vvD61MzL9IOXNyHwL417WKRr9kSAeP8srX
   8viK7P3tqHnyq9rNLCBSfxevw5TGCvhVFChLDRgFTNIOn5jtbL8eXieAW
   w==;
X-CSE-ConnectionGUID: 6LyE4dK6SiC+pkpFM6/iPQ==
X-CSE-MsgGUID: OQAXCQafTFy5ytrET6fWOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5734614"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5734614"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:30 -0800
X-CSE-ConnectionGUID: wZOhxJ8eRT60H4JeRxQwYw==
X-CSE-MsgGUID: iwwrCX2HSw6WK15v+jMmTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15222337"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:28 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Subject: [PATCH char-misc-next 0/5] mei: support CRI long exit from d3cold
Date: Wed, 09 Dec 2026 19:27:59 +0200
Message-Id: <20261209-cri_long_timeouts-v1-0-7659b548b738@intel.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQrCMBBG4auUWTuQJiDUq4gUGf/WAZvITCyF0
 rsbXX6L93ZymMLp0u1kWNW15Ib+1JE873kG66OZYojnPoaBxXR8lTyPVReUT3UO0xABSEqSqHV
 vw6Tb/3n9TYwXdeGMrdLtOL6jGZq/cwAAAA==
X-Change-ID: 20261209-cri_long_timeouts-0f92eeec33c3
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Menachem Adin <menachem.adin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796837308; l=1419;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=taVN3JNfu715VgWFqL/8QecsreK+uXP79a/XPlxRWlE=;
 b=3nruR5ppvPzpKLGUACPdHNNMFOmaU5HUPPQY/9+Vt0lVKdTXvpZ0NJ4w4keAtvpyOatnKBmC9
 WO2ITx2kxoVAG3Hk4MMb+qiAuD5FY+M/359kkrqOQWuY6U48OS4DlEL
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

CSC firmware on CRI may take a long time to be avalable on D3cold exit.
Enlarge timeouts on hardware ready wait for CSC, release devices on the
mei bus early in reset cycle to avoid Xe trying to communicate device
that is not ready at all.

Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
Alexander Usyskin (5):
      mei: csc: enable long hw ready timeout
      mei: check state after reset under lock
      mei: release devices on bus before reset
      mei: mark driver as resetting early
      mei: bus: do not enable when not ready

 drivers/misc/mei/bus-fixup.c    |  14 ++++++
 drivers/misc/mei/bus.c          |  23 +++++++++
 drivers/misc/mei/gsc-me.c       |  10 +++-
 drivers/misc/mei/hw-me.c        |   7 +--
 drivers/misc/mei/hw-me.h        |   3 +-
 drivers/misc/mei/hw-txe.c       |   2 +-
 drivers/misc/mei/hw.h           |   1 +
 drivers/misc/mei/init.c         | 107 +++++++++++++++++++++++-----------------
 drivers/misc/mei/mei_dev.h      |   4 +-
 drivers/misc/mei/pci-csc.c      |   6 ++-
 drivers/misc/mei/pci-me.c       |   2 +-
 drivers/misc/mei/platform-vsc.c |   2 +-
 include/linux/mei_cl_bus.h      |   2 +
 13 files changed, 129 insertions(+), 54 deletions(-)
---
base-commit: aa1f7f6a5da9729b48d6d915d6eb50399760696b
change-id: 20261209-cri_long_timeouts-0f92eeec33c3

Best regards,
-- 
Alexander Usyskin <alexander.usyskin@intel.com>

