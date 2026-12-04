Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388460;
	b=FpD7okhR+/fTkE5SR8+kMsdTRo5Qa4b1HOFlv5pwlY39QwbGu1xrADZpxKGqcI1+ifXO
	 ee/3qnrm0X4CylviS/KpsGnruvDIfC8rqDUKMwzqxhJg/jWo1SjVhk8Ql9y62kU3qLwUh
	 1MBaZo5psbrs9rRSVPIEen+0lXatXfDccrp1skSml9A9T8JqwkDmF9CElNtK0rBQTgiCD
	 1YfLWc+Ok0wwbQuR8pAHb0ZrLCwHDVEvaYsLbHfHuUUzPM6qoYT8G7LUOw5e0QSbI/tnV
	 9Q4Vd3eCbJFa+ALV2deKhxCfzmx6lX6svkF9nLtusmzCXg/orbBfjRgI0Gr+h0eWEpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388460;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=mjfj9FIWvP3lANC09jsKoyo2b9QNEtnB6qF25Pece7E=;
	b=VUhrSTs5TjpL5bEoNXI9fJ6R7d7xH3XVt88RPb3IoWdFZarJatFU+CMX8Q+l6qHlImjt
	 455QHvRM1gGqcYlr5b/XkI5fknlgIovm8nwdV3Ye7+cvRpsHdHU3oEJ+fWGZw5yiZQP57
	 LJ4kaeGSGHFfwVB/dhfPwJ+LzchzksOCyeLSClhc3CBxKx5PBZwY936CpTYB4C65BCSnC
	 p4Me4suq+6MN8Vk/c8orYDyH/hf1K5sf9Qlo4uCKthdwnrq0hu5KN7C/ZQdOK2ODWVujs
	 /6+61Hboyq1u5uxi/bcgXoqwC3CUkqPrBa88TjutzYO3ClD1ss5o8Vy60bFj4/S3I7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VdIyNUDP;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129DC606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 129DC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VdIyNUDP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796388459; x=1827924459;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=mjfj9FIWvP3lANC09jsKoyo2b9QNEtnB6qF25Pece7E=;
  b=VdIyNUDPvS9yDdAC4nvYCuCxb02un6SaFStl3TDdtHd3PhFo0AffaTRy
   iKws5l92TXHetpUuph4FLQdMRqUaLvm6mKPSQKS0DP2E36JYRyW7CbQRP
   fKNXtVY8Obayh9bEekOdRwQ/Ck446TDJQz1tIDpig/UyYsHPn9KGMrnEb
   D1xfr/GrHfTpB1Rj/tyi80bPI769IBasmOUdDNfsBgzyHrrapHRa2lvX1
   UdUuw1P33wpU2tpZpfkt0hrTEI16xDHRNPC/zV/PJTDCSpIIATXxczy52
   sLuMIiJgcUUZ38S1zOZjBX7xhC7CjTdP8zd8w/q4BVv9qXImhhVHX10w0
   Q==;
X-CSE-ConnectionGUID: erfkR0/UQaCbT4vkXgqwyw==
X-CSE-MsgGUID: 5UN9N/OYSc+8w9Jue+H+Ug==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5272885"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5272885"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:20:55 -0800
X-CSE-ConnectionGUID: f5nljDJsQQmd+MC+/pjVcQ==
X-CSE-MsgGUID: 6FoM6wFGTSS17sjcx2CafA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14231468"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:20:51 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: "Shankar, Uma" <uma.shankar@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Linus
 Torvalds <torvalds@linux-foundation.org>, Dave Airlie <airlied@redhat.com>,
 Simona Vetter <simona.vetter@ffwll.ch>, Joonas Lahtinen
 <joonas.lahtinen@linux.intel.com>, "Vivi, Rodrigo"
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, "Brost, Matthew"
 <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas
 =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Thomas
 Zimmermann
 <tzimmermann@suse.de>
Subject: RE: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
In-Reply-To: <BL1PR11MB5383C45EE1F4057C53C07426F44A2@BL1PR11MB5383.namprd11.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <BL1PR11MB5383C45EE1F4057C53C07426F44A2@BL1PR11MB5383.namprd11.prod.outlook.com>
Date: Fri, 04 Dec 2026 14:20:48 +0200
Message-ID: <9f2e205ec6489278fe7218fdc9ee6955dbc5cb19@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, 04 Dec 2026, "Shankar, Uma" <uma.shankar@intel.com> wrote:
> Thanks Jani for all the contributions as maintainer and guide to Intel
> team and the community in general. Big shoes to fill, will try to keep
> up the standards you have set.

All the best in your new role!

Just remember, you're not alone. There's a lot of maintainer and
developer experience around you, both at Intel and in the
community. They got your back.

You'll make mistakes. Don't worry about it. We've been there, done
that. We just call it "experience" now.

Years and years ago, I set the topic on our maintainer chat, and it's
been there ever since, sort of as a guiding principle. You'll see it
yourself soon enough, but here goes:

"There isn't a problem that can't be made worse by rushing a solution."


BR,
Jani.


-- 
Jani Nikula, Intel
