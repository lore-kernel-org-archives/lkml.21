Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749850;
	b=SStn2mD2LXk4YsUGk1FZydzB1fY1Ytw+naMZazkfALgRMVZfFjUJbVa93BQp66OFUKbe
	 b5ReQlsvEv6hwfpHahTGKa4QFj9QuMevakDrz2Qa1s9iNdu9+piiShUpTcfwNwoO1ARNL
	 CUY/wPJuni9giMhIrPr8WEIUtPeYUNpq1FDItVoaS812GxhzfajnaljpoWticZwnWU8oV
	 BeiHcx6kjocU1kxzjnMC7A1zQ06ETr1P+zKAyfvGy+tougnWdy7IsDET+U6R7JLzHezTq
	 xY3ZFPhYwBc/rt+QR/g2r9u9TfLxpjC0BmKZI1NFiZq3krmbStOQr/KwY7pZ9FulemA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ixMQrINCyWK9KKbonASTcYvEu24nwILOxVaslHcOCvM=;
	b=jKXmpHmOKx+wC3iJpIPmdUymj2hpHGaHY5oln6VNdYBFjbUTEum6H4MKujwDneHWxcE2
	 J8Iz24FMuSjtFHzMkq3cTEL86eFR0goOfoWpzUEEUVCtqG2N0MM6OlebHiPmMx1iTZpfb
	 hVD0GV9F0IEa/UrNgqWZv52n6uhr4qUy4AGAef6pC4ONIduk/tDdvXBNZVbUM9bNYFqG3
	 /0sDuqqrRSAdZbgoxXq8VOK+Z9p8LIIUu97HRXg48JBXBr78eS1wdM/oLuzooLyJhbj/B
	 w3zEp9+5RSYEIFW7euGz7Ze2uTgJszJB+MQbbW/QBh+976i52K5ItKrQJdz3hpKuuxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LgR8NZqw;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F00C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F00C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LgR8NZqw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796749850; x=1828285850;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ixMQrINCyWK9KKbonASTcYvEu24nwILOxVaslHcOCvM=;
  b=LgR8NZqwhu2yjfhz0qClAJn4fJu6SEq5l2nbQ13zsYhEurxQHbEscU9+
   Ic8uUCrKuQdEsNrFIGRBmKKLAVS76JrLyYChsHXUhBgR9tHR4Kk5nCvbw
   aPj3p8GBEVCSClT4WWbDzxXv5vCqn3i8uf0XRWwz9N7W85hV8Atq7ZgTC
   0nGM8fNMHpZteoLNTLUiTKc1KffRSkqbtlCIK9bdkfb9nbubaO/3X6k6D
   XqJ0ADytVwSZoSksvLeuGEvxY8sEWmaHa1+kzgGhpvYZ364sGkUgvsYWK
   mPhLgZPUSOzE6ls4mQJWgxhh87B6hpdHjPX/HKxLa4Hz4Spx5+vg35F6X
   g==;
X-CSE-ConnectionGUID: HxpILeNDSSuKh4E0w2KuVw==
X-CSE-MsgGUID: 7VWL8gvsSQOXVwPB7F7fEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5579334"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5579334"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:10:50 -0800
X-CSE-ConnectionGUID: 2tbkLpiDTOW4i2hgOTQCKA==
X-CSE-MsgGUID: GCVwgwHUSHG5fbWctx0iJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15523622"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:10:48 -0800
Date: Tue, 8 Dec 2026 19:10:45 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: linux-kernel@vger.kernel.org
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Subject: Re: [PATCH v2 1/1] pstore: Use match_string() helper to simplify the
 code
Message-ID: <axg6FeNunHCXMO_B@ashevche-desk.local>
References: <20261119115312.1304807-1-andriy.shevchenko@linux.intel.com>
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
In-Reply-To: <20261119115312.1304807-1-andriy.shevchenko@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Nov 19, 2026 at 12:52:54PM +0100, Andy Shevchenko wrote:
> match_string() returns the array index of a matching string.
> Use it instead of the open-coded implementation.

Any comments?

-- 
With Best Regards,
Andy Shevchenko


