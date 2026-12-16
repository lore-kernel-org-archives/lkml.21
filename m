Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379384;
	b=vOmGrHhijBOlYjRGHIHMc3LxQlRy3wB7BLA8wUYa8Kwa/crbAseKQlaj23Zdnx0yknP1
	 pY+ZpExAiJvFsOff/iN6m3xCTReqQJtOX8NCUmRb/tms8UEWHRbVNtTu4kyABnfkhLIG5
	 115l26l4Ph0VNmPuecN2JycL9ZXSJofM8qDiLIjIXuO+LhPK71C0gg7wzFa1jBdybAY3z
	 blRZiSrUPbV4GDAw8XKNKwO9btDW5Th6XRdLhzj9F5OXagHDsoj6EascyFdWFOdaUl06k
	 iri7VRODremHJ17nFpZx+J0vvqcTf1o72iKowhGl4Gm9NzERL7gTi6qcePWvgky5S/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379384;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Patchwork-Hint:Organization;
	bh=nADsbeKDBGeUUs+kvKSrn10HY5Nzdz8JbtHFWRi29jg=;
	b=Pz8AN4QjYSPgPX9R3AE2fZ9bOrT7a0jJxwZQfB4mmkpOVjcli+sNBVGt3NtiHpn+oACy
	 jdlIrwiKlQcA/HGwmIPvEvDfPUq7OR6V2YhNd1a1F8Mo0gzHQKdfNXLXNnIDJjj6rTHbU
	 MVtyDbE+GBHdGcV9nBZrFoOUURbK85HxfOAXlQNPfA7nn+csJhiQi7EkgDoB7ZTDgfW6q
	 bLyTibGJ+Hbi6yvSfWaqBDmAsSHIcmcmlBnpb8KFtLCulyFxDCz/Hh4ZAnquZgukSKXec
	 JE2pwSWEnXdZprEcq1iShv1+Tlb2yi8dL16oxkwHOYq6orbkhK8YhVGR8Z7aA8/l1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WAKMi7IN;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AE5606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WAKMi7IN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797379383; x=1828915383;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=nADsbeKDBGeUUs+kvKSrn10HY5Nzdz8JbtHFWRi29jg=;
  b=WAKMi7INBkBbX25JwTqJOuJjjeZfAdZVds6yNmw3c2Pm0g9waukH/XLE
   8pi70NcQJCedKHLi80+nVI3/R9lx471p0DoJeNG7n9ChUnivRSAJ6EqOx
   Rsv8AR4/VjJl219c9qer8puv4t4DKytP97B+fk1Njs4iJUtIj9E2A++AH
   uOM/t3btm3U+wg15tdzAODaT1OFwbDfIf8oTNNyDvU8i4M9/OkKidDWhJ
   2U900iGw2xoZsSNrK76Rnqn7YfXWVL9MYNMbuA6lX1KI9PnMtwxjjRBZB
   eQYlIUGIw0fQ4kb4p+djvMSSwcH9gQda7GWmhNvi7s9FsT3wNjtY8gFkP
   g==;
X-CSE-ConnectionGUID: ZSwsbVKQSqm7eoCrioG/tg==
X-CSE-MsgGUID: 1ryx8rOlS0qoTTlYvAnNmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6424891"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6424891"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:03:02 -0800
X-CSE-ConnectionGUID: 691YrbTdQ1iwst8INoHDlQ==
X-CSE-MsgGUID: 51feQ7IWR72Ra0Je8KpAFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="16963258"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.187])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:02:59 -0800
Date: Wed, 16 Dec 2026 02:02:55 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: andre@nadox.se, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
Message-ID: <ayHVL1xZ4MGd1wvF@intel.com>
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat>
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
In-Reply-To: <ayFwANyYfKsZjL6X@houat>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland

On Tue, Dec 15, 2026 at 05:54:15PM +0100, Maxime Ripard wrote:
> On Tue, Dec 15, 2026 at 12:09:50PM +0100, André Jerleke via B4 Relay wrote:
> > From: André Jerleke <andre@nadox.se>
> > 
> > If "max bpc" changes, connectors_changed gets set, and that always
> > causes a full modeset. i915 and amdgpu compare the old and the new state
> > and skip modesets that aren't needed, but they only clear mode_changed,
> > so it doesn't help in this case.
> 
> Then it might be what we need to fix.

connectors_changed really was added just to differentiate routing
changes from other updates. The naming wasn't great though which
probably has lead to people misusing it for other things as well.

The idea was that connectors_changed only gets flagged for things that
really need a full modeset, while mode_changed (another bad name given
how it gets used these days) gets flagged for things that nominally
require a full modeset, but the driver may be able to optimize away.

Having two flags that basically do the same thing doesn't make much
real sense. So I'm thinking the cleanest thing would be to rename
connectors_changed to routing_changed and only set it for routing
changes in the core/helpers. Or if people want to keep some kind of
"some state changed on the connectors" flag for whatever reason
then just add a separate routing_changed flag.

Also I don't think drm_atomic_helper_check_modeset() should even
be checking these properties itself, but rather it should leave
them to the connector's .atomic_check() to figure out (just
like we do for all other properties).

link_status perhaps should stay in drm_atomic_helper_check_modeset()
since the way to fix a bad link is to do a full modeset, so all
drivers will need to handle it in the same way.

> 
> > KWin changes "max bpc" from 12 to 10 when it starts. The internal panel
> > of my ThinkPad X1 Carbon Gen 6 (i915) only supports 8 bits per color, so
> > the output stays the same. Still, the panel turns off for about a
> > second, right before the login screen shows up.
> > 
> > Set mode_changed instead, like drm_atomic_helper_connector_hdmi_check()
> > already does if the output bpc changes.
> 
> That's not the same thing though. max_bpc is the upper limit userspace
> sets. output_bpc is the actual value used.
> 
> As far as I'm concerned, the connector did change but the mode didn't
> necessarily. So it's not really where it should be fixed imo, if it even
> needs to be fixed.
> 
> Maxime

-- 
Ville Syrjälä
Intel
