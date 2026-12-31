Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798715066;
	b=t532sqW82CHx7zvnkeSsRoMekuCeqsfrWT0iodsbdEcjG8ENtSYXJAdVYlJUiR3jvpm/
	 nYiWxbgaYGH6hcxAHfXS/mAJJTmdB3s1JWCo9s/1I0ezljO8njF/DbQQUGzhxs7moSrCm
	 H2+1Tk7ZYFUChCEBXkNXV8tJou0FE6oukGopL9wF9JZYBAgtfPHcbsfTKnEGnfZVcntnq
	 uuSeJDv1yHpIDlhKEGK6TJyWPFPx+NXlL43XbasXo+Wf3SDihPObdSfZpVIyDhKhDQrYC
	 xi5+vXENFR5NSMju10Zn7flf8AoGNnCL/JD4TZ2Kfaw5cbOXEBMlkOVntZaSWNgzjxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715066;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=jmWcMevTG31grQNcDahhXrMC/7Gt5WmrnEOMkLGJUd8=;
	b=N3irPiRJpIv3HLm1eKOGAN1w189r321q9mdIfbAlbbYh6+NkNtry7i2U+dcVsQhDDY9d
	 pS0Td9Yq8h5FRGs9awX1raXS+orVgfzdXDJy2HU1N6ksLuDUzoQRU5A7Y0Vl/ELL2EbJl
	 AjUjXyYl+Ckpl0GoNLrno3KebT30RdrDv0BhetbIpjHJ6CfMdyeyCvb656r0qdvERXx0h
	 KQm9UZlatU0tAVO37dNiMN2SB72FkTSYzSXm79DhE0EvMrMUwh5t6duO/ac+wDeAdao+n
	 HZaBfuv7rDUEdWfylhJCH7UBl2VO7NsHOm8g5KHkrmy1YAU85cmiF9qjb4oD/aiRC8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="XmHTxTx/";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAB5606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XmHTxTx/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798715066; x=1830251066;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7r+bnkdXraZ34ZoUV0LPXirpGYJMMYOhHzvdNQSPNn8=;
  b=XmHTxTx/XE8u2WO+xlqbm9cRdge7UIvJvPoVBQd/6zu78VwpM894stKz
   yD/1VSA4cPU2/cWx6UTA5kmQNFpIdT7GlWv+pScxr7Y7vvI5YS3DV1QI6
   PAWAiek7lgMSlm6QvTPq1qtAbAwFCmPlYUV2fEWWbXhSoAM2EUhAHN+lD
   lhQuMGp2EjjZtiMZGuSL0/PFdHB0MDGNPBvGPn6cYT5BcwNz8Hm+rSBgU
   iV6y3a0cq2F8YXyPebGLhfKg18ZQt+vdL13SSV6GvkLWRtHdaezE8+ef+
   pD5t3QjCQNKc2HqBcBqoibSEa5tUwVW6EqqyvHS5jWHNMswJeSLaZQyVN
   Q==;
X-CSE-ConnectionGUID: oLLiKDPYSw+wQ6Gem26gDA==
X-CSE-MsgGUID: LEzCWr1qQuOyTtMUAxWdig==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="2373162"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="2373162"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 03:04:26 -0800
X-CSE-ConnectionGUID: 2yypylohTrmjNhkUXzE2IA==
X-CSE-MsgGUID: UuX+2ojVQ62UvzQdvgCElw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20731245"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.150])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 03:04:22 -0800
Date: Thu, 31 Dec 2026 13:04:19 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chuck Lever <chuck.lever@oracle.com>,
	Daniel Thompson <danielt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jason Wessel <jason.wessel@windriver.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Slaby <jirislaby@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	linux-kernel@vger.kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Puranjay Mohan <puranjay@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Yury Norov <ynorov@nvidia.com>
Subject: Re: [PATCH next 03/11] sunrpc: Explicitly include
 linux/trace_printk.h
Message-ID: <azY2s5WIb3vy5Oh0@ashevche-desk.local>
References: <20261231105725.293069-1-david.laight.linux@gmail.com>
 <20261231105725.293069-4-david.laight.linux@gmail.com>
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
In-Reply-To: <20261231105725.293069-4-david.laight.linux@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 10:57:17AM +0000, David Laight wrote:
> The code currently relies on it being included by kernel.h

...

>  # if IS_ENABLED(CONFIG_SUNRPC_DEBUG_TRACE)
> +#  include <linux/trace_printk.h>
>  #  define __sunrpc_printk(fmt, ...)	trace_printk(fmt, ##__VA_ARGS__)
>  # else
>  #  define __sunrpc_printk(fmt, ...)	printk(KERN_DEFAULT fmt, ##__VA_ARGS__)

Hmm... With given content the else branch should include printk.h?

-- 
With Best Regards,
Andy Shevchenko


