Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384490;
	b=rGrYRM+W8ncoRHGa6pKz309kue+OADERtFwYCTlOj9CFChbbEYddWmpyunmur5p5k/yJ
	 1H11ic8Cbyxs1rHBxhQm88TY+t1BJXU0GjQHVzgssZtNLX/7I7NgELqJEjnIaMx2a9XRT
	 eRZ55F5QYz3vWe6LaZfReZBQ4q7ebFE68Gaj2OQnV5UsJezadGpTqv1Zr+9UNfY6AAkxU
	 EOTp8qEt4DTBvfsgRBCBSUFJyODlN6XF/YEt0R/GueHDt+MaNH0wg5d6Ujm10J3jaSfzX
	 oUX39k01+IHAl5D2X5vI4Bk+q0XIigQI+tfj/0p34hxgjuge8xYa30ruId+KTAS7n2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384490;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=zXg8/DzlGXf4lQlW6jHPay0B8dqxPqyr5N7aDRRDVRQ=;
	b=4mTMKXcojoWykvwT1+cCE6bgN7oT5/duuw/0GY9hByLsgzRYnlTI5Dx8v5g4569tOPHj
	 jAjDioACBJixQYRL01AzEEzKezCzlgwtyeqGYJkXHAlHz1Cn0Jp1uJ5OzBjW3/pCBqhVj
	 9ERmHrJjIcEZ4iP/Lh2YU6jBGtFsY+f53YCaElsp/hXjcVrDYDc2Ws1zPIZYeeAA/bA3p
	 ePTp6/R8IfdvCWa8atTvc7Hd5BhS+T2K/GFXpr4lXgRJ1kdspYa8xGfY9yHlIGjdCS1JS
	 OZcdWlMlYps6kwX++zWhhZDV/uD3Ncnx7TkuPiAm30HPWOO5V+SbMet94VLUr9RYcXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gwNiFaEu;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B15606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B15606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gwNiFaEu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796384489; x=1827920489;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=zXg8/DzlGXf4lQlW6jHPay0B8dqxPqyr5N7aDRRDVRQ=;
  b=gwNiFaEu1bijjKA2kmdHFYtsYs3mQO0lUNbLh/X/BgbR/LXuHP3o5Klj
   BrAey0WJHfXEkfFBq/D61mlH2iDlCnS7GNF61oMBcWCO8u2aGLp8euyqH
   PL7qAGGyNhXKxQtvW4/3QsGlDZ7ZkDVexxA5iIEaqzJ3O1/bhG6jnB939
   o82oKLjhVFkefXrtA6zNCjaaf0ZRQ+RfvkkYbnPbJLKusW+V14NpGpgnG
   sO4/SOU0bDMEPepgLfxeIhpt0gbzTlxN5WT33U4q721sn7slT+FUt032d
   lsa5dfDcJQNzNbWcT1Fruz9Es1XEKUBR13Uf2Pbr4oqnahJpdymWAVDaW
   A==;
X-CSE-ConnectionGUID: qWajZBiDQDGCBvvKdUiYDQ==
X-CSE-MsgGUID: mqK/5ItaSDSl/eD6a+ylgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5301638"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5301638"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:41:29 -0800
X-CSE-ConnectionGUID: fLFVwpN8T5WxvX1jq3RYRg==
X-CSE-MsgGUID: B6MD6j+NTfCVbXuHEzmHBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15708978"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:41:26 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Simona Vetter <simona.vetter@ffwll.ch>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Dave Airlie
 <airlied@redhat.com>, Simona Vetter <simona.vetter@ffwll.ch>
Subject: Re: [PATCH 2/2] CREDITS: Add Jani Nikula
In-Reply-To: <axKexJFvaK6OG7Zl@phenom.ffwll.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <20261203204011.28738-2-jani.nikula@intel.com>
 <axKexJFvaK6OG7Zl@phenom.ffwll.local>
Date: Fri, 04 Dec 2026 13:41:24 +0200
Message-ID: <ca4d0d1d3ddd0d54a025693a868e2a614f0e7b92@intel.com>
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

On Fri, 04 Dec 2026, Simona Vetter <simona.vetter@ffwll.ch> wrote:
> Thanks a lot for all the work and care you poured into this, really
> appreciated working together with you over the past more than a decade!

Likewise!

Reflecting on it, we did achieve some pretty good stuff, expanding first
from one to two maintainers, and eventually to the whole shared
maintainer/committer model, with the drm-tip integration tree and the
tooling around it all.

It was a good run.

> And all the best for your next endeavour, wherever that may lead you!

Thanks!


BR,
Jani.


-- 
Jani Nikula, Intel
