Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837319;
	b=v6aM/agaHHNfqkuz/Ssz9dfWjLLmhaIQ3Ly4417dYhgJoXFcLKQ+qExkzjvpVEZuONmN
	 nBNFM5f3hd6vJf9oc/BpRtbrNfaOrZuwAtZB/enJBRx5CVRBg0vbnYjTuJv+DTpB75oK2
	 +AyTHYKSUqxs4gYViplD+9sP3c0SUXcngWgApYmgwOhuDh87refEANopx5x6C4SFUimkH
	 jbebxJCoKJ0B0ErQtkeO5RZUlAORmypk8znBz0CWC4o3xFy6PY4kAmfWBjrTbzWlSTQK8
	 fhKDKx+7V4a9uUc7KQKf2a9FzYFRBe6Eecg1doXy4GC5Yj7haC2W4DJaqLqR8hKdd1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837319;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=dC5vLluV5CS29kth4AmlI2CRRGB49GdS8C05NjvhwEk=;
	b=hPnvrMPgidGtOJKYyhrbyAnlYslj14T15Cit6io2pnWoT/W778/7Xl9ChGlVLo7676Oq
	 VeZUeOe6tk6WsZv18zZo1qK/GzvUiXcmlUGsn/yPE5Z4r6g7OgI9ITVXP5A/zJ34EuqMk
	 pPY6MN6W2bakBmGxWhOjrcC0HGib1Wrwg7VFhpz+uQ0S//bBWJSs/xIF78cKzUZvQLQHZ
	 2njwp2GxEQ27b9q+VFHEc0szjKuwr16EoVwQ/kvArZRuevDcKPz9t+I0ZI+ouzxmIWQE2
	 gne4az756LPqrH7eIFI+i8VAVyZpYhRG8lYN1TQAmnIKp8EuCbZk5H2hW/uhc66zv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z2N9wV4x;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B086C606A682
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B086C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z2N9wV4x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796837319; x=1828373319;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=dC5vLluV5CS29kth4AmlI2CRRGB49GdS8C05NjvhwEk=;
  b=Z2N9wV4x63ay6k2i1kA9PPAfTzTOUdUX2+U5v2LTotfOJLyDh6bqtzPS
   DO4fC9TQBZZSajC2nQPzqDnj9jbUgoVXSoyJHbO2+rwAGJ7SFnnKxCbn3
   58+7P2mo/5JIlv2uvC0ukPI69vl9JlVPllfhtWOV/KNDHfkeIfDboAV9q
   8fi0UAKt82eTplJJ/xC36gV2fvKtTpij3J0M2SEGxSfIaASV2VPZ7JJ8C
   LwjR55O1lcoikcdI2v4uvxURVNw2udoohM/S6DL+Byc2ateDXZvoUCx4H
   0Ravie+DahZQwpV3BL1Wt7wyCkQpTJHX8PJ5+r9DUhkT0OJRy07UkYBj2
   w==;
X-CSE-ConnectionGUID: lI4CMHRLTJmZmdTCmDaHUw==
X-CSE-MsgGUID: eKs2KUe/RAq2cKA5a90bFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5734659"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5734659"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:39 -0800
X-CSE-ConnectionGUID: +vjSdPc+SWaDrBFyfz93hQ==
X-CSE-MsgGUID: to+5JZHPSz+CJz/D5uZc+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15222447"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:28:37 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Wed, 09 Dec 2026 19:28:04 +0200
Subject: [PATCH char-misc-next 5/5] mei: bus: do not enable when not ready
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
Message-Id: <20261209-cri_long_timeouts-v1-5-7659b548b738@intel.com>
References: <20261209-cri_long_timeouts-v1-0-7659b548b738@intel.com>
In-Reply-To: <20261209-cri_long_timeouts-v1-0-7659b548b738@intel.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Menachem Adin <menachem.adin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796837308; l=1030;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=H1D3FfK3W20zsy+TthYkVv/5R+7NGfDLwibHMBGMkoo=;
 b=Cm/NK9o4nnt9loeoiVWCZovXAwAoMTP7jaRwAGd5AkAMlexh0wnvP1yerkTdQ1jpLXIWPvY1r
 2a1IroKMKM8CzfI2UensHSDuXPC6BH/uOV0ef/FNLVoAqgh1TEbCpFz
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

When mei is not ready enabling device on bus can't be done as connect
message can't be sent to firmware.
Do no allow to enable device on bus when mei is not enabled, return
-ENODEV early and allow callow to retry later, if required..

Reviewed-by: Menachem Adin <menachem.adin@intel.com>
Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
 drivers/misc/mei/bus.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/misc/mei/bus.c b/drivers/misc/mei/bus.c
index a3ece782b5f4..d2815bbd6526 100644
--- a/drivers/misc/mei/bus.c
+++ b/drivers/misc/mei/bus.c
@@ -816,6 +816,13 @@ int mei_cldev_enable(struct mei_cl_device *cldev)
 	cl = cldev->cl;
 
 	mutex_lock(&bus->device_lock);
+	if (bus->dev_state != MEI_DEV_ENABLED) {
+		dev_dbg(&cldev->dev, "dev_state != MEI_ENABLED dev_state = %s\n",
+			mei_dev_state_str(bus->dev_state));
+		ret = -ENODEV;
+		goto notlinked;
+	}
+
 	if (cl->state == MEI_FILE_UNINITIALIZED) {
 		ret = mei_cl_link(cl);
 		if (ret)

-- 
2.53.0

