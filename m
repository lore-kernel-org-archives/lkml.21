Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798715332;
	b=Lu5ShgQnzFzYTGZ6utSpJIHBCNoMVq+CJdORi4+QM7LGYLLgLSXAV0if/8nq/kf/ANS3
	 q8xgusR+H5ic2LvFnj0DxM2ijRgaBo9CfAcL2rCI7vgD5eVnyJsNW9s8d4+F4+lAL89gQ
	 iXS7qLZOA92AyI5iuWRJ3zxZszbbmBGvE5kH6B//oXUty62fS1EZvN4+F20ayKZPwunqt
	 6UqfRYx4JqjmGMFVC9/tPcxFCvqUDixBLYAUvSCYyVEKLVHsXWyAlNpFeYtjgxApAejnY
	 HgAJYCH22vVYO/r+W69DQH2achyACZXWUpgQFX78EOt6yDNaI07PPqiMSuL8CxkCZuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715332;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=TK3Czo2vo+snVCAv1qtLm7D79M0577q7OQZhmuPw8YM=;
	b=TQxMk0DZq7HXZGTuVkW82OxyH99OxwQO3owLlHkVPuU1cn/hTAorH/69pHTZtTE1p3K0
	 sPaVJEuJ/rxSJDMPzfneDbHGjb+LpN5QMse9q11HKTs74mHPubJpjIC+QpliQXApd0lcp
	 KZWtpO/xicDQB3wKq4XuzTuSk2hmAyhrYSkBIBLTnOvUI68jJvoQ0rQSu1sZ1lnbiLKx0
	 d4L8OOfVPVkkN8cFONcaOdZOxpM604trEQTUulAxGnb1ecx5nLwgfVDUtpadDL7C7HPDt
	 +fFOHVXxC7/eAWA5BxS7n3gIXxVfKRFjWzrBcE3fwfJPWiWuOSTPDOO56apxWnZ5zWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FamyXluk;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D0E606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FamyXluk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798715332; x=1830251332;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TK3Czo2vo+snVCAv1qtLm7D79M0577q7OQZhmuPw8YM=;
  b=FamyXlukc6CUzSMOgkh0ZmuMqJQ3Tdk7VHRVqf6LvcFMyqSF+vXmv7gD
   tM5u5lV6cS87j4u2Z9RUSxigCNjuGC2u4A9bZinkHNOeChd2dBzof32zP
   VNCE9lOGvF+bKO+ovohN+od4yIVCGLkl3foM8fWq/C67w5rWZKJpZR8fI
   fy/eOGrNRjIuZIN7FHZhmtfBaSgJQtqXWjDA9WFH3F7M9Te0voz+bzomA
   ETvfpRzTpvZONXaVjrQu796hLOAlWmbafqD6YPeagKwL37EkDAhld4AfD
   j9yvD33HwEBlLMc3mO3XEooNHoUrhaGV77YBRvd2L9qOYp77MgZWdCyUD
   g==;
X-CSE-ConnectionGUID: JE2qihEwQn+Gcg2ai3CYOQ==
X-CSE-MsgGUID: DdJnVpO1RZi5Ytpmzurf5g==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7584442"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7584442"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 03:08:51 -0800
X-CSE-ConnectionGUID: PJ9NDWL5QkerHc2BEKu9Zg==
X-CSE-MsgGUID: c97XOsHgTpyPOjEW5ZlRrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20844535"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.150])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 03:08:48 -0800
Date: Thu, 31 Dec 2026 13:08:45 +0200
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
Subject: Re: [PATCH next 00/11] tracing: Remove trace_printk.h from kernel.h
Message-ID: <azY3vdarOoutNWl-@ashevche-desk.local>
References: <20261231105725.293069-1-david.laight.linux@gmail.com>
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
In-Reply-To: <20261231105725.293069-1-david.laight.linux@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 10:57:14AM +0000, David Laight wrote:
> Commit bec261fec6d4 moved the trace_printf and trace_on/off definitions
> out of kernel.h into a separate header, but included the new header into
> kernel.h.
> 
> Very few files actually need these definitions, so explicitly include
> trace_printk.h in those files (or local header) and remove from kernel.h.
> 
> trace_printk() was moved to kernel.h from ftrace.h by 526211bc58c4.
> tracing_on/off() were moved to kernel.h from ring_buffer.h by 2002c258faaa.
> (Both on 5th March 2009.)
> 
> I'm not sure of the rational for not including trace_printk.h in ftrace.h,
> but I chose to leave it that way.
> Pretty much the entire kernel ends up depending on ftrace.h

FWIW, there was a discussion on the similar patches
https://lore.kernel.org/lkml/20260624081806.120105649@kernel.org/

Did it fall in cracks?

-- 
With Best Regards,
Andy Shevchenko


