Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439406;
	b=xteHgoIIyVBs8/RIHgzgI6ccYVlCS7dPEfUHV/AzaEeLlQD5SctedYnfEqTkyhtF1UPX
	 pX2zYN/PNuIIqbgtbMbShnSTqT/8l8Hys/Dc7Wi8GQJ8RL/G39M4Tn11Rla86U1YlAAhU
	 t3N6Uy7koXou5t9qM2AVrU3wNcnRLmHDkXXtlZTU2jObstOBuhVis3E3s9P1Xyarx7gym
	 APPhCEAnkT80Dak37YMjnYR7uJ8jZUTJIEWF+3YuEkX8/SwbHAipSvtuSz4CuQYMoL9Wl
	 7TgpC23HwfDBW+0K39CVE6ROF0WvxCmD2Y3AA1K6soWszja4yNM1m3SsjhjCB5grtsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439406;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Patchwork-Hint:Organization;
	bh=9E4qSezS6WZHQMIEJCabXEUv36Gkbt2ULS1CCUnUb44=;
	b=Mj0WbMNeOt3Ge9HlZvTlrGOWd8A+/Oqb4vsGIkOktN3o9zTdGgVr3Cs04j8JH0LWW6FR
	 YcHbmSLoKpV3wAcONp42NfN/U4qBD1RWmUYV1+FTMuqradxj2k65CzdkgezFB2Zn/1SdR
	 JMOEzjt3NNMCEOPAqxdDw5kraZRNUkOzhPC17dcEy258B3pIPfl9AD88uX7fhe3EIVpgG
	 234zzpzFbF8zi/HMlHYkip5il/3pwch/a/yWmo20etu1SbP3zZMN7X61dKWF2/gC9UGga
	 vqzDWsh1uQs3Lar9pPzbrK56IoWtZMGbjlrg3Rt4oBfRLYvOKRuLdvajo+XOdkaDW+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V+qZsY+L;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972C5606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V+qZsY+L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797439405; x=1828975405;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=9E4qSezS6WZHQMIEJCabXEUv36Gkbt2ULS1CCUnUb44=;
  b=V+qZsY+LgPro2ynGzxavcdq3h/cQgy8i3YIzzknY1NcC9VbDmha6THt3
   pZgNdHoThcclhx7K1uhqTTpQOe4sD8yCDXjFfBvEnNugmcnxNg8GYnhEp
   Wym7gEawRSohk0TFeUXOdj53b1v6BcDxFF9U0Ec07OAxIwl86usAwMoPP
   D9MR/r8VKQ9kL8hxGvkoArqEcqTQqKJ5HfGg7XmkWzpzkWAX4CfGySezG
   9dKJ1tqL/GyWI8qtIR9iJ5IHFsL68zQiSnisLIy8pZ1IKRgGj+cTJXzbz
   P7VH0nPNR0co56vQXITOvUkwVFCy0HbHdkC8qrLXN3tm8VD+9icLtfRnM
   w==;
X-CSE-ConnectionGUID: yZO+xEtUQe2PkRyrv5Gmxw==
X-CSE-MsgGUID: bIcnVm9BR86qqmzQvTVqSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6606016"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6606016"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:43:24 -0800
X-CSE-ConnectionGUID: hkLRJwvaQt+mVcCgCR/r/w==
X-CSE-MsgGUID: bxodpf/ZT66zYl1xVmUqew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17459878"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.245.111])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:43:22 -0800
Date: Wed, 16 Dec 2026 18:43:17 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: andre@nadox.se, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
Message-ID: <ayK_pf49ZzVReSV2@intel.com>
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat>
 <ayHVL1xZ4MGd1wvF@intel.com>
 <ayKTmVsDMMVlN7VK@houat>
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
In-Reply-To: <ayKTmVsDMMVlN7VK@houat>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland

On Wed, Dec 16, 2026 at 02:37:38PM +0100, Maxime Ripard wrote:
> On Wed, Dec 16, 2026 at 02:02:55AM +0200, Ville Syrjälä wrote:
> > On Tue, Dec 15, 2026 at 05:54:15PM +0100, Maxime Ripard wrote:
> > > On Tue, Dec 15, 2026 at 12:09:50PM +0100, André Jerleke via B4 Relay wrote:
> > > > From: André Jerleke <andre@nadox.se>
> > > > 
> > > > If "max bpc" changes, connectors_changed gets set, and that always
> > > > causes a full modeset. i915 and amdgpu compare the old and the new state
> > > > and skip modesets that aren't needed, but they only clear mode_changed,
> > > > so it doesn't help in this case.
> > > 
> > > Then it might be what we need to fix.
> > 
> > connectors_changed really was added just to differentiate routing
> > changes from other updates. The naming wasn't great though which
> > probably has lead to people misusing it for other things as well.
> > 
> > The idea was that connectors_changed only gets flagged for things that
> > really need a full modeset, while mode_changed (another bad name given
> > how it gets used these days) gets flagged for things that nominally
> > require a full modeset, but the driver may be able to optimize away.
> > 
> > Having two flags that basically do the same thing doesn't make much
> > real sense. So I'm thinking the cleanest thing would be to rename
> > connectors_changed to routing_changed and only set it for routing
> > changes in the core/helpers.
> 
> I definitely agree we need to rename that flag then, because it really
> wasn't clear to me up until your message :)
> 
> > Or if people want to keep some kind of "some state changed on the
> > connectors" flag for whatever reason then just add a separate
> > routing_changed flag.
> > 
> > Also I don't think drm_atomic_helper_check_modeset() should even
> > be checking these properties itself, but rather it should leave
> > them to the connector's .atomic_check() to figure out (just
> > like we do for all other properties).
> 
> I'm not really sure we need to push it to the drivers either. We have
> plenty of drivers and the majority will screw it up given the chance. I
> don't dispute removing it from _check_modeset() though if you feel it's
> necessary, but we'll need another helper that most drivers will use
> without thinking about it.

Yeah, helpers are good. Midlayers not so much.

-- 
Ville Syrjälä
Intel
