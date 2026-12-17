Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545074;
	b=pTEhNDmuBFRyeiKaa61qoSqftt0wh68UVlArYMaaXGdoM75FzCSGBYWAGThbNFY3q9GD
	 Uq78CP2mxFzTDjs6HRxi07STFcUXCPCIQ2D0p2ehOIW7A1RTVP/H+k+0Ds7Jy3YkEpNkV
	 7wkW4dTDtNsYBzEFQWFSAYrzOvQY2RCMA6Tk/Ry2y8hafuSEwhM6Hv+Ewk4GopSGtnHnA
	 huZ8nPPEcTlU1HlM1ISew325sU/tpT0o3wMi0X1F4EFvU7uMFF+CJEL61IiJiB4nk7TpY
	 Y5W9GtDBDsIpW3TzEO4Jh3cfCZ+uMYhF+u2oRocY4Y6YGZ7FvO9Ny/sJbW9PEurFYCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545074;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=IVqR1TuESoxu0LwPur30/Z6qmdcR/Hl5MvgizrVKuZM=;
	b=gursrR8T7JwI7v6wEmwqLVB0coyGJpqloQLGKLIZZWjPcYUWQS34mnfIAEuKKACKOweo
	 GXTbBIiaXkGGzaOcbYsTW4TepP+zwETSXJK389WjVwXl6cnp7HOet97RYNnAfUCD+h27S
	 HejJrs1obIINu15+G8/l54Stf1HkSTq438ou/y/VQv+FTjZ8A+SFwDXh0zyrbihpiLeH5
	 UFzuXF1AVktEU2zRt1UHwIsyje79eKN3ZC/V+9NoGlgW1WOtyYlmJADC1fzsX2DcGE4Xr
	 AQeOMi5X/LGv8Rz6OFJklcVm3X4FjeTFogqUXsUI/7l5kHwzl33mIYiFxgydvGAUs6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=LnUgO+eD;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E85F606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E85F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=LnUgO+eD
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xeJaP-0000EM-11; Thu, 17 Dec 2026 17:04:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=IVqR1TuESoxu0LwPur30/Z6qmdcR/Hl5MvgizrVKuZM=; b=LnUgO+eDqsB0lDhIhRKU
	z769cpCiTSvldcD5wufq5iTD4k8lQlYZC/aSs7uDDEE+e0oDKlphRi56cy9t604Ne6E92VKfbBYdo
	jYQoxB/uW0I1cmKcuqYFFK6HerEsQJy/QvkrauY9nP3hD5SYQXe1b+ZVsvHw8Dagz2sblYGmp4sDb
	7+DApfVEzSy1/w/QYd8+ljXtJL+zSupFECf/1VVOW8pPWRL0spAvq1M/hMThrzmT/aGHemZBqAMkI
	CuUqv5mDrROhJTCVxbErRfC29Y6uyDS41nTi7VST9/gBZOY+PA7tM2zXf9HyYMSK/E5I9xbXj4fKT
	7yjUyVoaXAvyiQ==;
From: Anush V <j@gnu.org>
To: Scott Wells <gscottwells@protonmail.com>
Cc: "tzimmermann@suse.de" <tzimmermann@suse.de>,
  "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
  "mripard@kernel.org" <mripard@kernel.org>,  "airlied@gmail.com"
 <airlied@gmail.com>,  "simona@ffwll.ch" <simona@ffwll.ch>,
  "robin.clark@oss.qualcomm.com" <robin.clark@oss.qualcomm.com>,
  "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
  "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
In-Reply-To: <jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWrGAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=@protonmail.com>
Date: Fri, 18 Dec 2026 03:33:44 +0530
Message-ID: <87v74r5zun.fsf@gnu.org>
References: <CV2Njm3wqTLeAsIZWEetxayGjYbUTDFRF7lE3IvQHY03GT9XP763niFFa6-N-3YbDrH-Z5i3Vb_eQ-eg4UKhwwWArayW_cenGEs_e_grLQU=@protonmail.com>
	<yKgOejz9xMMf4TSFg4JImQjsWZbEaXTD2H6DhBrxN0reUgwPgdG7c5FTt6kfmxbFhK7uNmRKsl7Kc7OavS-LQAxkqv7c6wEpXXpOQ5sb2mM=@protonmail.com>
	<jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWrGAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=@protonmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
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

> From: Scott Wells <gscottwells@protonmail.com>
> Date: Fri, 11 Dec 2026 18:14:13 +0000

Hi Scott,

> I remain available to test a revised or backported correction and
> provide additional diagnostics if useful.

Thank you. No more measurements on an unpatched kernel are needed:
your close after the sysfs blank is the restore at last close, which
the patch keeps dark, since it records a blank through sysfs as it
does fbcon's.

I'll Cc you on v5. Your open and close test on it, with the CRTC
states before and after, would be the test on real hardware the patch
still lacks, and a Tested-by from it would be welcome.

Anush
