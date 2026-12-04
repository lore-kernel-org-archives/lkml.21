Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386962;
	b=BXXiZTk2EeV/K4ksfB7hrhfHAgqamQHy2JspTa6ANZ8GKotO2SjzXf1ynXmbvP6PCQzF
	 Pjlo6aRdlV48YPM9mQYNuAHI3f0+4O6IQFCIZqpODzDoP5oAjg3Q2MJhYcM1/O6HRfU4a
	 g6k+JF9QNuYbJJmCECBaSgqbt53OsQcFdc44T1aqaH4qYoauq2RyZ8/DqOrGhImIhJ1Ue
	 OvwidzlacxEfZjwrSloL7RJdu8kT+pbKvtMkO9UBTr+aV5jw7q57JC2SasQST7GXQBmwq
	 FDfasbynXHSACA2GxxPVm0NmnUbg4351HaPwNKJh133QyOYAZNljTi9uOjVusXnt59g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386962;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=2b22PSaMA7jCeGaLnqBph4BPEb6cq0wxdN85I9gODJQ=;
	b=Fs/QMIG6Bgkgg8p6h4f0JGD6yJtOC/em1c9kxoJEa0KTGBlCXckO+DF/7xztZmeki9X2
	 NhZXDxzCgw1Qids+t0lSwn4mp88DAqPNlLxjiGNbaN5XGsFkvP4DpexmdNx3rQqiGZU23
	 N7u60pmdzK2engMZgWADfDX8XgXPA3eojE7Uq/87cYtPMmfh0kNJIkg0OIb+moBYEpssb
	 4BSsAkUZNcWuwkitnTLReJRVXdM+BtJZXOrHd+PlvwJvBvDdnxAGEMZGIqMqqD7EGi0gA
	 n0FLm3aNJ2TDSegFSrmHdCrrDme7q11M0ZyTOwPY9a8wIgmyoDmIuDs6QBGxV7sa+JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="SbFJu/PL";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02369606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02369606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SbFJu/PL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796386962; x=1827922962;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=2b22PSaMA7jCeGaLnqBph4BPEb6cq0wxdN85I9gODJQ=;
  b=SbFJu/PL7Fn9RG1Mw3qBWKxKx84nRn/AomyA3SYFdyAc4+lCV2y0HfbL
   1d/QxsvssRE4i1YMU7zu2SH3OsGNQrbKS1prw0qFXsSB59+hKTjbE+ShJ
   I5n6zvF2V/Hhs3Zg7bPqUUFhibdWAVlD50Jg0fWflIvYeXdKO30XUJ0+f
   twmQhUd0K3NgVYh7dPBv84KwyK+t4+PSRnr4vef5levhaxLYrSKatxC13
   L8dYSW7kEdWY+0guSK8F8dMFP2bZls7Gn397aa7Ulf1e+WaerKUbm7G4y
   54E1RArvE9EVGg7n1jCUPmF6kZnLVeEqcq4pIbuTjLUmuHvbqGMhHwOjU
   A==;
X-CSE-ConnectionGUID: 3MHbIcExT4Sd8BvZA8hitA==
X-CSE-MsgGUID: LF6QOca6R+2tpLEXNYutzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5412079"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5412079"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:22:42 -0800
X-CSE-ConnectionGUID: 31nOiU6BTkSJUokWiBgjrQ==
X-CSE-MsgGUID: EYfS2glTSveMFiEylBvYLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14383355"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:22:37 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Linus
 Torvalds <torvalds@linux-foundation.org>, Uma Shankar
 <uma.shankar@intel.com>, Dave Airlie <airlied@redhat.com>, Simona Vetter
 <simona.vetter@ffwll.ch>, Joonas Lahtinen
 <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Matthew Brost
 <matthew.brost@intel.com>, Thomas =?utf-8?Q?Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>
Subject: Re: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
In-Reply-To: <axKJOZiBEbKyIBIO@houat>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <axKJOZiBEbKyIBIO@houat>
Date: Fri, 04 Dec 2026 14:22:34 +0200
Message-ID: <086edada2073c8e9bae3e7c51314f81f8954e126@intel.com>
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

On Fri, 04 Dec 2026, Maxime Ripard <mripard@kernel.org> wrote:
> Thanks a lot for all the work you've been doing over the years, and good
> luck wherever you go next.

Thanks, much appreciated!

> And congrats Uma :)

Indeed!


BR,
Jani.


-- 
Jani Nikula, Intel
