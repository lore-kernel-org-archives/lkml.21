Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745449;
	b=Jdx7KK2d0RZb6scrxPYO1k2mp1+Fm/jHehXnXdP823NjB4mWbaXpTP7jOBFPg5PVZQfy
	 QAK15b7SZzXis8iNIeZQLhr27hNTLBekluaDn3ByLX4rpy7vVHP0o5HztpQsdxgVJTzrY
	 7YfuSlPLTY9fLQmoVb0EW29OBU3IFk7hCV+85mGpkL/+XTz66LScrzW2ZH13gjjLq5nER
	 WZzorW3iqb/wjmWJ1eca/alueIAyafXK9BVjqDUj1rkbekwF1Pd68CXOYSz8PbM1YoFS7
	 4Ul9i1xw59xlFCTEO8ROAEa7dc29R0POGvdCCYIb/nVCef1/TMwUZqBc59pt7gSkQow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745449;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=b+H/+P7IgeJn4xuxNWjvuml7K/2u20vbmVmo5kAdmh0=;
	b=5nKJTrde3ROFUxdntKM17r5MV4Di5SnGipJOfdHJxNG2o4ow2XAhwu5Gce4Tzu301WSy
	 CvI2I/93+GrT5AZScV3EIrZJp17uXAspPWbqY5gpkWSQZVIwZMO3/TPcXO167YE8jpF1A
	 YNMrKr08x63kHFQ9wvmbqPCxB7eU3SSinycUQeWm+CM34gJtoMfImH94559U1xtPAQuXu
	 XR4CtwAWOcXn9IW6AEYTBUPfpf1QZsN605vdGB3b695EIFRH7sF7FPT20a/3A5yPCMoPS
	 c8awnTstAhXXgsl/bw6H+FsLfbB7LPtCRx4XUsq6ma9EBYm2bhDe1kOITM+qAaTwXbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ikCf7YsC;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8BD606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA8BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ikCf7YsC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796745449; x=1828281449;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=b+H/+P7IgeJn4xuxNWjvuml7K/2u20vbmVmo5kAdmh0=;
  b=ikCf7YsC8LdkK6SfqmEI6DCE381Cc7bl8ADrUKGhLf09+e9zkIAhj+xp
   iKTcqk5yhTw7Sl49XWzPiU9MY3rHKg8guE0lFRUdXoMTj4TWMVgoaW+tL
   jufmux9nZc8gFhMPjqmrPlFe5PFhVJws77dYmULX94IF//pFDpmjuRRUq
   fDPBo57ux/HaeYNF6gV2iXE+nO8WJrUuIc6InGF+2XYPOU0smBK3ByYk0
   H0fHWtPFX/N8UXBB10R4fbdICOfO6V/617a0rDz+4qx/27jWlPi4cJnLO
   GAJRqoHg7habSIQcIxHKlTnfJIjL6GDe+9splv91CjQ7zEouaaEUQnv/v
   A==;
X-CSE-ConnectionGUID: ck4gC8huRhqj2AwAlw88UA==
X-CSE-MsgGUID: frELr2n6TFaDn6OQZ7Wt4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5632073"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5632073"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:57:29 -0800
X-CSE-ConnectionGUID: 8T6VGHIDRbiPKh8/VIEzTg==
X-CSE-MsgGUID: ROCw8xxIRk6i2O+1cwflAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14782968"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:57:26 -0800
Date: Tue, 8 Dec 2026 17:57:23 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Johan Hovold <johan@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] devres: update node debug info on in-place
 devm_krealloc()
Message-ID: <axgo4z6mcDnAG1G8@ashevche-desk.local>
References: <20261203005704.3066960-1-ericyunlinchiang@gmail.com>
 <axFVq1Fy8RH4T9wt@ashevche-desk.local>
 <20261204003919.2280818-1-ericyunlinchiang@gmail.com>
 <axKEOJQmHug5dS3I@ashevche-desk.local>
 <axKHziVVY2-pWpoH@hovoldconsulting.com>
 <axKfToclbs9z5hb7@ashevche-desk.local>
 <axKhbvNS0lyuM6oN@ashevche-desk.local>
 <axK3MOd2_xpJeyMt@hovoldconsulting.com>
 <4fsileyl3ifnkqyqjnuiegreqsrnizuz6ysbocv3jpved73jnp@twp2fdbkj3g4>
 <axgl530fcnfts3la@hovoldconsulting.com>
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
In-Reply-To: <axgl530fcnfts3la@hovoldconsulting.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 04:44:39PM +0100, Johan Hovold wrote:
> On Tue, Dec 08, 2026 at 04:09:38PM +0100, Bartosz Golaszewski wrote:
> > On Fri, Dec 04, 2026 at 01:50:56PM +0100, Johan Hovold wrote:

...

> > You mean growing? IIUC it should zero memory *beyond* the old requested
> > size when growing?
> 
> I assume devm_krealloc() handles that when growing already?

Yes. It calls alloc_dr() which calls kmalloc_node_track_caller() and moreover
alloc_dr() implies __GFP_ZERO for the data part of allocation (even without
that flag it will zero the memory chunk).

> And I meant shrinking, it looks like krealloc() clears out the rest of
> the bucket when shrinking with __GFP_ZERO.

I believe you refer to the code in mm/slub.c

        /* Zero out spare memory. */
        if (want_init_on_alloc(flags)) {
                kasan_disable_current();
                if (orig_size && orig_size < new_size)
                        memset(kasan_reset_tag(p) + orig_size, 0, new_size - orig_size);
                else
                        memset(kasan_reset_tag(p) + new_size, 0, ks - new_size);
                kasan_enable_current();
        }

-- 
With Best Regards,
Andy Shevchenko


