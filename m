Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714986;
	b=tKI3Xiyj9t46mmgIoUMsXHkMjuZyLAMfhMa9A0fgu/tdE2mYlw5Qixde734M8Mn09duf
	 +SWIEVqAP+cwaudo/CICJR3wqZ0Y+UayEu0MBOnXRZAQWEWmYSwETv0B0NovEvevc23Bb
	 VWDNdwYENbSznx94aH7LPCClMrppJrCcsbVonFESpK+zEn2GcXJwD8c2uC7pso6q71KJH
	 SKp/Vnmazfe9xFw+IqKtGGdGxe71a9o73J6o2HBgi6OG/8M+6FO1fCKQkbhbRg59Vun9T
	 z0s9yVmEFyNN6+6kUtugjq7bO/ZlYZR7Dh/jXP3khyQJYav1j7O9zXHqsQ4hKozxoXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714986;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=abAEAPOovU5cItEgiJTPDFzSgDwTv7yqRCBXMCrQ928=;
	b=Pljw6aG5hPQcoDr7xJYO4zzdXU/FqWuNOPXdsH8XAObBqLftfYZtKNOZv/R3FdrCzcKU
	 mwsNeuHgNGM6KcvLbh9lrcQgcWjePQlwN5vbNrMkqOTFBRcb/NFf3Fl50hUCaD+4s6blG
	 FVxX5y4y+U5b34Jwv7/b9dBySvjKXE/vgmTs2nKS59om/tFIg88EjAAQgBAdM5rIxYc2I
	 PnoIYEp1j+zaLurG5on+TQhQr2+kDpDLDgo5nwkeYr1WwFWWEH6vJ0zvcMwkm5600RQ69
	 e0B4gQDbCFzaGXsxBc+bxVi7tFm8meVjz2zHELiE3nTwlp+ihSwS7UznQpRRCfOFSBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QOuXLgmK;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E5F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QOuXLgmK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798714985; x=1830250985;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=abAEAPOovU5cItEgiJTPDFzSgDwTv7yqRCBXMCrQ928=;
  b=QOuXLgmKKoROQgV6Zc6Dbob5v33qHWu6sqkGtlXV3vNDuZJPA83aZsOf
   xY/Vcc1RZNzygbNeQFr/Yj1eF1fHti+msUJr6loyVECmBF/YBOG8BJ5BJ
   nydQjwaukUv1oMy/nwOHmTXaue4UHa9+8trgKyMNRYrsyc3TQBlyeBoRh
   /vov9YilX6fOwGXclbgWvhNNGTil0Vcwyqa61AXdo0e/40qzT8qIzb2qQ
   vDJ9QwikFtmBOO8wkmBzkkFW5V6fsDWbUQ9aDIYJIS0McBNuZ2vVA/MXY
   UjbspUsTktWYzEbVin7g3SsALe5m5w1h/dpBscneSXrk9OSfqo3esZUdO
   g==;
X-CSE-ConnectionGUID: 80a5vVuMTbaR3+cEmKg/oA==
X-CSE-MsgGUID: HhYLZQL9QvqKsZLDNGp8Gg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7515685"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7515685"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 03:03:04 -0800
X-CSE-ConnectionGUID: OeAV/pNwR+KHlHfpMobwXQ==
X-CSE-MsgGUID: chl7qpfLTfGjvMyzdhgqEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20539159"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.150])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 03:03:01 -0800
Date: Thu, 31 Dec 2026 13:02:58 +0200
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
Subject: Re: [PATCH next 01/11] tracing: Fix nested includes in trace_printk.h
Message-ID: <azY2YpFY-8hmGREc@ashevche-desk.local>
References: <20261231105725.293069-1-david.laight.linux@gmail.com>
 <20261231105725.293069-2-david.laight.linux@gmail.com>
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
In-Reply-To: <20261231105725.293069-2-david.laight.linux@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 10:57:15AM +0000, David Laight wrote:
> Remove the unnecessary linux/instruction_pointer.h and add
> linux/stdarg.h

...

>  #include <linux/compiler_attributes.h>

Side note: AFAIK this one is included automatically for all. It was stated in
some discussion, but I can't have time now to go deep into the build system to
understand if it's true.

With that being said, I think we can also drop that one everywhere (especially
in the include/ folders).

-- 
With Best Regards,
Andy Shevchenko


