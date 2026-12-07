Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638561;
	b=HiTb6FCAWcvaym/c3YHdSCPikdFJghXH3BCHezC9n+1AM5tIlW0v1B8MIhbOTdMKF3wI
	 f//iV22nq2whjlm2hRDgDzw1cm1QLbZJ86gpcw+zWW3SycFOS5U2pZnxmvkHFeepGIJfR
	 bBp0MKQZ4SvzSYyX1zK4f3yMZPO3O3VNIvPbu3v60X8X8+IpXb0adk3my9YqH9V9PqKuL
	 vYGMI5z7Lr9gVJwvYzruNtxR57CQhRaWckmJHGFMFzhX90mLZzt/Ll/6thqqSMUHV9HZQ
	 WmO9wvF93RqLIsuZUoxxC/fFMxgkdQ2EAuEH/kAK3mmtkBULW8rmT9xjh4cfFx1RtIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638561;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=SnTprgWOz0vDkDvPXn9zOAwZkfZCWLRksoEjbKCSmIA=;
	b=Hu7jag5Zkr9qBiCJFkvuugkhU5+pmSYKUVN5NOqyiILOVbllmNxufUIGfLc2/3nZvbvs
	 g+nkVSC/5OxYZpORvZDruLhbbAcAYCAFizmwCKZ8TL4ydGFa/sRePpW5FJUtHqCtdxJO1
	 pb6RTENlD1xul2ibl7zYzGoS5yQR20KclFBJP23ryZ6CY4pPWNqIbC5Glbh1KrcyeERvX
	 4TSrnItDZ89zo/hyfyGOpEk9ZDeCc38C7YPgoT33qE5MGFx0OnWq/5KlMiMXLCUPAJagj
	 ILwcB13qcmVFjjTGTRp77k+KAJ6LFSwxd0Npt5qK9PrvzeEvh600ubqyzqdF1zp7lmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DB3cxosy;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A25606A31D;
	Mon,  7 Dec 2026 10:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DB3cxosy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796638562; x=1828174562;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SnTprgWOz0vDkDvPXn9zOAwZkfZCWLRksoEjbKCSmIA=;
  b=DB3cxosyMLx40jIJXr/cqwjTLptTneSaZ43doj5CRwrtxyeQ83ZmvRJZ
   zk+n7/Tokz03QuOZBRv4pkqYz8fEYz0gvo/fJo0BqEvpVr28xJRqt3h15
   OIFw19iujVUo7cRRC4OWf2ftelvAMfUEXo+yy6sIz9pyFfEvAJuYH2N1k
   7Eo7rRXcxvWkJx5rt06Lt+zWDL03ykshDdwnyfCk5EDWHcg6+FxJYrFS0
   hpWHLrmlLLMKiQhhty3IZFwDwdbQHcALJxOHlzhlx6xQaPgeViE1/RZ3e
   RbqMwCjoj4xyW31GEIjNqDo6zGc2ASYYHidetctdlYTYl/oeZj0hxRJ/Z
   A==;
X-CSE-ConnectionGUID: c0nkR2AsS/6OnIkBMWs8YA==
X-CSE-MsgGUID: MjN27mH8SPOmoH/VwdIAdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5433330"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5433330"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:16:01 -0800
X-CSE-ConnectionGUID: 4SAARp2gTbKBV/l9G7dneQ==
X-CSE-MsgGUID: 4I/X+if8QGqgnbGKpunwyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14811899"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:15:58 -0800
Date: Mon, 7 Dec 2026 12:15:55 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "Voon, Weifeng" <weifeng.voon@intel.com>
Cc: KhaiWenTan <khai.wen.tan@linux.intel.com>,
	Rodolfo Giometti <giometti@enneenne.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>, Thomas Gleixner <tglx@kernel.org>,
	"Zage, David" <david.zage@intel.com>,
	"Looi, Hong Aun" <hong.aun.looi@intel.com>,
	"Hall, Christopher S" <christopher.s.hall@intel.com>,
	"Tan, Khai Wen" <khai.wen.tan@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: Re: [PATCH 0/4] pps: add Intel Timed I/O PPS input support
Message-ID: <axaHWzcilGqAK-V-@ashevche-desk.local>
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <axFPAHmejQCRPzcu@ashevche-desk.local>
 <LVWPR11MB988355BF56204AA2B432DBFB88572@LVWPR11MB9883.namprd11.prod.outlook.com>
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
In-Reply-To: <LVWPR11MB988355BF56204AA2B432DBFB88572@LVWPR11MB9883.namprd11.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 08:42:07AM +0000, Voon, Weifeng wrote:
> > On Thu, Dec 03, 2026 at 01:21:54AM +0800, KhaiWenTan wrote:
> > > Intel Timed I/O (TIO) pins can either generate output edges at a
> > > programmed time or capture input edges, both timestamped in the ART
> > > clock domain. The existing pps_gen_tio driver supports generation only.
> > > This series adds capture support as a PPS client, so an external PPS
> > > signal on a TIO pin can be used as a regular /dev/ppsN source.
> > >
> > > Patches 1-2 prepare the existing generator code:
> > >
> > >  - Patch 1 serializes the PPS generator sysfs callbacks with source
> > >    removal using the existing info lock, rejects opens and reports a
> > >    hangup after removal, and cleans up when cdev_device_add() fails.
> > >
> > >  - Patch 2 moves hrtimer_cancel() in pps_gen_tio out of the spinlocked
> > >    section, since the timer callback takes the same lock, and serializes
> > >    enable, disable and removal with a mutex.
> > >
> > > Patch 3 moves ACPI enumeration and register ownership into a new
> > > shared pps_tio platform driver. It creates "generator" and "client"
> > > auxiliary devices, and pps_gen_tio becomes an auxiliary driver. The
> > > platform driver name and the generator's user-visible behavior are
> > > unchanged. A new driver_manages_enabled flag in struct
> > > pps_gen_source_info lets the driver own the enabled state so the
> > > generator core cannot overwrite an asynchronous missed-pulse failure.
> > >
> > > Patch 4 adds the pps_tio_client driver. It registers a PPS source per
> > > TIO device, polls the latched timestamp and event counter, converts
> > > the ART timestamp to system time with get_device_system_crosststamp()
> > > and reports the edge as a PPS assert or clear event. Capture is
> > > disabled by default and is controlled per device through two new sysfs
> > > attributes, capture_enable and capture_edge, documented in
> > > Documentation/ABI/testing/sysfs-platform-intel-tio and in
> > > Documentation/driver-api/pps.rst.
> > >
> > > Generation and capture are mutually exclusive on a pin. Enabling one
> > > while the other is active fails with -EBUSY. The hardware retains only
> > > the most recent captured edge, so edges arriving between polls are
> > > lost; the driver warns when the event counter shows this has happened.
> > 
> > We need some synchronisation between teems internally, please hold on on this
> > series.
> 
> We have synced internally and are now aligned.
> The conflict arose because there was an internal review of patches targeting
> the same TIO IP. Those internal patches cover the TIO generator, while this
> series adds support for TIO input. The two series address different aspects
> of the TIO IP. Going forward, I will be the primary point of contact for
> driving TIO support upstream.  Hence, we can continue this series.

Confirmed from my side.
Thanks for clarification!

-- 
With Best Regards,
Andy Shevchenko


