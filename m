Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896420;
	b=AAUv6WII+LwbPNIY2AjP6/Exxv68988ZsHstjjlzBO16Ru659YcoMSCnPlSqZ7htLY2g
	 /JLx3Qdidn4Wyf+p6zsg8eLcKh3a6PcVqANcqijB/Sz/4fkX1gz/g0/IYQibVsBOLetQ+
	 GM8YK8BaDyLqY/CWBNRD2ZW/VX9Vis46qvRaxt5gxmRuUk5OW7PFT8okdkEag4KcZk0Ha
	 B31wDui5T89VjHaUXkum7kX7XiOMfadSS0cVLTsjYtJQbYM3j/RNKfqAQXbIxMb1J23n8
	 MJVYlilkmW4Qwml386/wwb53lNAwlwvj9PWS6c1ZtnR6MrFx6dyXO8LtYemzAdV3P5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896420;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=gOziywhWREsmj4WSVBuvbBiOLtiY9C6hji/zXteeYzY=;
	b=nXSqVZMOZi+3/RpWf5foC4+z5uVcP1Re/sO3Lxd+asBTOb9uYqrh+s5NE2IwaGoGj9S5
	 m84qseoRZN0W8UlgzPBIUv8rd6+1iGB+pHILn9sB7GI17Dorif5lG0i5zFxVykstz9QUj
	 XvXx43961Lfk8Zlevi/QEosaopjaFsEwbSa89ZJ77a4SdzjDo+OVknEkdqfV0KygVKN+K
	 CAKsL0CpvbBkBHmlNuQng9AyRjCSUue+Yu81vJP/Mfl8Ya9la9fFu+ZvAmvADn8Br0LXR
	 dAoyrRQ36HA0tr0k597HCDyVkjJLwbBZGAblWqvb3tFxd73va6QMg3CfgnFGm1lzcCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PJKRUUrx;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F0A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PJKRUUrx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796896420; x=1828432420;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=gOziywhWREsmj4WSVBuvbBiOLtiY9C6hji/zXteeYzY=;
  b=PJKRUUrxUO6LVIVWtfk9z8DZlYg9ohLJk4bl5HpuVktUXpYHQQoUzXyK
   VNjyb+19k6mwTsaLMQRpmpP7SakcjK+3BxDvQVLXlomPfnFGyz8T7JqS8
   /hZfacuAz2cUe4uHC6HAhaBNgh/JsVgH4MG3S6hI+H7cutYBRsIDbPKOx
   GRLHdUwN/6rfcK+tZG9OA2upIon5958G7o4daMyM5rfVUzz3NQPGdsmyc
   C3s8hBjfhDrsSgeMjxfJXJJo6s9YAx14aLOoNfpLzkbW5syesbZPEgvkz
   Ko5BIe1Jav+wuvAM0z2AwSa0PPqo7sxaObYvyWHCH5BEQLlPiMcekpY7A
   A==;
X-CSE-ConnectionGUID: uclvfmbtTjOYy8WrienMiQ==
X-CSE-MsgGUID: JLwGRL04RNyhI2DvAjCnNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5932743"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5932743"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:53:38 -0800
X-CSE-ConnectionGUID: xnyqS1DsT6WOkYMShkubWw==
X-CSE-MsgGUID: 053mhdvPQP6PXKP1fjAUjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15573732"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:53:36 -0800
Date: Thu, 10 Dec 2026 11:53:33 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Ziran Zhang <zhangcoder@yeah.net>
Cc: "Paul E . McKenney" <paulmck@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jordan R Abrahams-Whitehead <ajordanr@google.com>,
	Marco Elver <elver@google.com>, Nilay Shroff <nilay@linux.ibm.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] list: make list_count_nodes() take a const head
Message-ID: <axp2nUfxyDcSpIIh@ashevche-desk.local>
References: <20261210035253.15653-1-zhangcoder@yeah.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210035253.15653-1-zhangcoder@yeah.net>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 11:52:53AM +0800, Ziran Zhang wrote:
> list_count_nodes() never modifies the head it traverses,
> so make the head argument const.
> 
> No functional change.

Makes sense!
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


