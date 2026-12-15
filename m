Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373299;
	b=pjXIrUHkbCBy+fYeBZzzF2u2rDhl7h21rIugWeE2WpSlOilsB5SeR3IZG7gAoEMg0aGv
	 HVBbF/5AlAAu2SGoJcpJaef4qMiwXCcHRVdMDbtH9dQqzeeAg2BYdhjAszq/emd6Ep6Gq
	 xQOJup5In3Kwg9K4JgjhcmQHB6GSVFMGyjKrU11Lx7ModHXR4Bl9B6RUXu/XL9fwN4D0C
	 aRtiwW7rL+89gE85MxJGHl0ReayDecpMrNRRHdyAGfL3CwNDvIrND9ZrCtLML3Ooh9U2m
	 C78ZJTKAD9LqIcEG8MDA/m0gP1zRWhfgKqbzGV6l7IGsjCGQLiO4KxdD4NXQwwj1rTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373299;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Patchwork-Hint:Organization;
	bh=jtO9dRsFolgqVq+w3ppZQwG27S/a87Wef5q1t00BhFo=;
	b=EClzHawRkL7aJBW/ZDExj30kpDFG47SvDfSFvGbRoFE6EEm+OLuVmoeSXJwyMtdH7iDa
	 Xxkg1wVX4n0jtZDiSMAYuN3eor5oEDi2f8Q8PdQ/R418KzHW3MqgEVraKuzNMT5BDdrxd
	 aDBpVe92RggX2IOFDa1ubIAXw/6+2b1nkUd5EYG5wj/nQ85EAfvhKttP2GU0TqlOWPAwH
	 j94udR42SJTl0T4mQY+vrVzegF0DCZNVSw4N/JCGIuyYn0T6QUw4bXA34ERpVxqQ7F4te
	 nOe1w8ZSyqRyBYNpYlu4JBZYtEWCa7qJ8sUN0Wt0HOikmQfdZuvpK3ALhB734ua3/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RJIzvDSQ;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED34606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RJIzvDSQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797373298; x=1828909298;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=be2YRFcd4doKmPUW75R1TGhTZhkbIhcfoMjVE2qz9Ko=;
  b=RJIzvDSQPHcRm1ZdIGh5+6vNIvx8kmd0RdfSNBEeGB3MzKjjrRUyynSy
   xHtnvSmwr42wCf7mxgVAJ7Ptim2I4m+cTMcnCU6vGUnd1ev3a1JNt9Yo+
   svF7VbmfgpLvBGIK1Al8I2j+JZH9WuvbINAo3bNq0nnUxRayNWrmxTwHu
   pN8Mz9AWYWjiV1c2WAnXPL3PMTHfMqIx5/iwDDFcaIEWLwHFSk4EEpE1w
   GTvjjkiUBi4pFkwt0DoKQZIaGobHG3kFkfRoIsftagsTDt5mvfUWCZrVT
   Kw+4nspc1AQ+tLE59ReUgQIrQe5AdodiLFANvAuJP1diLvq5B5YOZt548
   A==;
X-CSE-ConnectionGUID: K077kmkMSKi0K2yPyTNJ4A==
X-CSE-MsgGUID: 7fXj1QYUQlG7K4qfL1J/NQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1211642"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="1211642"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 14:21:37 -0800
X-CSE-ConnectionGUID: 2gFwkytVRkWeqc8oYTe8Ow==
X-CSE-MsgGUID: hugz5wSBRLybM83MnS6eHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="8681253"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.187])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 14:21:35 -0800
Date: Wed, 16 Dec 2026 00:21:30 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: =?iso-8859-1?Q?Andr=E9?= Jerleke - NaDox <andre@nadox.se>
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com,
	joonas.lahtinen@linux.intel.com, tursulin@ursulin.net,
	airlied@gmail.com, simona@ffwll.ch, intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/i915: Avoid a modeset at boot if only the SSC of the
 eDP PLL differs
Message-ID: <ayG9arV1OfGdru4j@intel.com>
References: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se>
 <ayFkUqImPsDgcfkU@intel.com>
 <CAMN5Sjb38h-JtvOT_2j2mwqaXPDoGDNZSx=pUs75y4N0qoY+wQ@mail.gmail.com>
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
In-Reply-To: <CAMN5Sjb38h-JtvOT_2j2mwqaXPDoGDNZSx=pUs75y4N0qoY+wQ@mail.gmail.com>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland

On Tue, Dec 15, 2026 at 05:36:54PM +0100, André Jerleke - NaDox wrote:
> On Tue, Dec 15, 2026 at 06:01:22PM +0200, Ville Syrjälä wrote:
> > We're not going to add these kind of fastset hacks back. They are
> > basically unmaintainable. The correct solution would be to actually
> > implement proper SSC support.
> 
> Hi Ville,
> 
> Thanks for looking at it. Understood, no more fastset special cases.
> 
> I'd like to add proper SSC support for eDP on the SKL DPLLs instead:
> set DPLL_CTRL1_SSC, account for the downspread in the M/N values, and
> set DP_SPREAD_AMP_0_5 in DP_DOWNSPREAD_CTRL. Then the state that i915
> computes is the same as what the GOP programs.
> 
> Which signal should decide when to enable it? On this laptop the GOP
> enables SSC, but the VBT has lvds_use_ssc 0, so intel_panel_use_ssc()
> (what intel_cx0pll_update_ssc() checks) is false. The panel sets
> DP_MAX_DOWNSPREAD_0_5. The VBT general features block also has
> dp_ssc_enable, which i915 doesn't read today. Should it be that bit,
> the DPCD bit, or both?

For eDP is should be based on the combination of VBT block 40
ssc_bits (we should rename that to ssc_enable) and the DPCD
caps. The VBT block 2 ssc stuff is apparently only meant for
external DP, which I think we can ignore for now.

-- 
Ville Syrjälä
Intel
