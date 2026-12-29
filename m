Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535475;
	b=MglcodBhx1zoVKTWqVXYi/EMx+Mq3QjbBptcNx1qDdLmfYL1vuVO63vPasYaRyw9kNtu
	 Q5VsZ+SaKe00HYr+vK6s42rbw6kdKtvqq2YSWt/iXwvUHJbaA82Rz+DpSgUPYSi1HNZzm
	 Vxgo46MJiNtZMc+7eutpkzJBHkbUK7t9BwkH9cIpcfU4FzdhaaFww5wRS0h0Jz/JqgTve
	 4ueeCd+POXlALZhLRz+iLkiE9+U4FcqjXtb4+dOS+zorHUC57TpKWxM5Sfs6UWa9RevCY
	 A8+UWp2sFMTRzMP+0vSUagFKb3n52QbkhIqxX4oMfpB9qjeNaOT9cI58foYdHNdl9Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535475;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=eLdNgNmGyjEaSCwEvD41JJZh+eY8FQ+7z9c+wA2wbBg=;
	b=dh87i5sayxG2CvOfK1IXunVCj9kmeqliJ6QahbgFlx0M3i34cWkAK7K8moXuVHzs4kOp
	 PbDka0ovOvGMFGN/z51Qk8jumkm2ogeacYhVF5fS+5Oxty2FTtKfdvVB9tB4uRccp8Dyj
	 uFxlGFVTr7cDEedzhJKbBg3jcxXA90AdWB5sXiXFWNZeKUJdlChddh5S/n6q0ylJa0OW9
	 v7KxWK+dmnU12/tIJKlA4QuCDEa6MdRz3rvyyMzU8O7YLxjsEi6RI+Vs0tqr6n1uWFSBx
	 9Nf1N1JGAwPSoIAnlWPg1CY+wTsUru3nEXqc2Rri0P3YKV9G+5CsFImudBtd+nfaOPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V8JXe3zL;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23CD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V8JXe3zL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798535474; x=1830071474;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=eLdNgNmGyjEaSCwEvD41JJZh+eY8FQ+7z9c+wA2wbBg=;
  b=V8JXe3zL6F3wBE/IOyFy8nbkwmj7Y18/ZvbMy1g/iVB7UhuWdcj2CxVJ
   bbgZ3z1Gyh+fgpwMAms2Tb+7PJ4wb2OTGbCAX2Wx/jfmxFX0joWJcY9IO
   9xN2MvxZkf+5c1s7jXqZV63erGqnqJI9MZzmSpi5laFK8+C7mcwdA0ccL
   FLbmRYJOYirX0KZlKURXmvCIpQjTFZ5cEIiTaDhWw+yEqd6+M80CDS8G+
   4uPB7dtZMiI5Sq+OsEy3/xBScKf3E3GxEkyRclMyG+xjYIkixd6+YetRE
   miHW70HmUkymZG8UasOUVr/k74L0MzKrjpFEDkwoDwr3b1BuAc4fj/78y
   g==;
X-CSE-ConnectionGUID: 4IzOVDQyQdqvOAs9S1RL6g==
X-CSE-MsgGUID: 4JYsXZK+QdG51STpYTC+lw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7467559"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7467559"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:11:11 -0800
X-CSE-ConnectionGUID: PI2ZsaOYSA6JB+Ua76VVng==
X-CSE-MsgGUID: mB5RNT31RUyx75kgQLf/CA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22368457"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:11:10 -0800
Date: Tue, 29 Dec 2026 11:11:08 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] intel_th: Free IRQs before removing subdevices
 and on alloc error
Message-ID: <azN5LFZfFOd1DU2Q@ashevche-desk.local>
References: <20261229064455.430223-1-congnt264@gmail.com>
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
In-Reply-To: <20261229064455.430223-1-congnt264@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 29, 2026 at 01:44:54PM +0700, Cong Nguyen wrote:
> intel_th_irq() is registered with IRQF_SHARED and iterates over
> th->thdev[0..th->num_thdevs - 1], dereferencing th->thdev[i]->type
> without NULL checks:
> 
> - In intel_th_free(), intel_th_device_remove() removes and frees all
>   subdevices and clears th->thdev[i] = NULL before devm_free_irq() is
>   called, allowing a concurrent shared IRQ to dereference a freed or
>   NULL th->thdev[i].
> - In intel_th_alloc(), if a subsequent devm_request_irq() fails, the
>   error path calls kfree(th) without freeing previously requested IRQs,
>   leaving intel_th_irq() registered with a freed dev_id pointer.
> 
> Free the IRQs before removing subdevices in intel_th_free(), and unwind
> already-requested IRQs on failure in intel_th_alloc().

...

> -err_chrdev:
> +err_irq:
> +	while (--r >= 0) {

	while (r--) {

> +		if ((devres[r].flags & IORESOURCE_TYPE_BITS) == IORESOURCE_IRQ)

resource_type()

> +			devm_free_irq(dev, devres[r].start, th);
> +	}

>  	__unregister_chrdev(th->major, 0, TH_POSSIBLE_OUTPUTS,
>  			    "intel_th/output");

...

> +	for (i = 0; i < th->num_irqs; i++)
> +		devm_free_irq(th->dev, th->irq + i, th);

While devm_free_irq() is kinda usual thing to meet in the code, please add here
and the above a short comment explaining "why?" it's done explicitly.

-- 
With Best Regards,
Andy Shevchenko


