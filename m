Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292129;
	b=h2G6L5u3S/5V8hohEnTtOrRDpvkX8gkDJvDkpqiVsamsU9bNhk7hiYFgTxTcdwyjiWiR
	 vxhRQ6InDY70p5XVxiMRGmtxzQxaI9/zFAoidmG/7pkk5O8IkwN1mzVeW9xd/kYRxaUsz
	 W0yYxONaxIlwAJf/HTtF8cLRtVYP40/XijppF0kYI/Xjplnwpuyx3eyzzvjeO2N1ZjgCE
	 k1thGt9hcSR8fMfJImB7G0EmDio69p1qJL/S0P1v29ZQ6L0llwpD9qqEB3e0agY6SJdAY
	 iFKVJsgpJB/wvNNCGOzRP5+HPGuPFEVgDT4ej0WFkkiLl7FXLwDQTgmgjwXNHmekMAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292129;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=da9g2xbwr7Uq622oHCN00neuDqliwGFOeihPv864lFU=;
	b=VXUOa68HhibpNE7drA+RmzluQoosLgFPkgXRTTVoQfpLwMPtFMNVU06g3R3BUu97dBQB
	 PYemTqTnQlhw+w44TCZKXK8ABcSd3Hc46q3HxCMzLThmUZlfaxEN8JeG2a3sZolt7PLdp
	 jqSRWdRZoPKqSmlbBl7ncjWcOOTpKx5XUy5LrB5WNJxerjL49nRphlNA4o/wnNzZYSJ0W
	 QWkofA5dR5X+HpYv/Pyl8C8+jPkd1gc0khcl557JsPvtUOnC+3vufwbhtqn5/5mXGnV17
	 WNorvYwPyQ3tZ+3Nc6IUuAdD7dRxqHStxo6wcbj+PIeAawGI7+jbpcnjUT5EDX4fbBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=beS8BHHU;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE3B606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE3B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=beS8BHHU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796292129; x=1827828129;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=da9g2xbwr7Uq622oHCN00neuDqliwGFOeihPv864lFU=;
  b=beS8BHHULlUn2xA4y6OeZkJH4TtEeBmdbf838WlhMnf8rJ+JGt4dhwPB
   F8bCjh44HcN6zjUCE8J8RlrGM0YhhIkVuJUQgeJS557szcNUxWakcVKXG
   LCWaiqUtdqSdrDC971GmxcMdSdsHjh/t9+F8DxYNgdwe3TneNfRYl6cqv
   KFSEGeENG7DPT+K0A5fi5n8GprnlhdiWWgdZLjqb69AWV4ASJ1DnP8YxE
   yU17xqHIH8k1J5rGJCpqgCmea6yIleA35QmZ2M8ercNnOgdB8abez8bZp
   RyzMOZiLlvvpB17+t5J3XE5LNIlb+zR1dZL32eu7uN4NtVd1BmK8dCi+h
   w==;
X-CSE-ConnectionGUID: eup6O2AqTjO0Ak55DKHBag==
X-CSE-MsgGUID: eNPYJIswTVqD/C6OiEyuvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5350572"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5350572"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:01:44 -0800
X-CSE-ConnectionGUID: qA4vpoMpSlawFUb1ld5UcQ==
X-CSE-MsgGUID: O0HenlhQSoGd9ZIsLbR7KQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13701570"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:01:42 -0800
Date: Thu, 3 Dec 2026 12:01:39 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>
Cc: willy@haproxy.com, ksenija.stanojevic@gmail.com, andy@kernel.org,
	geert@linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] auxdisplay: panel: free logical inputs on detach
Message-ID: <axE-A0-B215n5MIc@ashevche-desk.local>
References: <20261128124741.76273-1-ampr.mhd@gmail.com>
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
In-Reply-To: <20261128124741.76273-1-ampr.mhd@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Nov 28, 2026 at 04:17:41PM +0330, Muhammad Mahdi Amirpour wrote:
> Free all allocated logical inputs when the panel device is
> detached or attachment fails.
> 
> Stop the scan timer before freeing the input list to prevent
> the timer callback from accessing freed entries.
> 
> Reset the scan masks after releasing the inputs.

This is quite an old driver and interface it uses. How did you find the issue?

-- 
With Best Regards,
Andy Shevchenko


