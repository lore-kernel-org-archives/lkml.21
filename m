Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682889;
	b=MDbn+Zzbti+IXhgvN13xJlzBCJkR1MSjTgVnotRFdQR4TOREEB/fiizJShgVfSwkfPBI
	 n1riHmzqH9QJffZKTb1V7HKMs9OGZnfjkxX3ANdhBXOIzBFvqY2wkWlmqEPUzy8R8c93X
	 UqHvrdmgjdYSukw3y/UHpVA2PeBBOLTqFB6CNGOngEv6do3H/38wxFxReC3uoacNhMiHY
	 pDb5jCJf0cRymxqE3wFZYUR+VmJk/G+VrImk4s68KAB4MEVwnwbWjzrEne7meFZ0AOM5D
	 AN94PbUL500of/5C94nnNxK8krcow8ySnlEgQsuq5MxAnrHcvG4Gaqkvmb3tK+q0yBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682889;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=P27shIKsCiFIby4ursm6F0j00OOfnTqzNv8Gpwn0N+k=;
	b=hy9wcnPhTmf8NO95NkHANxa32ZLGRo/ajiY0QVwP2J1StNr38ZA8bkUUFIg0AU7hZ6UR
	 wC3/FSVIN2rpipne7V9IjLJB/BFlsZCAM6Yprj1xhKE3Np/75yHp+IUNkKQ+jLwB1RO9A
	 62HUCAYNmB3YP0gT9sIObXnKDOgMxQn+TYzkbN0uNNiWZMRWyYKNidbVYHw0C80EeqLIu
	 qnue6bIUN2tM+3TNKdHyz0F4xWvi6PyhfiQgovX+WqpYsh3BtRSuiEoJ8MCZtQo5/5/Ko
	 wwt4ddcMs2npdJ0gsy24MJtqc8K5y0pvPPyyVLCeQx8e3Yv8XY/BNITPVEq1/k7Xang==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BUhgfhf6;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AA4606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AA4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BUhgfhf6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796682890; x=1828218890;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=P27shIKsCiFIby4ursm6F0j00OOfnTqzNv8Gpwn0N+k=;
  b=BUhgfhf6d/OpkVo8RHRylLNhHHHHNDhbUy2zHqnwPh8Jwi0jT6POjfuS
   +KWmZrCg4OEz207dT9fWJYeLbYxQOcRflcwH1BJxOqQf1wgO20AZFiV92
   GfYMTrlOtJdXzS0kR14kZj/kRmOo0+NVN58nOBYK1JAuKQdhplz3kiQ/w
   HfUNJhbz5/q0vYEUqKJeidRU9TEXfHDAFFxi1LGgT2d1STOPEeRVk3+HC
   QJjUIJnYVWJOtaoYmEojNtcWTPMwoaL6xd2n7n6jA4GkzRbwe7A/fu0QP
   vNr7vhLh6eQBTn4Sd3Ix5Y7jGUpkA5TO75fiZCthBX2ZjAZ6kQynjpQbg
   g==;
X-CSE-ConnectionGUID: jZlR5i4NQaeZxIq6RV3Dpg==
X-CSE-MsgGUID: yan40+ilRXCJkEh/w5aeGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5622289"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5622289"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:34:49 -0800
X-CSE-ConnectionGUID: NR5awwxdS4qYMkVwlb5Ezg==
X-CSE-MsgGUID: wUPP0WfsQLCBekJEgqwRgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14693713"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:34:47 -0800
Date: Tue, 8 Dec 2026 00:34:44 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ian Rogers <irogers@google.com>
Cc: Andy Shevchenko <andy@kernel.org>, Willy Tarreau <willy@haproxy.com>,
	Ksenija Stanojevic <ksenija.stanojevic@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] auxdisplay: Set missing .owner = THIS_MODULE in
 miscdevice fops
Message-ID: <axc0hGTC-X34AFYD@ashevche-desk.local>
References: <20261207203004.1294373-1-irogers@google.com>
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
In-Reply-To: <20261207203004.1294373-1-irogers@google.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 12:30:02PM -0800, Ian Rogers wrote:
> Set missing .owner = THIS_MODULE in the miscdevice file_operations for
> panel (/dev/keypad) and charlcd (/dev/lcd) so both modules stay pinned
> while open.
> 
> Found while auditing .owner fields for the __must_init effort queued in
> driver-core-next for v7.5-rc1 [1]. An AI coding assistant helped audit
> call sites and Fixes commits; build-tested as modules with LLVM=1
> (x86_64 allmodconfig) and checkpatch --strict, not runtime-tested on
> hardware.
> 
> Changes in v2:
> - Rebased directly onto clean v7.4-rc5 to drop spurious
>   prerequisite-patch-id entries (no external dependencies; thanks Andy).
> - Tightened commit messages and removed redundant per-patch notes.
> - Link to v1: https://lore.kernel.org/r/20261206172044.3906249-1-irogers@google.com
> 
> [1] https://lpc.events/event/20/contributions/2392/

...

> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

This is -rc5, ideally it should have been based on auxdisplay/for-next
but I wasn't probably clear, so I took this as is.

-- 
With Best Regards,
Andy Shevchenko


