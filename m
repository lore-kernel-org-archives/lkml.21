Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405177;
	b=QxiWlT/FxvlPpiNmOrpuOI0g8UtePkTVRoA0C6fihB8dRjWY5hZpLHvsSojBYzaYvzrg
	 SAMfNefVOKPBtxKXe7f5YRiiUjPbsT5B66cY9QSQTk6sNh7UqyiZWKLwwkMRN/UKe017i
	 2Q66W3MA6bYgxc6ybTAPO2G+XN8FOKz0RxYwu6j7gfYGDwviMlfQZePMZKbuth2/C3nA1
	 3h+8oGXiBYlHaniYb8nLT7zrv6QqWQvGQWZjqFJQ673eKBxuQ6m0Jd9BEb8Gs58y/4bhP
	 geB6/uyc9XlfXcx/Xdt0+kBm7zCRdtb70Jvza3zDCh6Qh2iMjQOouK34gK1Y6YIZ+3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405177;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=3093rx3GdTH6zG/lTWDz+umOuTXRWCYFI0L+Jpe2l0g=;
	b=e9iY9Lq8aABq673bmFgMmPlUAN4o/jaj9dLtRzzTYcuxEMiwUUYRFnmZ0MsP0cE8BijI
	 +ZweAcl/fSN4HXMVRlvVHEUwC3/fsZ3YOcBAweJT1K3fkRClwPr28WyOG+jMHxjW/6gIo
	 Xz7WHvdvnrPMQTBxfZlKuaR1wlEhK19nGELtA8mjXiMVFU4pR+FEC1BPTC+g6JexEsUDG
	 FZitK3kr0dkAbKiwYpVGkDgdx+91UK09VMfmrYkXK4AlG40KgamKK/8pSGnNbsJJtOUZE
	 e348LcVXLwEXpqPv8bdGtpFGeu4uq+D9oeBh9mjuzL7bY5+WvVvRtWGZmZYLwBmPfZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tm1l8bUM;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7178E606A681
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7178E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tm1l8bUM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796405177; x=1827941177;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3093rx3GdTH6zG/lTWDz+umOuTXRWCYFI0L+Jpe2l0g=;
  b=Tm1l8bUM54UVfxngCd9ouMzbLq6aAgU0tX5wX+YzkUW4h9fn0onGcz3p
   nP+5BlNwihqP6ETuLbrvGe/xwzBOsEsPts6P0C9QO1SFvwS0PAdSvqTZG
   MGdu3ShfRG2/aE/uJ1E4CGObMW4Q4sqD7m9dfQXv9feQvyKIgDrIiZ1b3
   07A4P85xFWVLP2/yXzB+/OKuTNE6I7rZpQtRQUJ9yAQTRsF+unuVw5/wb
   W13JVbkuEZgJ4n3oBnYvyrDTUqubKoZCO2drypqO8rCN6h4HxfAwxq8it
   AfprNTTcvm8x76sXz62Dm0o3yxBL4isHEkMY2VswAcKWiWFaMY8G5e2R/
   A==;
X-CSE-ConnectionGUID: gVAtYkFYSzKvh8EhybeSzA==
X-CSE-MsgGUID: 7pB3Gm7zRnKt1MDK3ROwXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5404426"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5404426"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:26:16 -0800
X-CSE-ConnectionGUID: q6FOdr2fTgOqCzb4XBNEug==
X-CSE-MsgGUID: eZMqeBXjSwa8gMOgOcRHQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14032904"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:26:15 -0800
Date: Fri, 4 Dec 2026 19:26:13 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Jonathan Cameron <jic23@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] bitfield: kunit: test FIELD_FIT() with values that
 overflow the shift
Message-ID: <axL3tbvceS-OJJNg@ashevche-desk.local>
References: <20261204163317.924658-1-kapoorarnav43@gmail.com>
 <20261204163317.924658-3-kapoorarnav43@gmail.com>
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
In-Reply-To: <20261204163317.924658-3-kapoorarnav43@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 10:03:12PM +0530, Arnav Kapoor wrote:
> Check that FIELD_FIT() rejects values that are only too big once they
> are shifted into the field: BIT(24) and S32_MIN against a 2-bit field at
> bit 8, as a u32 mask and as GENMASK() (an unsigned long, so 32 bits on
> 32-bit architectures), and BIT(24) against a field at the top of a u32.
> The old implementation shifted their high bits out and accepted them.
> 
> Also cover the plain cases: the largest value that fits, the next one,
> and -1.

...

> +#define CHECK_FIT(mask, val, res) do {					\
> +		bool fit = FIELD_FIT(mask, val);			\
> +									\
> +		KUNIT_EXPECT_EQ_MSG(context, fit, res,			\
> +				    "FIELD_FIT(%s, %s)", #mask, #val);	\
> +	} while (0)
> +
> +static void __init test_bitfields_fit(struct kunit *context)
> +{
> +	s32 big = BIT(24), neg = -1, min = S32_MIN;
> +	u32 three = 3, four = 4;
> +
> +	CHECK_FIT((u32)0x00000300, three, true);
> +	CHECK_FIT((u32)0x00000300, four, false);
> +	CHECK_FIT((u32)0x00000300, neg, false);
> +	/* These must not pass by having their high bits shifted out */
> +	CHECK_FIT((u32)0x00000300, big, false);
> +	CHECK_FIT((u32)0x00000300, min, false);
> +	CHECK_FIT((u32)0xf0000000, big, false);
> +
> +	CHECK_FIT(GENMASK(9, 8), big, false);
> +	CHECK_FIT(GENMASK(9, 8), min, false);
> +}

#undef CHECK_FIT

-- 
With Best Regards,
Andy Shevchenko


