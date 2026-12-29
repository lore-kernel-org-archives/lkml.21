Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535578;
	b=e7a4aan5/+SY9mePzkhXVxjO4ztGvgD1+y1gcTClpzdR1p2ZozxCewr6g1JqVioKDOFd
	 48OdsVo/5H6R4hSg4xw9E6dY7IwYNNrBYp3bYwpSiJyifBawz/04oONlhFkk6FHmIK1gx
	 URggdnIqCIwObzHwXf3GYi4TI7rNIbhgsL3vmDYL1tYWvHgHDbDg38SsVxdQ9xQUVUrEJ
	 mKjiKU3LkHbBAc0POxSs7uP+aoG9BsBoi9rkfVm7WKLWHuzOEYvkCu4qckn1vqWFjZkp3
	 UfEoQ08easwQQhcKDPSJXqd++CgChF5/kh/yUiT2gw/SWaykz1lQfG0uL1ggQ3g6TTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535578;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=/tcm3r5FkDx7WAv3bkFMjMCuadYD+Xolgpyb6uO9yFE=;
	b=KlV743sPwsz+7y1NQxSXAlexFYJlPDEJxQD1GX/hEnskkc33jFpAfTuzxWBAYixuMSQS
	 csA/F5b3ezcwBIo12IO3j6j/32plZHV+Wblf1M3jj5RthAWgWzBJ16Of0XAwHzNp9S+5V
	 zV+Q2s9rvM4sCt+Ym0v4JfiVwG0Artn5QzAgLWJk2+6ZAbQNfPfc4PZ4JX3q/X9Fkf4Sx
	 nOpYSs5vxs2FgPfvEcANU4RaUY9LE/oAca3fQ4wVkXLT/9R6MbcTgyfr9N41HwLlYnfml
	 w8iAZrtmpmRC6sKw6Bxbx/wHyyfc9pt+toUhBk13zGozPEFDAiXSNuvsKvP45b+V75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=APMBngjy;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115BF606A69A
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115BF606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=APMBngjy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798535578; x=1830071578;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/tcm3r5FkDx7WAv3bkFMjMCuadYD+Xolgpyb6uO9yFE=;
  b=APMBngjy+xpfcsktgoZh3M5lT+MMHLTDbUU13k6XRcu5S44E2XHGfvTd
   5g6jBcvHvgrfCkevz6zpd3F6Bh3Pllx7iYEakmbeOGfEf2iXAGSJqHXe9
   jNpgLPcJlxLiymry1g19hxp1VGkD7kOQxc3gaFpufXlqlac97lAapRfMK
   m/M+2B8WVHks94Gu++tsdj2uPUGQeCe4kV0JDPY4drcEUi73zKL+R31EJ
   sXrU4yO3IUYLpWsP04oWnFY3qkqlExSeOv0kAxKmLU/vjO+1pLSwYhdWg
   sYUX2mWGj4r1+KKr2nvjA5CaJe2UVKGyO3O3IJxvU5t4BX10xwkH4AdzK
   w==;
X-CSE-ConnectionGUID: Y7+7r9gDTxK9YTvzUwG2Ow==
X-CSE-MsgGUID: QcGfZgN+RMOFd/+vtUud9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7503580"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7503580"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:12:58 -0800
X-CSE-ConnectionGUID: QMkdZVqFTq6ZveihUFoz0A==
X-CSE-MsgGUID: enfiIQg6QhKon1M3Czd3LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20278630"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:12:56 -0800
Date: Tue, 29 Dec 2026 11:12:54 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] intel_th: msu: Cancel msc->work on remove
Message-ID: <azN5lslC7LzsV4A6@ashevche-desk.local>
References: <20261229064455.430223-1-congnt264@gmail.com>
 <20261229064455.430223-2-congnt264@gmail.com>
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
In-Reply-To: <20261229064455.430223-2-congnt264@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 29, 2026 at 01:44:55PM +0700, Cong Nguyen wrote:
> intel_th_msc_interrupt() schedules msc->work on system_wq when
> msc->stop_on_full is set, and msc_work() calls
> intel_th_msc_deactivate(msc->thdev). However, intel_th_msc_remove()
> never cancels msc->work before freeing buffers and returning (after
> which devm frees msc), allowing a use-after-free if msc_work() runs
> during or after removal.
> 
> Call cancel_work_sync(&msc->work) in intel_th_msc_remove() after
> intel_th_msc_deactivate().

...

>  	intel_th_msc_deactivate(thdev);
> +	cancel_work_sync(&msc->work);

You most likely want disable_work_sync(), right?

-- 
With Best Regards,
Andy Shevchenko


