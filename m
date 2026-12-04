Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408574;
	b=UQrxlUksZ/CyTtLnRvNC6i9MUwImHnf5hpF+/Tm1jZYdX0MY5P/+1EwHGXwsb9wrsqnp
	 tAUj6S8uDjotAz7Kp3oNsGd/3Bm73ynQd4uTu0rrl1K7me+T7AE5OkWAizel2iYnZ3W3V
	 Z54yYkN4wOXBDiR7mNlZTz82W09Ll43P+saZfhvC7SC6YK7lzpp7VJAz/az6ssnL6Xgpx
	 Z9gEYN6sxUyLyq1W6Ghqb8g6CakE9+Onw2KRXwbdbDGvFdDs+/lzRK60998lWNtNA0Lwv
	 myWLmvMSacKZtij18N4pxsUnWrPFAjNitzNS/3hcEBD1oXhwDrWOUGwnFmul52/V+nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408574;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=cGEmUDzR9juP61i0obXzU9U9Qfs0ZI2rjRBHePEzrQg=;
	b=uQIwdfJCDZrTKvSFF/B85d4+7LOzewxrsg6CSJcv6Y6jgRu34WG7s1wlhjpGgIBYcK3S
	 bTMHQZG45QDZCraU8Dphqm3baebkdwE/PYcjDyoTakm7ypGBp+aOcQr6dW+zXCwcoA7MG
	 3KO6EZjxU6izXmPJNY3SSCx1Ts6E+keM7XwYCkkBRVE4YvsHeb2ho7adS2/VZsC5cOMrC
	 g/AeNtFOG6XPZxr8RXRgGjFWtq4t5I07co1QkT2e5y3MVn/IkkBZfSUm/DTbQ8B9zn6QP
	 V0dLNIDaGdsuq37tCbXnHUMwdBHbuB7RmTj03hO1tC7CkbGSZjC+L0poU3Jf+LI3mig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="iTtbe/f5";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFBE606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFBE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iTtbe/f5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796408574; x=1827944574;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=cGEmUDzR9juP61i0obXzU9U9Qfs0ZI2rjRBHePEzrQg=;
  b=iTtbe/f5i6+pDgot2ZUFd1e5+Wlhqu6H7HVYbj4WEa/vQ7gu5eiiXV44
   zrK8DAKG63dOghOYyuDqyt0uCUl0J/2wWddUFVN+vBmfeGU0RHfSut314
   Vdct2p2xGyoZtavbhXJH8kEUuN+7QAJwQN14yOaQjV0+Ea6UgxSqbGp4z
   oO8cdeN8Yc4KkPg2ZWdCVZUuN7sTeylXIVJpLorVU2QtDn4T1C53NVJH5
   G9wd7GETyJOExs3/LPT4kJcppRiJCJOvOscAUb6YBgzqcyoTtOvW8RXRY
   f7mwUzvuMm8vQvCn1ZLjN+oohrtE2RnBWgdTCGhRtCTHtPILm5+VOrBcs
   Q==;
X-CSE-ConnectionGUID: KA6KgAjlSXK+aSDcH2dbQA==
X-CSE-MsgGUID: guPGS61NQ62xMyMbInTdnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5372928"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5372928"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:22:40 -0800
X-CSE-ConnectionGUID: R4519Qd3RN+RMiJnOnZR+A==
X-CSE-MsgGUID: oJB09w47SIaQQ7RB1mpU1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14041620"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:22:37 -0800
Date: Fri, 4 Dec 2026 20:22:34 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: =?utf-8?B?5q2m6Ziu5rOw57at?= <karaoxiz@gmail.com>
Cc: andy@kernel.org, geert@linux-m68k.org, robin@protonic.nl,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] auxdisplay: five small fixes for linedisp and lcd2s
Message-ID: <axME6pinXeW9ywiK@ashevche-desk.local>
References: <CABTfK2qU9i+1kmPsh_n8kni=ruTTG31RSpy--dzYs0EgdPX2Nw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABTfK2qU9i+1kmPsh_n8kni=ruTTG31RSpy--dzYs0EgdPX2Nw@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 05, 2026 at 12:55:43AM +0700, 武阮泰維 wrote:

Please, resend using `b4 relay`. This contribution doesn't follow the required format:
- patch has not to be an attachment
- the series should be linked to a single email thread

-- 
With Best Regards,
Andy Shevchenko


