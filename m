Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755055;
	b=mZJFWIzB5VHzj2Zlhoy38IOYPHqoI5MSvV9a2e4ATyZjz1k9nMh85agVcQewVwf4tnDM
	 K/n+qoZ+NmDIAC4Y5W8ZupZv6HN4hYbVldDtu6FPhvkWnD12hNecCmTFS/lyP6rohCR2j
	 0hkV7Ol5xoVZohSlrU3bPK0Tthub+T0e5Hr8VXhx+ocp+a1nPFSy/JkwGPdfJ4apkisLh
	 5rMGDU/4Ve1PRbSNrHHpwMwfO0YYplEd3AXQAjFZl576BMQallOF9hJTFcqHv7ATLBfMV
	 nY9lWcQmriYsbB9kLeJZOXLw7iNqr6oHvlZTgFYt9nbxMSixi03MjbkWinnplCFG2Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ENcT7+If84DIzKkzKlPQoZa1/kGuu8h2SFGSaRrD6z4=;
	b=YCxmxyoF3ssWL1URSRnjFq8ADpmXNO/Yw48OQtQZYZLc8/X9RGfjizWdW7aznTi1+e+/
	 QZvx7a2Rn3WC/4CH6mImx/93Hu4XmHUGD9f+7IlCdnholRBpuZYeDi+okp7KnZ41gH37c
	 EQcLl940RH3abhOEGIO4P+1NfaO6Ix28NLtME2iA0S1Iwgz9m8J3923ACwCvn2SL1Onym
	 95jkmo81PyTaypflq5nHMBE5lfuq8MyR5PxgaP/cIhpUO6V+Yg8u4c/f45TZ1Kf8xCrbP
	 AlYeCLAuDkxK/8ssFsJCLVTxbG70uys70tVGEFGuF6VXQmbal348gIaTBQNPIg3rBDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HvnwVX3u;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DE5606A683;
	Thu, 31 Dec 2026 22:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17DE5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HvnwVX3u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798755055; x=1830291055;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ENcT7+If84DIzKkzKlPQoZa1/kGuu8h2SFGSaRrD6z4=;
  b=HvnwVX3uwo8YPx4OznFjhy67CzITn9uC4xy6OekAdw7qZJwnUAQWhAjQ
   hQJlyYF7tABDikNEiihZtKhpC6Wf0F1E5EeIV1MZmhP/m4b9kYRCNNSQT
   rdajxHneMHpSU2fBvJOE/3B1MCUX4pcSDbI3LLrgC/leet0wKsTThUXyx
   bI/AAwaQYwtQ/mmXvp/lXpZIVuWP9q4hKc7X8XHf/2GhdjX8zxXijyrYP
   G9yE8xeFDqSldwPx9InLnmfq4yOZf/uTx4TCZqS2Z3IAB1QYvzadGsKSY
   0aHtXPQWyFngKafB1BaPHp19tEn7rnYeZRORNTgfhoDR9/1EWfU3BBvVD
   A==;
X-CSE-ConnectionGUID: 1uK0eu3mSba2bJKvNjgKjQ==
X-CSE-MsgGUID: QrsBiE5hTYq2I/CYPmSIDw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7695854"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7695854"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 14:10:55 -0800
X-CSE-ConnectionGUID: wfUeUEywRhqbw5NwR+1Gzg==
X-CSE-MsgGUID: gysUDJDuRy2BDaYTGSW2Xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17757001"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.150])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 14:10:50 -0800
Date: Fri, 1 Jan 2027 00:10:48 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, james.morse@arm.com,
	reinette.chatre@intel.com, fenghuay@nvidia.com,
	gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
	johan@kernel.org, corbet@lwn.net, ruanjinjie@huawei.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn, guoshanqing@sdu.edu.cn
Subject: Re: [PATCH v3 0/2] arm_mpam: Free per-CPU error IRQ dev_id on probe
 failure and disable
Message-ID: <azbS6CeE-CRewr6X@ashevche-desk.local>
References: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
 <azVjdRdFjqLpoUVm@ashevche-desk.local>
 <7226259e-058e-4db0-b7ac-b00c679f4d06@arm.com>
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
In-Reply-To: <7226259e-058e-4db0-b7ac-b00c679f4d06@arm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 01:29:40PM +0000, Ben Horgan wrote:
> On 30/12/2026 20:03, Andy Shevchenko wrote:
> > On Wed, Dec 30, 2026 at 08:59:17PM +0800, Guangshuo Li wrote:
> >> __setup_ppi() allocates msc->error_dev_id with alloc_percpu(), leaking
> >> the per-CPU allocation both when probe fails after
> >> mpam_msc_setup_error_irq() and when mpam_disable() tears down MPAM at
> >> runtime while the platform driver remains bound.
> >>
> >> As suggested by Ben Horgan, patch 1 restores devm_free_percpu(), and
> >> patch 2 switches __setup_ppi() to devm_alloc_percpu() while explicitly
> >> freeing msc->error_dev_id with devm_free_percpu() in mpam_msc_destroy().
> > 
> > Can somebody explain why do we need this revert? Wouldn't be better to follow
> > the used pattern and add respective cleanup calls?
> 
> You mean just keep the alloc_per_cpu() and add the required free_percpu()?
> Certainly doable but I don't know whether it is better.

Yes.

> > Using devm_*() and cleaning it explicitly should be well justified. Is the
> > driver already using other devm_*() calls?
> 
> devm_kzalloc() is used in at probe in do_mpam_msc_drv_probe() to allocate the
> struct mpam_msc. This allocation last for the whole usable lifetime of the
> driver. The complication is that the driver can become unusable until reboot
> as the result of an MPAM error (e.g. an MPAM error interrupt or a
> communication failure with the MPAM firmware). As this isn't a probe failure
> or detach the cleanup on MPAM error needs to be explicit. On MPAM error,
> mpam_disable() is scheduled the msc are added to a garbage list in
> mpam_msc_destroy() and then free'd with devm_free() in free_garbage(). The
> garbage handling avoids multiple waits for the srcu grace period. (The
> synchronize_srcu() in mpam_msc_destroy() is a mistake and I will remove it
> shortly.) This error handling strategy is more complicated then I'd like so
> if you have any suggestions on how to do it better they would be very
> welcome. Perhaps I could look into calling platform_unregister_driver() on
> MPAM error.
> 
> Anyhow, for the moment do you think it is best to stick with alloc_per_cpu()
> or it is worth reinstating devm_free_per_cpu()?

In 99.9% cases the cleaning up resources allocated with devm_*() explicitly is
a red flag and shows some design issues and/or misunderstanding the lifetime of
devm. There are, of course, exceptions, but I do not think this is the case.

Also note devm_*() is only allowed for probe stage of the drivers, due to as
I just mentioned above object lifetime issues (even though, one needs to be
careful about use of devm allocated resources).

With that being said, I do not see a good justification for use of devm in your
case. Correct me, if I'm wrong, and happy new year!

-- 
With Best Regards,
Andy Shevchenko


