Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613184;
	b=Y1n5VECzkSNraa0otSaP6g6ruEGe2ttgD7oAbk4SgWV+AGEWH18hUtDpZWW0xFIwPMRO
	 9DNk7a55967fIVKnjlf0yzrriNENAf+fhROwdkmizQ+V8YLU7zeSlDPAzsgwoCODUF2as
	 zG45onZiUskglZRKZHhVvSYPkDED6l7o+O7ZNPkLEHBygV5MevZVPpfO36FTD5Dd6L6+7
	 38rSbmrgv7C0n7dhzKvmFbu45aLzxJxV8fkOg3PVmE1xmKxDX2fkgOJUDS/q8YsFUQywK
	 Lq+rlHdeuAIiWYfENR7M6Idw0tojNxCoQmTrDmWKK6sHZ8MpwzUeAFHs6FbNbIneKLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613184;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=tzKN3ysSksSdNpk6bED7odu2lFqoS2AfBntjr41b4qU=;
	b=wgIjPe1svU6fp1SFBF9ifCsdakzvFOfj08L8/dmyhSnMOb6aKRQK9l0/k5+YSTubnnrG
	 c/AwhXt/4K+lI4Gvj49MyV2bfueG7jLIro0IUSJUr9j/pRyZXMWuBA5PNtoy8hgMmXQ4W
	 zGKiWDsQ97xKzjZtzfVNsrm7jwKEDZPRPvbDx53arJMt+MgSMwpOkhe5tt+U+0stwrjGq
	 n8eCGRV/XHNqKeL+OwtGN1pWbUZ6xmGPD63WHvyDmQewoliBKo9BRjtDUTR38LLWsx7sE
	 a/Pgq+F35R8uB4x/SvnLlB4Ki49A2RlSNTbIdRqwUyjObN2ZbmIsieEXzg3gEd4Dfdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KBsgxoJw;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B71606A32D;
	Fri, 18 Dec 2026 16:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B71606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KBsgxoJw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797613184; x=1829149184;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tzKN3ysSksSdNpk6bED7odu2lFqoS2AfBntjr41b4qU=;
  b=KBsgxoJwzUfBtd5vWfG+Bpi5/6lnXqz7GSq5UkdEBW5J5aj55R+qZYAJ
   0HH90AAIv2G2zWO6jV3w/tN408hNhzIB6lREJttk0GK3/jW6bx6xmnxCV
   QAVX4imX4QGoaO73gXNyQn8B0fIubvr2ixTYYGUWNU7FVC+t2yfTN/W3J
   IT1leIikXOYxAYqrNV37DZMblUtR1HJ+9Wd1rNKqpBlKBWqCPYfrvYaiG
   km4MPs9LtXMZacvoF4eamk3tSBEROQaOdNPd1tQ5hoM9xGaHH0s996ung
   eHkErAB0czM7ZoXc6RVtBnx4Q6oUAlj2rRM+FzakmbWcvwiuIwDPdSgQe
   w==;
X-CSE-ConnectionGUID: 3WnoyYYSTkO2lIgxjaM2ZA==
X-CSE-MsgGUID: 4M7Z7fxtQl2BqOKleMgGIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6784784"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6784784"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 08:59:43 -0800
X-CSE-ConnectionGUID: 8N+Vr3plTC+8xc+nhnUUIw==
X-CSE-MsgGUID: HcBbNdUVT9K9ZK2UrqvMYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="17950561"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 08:59:41 -0800
Date: Fri, 18 Dec 2026 18:59:37 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Gustavo Luiz Duarte <gustavold@gmail.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH net-next] netconsole: enable context analysis
Message-ID: <ayVmec_h6on43eQo@ashevche-desk.local>
References: <80a1d42412778066627ab80928e6d89fe3f51321.1797538398.git.chris@chrisdown.name>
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
In-Reply-To: <80a1d42412778066627ab80928e6d89fe3f51321.1797538398.git.chris@chrisdown.name>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 17, 2026 at 08:14:32PM +0000, Chris Down wrote:
> Andy asked in review whether __must_hold() would let the compiler catch
> locking mistakes in netconsole [0]. It only does that in files built
> with Clang's context analysis, so let's enable it for netconsole.
> 
> With Clang 23 netconsole.o builds without warnings at W=1, with and
> without CONFIG_NETCONSOLE_DYNAMIC.

Nice!

...

> +static struct list_head target_cleanup_list
> +	__guarded_by(&target_cleanup_list_lock) =

It's fine to have slightly longer line in this case. It will also be consistent
with the other lock you updated in this patch with __guarded_by().

-- 
With Best Regards,
Andy Shevchenko


