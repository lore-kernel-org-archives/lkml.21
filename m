Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829699;
	b=zNJZbMCfHrIbsEEOx0ifUOHxY3UlDtyQ1P+Kbei1KM9d2+aZSsvGsICPyqUHj+pEbAZ9
	 cGsY3VFeInuZDD7pTJ0fYmxV84+L42XzWLDHpRq9UTbKNOEMMLqT0UsVEaXEEJ5U3yhN9
	 pTRLbSadefoaQ7jUJ8PyEqudc3asre1QGvATHk3Si4bxCl2pdkWIUgfRRkHgQRf/PxYaf
	 cxnjQVbvA5HwQdCAYl8ww4x5sxJIgLwteCIS9OrKuxrr1ny1uvNLmenAdGcn3l3BE2IGl
	 9y+5TDzGwNPPDYXLJby58bdY7JboJy900AFn0FuZEN2BcmGkIdpPdRAnt5eze4WIzGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829699;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=9Mu1qxS0Tm2c7kew+CoJ4IavSzgYiMFkhni2WG3uuUQ=;
	b=p8WEzjWRY62mXAVQTa0YnAOlOdHodrEcEOu9LYDV9kBglO/R8plXH4PP4jbNqdWhF65w
	 0+WPzyn3oyPwMfWA6zjv8/zel2CSlXeO3z5HI6KukdD9i5tklOjzPVo15AuWPNV10X/pr
	 ZcUYKSE+35sJV2milqdseFNBmA8Xg6gDMK7fUlSVZxdEjwdxqI1eP37Jep27TeVmn5Sn+
	 YwERGbFty6sZvNg8Z7xH94ikfSA/Cn5wALiDd9KUomegAISm4bcIQAeFMDJEyr0zM2lZu
	 tPfvKh3dIUOgMCZsE5BE5AC9OfP6P4qaQWqr2AU2dspIrXqAadGYQJvRdSdLOjXFB2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Ue+ng/Le";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6600606A336;
	Wed,  9 Dec 2026 15:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6600606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ue+ng/Le
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796829699; x=1828365699;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9Mu1qxS0Tm2c7kew+CoJ4IavSzgYiMFkhni2WG3uuUQ=;
  b=Ue+ng/LeUN/F4SBSphz4YylRr+mn7Q6u3v1xU8/0leuFJun4E3py3sSg
   rQAprjZSCrKlIM4sxbGyduCJlZy644vyeqB4w0VKzip8bkwUpjqxZaHvi
   Z+OTodn6R2NXVgrCllO7YaoCnE1UBQ9ZDGFtAkZ6DYK0lfjQ25rs3O4u7
   9zfr14WGV1EtEQ6OQnCU+5cA4SXiIhDty3gyaPdRCdYyYsy/gfLr9KHtq
   +RMVX7qyh8fBgLgsDqAm9IDwniP4tsS8ZOmC0H6cu09vY29IxZ3JvL4cq
   yLo3eu76TsRGEtS7O6js71N9lQo8nJ6LrKn48rZbj61FZTO/aXhNriLeZ
   Q==;
X-CSE-ConnectionGUID: gFnvtpl4SIKjzTEOt4WiNw==
X-CSE-MsgGUID: 7tQNiB8SQh+aWYo3BhjaBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5727121"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5727121"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:21:38 -0800
X-CSE-ConnectionGUID: pC+T2Cm5RiW+0OxBerXaHw==
X-CSE-MsgGUID: YMY18PqkQBuXumqbeRQUbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6787658"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:21:35 -0800
Date: Wed, 9 Dec 2026 17:21:32 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Jack Wang <163wangjack@gmail.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	David Laight <david.laight.linux@gmail.com>,
	Eric Dumazet <edumazet@google.com>,
	Elena Salomatkina <esalomatkina@ispras.ru>,
	Simon Horman <horms@kernel.org>,
	Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
	Jakub Kicinski <kuba@kernel.org>, linux-kernel@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Victor Nogueira <victor@mojatatu.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: Re: [PATCH net v6 2/2] net/sched: cbs: use atomic64_t for idleslope
 and sendslope
Message-ID: <axlx_D-Hr_k-mtzW@ashevche-desk.local>
References: <20261209121301.66308-1-163wangjack@gmail.com>
 <20261209121301.66308-3-163wangjack@gmail.com>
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
In-Reply-To: <20261209121301.66308-3-163wangjack@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 08:13:01PM +0800, Jack Wang wrote:
> q->idleslope and q->sendslope are written in cbs_change() under
> rtnl_lock() without holding qdisc_lock, while cbs_dequeue_soft() reads
> them concurrently on the TX path under qdisc_lock. On 32-bit SMP
> kernels, non-atomic 64-bit accesses split into two 32-bit accesses and
> can tear.
> 
> Convert both fields to atomic64_t. cbs_dump() is also updated to use
> atomic64_read() for type consistency and future lockless dumps.

> Found by manual code inspection and verified on a 32-bit SMP kernel
> (ARCH=i386) under qemu-system-i386 -smp 2.

Not sure we need this detail in the commit message, the lore archive
will keep it anyway even if it's in the comment block of the patch
email.

...

> -		credits = q->credits + credits;
> +		credits = q->credits +
> +				timediff_to_credits(now - q->last, idleslope);

Is it very strict requirement to do this kind of indentation?
One line reads better

		credits = q->credits + timediff_to_credits(now - q->last, idleslope);

(yes, I know that it's slightly longer than 80).

-- 
With Best Regards,
Andy Shevchenko


