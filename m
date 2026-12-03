Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330442;
	b=eSEO5IVy+hGp3gn5KwMD2jfX154Op2Idvh8Z8sL9temuR8tL5dnWEWeMyNUPsys9v1Ek
	 d84AE6TPxOCEzma5xYWyefw7qVHXB4g6ORwaA03XLmjuYqWUCb/5ka5FEaVGSNtPbJBfT
	 AyY8w7xgXVo5KfoZR+EUK46A4XocqxlPqofkKVqCOjJ4dG80g4t8wjncM1YeuX2icmC02
	 RTfRXdrK5kOxA3+zzy4HaKlVGm8JJ86KkEkM+AfPccUyutNmGApPxyHxagosuX3/8Pq2T
	 1+ymhUDsr+et709f1IIKJVj6dn518MMhR2YucV96DGBybI6yzidZSY2JqtT60Z7E1Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330442;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=E/rqGQH6V4QiA67Toyn5P9aZDEKr6a0QjrkP0TVypn8=;
	b=E+jlWHlXo5doEOKhMN1ST02w0U0oW4oiik+2a/w0jLSLU7SnPX17NqXz4g4Cg4E1C9b4
	 s0IC7rosEb1z/88xtnEslE6xNWBYASpcX6keLjZiwtrlVRIjKfWa1Y434zqNuufOrqIop
	 BIjWEokW00OhAsd8Gj7eEu94ZEB5VCNUo5v6hKUPebaaBk0EuWFzA8nZm4XTtiSstGGTI
	 I62qEDLsDV1pr0HbMVapQBdYVK5+x1TcwH3kEM/h68M4f8vTS7pv//ixuXlZzKRIHd8ZS
	 T4I0Gye33EIPyfnkdCYuYVsojKV183B22HlgZHZL5Hkn5H17isMpnmCYIT29qZ3aAJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PEVmvKvX;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EB4606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EB4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PEVmvKvX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796330442; x=1827866442;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=E/rqGQH6V4QiA67Toyn5P9aZDEKr6a0QjrkP0TVypn8=;
  b=PEVmvKvXpYU9DTw2S1zwePBTgSx9ZPTI749J6YvPjSKBf/OcSRiw+W3A
   WHEHMH0uW1aW3xuVx1y1hKcY/nCV+zGZL5K2aExKxJrTC7wT1ub2REMP7
   folUhR+7oWEH1CBCFKZmtUeGs1LUljLSNjTzAx8GnlndF1+tDwVhVU8fX
   +9CQGd/187Zk/BVg6fI5vrQpY06Nkr3hY2cquvI3z4kYZe+jbqNzOl6Lz
   hU6qSXk1GraGVFHsHj2hTcNCnojRvt55S+Wu1/bJK4lLlREwTGEHay9Kq
   HzB/nyITJixIEq6YgfdeGI1UKXco4WR26CEMK72oG0ht5MENiTNfYN14L
   g==;
X-CSE-ConnectionGUID: sTxPEuH5Q8edIrsZLrXxCQ==
X-CSE-MsgGUID: XuvjRCyqTEilksScyC+lhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5222323"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5222323"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:40:41 -0800
X-CSE-ConnectionGUID: Dsj4+jklSUqq8iXyDaDS2g==
X-CSE-MsgGUID: JIr9zgaiRXSpbvdl03yDTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13692429"
Received: from ncintean-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.190])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:40:39 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org,
	jani.nikula@intel.com,
	Dave Airlie <airlied@redhat.com>,
	Simona Vetter <simona.vetter@ffwll.ch>
Subject: [PATCH 2/2] CREDITS: Add Jani Nikula
Date: Thu,  3 Dec 2026 22:40:11 +0200
Message-ID: <20261203204011.28738-2-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203204011.28738-1-jani.nikula@intel.com>
References: <20261203204011.28738-1-jani.nikula@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit

As I move on from drm/i915 and Intel display maintainership, it's a good
time to add myself to CREDITS.

Cc: Dave Airlie <airlied@redhat.com>
Cc: Simona Vetter <simona.vetter@ffwll.ch>
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 CREDITS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/CREDITS b/CREDITS
index 226a71e45edc..dd5a1028cda8 100644
--- a/CREDITS
+++ b/CREDITS
@@ -3087,6 +3087,13 @@ S: 2364 Old Trail Drive
 S: Reston, Virginia 20191
 S: USA
 
+N: Jani Nikula
+E: jani@nikula.dev
+D: The drm/i915 driver, DRM subsystem, Sphinx-based documentation system
+D: drm/i915 and Intel display maintainer 2014-2026
+D: drm-misc maintainer 2016-2017
+S: Finland
+
 N: Sekhar Nori
 E: nori.sekhar@gmail.com
 D: Maintainer of Texas Instruments DaVinci machine support, contributor
-- 
2.47.3

