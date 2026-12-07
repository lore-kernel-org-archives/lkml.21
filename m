Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641775;
	b=aEkK/m0h8zTaX9sGcGkn4O4LhzwhRyvQb5PzvvegUXxU4cXv9Jz0mfIkiIok622HM/YM
	 NFm2bSjcJuFZv3Nd+97p7rdfIYzpJqWtYlthVdEcTTQ2ry+IdX2/Z8aOYMR3XNNVGLblO
	 4O5YerW8rZi8E+WcAikYsO/R50oV3sexqnNZv7N/vvpnxp/ifIAvbXvt2EIr/APSU1/Cn
	 145DubRw2Lx9i0jz/8vlGR3//QHRswfPJT/rMDgRd3gFX/59pf6KX4Kn8p2a9UNsJwKCc
	 dwVWwy0jMDt64aMDIoYp8rcZL08UFSPZWO7R45YcV0xH703JP77FV45IloLQIFZeqVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641775;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=i1xQGcUUmqKJuB+H/WcDDDurpMky9tY4p1MYNxAXYh8=;
	b=LpCuQM2yjgJEvrkGoIa/0gi0kJzpp+jpVkesUrJl3w4E5kIFNS5FpI4aaTLeYbwOVegi
	 mRRPNCeQZBup15UomU1lQrtppSvMaGl3oomKoY2paC5GN/A/t0QQW0pipYd8bTXHvSBp8
	 whcOP+M86Tv301/lIKJ709BhgXc1y0MiqHqVVYSUJBQEP5Uyk3OeKo5iVPn9q8mz4lZ3w
	 LZdSAiyMkBCMttnpRBSb2sB/9pBGb8yd+9SziwBqzedU4uHZ38QkuTnagr7WeJqPQm510
	 Wxoe8X4RAo2TrbXm0frjNHyTEAA9WfEcCLVuMsdMYmsZ7g+dOLFPHESSWMI3HbKcZTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jpnb2EkC;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E7A606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jpnb2EkC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796641775; x=1828177775;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=gQRqJH2THPqTSTHc/y6k37IWQfEDJ/uLaWOj1Su/B58=;
  b=Jpnb2EkCtMjUAk9oRS8i+Q/cZCbTCbjQY/JrFpg+jaNKnH8ynMO38iqa
   uMXkCxnWkHKuR+GPFce1reqFs8+5iEqz7wZ0MPP+hQ8weiJzYbIkedj9J
   z6d9NFtUSz+PAixZr4rkQeVIofA6dG+f4EepjsoSVeKydm8TtiUhn3R5k
   +Y6oCgsRixPsH35hXOJqsRWEqMtjeKyJxleYX2ZasyOL23NjiiOhaW/Uu
   MrNH5SAzrGo8G6qY77R/N0F16J+gFkwvIKYGtRTfnw+mAfae9TzJWtRxf
   G4GNtO7whKaOZflJ74wiai+zuUC/3jZcoRQwSO6EO5rZQHFvGMGOlSeGh
   Q==;
X-CSE-ConnectionGUID: /hFPdcsAShWxkHcJhzJweQ==
X-CSE-MsgGUID: BF0DGtpNRpmEdIWYRP76Tg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="175333"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="175333"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:09:34 -0800
X-CSE-ConnectionGUID: z+xlhqV1SkeCtKm3uJ5nlw==
X-CSE-MsgGUID: 60kxvc3kTiiRAercjQIeUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16430871"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:09:32 -0800
Date: Mon, 7 Dec 2026 13:09:29 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ian Rogers <irogers@google.com>
Cc: Andy Shevchenko <andy@kernel.org>, Willy Tarreau <willy@haproxy.com>,
	Ksenija Stanojevic <ksenija.stanojevic@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] auxdisplay: Set missing .owner = THIS_MODULE in
 miscdevice fops
Message-ID: <axaT6Ub7F9bHSjFl@ashevche-desk.local>
References: <20261206172044.3906249-1-irogers@google.com>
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
In-Reply-To: <20261206172044.3906249-1-irogers@google.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 09:20:42AM -0800, Ian Rogers wrote:
> Two modular auxdisplay drivers register miscdevices without setting
> .owner = THIS_MODULE on their struct file_operations:
> 
>   1. panel (CONFIG_PARPORT_PANEL=m) registers /dev/keypad with
>      keypad_fops, allowing rmmod panel while /dev/keypad is open.
>   2. charlcd (CONFIG_CHARLCD=m) registers /dev/lcd with charlcd_fops,
>      allowing rmmod charlcd after frontend detach while /dev/lcd is
>      still open.
> 
> Because misc_open() relies on fops_get(iter->fops) ->
> try_module_get(fops->owner), omitting .owner lets try_module_get(NULL)
> succeed without pinning the module.
> 
> Background: Following the Linux Plumbers Conference discussion [1], the
> __must_init macro (wrapping Clang's require_explicit_initialization
> attribute) has been queued in driver-core-next for v7.5-rc1 (commit
> b8a53320a885 ("Compiler Attributes: Add __must_init macro"), alongside
> its initial user on struct kobj_type::release). These standalone fixes
> were found while auditing .owner fields across kernel registration
> structures and miscdevice/chrdev file_operations ahead of follow-up
> __must_init work after v7.5-rc1.
> 
> [1] https://lpc.events/event/20/contributions/2392/
> 
> Tooling note: An AI coding assistant helped scan call sites, verify
> Kconfig tristate eligibility and Fixes commits, and draft the
> changelogs. Both drivers were build-tested as modules with LLVM=1
> (x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
> not runtime-tested on hardware.
> 
> Ian Rogers (2):
>   auxdisplay: panel: Set .owner = THIS_MODULE in keypad_fops
>   auxdisplay: charlcd: Set .owner = THIS_MODULE in charlcd_fops
> 
>  drivers/auxdisplay/charlcd.c | 1 +
>  drivers/auxdisplay/panel.c   | 1 +
>  2 files changed, 2 insertions(+)
> 
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

> prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
> prerequisite-patch-id: 4ee682f4a68b627e44d1974ad553f2575020cb9d
> prerequisite-patch-id: 26f9350dcd783c8ffcac88f7e3e2f1d028a199a5
> prerequisite-patch-id: 982ad0108955f86a3cdc1e2cfe8e15dd9574f8b1
> prerequisite-patch-id: 78896b3cca0ee57ee1f3b5e933db6f5418ab9733

I can't apply this. Make sure you have a clean (upstream) baseline.

-- 
With Best Regards,
Andy Shevchenko


