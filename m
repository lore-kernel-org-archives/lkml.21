Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317799;
	b=YeXrHoXR62sbBWklGRzRCF3g4UwcsnUe+1kNYuhH1XbJtWnISQAULOTdr/GnWNAYrV0L
	 Pfj5nhT0SymAK6+OvP0wqwJU855WS47TB3ADOR3MldM2oZgw18PDQzHKGlZ5WSQjUwO+D
	 fyU36hRyeyPz6mKuBc1RVM97h+LEBqxIgAQPtsyrv0xkDdZljkQB4xDcq/vjyj1G4dkSS
	 jSsfIB1WsWGnNpHc7F/sRYlERz7lmFxbdd1uG/1Qx0BPT4z/MV0XQ1EOwuMRi8YN8oVm3
	 wtZlYgiy+DvLx1Hin04090jmZ6RZV83LzPCMcP9bUQOoFPdTlK/59QW9lP1i891LxbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317799;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lj7MB2LCr6VP0+n4mOixI7NmAPum6Wey2f1vCu52e1s=;
	b=CP5hfz31/5d251qifg5Ii6IfYmbUEA5MkiW2ogg5fGVKrZ2169wxHkA/bnDbRsdPBlEV
	 XoW4gAFZFm1k4mpe6ORACKi6Ix4fgR0D3yTlVKTtinGAEWUn3i0OaFdBgCNm1SYlCz1Vk
	 qCiTQ+p2QIyrANi9uWQ9HUFRUJU1oqGrzEoxG9TeratNN4sdI36DQXkI2+PIVPN6MN2Df
	 8ZBE/r2WpBG0Y9dJL6u6QzLXxFEkLMdEJGHKjePU5G4E/4FFU/EwV4EnJOEoh+Aw62LoJ
	 xnyRH55rXAMJQBhbCitYkjjet0VJ+d+5h21OchKzTckS5anXsNeErb9kGH8h5bSfWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bvYoNKx3;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9FD606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9FD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bvYoNKx3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317799; x=1827853799;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=lj7MB2LCr6VP0+n4mOixI7NmAPum6Wey2f1vCu52e1s=;
  b=bvYoNKx3U0TH/32ndiL4TK8xpR+tEiHDDQgItRVr4dT6jKVWbZ8ENwf6
   mugOmRKH9titJikAidEhfdx7QihexvqLyyqETbS/ALJhU8cM9qdxWPT4K
   Dd/lzRQ3wmEo/RS5AjiXVbix36oeNlv1nARqwS4c75ENJ9ewnbMe3aOPU
   mgJjdCUQkeuUMn1jce9CapY6JHdE6y/JfJEQdgF7pXa5naIOboy8r5xzS
   zRWLlXFweyZ+N14AaZe6PzYAM3OiANfeg8vnQz9z3HPV3P9TUkv5CVPY7
   lUibKoHN081X3utpvrmWN2I8n29pZctBzFthYlHZ4QbudEGg4xOUyNsp+
   w==;
X-CSE-ConnectionGUID: FrZx0i3tRfqI1jRASf0iEA==
X-CSE-MsgGUID: ZSClZcBUQ1W9rxO1N6yQvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5224123"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5224123"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:09:58 -0800
X-CSE-ConnectionGUID: boVx4AuERiCNTn50bg0FYw==
X-CSE-MsgGUID: w6CqSD5dRSGz4S2kZtZmFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13777172"
Received: from xiaolu.sh.intel.com ([10.239.146.103])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 09:09:55 -0800
From: Eriksen Xie <xiaolu.xie@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@intel.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	Eriksen Xie <xiaolu.xie@intel.com>
Subject: [PATCH] drm/edid: Don't prefer reduced blanking for standard timings on EDID < 1.4
Date: Fri,  4 Dec 2026 01:07:55 +0800
Message-ID: <20261203170755.3958928-1-xiaolu.xie@intel.com>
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
Content-Transfer-Encoding: 8bit

