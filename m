Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434943;
	b=iN7H0fxzvxusBmcTRMcgqAtta8/qtC4eIKmgGKgfVvoQXKWPU/55GeiRLmVXURY3RuT3
	 JE8wWAOLASLkGkhvD/0VkjB9mkr6CWEf+i8Xwy7a7mddMcdS4k36tReKzUJQj0QVB65HN
	 KEWMtgYXsElIaQeN23YYueZO/5tuMh6ZfuUazPKcgAj4XLAIqn15wXYSRlVRVlN6av3xv
	 2BLF3SoLk1WCMSwzyW0fJyK9nvpI4CJrkj+SybUm17Dke5guq7flAUeqzxsgWCaJj2nwA
	 BoAaxx0MjrySqLS0f5JElUGjXaaaiit9XnHw8AvoX0XlmzMd5FA3V94wmme207YtrZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434943;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=3M3g584CvxM9ph+QRg3xNiy4xhSmSDWeznOOb2SqA0Y=;
	b=HUQaYiQbr4uq+ue52FqVtUighNviMAzo8i51Hnl5himCfH2krPiX1AVBFqKfjsUCO5Rg
	 7l57XldVnRFaVNT+CiVWvRFmTLyinyxa8QuYSUZr9NT9R3efSzpLhNYPyJg0ZERcGKBhA
	 U0rwfyhbo1kZHoT1W/I7QrIFBwY8ysAxIAoDU5JUytn4luJfzXHdwrAB8ymIxw4IPPIWj
	 mwQJHkQpk7ezK8ZU/3MiOzL9VaFqdjvHpFIZhRnz45IGj70O8hoWZb1qajzq9NjOrQp76
	 OkyF8zb8stKyRerEMNCX+hRvcobgENHBIecUOfAPSUP17j6Y1AT9yMmddNTdrLzxGZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aUtc9LDx;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33511606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33511606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aUtc9LDx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797434943; x=1828970943;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=3M3g584CvxM9ph+QRg3xNiy4xhSmSDWeznOOb2SqA0Y=;
  b=aUtc9LDxUrTYN3rONYBUk8dyddarp0stLlyt5hEW81l+TkWqIdWGTgnL
   zcISYRDvGXc1QqcHsYHbk4+EofRwRJu35WaM9+a1XjzMiqgpRsDbMhLtz
   d0D4y+iOQNwryU7c7XBaPZV6dkoj5El4aMxd2sokvcWoqgfurIKp0Ax5F
   Iyb5OD+PAZQFaZRbYWzZVy8Y6YYI6qo9m8YXa//9HNhJG9oz5MqAkEaIg
   8fMHwg0r2BJrALIJjgnUv2vTgqDBF/6g0ZvS1pcXK43XSbFy62Ial5k0Y
   eMr+vlYFsm8NfzOXdtl7afiWuaDJLYBk45NYRK/umBq2RP2/Gyq1154JD
   A==;
X-CSE-ConnectionGUID: oNm1o+cMTR2Z8UMvzXqlew==
X-CSE-MsgGUID: 2Djx/6slS/S95O5XxPF0lQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6566404"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6566404"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 07:29:00 -0800
X-CSE-ConnectionGUID: h2XkJ1f8QneGBqZTtHOVcQ==
X-CSE-MsgGUID: nwo9Hwk1QMqNVpB1ycp1YQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="8896731"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.20])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 07:28:57 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Eriksen Xie <xiaolu.xie@intel.com>, dri-devel@lists.freedesktop.org
Cc: Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, Maarten
 Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org, Eriksen Xie
 <xiaolu.xie@intel.com>
Subject: Re: [PATCH] drm/edid: Don't prefer reduced blanking for standard
 timings on EDID < 1.4
In-Reply-To: <20261203170755.3958928-1-xiaolu.xie@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261203170755.3958928-1-xiaolu.xie@intel.com>
Date: Wed, 16 Dec 2026 17:28:55 +0200
Message-ID: <463714b756be633e7cfd7ab9561664f598f7199b@intel.com>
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

