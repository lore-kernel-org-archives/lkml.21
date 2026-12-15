Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349863;
	b=A0bi9eDB8hU94cM8TVF3u85Pioq+HSP93YO8AvZZxrZ4UUc6lu4Z1I6jdPDLh0hkX/J4
	 4YJFrVAcmsXzLYLWM3vzZDe2HOES3TnAaUaIpk7PFEOFL4KyMYWRSEINGlyTuWwlf6+TX
	 pOY/nvVp7aqkNEQtvmFBBAZva1Ncz4ZbRTePlTmgiN3OXZnC7whYWUJMYjapnZaYYToKt
	 wxTawMC87cuIWeHHb9XYVcHFQBLFmxlEg7x0ChematCUsqBxBuTrihqzVunaJ8SfSj+0A
	 6/kxc+b3bdrMYrgkw0spykDqq+koSuZqFbBAP/f0bLStq+O51ByeQBwNaLSqUzvDQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349863;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=CvEsjX5/kLp5cKVFD3clwCXYZ0X8tBcaz5r07fliMxY=;
	b=m5RjYE4Sa3Idje0aQ1JC4hmThajbx5eei+DpZTbAiB8qaOfC3zcokp75vR1OaKjZ3U3W
	 x/k+uGwcMmyZDLt2LkT2EHkZh1EBH0919T4rBrkIKWNqV0OaFPsBKk7m5aojJg51AhQDG
	 iLaTqzHOGAoS2ZR1X2S9hIUOL03YaRN3Mby4TUAurcuLmuFQAC3YflBDH8LgaHMZo0RGx
	 QgMtwpBQE+4rrlcX8DrW/nuETPhcWF+NrOPb4Bvf+AzB7X87DmOcJlXDvvzQYqFY4qSgs
	 5odLa5/7wG889zVZvX/jffrega9DOHUYGhiZKojFzjIfjrQKi1PyHckURphjbsPFGDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BxyyEg4M;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D2D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BxyyEg4M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797349862; x=1828885862;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=CvEsjX5/kLp5cKVFD3clwCXYZ0X8tBcaz5r07fliMxY=;
  b=BxyyEg4MtJ3EBkwRO7xMC7kaawVLaLyD1kGDuvl7aWuOEtfBDL0YAiVP
   wccAPiNPXhX4byF/mBq4KrTQXmsWtWRucjXE22kQgO0/Kp3MnieQM6DEu
   XzZpMbeRj289mwTu5TahLI0cZbSMygBsEzzRyiGBthcoCwhTZo8KQODLN
   Ez/DKkUtqx3/l9brbH+ij0GwzRZs+nj4bwjA7BqkFKuBnqXurFSJSzE2/
   GMVUEZRJhWhzitysc+k79JwWCl1DCUMTFFccfltS84fejM/8nclFDr08i
   fl9Si0jg196K841PX4MUI1STucSU3mKkxJ2NGW69vpvp/e0frskv3Zn+I
   g==;
X-CSE-ConnectionGUID: A0+5n4KkRmSm3SlTHku58g==
X-CSE-MsgGUID: 9NZdO7mQQtyx+bNPmHYQgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6410881"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6410881"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 07:51:02 -0800
X-CSE-ConnectionGUID: HAY4V8YDSj+DglK1sKvkeQ==
X-CSE-MsgGUID: y94CxlOxR2qgG9dYhqIv/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16818672"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.110])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 07:50:59 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: bitey <s.mavlenkov@mail.ru>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Patrik Jakobsson <pjakobsson@suse.de>, bitey
 <s.mavlenkov@mail.ru>
Subject: Re: [PATCH v5] drm/i915/display: Add quirk for unreliable link
 status on CH7511
In-Reply-To: <20261031182948.5605-1-s.mavlenkov@mail.ru>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261031174518.10004-1-s.mavlenkov@mail.ru>
 <20261031182948.5605-1-s.mavlenkov@mail.ru>
