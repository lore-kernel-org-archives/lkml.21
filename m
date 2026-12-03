Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330437;
	b=VGE9HmwmjdVnbK0FxLY/QNTBlvNW7r6NV3hZau7f/5NJHHA4JyVK+KYb/gYW6S3xp8Es
	 s3ynFLjDpbcp46yq8Ue7S+/xSj/wxN24eul5J8blE+ij9WxlwlyvvIU0cfePO4mM7hSOY
	 POzr0PSiAF7PiSC+7HVIOiD3kZQF1Hp9jRalIcj9rCHz1iFbi2OmuQw9R9awDe162apef
	 2YANDsLEY6g0Buarvl4detbeeBuCsROvWhajHh3DBGKOCOVlcORJywgjBEevCSv/lg9Xn
	 U34EaFkRFs39hwSXon8QaypLq+7t1sB4EiGHXU9+w8AX4Ek3wIs6aPbdbb44q/IbN7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330437;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:Organization:
	 Content-Transfer-Encoding;
	bh=AeUVvwFZ83zBGxCnWALL9SxPiDaCkJtOyoZPFyADgj0=;
	b=ONZ2y/91uk77FEl5DYksnVpznsQ6fleuLKBhd44Ge4jJZeHVUvomrdeJ58zRzq2e/7XR
	 hZUSmaq99We2g15ZbQ7PlU+DvIZFM9Drok0JAx3kpsV+3KiOhS9whcsV874rayylqQTd7
	 qQSPPM5A+ghkpw0p41DrYciaW9xVSuDXtzYGA5msHxkQ4qAFox+wWysg9IFdo4bfr3DUk
	 kywxPg+VuN+oxlI9iB7JfOCKXamb++ga1o9DHdBFUHxjZVAAWv4J++ikuzzDWIuTpxkcd
	 aVkeQLyhUzO6+UgP/OFs+zSbvxKAuTC3wYkoENdOgX1mkSnHl4mzmfc+dfLkRFAkhmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fv8dHNwR;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5B1606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fv8dHNwR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796330436; x=1827866436;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=AeUVvwFZ83zBGxCnWALL9SxPiDaCkJtOyoZPFyADgj0=;
  b=fv8dHNwRYms9coV6zO5YGfOdgn87xn9AFR6WRXxXyyPhXJ9gz2Ba5bMt
   RmioxxM//zEAtkVdkk28Y3llxQnRcG9N6OjglzS5j+K6+VGum/cIC/7Pb
   QcQnYeIwNmr5Yxv8GHfk3YL8WhQ6BtkcZPjG1Dt1cAUvSEsybfm+2YZ5L
   rCSpWzZNrqz385uY+JJJ3yjOV9AXArusar3FBkygWt74INDEewAFMN01M
   GYsT+NowXBlHc4+GwtB8oj1vweJtBfqNyNbNvlYwCpn4jP18PmJ3DxEW6
   L/hdWbeafDD51PJKwqtaXpkRz3mHeSD7ICs41odVFC5Gm9dXJtFsQilps
   A==;
X-CSE-ConnectionGUID: Cw7xvHbBSo6EDP0zBIzpXA==
X-CSE-MsgGUID: YyVkdpCyTTyefgnkGqtNKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5191421"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5191421"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:40:35 -0800
X-CSE-ConnectionGUID: XqV7/gQOQ1GAuWQGzMG1pw==
X-CSE-MsgGUID: /5rHzoBwSJKf26UhZzUutg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13762209"
Received: from ncintean-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.190])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:40:30 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org,
	jani.nikula@intel.com,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Uma Shankar <uma.shankar@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display maintainership
Date: Thu,  3 Dec 2026 22:40:10 +0200
Message-ID: <20261203204011.28738-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit

To break patterns, you have to break patterns.

After 12+ years of drm/i915 maintainership, it's time to move on.

Jani out, Uma in.

Fixes: 47f956477dc6 ("MAINTAINERS: Updates for drm/i915")
Cc: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Uma Shankar <uma.shankar@intel.com>
Acked-by: Dave Airlie <airlied@redhat.com>
Acked-by: Simona Vetter <simona.vetter@ffwll.ch>
Acked-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Acked-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Acked-by: Tvrtko Ursulin <tursulin@ursulin.net>
Signed-off-by: Jani Nikula <jani.nikula@intel.com>

---

Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
---
 MAINTAINERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index eb441f2a371a..941e64018d3b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13381,8 +13381,8 @@ F:	drivers/mtd/devices/mtd_intel_dg.c
 F:	include/linux/intel_dg_nvm_aux.h
 
 INTEL DRM DISPLAY FOR XE AND I915 DRIVERS
-M:	Jani Nikula <jani.nikula@linux.intel.com>
 M:	Rodrigo Vivi <rodrigo.vivi@intel.com>
+M:	Uma Shankar <uma.shankar@intel.com>
 L:	intel-gfx@lists.freedesktop.org
 L:	intel-xe@lists.freedesktop.org
 S:	Supported
@@ -13392,10 +13392,10 @@ F:	drivers/gpu/drm/xe/compat-i915-headers
 F:	include/drm/intel/
 
 INTEL DRM I915 DRIVER (Meteor Lake, DG2 and older excluding Poulsbo, Moorestown and derivative)
-M:	Jani Nikula <jani.nikula@linux.intel.com>
 M:	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
 M:	Rodrigo Vivi <rodrigo.vivi@intel.com>
 M:	Tvrtko Ursulin <tursulin@ursulin.net>
+M:	Uma Shankar <uma.shankar@intel.com>
 L:	intel-gfx@lists.freedesktop.org
 S:	Supported
 W:	https://drm.pages.freedesktop.org/intel-docs/
-- 
2.47.3