On Fri, 04 Dec 2026, Eriksen Xie <xiaolu.xie@intel.com> wrote:
> drm_monitor_supports_rb() can only read the reduced blanking flag from
> the range limits descriptor on EDID 1.4. For older EDIDs it just assumes
> that every digital sink supports reduced blanking.
>
> drm_mode_std() uses that to prefer the reduced blanking variant of a
> standard timing. The preference was added by
> commit f6e252bac45c ("drm/edid: Allow drm_mode_find_dmt to hunt for reduced-blanking modes")
> and only took effect once
> commit 383a6d5fdd9a ("drm/edid: Add the reduced blanking DMT modes to the DMT list")
> added the RB entries to the DMT table.
>
> As a result a sink that lists, for example, 1920x1200@60 as a standard
> timing (DMT 0x45, 193.25 MHz) gets DMT 0x44 (154.0 MHz, RB) instead,
> even if its EDID is 1.3 with only GTF range limits and never claims RB
> support. 1680x1050@60 and 1280x800@60 are replaced the same way. A DELL
> P2715Q (EDID 1.3) is one such sink.
>
> Where the support is only a guess, keep the plain DMT mode if it is
> within the sink's range limits and only fall back to the reduced
> blanking mode when it is not, or when there is no range limits
> descriptor. That keeps RB for sinks that need it to fit their pixel
> clock limit. EDID 1.4 sinks that explicitly declare reduced blanking are
> unchanged.
>
> Signed-off-by: Eriksen Xie <xiaolu.xie@intel.com>
> ---
>  drivers/gpu/drm/drm_edid.c | 54 ++++++++++++++++++++++++++++++++++++++
>  1 file changed, 54 insertions(+)
>
> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b8f882a17..a657da8c5 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c
> @@ -3402,6 +3402,45 @@ drm_gtf2_mode(struct drm_device *dev,
>  	return mode;
>  }
>  
> +static bool mode_in_range(const struct drm_display_mode *mode,
> +			  const struct drm_edid *drm_edid,
> +			  const struct detailed_timing *timing);
> +
> +struct std_dmt_range_closure {
> +	const struct drm_display_mode *mode;
> +	const struct drm_edid *drm_edid;
> +	bool found;
> +	bool in_range;
> +};
> +
> +static void std_dmt_in_range(const struct detailed_timing *timing, void *data)
> +{
> +	struct std_dmt_range_closure *closure = data;
> +
> +	if (!is_display_descriptor(timing, EDID_DETAIL_MONITOR_RANGE))
> +		return;
> +
> +	closure->found = true;
> +	closure->in_range = mode_in_range(closure->mode, closure->drm_edid, timing);
> +}
> +
> +/*
> + * True only if the sink has a range limits descriptor and the plain
> + * (non-reduced-blanking) DMT mode is inside it.
> + */
> +static bool std_dmt_mode_in_monitor_range(const struct drm_edid *drm_edid,
> +					  const struct drm_display_mode *mode)
> +{
> +	struct std_dmt_range_closure closure = {
> +		.mode = mode,
> +		.drm_edid = drm_edid,
> +	};
> +
> +	drm_for_each_detailed_block(drm_edid, std_dmt_in_range, &closure);
> +
> +	return closure.found && closure.in_range;
> +}
> +
>  /*
>   * Take the standard timing params (in this case width, aspect, and refresh)
>   * and convert them into a real mode using CVT/GTF/DMT.
> @@ -3473,6 +3512,21 @@ static struct drm_display_mode *drm_mode_std(struct drm_connector *connector,
>  
>  	/* check whether it can be found in default mode table */
>  	if (drm_monitor_supports_rb(drm_edid)) {
> +		/*
> +		 * Before EDID 1.4 reduced blanking support is only guessed, so
> +		 * don't let the guess replace the timing the sink listed: keep
> +		 * the plain DMT mode if it is within the sink's range limits.
> +		 */
> +		if (drm_edid->edid->revision < 4) {
> +			mode = drm_mode_find_dmt(dev, hsize, vsize,
> +						 vrefresh_rate, false);
> +			if (mode) {
> +				if (std_dmt_mode_in_monitor_range(drm_edid, mode))
> +					return mode;

drm_mode_std() is already called from a drm_for_each_detailed_block()
loop. This adds a nested drm_for_each_detailed_block() loop.

I don't think we want that.

BR,
Jani.


> +				drm_mode_destroy(dev, mode);
> +			}
> +		}
> +
>  		mode = drm_mode_find_dmt(dev, hsize, vsize, vrefresh_rate,
>  					 true);
>  		if (mode)

-- 
Jani Nikula, Intel
