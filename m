Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024177;
	b=3vvsN/NPAaAtVh+0ufOzUAjyEJkFaVCKBHbYqJIf2uYnNQTPtRA56PJSmdkH+WkHqr1A
	 vTVh+QeBzVkEJJNt/6876Q5jg9zAFIO8FTaSeMB8p9LoFN1nQv/JX/yK3sEEMjVDLy61t
	 tK8ZaZiJocHySc9r4YxUDgc058+p59FShTU7tkaKHyIfT8ADQzaP+42/99TyzP8T5cziW
	 x1okKGAd3Qz3fR6z75YaCXQMq7SomyUY7MwXE9SbxXfFBQSqOsXVMYiXeDXvszAToaRR7
	 JVIdBORXmSXZ/yIEA/qryP+Fc95iGOBJK2n7FrgRyzecFxyWThku1XhLcHMxGnel5tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024177;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Patchwork-Hint:Organization;
	bh=9gt7UVgdaiPOMGa3qMmFJKMb6vOsow2XKApX0cqkkDQ=;
	b=Z+WYjyUOjmd0Iuaze1v1c0VG4I+LDCDg3BWDh+JUZ0WlA/XcFxwd8iKNJxlav3itUVyT
	 x020KHxvYrWXk5G8NPuR6htvNOYGFiy3uwv1Bc0NrH1fJQr5RAiFYWPcZVV40ALss6ODS
	 5iO4/FCASEBL/B6d7O63XRfba23P2uTRO4V5W6C17yw/FXKVFT4lcAYYSyYh0LS2yJaqe
	 IBZsi5ve6Z7kugKJnUJGn3v18+31wXBat6Ywozk/IbUFllDZfoGhNn1ftpMy+nYxZttWF
	 44e7HMmuSk8JevaYW3lyRV0bzTq+Kesp0iIxGggB5sSLl3NDZFemEx4eZOgA1KLGBrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lrQhE3V4;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370D7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 370D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lrQhE3V4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797024177; x=1828560177;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=9gt7UVgdaiPOMGa3qMmFJKMb6vOsow2XKApX0cqkkDQ=;
  b=lrQhE3V4f41cxyuKEk2n+O/94q0VYCt4Ma6cOKri0m3SM6z4eEKBTg5r
   tNUCrKE1NVZp0iM4QqnXRGOOUXx+ucu34P/1sq0e3Y2RiWl3MrG+U3D19
   Bn0UUlW1jpfvh4KS75DenniAs/dYX4Culm4a78lIYCuBIsg3KGzFq7862
   BQrchfRQpsO+oIgIjEeDdpgy4sBMZMqy2wpX8CW+/4GqZtrhBHcl226iD
   OVmf20ZRQGb2Mzs+7K22qUYvUUZiBNEwbSYgd3IK3z5CkzpgUghfPRziu
   yFrZQdCVa35YNjqnfCt6nPgPll3EdE/9bpFEl7IQCPzH5SPLSN5EY5Bey
   g==;
X-CSE-ConnectionGUID: Kq7Kg7EuRxy80hlxJVfIbw==
X-CSE-MsgGUID: rwFJROeKRNaFzEK5mnUKJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6066628"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6066628"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:22:57 -0800
X-CSE-ConnectionGUID: N3lVlsowQ1OPK8qmwqycyA==
X-CSE-MsgGUID: 8wlApeizSICBs3D6asAtyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16521321"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.245.24])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:22:54 -0800
Date: Fri, 11 Dec 2026 23:22:49 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org,
	tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
	lexander.deucher@amd.com, dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/edid: Fix sync polarity of DMT 1920x1080@60Hz
Message-ID: <axxpqaKgYO3qQECh@intel.com>
References: <20261114180711.207722-1-jernej.skrabec@gmail.com>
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
In-Reply-To: <20261114180711.207722-1-jernej.skrabec@gmail.com>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland

On Sat, Nov 14, 2026 at 07:07:11PM +0100, Jernej Skrabec wrote:
> VESA DMT defines 1920x1080@60Hz (DMT ID 0x52) as the CTA-861 1080p
> timing (VIC 16), with positive horizontal and vertical sync. The DMT
> mode table has both polarities negative instead.
> 
> Since drm_match_cea_mode() also compares sync flags, a 1920x1080@60Hz
> mode created from an EDID standard timing doesn't match VIC 16 and ends
> up as a separate mode next to the one from the CTA Video Data Block. When
> userspace picks it, the sink receives the wrong sync polarities, and
> because the mode isn't recognized as a CTA format, the AVI InfoFrame
> carries no VIC and RGB output uses full instead of limited quantization
> range.
> 
> Use positive sync polarities, as defined by VESA DMT.
> 
> Fixes: bfcd74d2aeda ("drm/edid: Add DMT modes with ID > 0x50")
> Signed-off-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Thanks. Pushed to drm-misc-fixes.

> ---
>  drivers/gpu/drm/drm_edid.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b8f882a17c8f..7adaa428163f 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c
> @@ -607,7 +607,7 @@ static const struct drm_display_mode drm_dmt_modes[] = {
>  	/* 0x52 - 1920x1080@60Hz */
>  	{ DRM_MODE("1920x1080", DRM_MODE_TYPE_DRIVER, 148500, 1920, 2008,
>  		   2052, 2200, 0, 1080, 1084, 1089, 1125, 0,
> -		   DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC) },
> +		   DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVSYNC) },
>  	/* 0x44 - 1920x1200@60Hz RB */
>  	{ DRM_MODE("1920x1200", DRM_MODE_TYPE_DRIVER, 154000, 1920, 1968,
>  		   2000, 2080, 0, 1200, 1203, 1209, 1235, 0,
> -- 
> 2.43.0

-- 
Ville Syrjälä
Intel
