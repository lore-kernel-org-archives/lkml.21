Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887950;
	b=j11LS2c/uckbue5nUnLuQT6Y0r6bkAqDChTzXo0h8GjkrRYq+zWrcFR83QGdvLh+Jsiz
	 bHU54kCK5a2Ejpz0At5n5CFVytiQgSel+tc/baegB2vW2txVtgMoKd28tHV+6D1rFQjRf
	 2yyyg7NhH8yWJOAg4zGosPXBFpslJB9jyk3V2myCOgvLhyrBQ6VmusmpHNqfm+URoJULv
	 s0tNX2CPoGEDONkYtZylhrIRn6Yfvl1cND6CvcKVbdWOG9xRP5Xvm9iqEQVGNAqFYGf0x
	 z1XA1UqyjDg9b4ynxSmrf7F4I65iUMMLaUVGMZLx8e+S7gbJv4G9dapK9K8Jqm5KFQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887950;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=HTyN+JYXjkWNW0MzOdJGx2y1vZkFgPQz7B7WMKxzTks=;
	b=GHfQ94eGq1WT0ug8k30ln67QAolL/VfNeMbbiEaYINoGigVm1rXRJaUgnoSyINZGJfuI
	 uaxtPOdwxlbdeOQ1blZp+fVoA5B2YCZ2nyAO+HWlBHjtig1a3E2VsASQE15EbSR3IS9oN
	 Z4kHo45WjQNPAaCcSN8+ZQWsWeblnyouBldBmImQ6xCvYCc8/d98yO99FvKJ1yu3eaoCC
	 2OSb4WeGlbkEotslR7hGzN+U66Jw3J9RS83YlI1LzjrsnIkawmRTE68XqqZKAeQt4c1Kt
	 lIBuh0t/Ru8PtD1nKsTKhyQ4HBrFvUAAPUyDLjjCxCPVKL7gpwx9RoVOsQKeUFF8SPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="H6vE/AZa";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CA5606A330;
	Mon, 21 Dec 2026 21:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61CA5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H6vE/AZa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887949; x=1829423949;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=HTyN+JYXjkWNW0MzOdJGx2y1vZkFgPQz7B7WMKxzTks=;
  b=H6vE/AZapN2G9IMlVU3MiGrNRh1xeal2o40vABOVt4ndKz2+pxKPxYUJ
   dZtFK7BoY9MjLvBu1jGyMalVisCDBsbIS00fhbIdKM63IIqv3+yZ6/XKn
   kU1fv9Sl+lqQY/0P2JIYlpTqGYq2gqRrQFS3grV+l3/QG/pMfbtta4LGE
   l7MJ1g2y97qkl+o9RKGxiKSNZAi2u1FU4t3Rhg0wGZ6QIaQgb1Tdstc77
   fNnrny4iY0gStJTuTuyY9Bii+RT2OxaZVx+bdir1+drGk6YPQa0k480Iv
   sEMRoDHkQZNkU2lGSz/GSuYLONwQb6lIXF8Wq3ZuUbgZtBqI8UF8UyvqA
   Q==;
X-CSE-ConnectionGUID: ug/1U+IoQPWh94tUv8/PEw==
X-CSE-MsgGUID: Psz8OmBbRAuW7BBKkyPAOg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982434"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982434"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:08 -0800
X-CSE-ConnectionGUID: vUV3KmeMTvaKxhKpN5MCuw==
X-CSE-MsgGUID: OIz/fx7MS2CNN4DBNKPtDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808602"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:06 -0800
From: Dawid Glazik <dawid.glazik@linux.intel.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	maciej.lawniczak@intel.com,
	Dawid Glazik <dawid.glazik@linux.intel.com>
Subject: [PATCH 0/3] ARM: dts: aspeed: jncrp: Add LEDs, KVM and BIOS flash
Date: Mon, 21 Dec 2026 23:09:25 +0100
Message-ID: <cover.1797890769.git.dawid.glazik@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
Content-Transfer-Encoding: 8bit

This series extends the Intel JNCRP BMC device tree with the front
panel LEDs, the video engine and USB virtual hub used for KVM over IP,
and the host BIOS SPI flash on SPI1.

Dawid Glazik (3):
  ARM: dts: aspeed: jncrp: Add front panel LEDs
  ARM: dts: aspeed: jncrp: Enable video engine and USB virtual hub
  ARM: dts: aspeed: jncrp: Add host BIOS SPI flash

 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)


base-commit: 5b5aef54019395591f2dd98b2fd60c947b8840b1
-- 
2.43.0