drm_monitor_supports_rb() can only read the reduced blanking flag from
the range limits descriptor on EDID 1.4. For older EDIDs it just assumes
that every digital sink supports reduced blanking.

drm_mode_std() uses that to prefer the reduced blanking variant of a
standard timing. The preference was added by
commit f6e252bac45c ("drm/edid: Allow drm_mode_find_dmt to hunt for reduced-blanking modes")
and only took effect once
commit 383a6d5fdd9a ("drm/edid: Add the reduced blanking DMT modes to the DMT list")
added the RB entries to the DMT table.

As a result a sink that lists, for example, 1920x1200@60 as a standard
timing (DMT 0x45, 193.25 MHz) gets DMT 0x44 (154.0 MHz, RB) instead,
even if its EDID is 1.3 with only GTF range limits and never claims RB
support. 1680x1050@60 and 1280x800@60 are replaced the same way. A DELL
P2715Q (EDID 1.3) is one such sink.

Where the support is only a guess, keep the plain DMT mode if it is
within the sink's range limits and only fall back to the reduced
blanking mode when it is not, or when there is no range limits
descriptor. That keeps RB for sinks that need it to fit their pixel
clock limit. EDID 1.4 sinks that explicitly declare reduced blanking are
unchanged.

Signed-off-by: Eriksen Xie <xiaolu.xie@intel.com>
---
 drivers/gpu/drm/drm_edid.c | 54 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17..a657da8c5 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -3402,6 +3402,45 @@ drm_gtf2_mode(struct drm_device *dev,
 	return mode;
 }
 
+static bool mode_in_range(const struct drm_display_mode *mode,
+			  const struct drm_edid *drm_edid,
+			  const struct detailed_timing *timing);
+
+struct std_dmt_range_closure {
+	const struct drm_display_mode *mode;
+	const struct drm_edid *drm_edid;
+	bool found;
+	bool in_range;
+};
+
+static void std_dmt_in_range(const struct detailed_timing *timing, void *data)
+{
+	struct std_dmt_range_closure *closure = data;
+
+	if (!is_display_descriptor(timing, EDID_DETAIL_MONITOR_RANGE))
+		return;
+
+	closure->found = true;
+	closure->in_range = mode_in_range(closure->mode, closure->drm_edid, timing);
+}
+
+/*
+ * True only if the sink has a range limits descriptor and the plain
+ * (non-reduced-blanking) DMT mode is inside it.
+ */
+static bool std_dmt_mode_in_monitor_range(const struct drm_edid *drm_edid,
+					  const struct drm_display_mode *mode)
+{
+	struct std_dmt_range_closure closure = {
+		.mode = mode,
+		.drm_edid = drm_edid,
+	};
+
+	drm_for_each_detailed_block(drm_edid, std_dmt_in_range, &closure);
+
+	return closure.found && closure.in_range;
+}
+
 /*
  * Take the standard timing params (in this case width, aspect, and refresh)
  * and convert them into a real mode using CVT/GTF/DMT.
@@ -3473,6 +3512,21 @@ static struct drm_display_mode *drm_mode_std(struct drm_connector *connector,
 
 	/* check whether it can be found in default mode table */
 	if (drm_monitor_supports_rb(drm_edid)) {
+		/*
+		 * Before EDID 1.4 reduced blanking support is only guessed, so
+		 * don't let the guess replace the timing the sink listed: keep
+		 * the plain DMT mode if it is within the sink's range limits.
+		 */
+		if (drm_edid->edid->revision < 4) {
+			mode = drm_mode_find_dmt(dev, hsize, vsize,
+						 vrefresh_rate, false);
+			if (mode) {
+				if (std_dmt_mode_in_monitor_range(drm_edid, mode))
+					return mode;
+				drm_mode_destroy(dev, mode);
+			}
+		}
+
 		mode = drm_mode_find_dmt(dev, hsize, vsize, vrefresh_rate,
 					 true);
 		if (mode)
-- 
2.43.0

