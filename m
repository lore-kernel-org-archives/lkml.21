Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546337;
	b=d4G7H8EJnL4H+eDUIMoYvI1By8LNbKMkBrZFKu9c3u7uiaqR5XjCwqHVF0RHBHrrxDEz
	 IisU1B3Z9OgrAB0Y88AjwM3xv+54GztSeRFZ1LPIjLO12PZAsc4A68ENAd6MBWAR7W/tF
	 apnCs4mylH5wO86elerJAZthp6ey0IEq3Qx6gQJX2c1i+dxhP8s1/bfWiIzIgtzSFtyHs
	 ySHhMv36bvMUTRdTxMVrBRrsQTIacNx14lHRWUobh75mqafI8w5RqLlgGvYFUn8rW5Pvw
	 1gX0AMH9ChkxSGmQpsMJHe50jOwoi1VBGFvu2NgrKrFWI+gccUDiWjEvVRsABZrxNwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546337;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=wDorzSe3YX0p0NnkVE7DKWWHxXnyFDBSBD30hhlCJ38=;
	b=w+sWOJ4M8mLbH+O5iO+GAS5GXS1oDK99IoR9VhZbd2ldfJtgd3FqVdJinXSCNu5c/gKr
	 SxV1qSfCXjYxEu7yMArZRXrC0oKc8aDYABqxBO0EgIydF8Dmq7DK/0eHLeOkMQtPxiAFm
	 jdDPleAN6rsycZg2o4oZgyChysmqq0V9mS55jld9THnjPVNyQjuWDu+uYU4uj91AXUuMo
	 cFJ68YqYgVWetn3kMzER53l01j2dUYGZvnZXFwhC4ZulEPvraUkZVdF6oP7GvOhC+JNKA
	 OoevV/HHSnzJaTDiqASevpM1EF5nFmPv5ZLNHdy68JS/J7oPnXjGGGiD1Lnpd7qtFpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gGvvxrh6;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649D3606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 649D3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gGvvxrh6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798546337; x=1830082337;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wDorzSe3YX0p0NnkVE7DKWWHxXnyFDBSBD30hhlCJ38=;
  b=gGvvxrh6q1kbBHfXecjODwWk3AQIg5C+b1O4pFP8yUisbNb5g9yGma+u
   w/L6GVgIyI7Yg/wv+wdjb8stLOw/kQUqHJrXa8XYcGj+M8hDOXXJrn0FS
   N5BSnBJ1MKCn2Z/z4xEK02mdRKB903BUB5XHkC014EGnQPAqeq3Mc6Pwp
   lvvAER/rlzmfTL8NPmER2oF85l5Vfifkk4hQyyJli0utJ6EwTUS+HHpb1
   bdQ3IPSpWSrtDoqq7bQGeGZnMbYhWPYvBqke0Q37ytedGNml6UOniomFn
   oFwvPvx7DA41VyQeewScKdbySMmXRMDYTaiPAk00K6koJ0Kms56EH3uEu
   g==;
X-CSE-ConnectionGUID: WoBKS6onT5GA4NSUnrfiww==
X-CSE-MsgGUID: 3bj0IvJGRzCGl9por76axg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7479623"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7479623"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 04:12:16 -0800
X-CSE-ConnectionGUID: 5rO7f2+vRPKFtF5xGhFpRg==
X-CSE-MsgGUID: wBuC5JncROqSAVo/lpxG3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20528044"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 04:12:15 -0800
Date: Tue, 29 Dec 2026 14:12:13 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Shawn Shao <shawnq1@163.com>
Cc: andy@kernel.org, geert@linux-m68k.org, lhfff@tju.edu.cn,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] auxdisplay: line-display: serialize concurrent message
 updates
Message-ID: <azOjna9AthyhlbT7@ashevche-desk.local>
References: <20261229113905.943432-1-shawnq1@163.com>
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
In-Reply-To: <20261229113905.943432-1-shawnq1@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 29, 2026 at 11:39:05AM +0000, Shawn Shao wrote:
> Concurrent writes to the message attribute can race in
> linedisp_set_message(). Each call stops the scroll timer, but that does not
> serialize two writers; both can free the same message, and message_show()
> can read the string while another writer frees it.
> 
> Serialize message updates and reads with a mutex. Use the same mutex when
> changing or reading the scroll rate so message and timer state stay
> consistent.
> 
> Fixes: 7e76aece6f03 ("auxdisplay: Extract character line display core support")

You haven't even read the AI slop, right?

> ---
> 
> Tested: KASAN x86_64: the baseline reported a double-free in
> linedisp_set_message() during 30,000 concurrent message store/read
> iterations. The patched driver completed all iterations without a KASAN
> report.
> Reproduction: https://gist.github.com/shaos26/73ec247aae7586b92d0f4cad9346bf0a

Also spend your time for reading the mailing list archives on the library in
question (line-display) to see what was proposed, what was accepted, and what
is left, and how to solve the existing issues.

-- 
With Best Regards,
Andy Shevchenko