Date: Tue, 15 Dec 2026 17:50:56 +0200
Message-ID: <39a667c00770958ca2ddd7ef1b3d94a081f430d8@intel.com>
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

On Sat, 31 Oct 2026, bitey <s.mavlenkov@mail.ru> wrote:
> When disabling pattern training after successful link training the
> CH7511 bridge incorrectly clears the DPCD link status bits: not only
> INTERLANE_ALIGN_DONE, but also the per-lane CR_DONE, CHANNEL_EQ_DONE
> and SYMBOL_LOCKED bits. This is interpreted as a link failure when
> rechecking the link status and triggers an endless loop of retraining
> sequences.
>
> Add a quirk to skip the link status check for sinks with unreliable
> link status reporting. The quirk is matched on the Chrontel IEEE OUI
> (F0:02:2B) and the device ID "CH7511" on any platform.
>
> While at it, clear the DPCD quirks mask before scanning the quirk
> table, so that quirks of a previously connected sink do not stick to
> a new sink plugged into the same connector on re-detection.
>
> Tested on Ivy Bridge (HD Graphics 2500, device 0152) with a CH7511
> DP-to-HDMI adapter on kernels 7.1-rc1, drm-tip and 7.3.
>
> Fixes: 3b3be899fc81 ("drm/i915/dp: Recheck link state after modeset")
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/15744
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/15994
> Co-developed-by: Patrik Jakobsson <pjakobsson@suse.de>
> Signed-off-by: Patrik Jakobsson <pjakobsson@suse.de>
> Signed-off-by: bitey <s.mavlenkov@mail.ru>
> ---
> Changes in v5:
> - Rename the quirk to QUIRK_DP_LINK_STATUS_UNRELIABLE and drop the
>   commit subject mention of the interlane align bit, since the quirk
>   now covers the whole link status (Sashiko)
> - Skip the link status check entirely for quirked sinks instead of
>   synthesizing link status bits (Sashiko)
> - Clear intel_dp->quirks.mask before scanning the quirk table to
>   prevent stale quirks from a previously connected sink and repeated
>   quirk messages on connector re-detection (Sashiko)
> - Use drm_info_once() for the quirk message (Sashiko)
>
> Changes in v4:
> - Also force the per-lane status bits (CR_DONE / CHANNEL_EQ_DONE /
>   SYMBOL_LOCKED). On Ivy Bridge the CH7511 zeroes the entire lane
>   status registers after training (ln0_1 = ln2_3 = 0x00), so forcing
>   only the INTERLANE_ALIGN_DONE bit is not enough to stop the retrain
>   loop.
> - Rebased on top of v7.3
>
> Changes in v3:
> - Match on all devices with a CH7511, instead of only VLV
> - Rebased on top of drm-tip
> - Additional "Closes" tag
> ---
>  .../drm/i915/display/intel_dp_link_training.c | 12 ++++++++++
>  drivers/gpu/drm/i915/display/intel_quirks.c   | 23 +++++++++++++++++++
>  drivers/gpu/drm/i915/display/intel_quirks.h   |  1 +
>  3 files changed, 36 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> index 9a692f4..0fdc5a4 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -43,6 +43,7 @@
>  #include "intel_hotplug.h"
>  #include "intel_modeset_lock.h"
>  #include "intel_panel.h"
> +#include "intel_quirks.h"
>  #include "intel_psr.h"
>  
>  /**
> @@ -2515,6 +2516,17 @@ intel_dp_needs_link_retrain(struct intel_dp *intel_dp)
>  	if (link_recovery_autoretrain_pending(link_training))
>  		return true;
>  
> +	/*
> +	 * The Chrontel CH7511 DP-to-LVDS bridge does not maintain the DPCD
> +	 * link status fields after the training pattern is disabled: the
> +	 * interlane alignment and per-lane status bits all read back as zero
> +	 * even though the link is up. Skip the link status check for such
> +	 * sinks, otherwise the bogus status triggers an endless retrain
> +	 * loop.
> +	 */
> +	if (intel_has_dpcd_quirk(intel_dp, QUIRK_DP_LINK_STATUS_UNRELIABLE))
> +		return false;
> +
>  	/* Retrain if link not ok */
>  	return !intel_dp_link_ok(intel_dp, link_status) &&
>  		!intel_psr_link_ok(intel_dp);
> diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/drm/i915/display/intel_quirks.c
> index 7d7db77..27141ad 100644
> --- a/drivers/gpu/drm/i915/display/intel_quirks.c
> +++ b/drivers/gpu/drm/i915/display/intel_quirks.c
> @@ -94,6 +94,14 @@ static void quirk_disable_edp_panel_replay(struct intel_dp *intel_dp)
>  	drm_info(display->drm, "Applying disable Panel Replay quirk\n");
>  }
>  
> +static void quirk_dp_link_status_unreliable(struct intel_dp *intel_dp)
> +{
> +	struct intel_display *display = to_intel_display(intel_dp);
> +
> +	intel_set_dpcd_quirk(intel_dp, QUIRK_DP_LINK_STATUS_UNRELIABLE);
> +	drm_info_once(display->drm, "Applying DP link status unreliable quirk (Chrontel CH7511)\n");
> +}
> +
>  static void quirk_disable_psr2(struct intel_display *display)
>  {
>  	intel_set_quirk(display, QUIRK_DISABLE_PSR2);
> @@ -289,6 +297,15 @@ static const struct intel_dpcd_quirk intel_dpcd_quirks[] = {
>  		.sink_oui = SINK_OUI(0x00, 0x22, 0xb9),
>  		.hook = quirk_disable_edp_panel_replay,
>  	},
> +	/* Chrontel CH7511 DP-to-LVDS bridge */
> +	{
> +		.device = DEVICE_ID_ANY,
> +		.subsystem_vendor = PCI_ANY_ID,
> +		.subsystem_device = PCI_ANY_ID,
> +		.sink_oui = SINK_OUI(0x2b, 0x02, 0xf0),
> +		.sink_device_id = SINK_DEVICE_ID('C', 'H', '7', '5', '1', '1'),
> +		.hook = quirk_dp_link_status_unreliable,
> +	},
>  };
>  
>  void intel_init_quirks(struct intel_display *display)
> @@ -320,6 +337,12 @@ void intel_init_dpcd_quirks(struct intel_dp *intel_dp,
>  	struct pci_dev *d = to_pci_dev(display->drm->dev);
>  	int i;
>  
> +	/*
> +	 * Reset the mask so that quirks from a previously connected sink
> +	 * do not stick to a new sink plugged into the same connector.
> +	 */
> +	intel_dp->quirks.mask = 0;
> +

Please send this hunk as a separate, standalone patch, with an
appropriate commit message, and the comment above removed. The purpose
is obvious. It was only lack of the reset that was not obvious, but you
can't fix that with a comment. ;)

BR,
Jani.

>  	for (i = 0; i < ARRAY_SIZE(intel_dpcd_quirks); i++) {
>  		const struct intel_dpcd_quirk *q = &intel_dpcd_quirks[i];
>  
> diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h b/drivers/gpu/drm/i915/display/intel_quirks.h
> index 970a4fe..483aa1f 100644
> --- a/drivers/gpu/drm/i915/display/intel_quirks.h
> +++ b/drivers/gpu/drm/i915/display/intel_quirks.h
> @@ -23,6 +23,7 @@ enum intel_quirk_id {
>  	QUIRK_EDP_LIMIT_RATE_HBR2,
>  	QUIRK_DISABLE_EDP_PANEL_REPLAY,
>  	QUIRK_DISABLE_PSR2,
> +	QUIRK_DP_LINK_STATUS_UNRELIABLE,
>  };
>  
>  void intel_init_quirks(struct intel_display *display);

-- 
Jani Nikula, Intel
