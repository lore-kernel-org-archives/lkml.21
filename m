Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660989;
	b=5YOlrVKL71a5aXr2X7v9XpbhZOm87fPqczwHZlVsZ4nwlSyzbFtovEgU+2vli8kITvKa
	 7/ptkrstAB0qq2l0oCruBEYixCqrH9A1UXbuVV2UPHQ94fWvsyfq6ltshRgBzVjVk40Oz
	 LF23XyLwyDGrt8vCZ1zxdAqjYyt/iZEBMTASXyTZIgM73M+gseZC5xbYWbIrjkpxot4HK
	 2x9tMqVbHMCcq7AUaKETL8VMeV48gvAWiy4au3eT4xrQW+KsLPKBIjldKKe477CX8+5gH
	 vECOENt11LiYiRxFsr29OWCofFyFUVJs+VH2tErrjSdCRmaIlLLunrLtTbne4kC4DCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660989;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=6l6HdgzdEtQMxVnl9SmhNbe28RmAvg2jfNg9f+llNfM=;
	b=bcBHPxqt+Cx+A/B1l5ve/fnBYh6uGdyS1yXchEz2YbadzgGioE8Yd/qGtPWEY9X6LOt/
	 zzlOgD6+IZ9xM9SZdNebk0XtpU3PgLT+mnZru98Q1BcMUAS+7K9BSna7AmbUf9f90rkPZ
	 YvZHz2vAO72gAqMap/ale9CKS0akD2VOViMkDyZkXGwTQDhv6VmG8FpaPGmThnhNE+wwB
	 IuUgjJNWOMYWlQYyZBNHeDYYTuHz4Y+Eslfgx6QJ5T/whxywnE/jSTqUfkb48Yh5u83vM
	 JiP7Onu7MTI8g/zX+1QYJLJANM4wvcPs6kDQxBGMBhRPcjDBLbhIwlCKIF+UFcZRQjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nlo5nhYJ;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD05606A683;
	Wed, 30 Dec 2026 20:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD05606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nlo5nhYJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798660988; x=1830196988;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6l6HdgzdEtQMxVnl9SmhNbe28RmAvg2jfNg9f+llNfM=;
  b=Nlo5nhYJ5H6hIotxPjuKNbKCFpWSYnQFWYvd6t7H/Lt/ei2mJb1HONfH
   s+N8m6yCo5oSlQHwZ/LA2lr8UF5neS45dkelrFrsrIZIGygVYjzxnzdua
   9OBoh10EfYYTgEpYCMRoQsT0I/i3ifaT7FWd0eVehE5KST/yRT9T6cSTv
   vJwLOHiTkb3qwX2rF8Jx6zRFMfDtez2a+3cL6k1LWDOFKU6oPsb0/TUBq
   uKYj3A8WvwltPj72I7tt5nb2/uEW4BEzxiJnbd+EZY9IRCjezvb+LXj1V
   Afgt/CXXczixKVOxj2xAQD+twdnr+cpHaIiLFAe5C+5DpempILOozb4/E
   Q==;
X-CSE-ConnectionGUID: 6rPAH9Y2TMGxov0zvA1orw==
X-CSE-MsgGUID: Agrf+rd+Rwufpsc8hr8Zgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7478243"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7478243"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 12:03:07 -0800
X-CSE-ConnectionGUID: cB+Jm829SaWwPX1bh+EOqw==
X-CSE-MsgGUID: Us+RGVCqRCaEwKtjCRODBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20417992"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 12:03:04 -0800
Date: Wed, 30 Dec 2026 22:03:01 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: james.morse@arm.com, ben.horgan@arm.com, reinette.chatre@intel.com,
	fenghuay@nvidia.com, gregkh@linuxfoundation.org, rafael@kernel.org,
	dakr@kernel.org, johan@kernel.org, corbet@lwn.net,
	ruanjinjie@huawei.com, driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH v3 0/2] arm_mpam: Free per-CPU error IRQ dev_id on probe
 failure and disable
Message-ID: <azVjdRdFjqLpoUVm@ashevche-desk.local>
References: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 30, 2026 at 08:59:17PM +0800, Guangshuo Li wrote:
> __setup_ppi() allocates msc->error_dev_id with alloc_percpu(), leaking
> the per-CPU allocation both when probe fails after
> mpam_msc_setup_error_irq() and when mpam_disable() tears down MPAM at
> runtime while the platform driver remains bound.
> 
> As suggested by Ben Horgan, patch 1 restores devm_free_percpu(), and
> patch 2 switches __setup_ppi() to devm_alloc_percpu() while explicitly
> freeing msc->error_dev_id with devm_free_percpu() in mpam_msc_destroy().

Can somebody explain why do we need this revert? Wouldn't be better to follow
the used pattern and add respective cleanup calls?

Using devm_*() and cleaning it explicitly should be well justified. Is the
driver already using other devm_*() calls?

-- 
With Best Regards,
Andy Shevchenko


