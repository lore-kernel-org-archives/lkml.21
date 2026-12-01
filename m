Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134810;
	b=EuKDMrtjbwj04Lnx0YK2wcU2RrZh/G28qMvKyobUjNsnWR1G53iKYBH8HStZ5qsnWuco
	 ppOfiE+tqhBNMYqPQFvjfrqUVh4fiE7I5vxCyjEH98vobNsaPKAS0YD1To3agJeuzpmqX
	 PIq9Mh21ZKbg1ooNWgttH11dHeob5D5czfSSONm/dy5CtGmg8bzalzvNKUd2N9mgrDzfj
	 JCecWZiPrmxSjMCIrIhes9Sd2endi+gg0gba9y6uHks0v+YEJc4QUQy1ZYIQHO1rkX3ob
	 MclwEagDzuFvZkiagyIHXcg7COj7SerdcwOnTKEohCnPVRbBOc/gY2AqTQnquSQvrkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134810;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=bxt6u2t9F2v2Oiw+UbHHLutaBjALj5Inl2T4m2pHtgQ=;
	b=KGLHaDwetagYOA2Ou+wv4WC0/urgoC5q/Tt5W69qIapJ21ql2B15VBjKiR709sla8uuS
	 UyKaZK9PhpfHLd6w65M/rsC43rPLawFJ82CNQ1JjyTJFqbRCsRYxVKn/PRK3JJRguQ+2j
	 gVSWBn3oQnenlJQ4hoZs1d2gLwEtbqbEApS/jhAizYfnFwbgoxMJDN1hsRenvHy4Q8EEM
	 BJT3Ig0MtXihUfPAYdTs4TWW58OLHJTB5TMiEqEiFIBjISJ6hCQuChlpfBj4Pl34QhtrI
	 4LgHv1EiswuMvEinsSiGyvtNmSpYvvNUKJypBPSJ7pWARje7QJqITR5+RLiymDtGJVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QFTBA6tQ;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B76D606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B76D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QFTBA6tQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134810; x=1827670810;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=bxt6u2t9F2v2Oiw+UbHHLutaBjALj5Inl2T4m2pHtgQ=;
  b=QFTBA6tQwIIK046e/6E5kD3AVDkqJ3Kz8x7kCJHf39VHOklzldmDPyX2
   DFNcMwnxKABmaAA6Y4IldCFcbWWG//85ldURmJ664AM4lzxtwQY+riOjb
   Q+zlz+uPDRmiUckpqkiHE6kQQYpgKEqE+/QV/j9A1wXCL2e8fb1OFJ61I
   H8BwMHdjbBr3Wzqin0zT6efx7s5AQ+cF1RFskMvjZaKOiwAG0CaoaM2Xe
   haeYjutal9sg0DZPk0loyIYU+fXMkQU/x1S41vj+8BzNVjAYvqqlXpvWD
   FrFnyhKIp12GpinoYdOFbYSeYw0qZ9exfbFLlElZAQGROONEHwqE/TSb2
   g==;
X-CSE-ConnectionGUID: /tjB5MJ0RayOMdPHzuE1qA==
X-CSE-MsgGUID: jXTXODGBSPC9lAbRoqI9dg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5019541"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5019541"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:20:00 -0800
X-CSE-ConnectionGUID: AkAXk8HwSqm0qflyRom6lA==
X-CSE-MsgGUID: 7l72AI/BSlmV7bLPttUcwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13544860"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.223])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:19:56 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Yaroslav
 Bolyukin <iam@lach.pw>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Arun
 Iyengar <aiyengar1990@gmail.com>
Subject: Re: [PATCH] drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0
 timings preferred
In-Reply-To: <20261201-displayid-t7-y420-v1-1-da4e2c15ec3f@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261201-displayid-t7-y420-v1-1-da4e2c15ec3f@gmail.com>
Date: Tue, 01 Dec 2026 16:19:53 +0200
Message-ID: <998556503a64144158e7dc1fe789447519c81ba7@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Tue, 01 Dec 2026, Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org> wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>
> In a DisplayID Type VII timing data block of revision 2 or later, bit 7
> of the timing options means YCbCr 4:2:0 support, not preferred timing.
> Only treat it as preferred in Type I and older Type VII blocks.
>
> Fixes: 80ecb5d7c0f2 ("drm/edid: Support type 7 timings")

Cc: <stable@vger.kernel.org> # v5.18+

> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> edid-decode reads bit 7 the same way. Local KUnit case: a Type VII
> revision 2 timing with bit 7 set was preferred before and is not after;
> Type I and Type VII revisions 0 and 1 are unchanged. No such display tested.
>
> If "drm/edid: Add the modes of CTA Type VII video timing data blocks"
> lands first, I will send a v2 that passes the revision there too.
>
> Developed with Claude (Anthropic), which wrote the code and commit message; I reviewed it.
> ---
>  drivers/gpu/drm/drm_edid.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b8f882a17c8f..e171d6fd8377 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c
> @@ -7053,7 +7053,7 @@ static void update_display_info(struct drm_connector *connector,
>  
>  static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
>  							    const struct displayid_detailed_timings_1 *timings,
> -							    bool type_7)
> +							    bool type_7, u8 block_rev)

Should probably be just int block_rev.

>  {
>  	struct drm_display_mode *mode;
>  	unsigned int pixel_clock = (timings->pixel_clock[0] |
> @@ -7091,7 +7091,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
>  	mode->flags |= vsync_positive ? DRM_MODE_FLAG_PVSYNC : DRM_MODE_FLAG_NVSYNC;
>  	mode->type = DRM_MODE_TYPE_DRIVER;
>  
> -	if (timings->flags & 0x80)
> +	/* Type VII block revision 2+ uses bit 7 for YCbCr 4:2:0, not preferred */
> +	if ((timings->flags & 0x80) && !(type_7 && block_rev >= 2))

I think conceptually, for humans, this reads better:

	if ((!type_7 || block_rev < 2) && (timings->flags & 0x80))

i.e. don't look at the flag before you've actually ensured you need to
look at the flag.

Overall this matches the spec either way,

Reviewed-by: Jani Nikula <jani.nikula@intel.com>

>  		mode->type |= DRM_MODE_TYPE_PREFERRED;
>  	drm_mode_set_name(mode);
>  
> @@ -7115,7 +7116,8 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
>  	for (i = 0; i < num_timings; i++) {
>  		struct displayid_detailed_timings_1 *timings = &det->timings[i];
>  
> -		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7);
> +		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
> +						      block->rev & 0x7);
>  		if (!newmode)
>  			continue;
>  
>
> ---
> base-commit: c408466a4dfaee4b12587e926c5b85e68c8b3c40
> change-id: 20261130-displayid-t7-y420-058c00501fb0
>
> Best regards,
> --  
> Arun Iyengar <aiyengar1990@gmail.com>
>
>

-- 
Jani Nikula, Intel
