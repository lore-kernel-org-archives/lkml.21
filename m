Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387993;
	b=dOfovefSFtyh8yfU5X6FDcUawOxReOQKQjt1YtuhnThgKrSr/36n9sAF7mWNvreiD6He
	 Mt01E+/JfGsyEFuiD/YS3WxBydhw0U1Sp9rtIY6yJIfYIkGjRFqgptIpUnDb05yv0lszk
	 KxRB99Hm/2PbHVtya5AIuMM/oj18yJN+nzr4+wZtVvNpZvAspK7Cqg3fjTA8axymFijDy
	 wGV8Iq9QEvXpTQ8CgGC68d8Lmw3oR+Uyho+H7MbhcxwLwaOIPIn4Hn7BnAK9td2VW31hL
	 o8p7noX/KxMZVnL3OEMiiS0FgefEe5KKOI7UKTEEvogZq/G5330b+z2kTE3TiyOvSpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387993;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=145Q1onjJ32OUEjILTrtHC/TR5EdwmCUglW1bTDrh+s=;
	b=HI4figCkObS3bIEgvIbDve4lTKwzixPFdO8gVQJ1Nni0b6Hhfh0PV3O8obIZxlniezyH
	 L10b6HR3ezcmARmePKgK0TRRlsbtu0LRh6xKFovJTk1iotQzRvYtdKfbS33CDHYww3FMM
	 XZu2GTdjLht3BkFv4N2cXELVrgj2+oOUO6BTC4r5sDnjRW3J0u4Ewe7SLHF3vM1wsdPdj
	 7yt0RB9pZwkv0J3JjgD7WVz9NS88RnrXFlglmnXakZ9mOrkGb7D2Gv8Dg8e+DvVh+JTO7
	 m/gOQZz4UQ9SNaMvMZ2MGdCrLuITqBhz2F8TRlywVlws6ka/Sgd45Gnd5te76N6Z/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bkO+eqCp;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AE7606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1AE7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bkO+eqCp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796387992; x=1827923992;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=145Q1onjJ32OUEjILTrtHC/TR5EdwmCUglW1bTDrh+s=;
  b=bkO+eqCpM+MvdFw9UaFV5Uh42Vbd3KPwkJKajKMS8ysMgl6C8TSggMqp
   58lkXSUX8FoU+XAyFuQAlbv/5qvXlIprpeAM5zHSHuKqSbrWcyuY4rSwg
   fel1DqeZnNKaCry3q6S52DZDP2NX5v+33Pj6DP3UtSFBNcur9IIeb0SUn
   A0dQ37oVvvgsDOfxYhGzsIdjk3ZyoVpO24wSizt0ibvtVTFAtWJNh0pJo
   /PxruZJL10LvEzKBZUl3lcPaBvw5qEkbZ0HQn/Bnh87u68253NAJf2mIJ
   mRinE8wf9uO1uj+R1VBgH6y2RPHXc0qMKUSJJjOrEJJubXrnANJLh5ZTN
   A==;
X-CSE-ConnectionGUID: gF+kj+h1TrST46Js9IzC5A==
X-CSE-MsgGUID: hRAyYCMaRZ+QZ/CyoU1JWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5251792"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5251792"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:21:51 -0800
X-CSE-ConnectionGUID: uy3B1oYcQf2c5w9pw2WeAg==
X-CSE-MsgGUID: i87O38tVR0mJl8LkTjEIbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15822589"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:21:47 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org, Linus Torvalds
 <torvalds@linux-foundation.org>, Uma Shankar <uma.shankar@intel.com>, Dave
 Airlie <airlied@redhat.com>, Simona Vetter <simona.vetter@ffwll.ch>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Matthew Brost
 <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas
 =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
In-Reply-To: <70e4a049-a7bb-40fb-ad57-4b63661495e7@suse.de>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <70e4a049-a7bb-40fb-ad57-4b63661495e7@suse.de>
Date: Fri, 04 Dec 2026 14:21:44 +0200
Message-ID: <876f212b5617f1e4a5cad2e1049c087766a12731@intel.com>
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

On Fri, 04 Dec 2026, Thomas Zimmermann <tzimmermann@suse.de> wrote:
> Thank you Jani for all the amazing work you've done here. Best of luck 
> in whatever you do next.

Thanks, much appreciated!

BR,
Jani.


-- 
Jani Nikula, Intel
