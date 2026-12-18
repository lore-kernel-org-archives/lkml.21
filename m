Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596831;
	b=F/XpaGlbdjV5TeMVwHGaojf0X4nE9uy9a5jTIhDZbDtqngHiOK4IRvNNF5tYE6sbBVY1
	 UanhkzWMtNpcqyq+vbdFas0TJJE/b6q+u8gTyuHA5fxldHekhN2JVKzv4b84yGY6XdJ2P
	 R4EnmLB/3PekjBE1UrWGDabC7DRcQvKkB3mUTA2FcM0k4NzgXE9E2iLslxJdj/0YyTmAE
	 4R0dguWLH1qjQ210woDa5HxtFYPxD5rlj2w0F/jBdC6NmRfW/EAWBw/FgD6TV8AMkuM85
	 JTMH1r+Zwh6Zn0QKDK1BHYbVxKFAiBV0oeqct9SFCFV2iD/4Tuds/G8HBvnrZyf1Qiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596831;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=b683GlmvF3QcTxSmPjCVEbJQ3cKADAivNVSsUDuAmck=;
	b=fGbQTRu7XiFsSyQ5falI/bxxg0P58URJUxuX/C6Yd+kF25ABRsp/dwgcYpbrui2xx8HO
	 MKVKtcU8tuQ95bUq+mxEY8nsd7/wqoRLOgqHVbRPvSolItiQXrwpgMzXHCLZRjnnKSBTb
	 08RzUPYvZYI8K3/SLPMcxbjAItfX3WNnn+VgK2XJFbgedIdCEvYwWKQKlQr+6csPYMYpK
	 t0DOlsNTQuA3kmcrC8P7wIUOB1wBOaIoZNHdbZbg4IcEsDh2WRdM5wnZaGmW0p4yLatGE
	 V9/YV6MvgDe9OuxyH9M9oNGvC9eF6Uqorg5fDyuo1ty3q2f2TykNMISYlyjdveQk6UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jpNhPhvb;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39115606C96D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39115606C96D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jpNhPhvb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797596831; x=1829132831;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=qeOOH9plMlJdj+FdmAXCaLiSxCcrGoyCBo15qw6Bes0=;
  b=jpNhPhvb72Dayx4KqAN7+EvhKer/XH1aDW01HAWq7RDb0nfYtQHz723m
   bbyljylqvT+gqQm689M86TV4pWNVijJoiKXdTc6Dd3J2BXpwPMk0bg9a6
   ORuUl047e21R9t6bn4SgJ7CaWPkUd/zSGBEiE7zqfmhrUisqWKb5jL+Z1
   3dAOdG8kC68tMddZAsUJ+9SM2Sxb4kjb5PMWdbhdDYWGA6FmEjsiV+Wly
   Sdgt1UEqs67m+cPmZbipNk4FZYV4KrNrtm0ZvZ1nUOBod9fG7zTGPmZdH
   QOWntBQYfqCAivXKYuxj201Thrz2eGLP+UnsYJIIZM5xw3pVlnJeJqP+A
   Q==;
X-CSE-ConnectionGUID: ZjC20NvEQxeuI1pQEjl9NA==
X-CSE-MsgGUID: D3Oaxl+QShWDY2B0AgnZHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="185260"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="185260"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:27:10 -0800
X-CSE-ConnectionGUID: qZ7tEstRSpagb1nxj4OgQw==
X-CSE-MsgGUID: gbtgsMS3TwC+If90hs2E2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17885653"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:27:08 -0800
Date: Fri, 18 Dec 2026 14:27:06 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <thomas.weissschuh@linutronix.de>
Cc: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>, printk@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lib/vsprintf: Correctly format negative timespec64
 seconds
Message-ID: <ayUmmvjo96-SwYdE@ashevche-desk.local>
References: <20261218-vsprintf-negative-time64-v1-1-8f84ce18302b@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-vsprintf-negative-time64-v1-1-8f84ce18302b@linutronix.de>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 12:51:57PM +0100, Thomas Weißschuh wrote:
> struct timespec64 can contain negative seconds. Currently these are
> formatted as their unsigned underflow equivalent.
> 
> According to the documentation:
>     The %ptSp is equivalent to %lld.%09ld for the content of the
>     struct timespec64.
> 
> Fix the formatting to print signed values.

Or maybe just fix a documentation? Do we have real life examples of something
went wrong so far?

> Also add a test.

...

>  	test("2019-01-04T15:32:23.011235813", "%ptS", &ts);
>  	test("1546615943.011235813", "%ptSp", &ts);

Needs a comment here to make sure that the below tests are all for negative
time.

> +	ts.tv_sec *= -1;
> +
> +	test("-1546615943.011235813", "%ptSp", &ts);
>  }

...

> +	static const struct printf_spec default_dec_sign_spec = {
> +		.base = 10,
> +		.precision = -1,
> +		.flags = SIGN,
> +	};

Isn't it the same as default_signed_dec_spec?

-- 
With Best Regards,
Andy Shevchenko


