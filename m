Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536577;
	b=gwGBx72avjl5T5Ob16QlYUKWsidQXsKfgzQCqMyhwU9dFs4uRcPWNBJp+9TnjGHPz53d
	 uRA0jLnnQjuAkukYNA6aoXWoK3uUtiYTJwEedXfnMECCpl8VTy4+khWjab65gBA96KB4P
	 p3JJTOv3VbXisHjQrgxXznqvpEXymDNIKnIHnqm5Vt7LNX05//2HtKBgHH0Rr6dtvNJyg
	 THxaizDgNU2v3rK4uPO2CWD56iGeetlesN+80rn3xsxNStY4qfbpogFGxQGTAzQ1H//VB
	 f1CRZYHgkg3ZPpDiIJfx6TMWywZ6kTsfpZiFr1Eti7LZqM1a96oR19Bcs/GT+ebUZig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536577;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=0SXpuavUZDSnivFXSgZ3klPpkzqvwSE2lZmgmRFNdQw=;
	b=bFRdS3S/Wy17JGGgeO2L0Fbu0Gz2ViHWVM6lIKKnxlRNxfmaACKd/bmTzvkea2GamZe2
	 kXM+pI9ASWqNtOQ866po3RDiPXpZxhBKUDXEUIlBRzQ183GhcLlENmYJd9tzcFsmmbQyn
	 QktU2eyyYu/sMsDT8tn0r5wpMVhnnYmcFUsKfNVAy6NullMiN7946ggwJxgwAmwIxWPKs
	 BR/6dFJkdwaDrfJzD3XQ1EIqpTNpAJtqLWrkw9oW3dLriptIozg6aBsLtl9GeNczx60UT
	 JTK7dXLhGUknPyLB2iDVWdSAuVsII9ujtD0Oj3CiCCSJYDm7zL9ssUF6jGIEkOU72Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ACDDjJKu;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603E2606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ACDDjJKu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798536576; x=1830072576;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=0SXpuavUZDSnivFXSgZ3klPpkzqvwSE2lZmgmRFNdQw=;
  b=ACDDjJKup0tgeUu2vsfabtS9AJEq8TfR9SK+KX4KTgKwJXVuQCELDY/L
   laeAP9ehqtMWb2407ZyRW8A4/m5DHfm2ir/9DKzNAN2eZhmJqzaR7vb95
   hdtnV2uuQvzRZk0YKdZJ/27rR14TBK5px5hS7xi3ar/eCoU57GKwzDZNQ
   irkmHy08KOLmfEe8TehCppbpTjjpDxUeoOzSMur+nz+V+w+cZ/G1fT60s
   0DdUjsr88ejXsdaHVxkjv1I5utQjL0io2fA6gBbjKutRYUXx/P8i0RDR0
   Qa7jzisNwGAPaMdpK2SIxmj6WsS/uNXGGFHN+61xZEhVv7+AGYxvHPOwI
   w==;
X-CSE-ConnectionGUID: B5xZflGqRB29C9pHVFEBNw==
X-CSE-MsgGUID: sP+q8pJFQ2SHy1vXFA0gkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7456184"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7456184"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:14:12 -0800
X-CSE-ConnectionGUID: w/IOVzcbSE29UziaiIqeZg==
X-CSE-MsgGUID: mAuZsWqRQGyyQhyc9cQiTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20478048"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:14:10 -0800
Date: Tue, 29 Dec 2026 11:14:08 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] intel_th: Free IRQs before removing subdevices
 and on alloc error
Message-ID: <azN54Dl0kxOZDsdR@ashevche-desk.local>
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

Besides my previous replies, where is the cover letter?
Whenever you have 2+ patches in a series, always provide a cover letter.
Use `b4` which is handy and does create a template for you.

-- 
With Best Regards,
Andy Shevchenko


