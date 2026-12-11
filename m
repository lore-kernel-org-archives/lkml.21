Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000014;
	b=LaFrp7E+pRBXgOKHE/VCJgW4qf61RCQ8h84eD1zP7GEYa1Ci5VBMZYFlisiIGjPX4QB6
	 ErqV5UWQg2163mV5lNMDw/KHJnf4Bxl4dmjuTTy2GkmXt47yRQUlI1O6Cdf9ByrLn4A1L
	 IDHZ4hUt4x6pP1bQAzsSo8Ad1Aypm1rcvYwxcuSvG6pZpERItEu6ceX0UEVGK/8wxBvhl
	 Uxv8j+JuqGYuV6sEjNUHsWV7mzLz/iD775o7AXt1HgSzONlixRRREsahHneu9EkJQewWQ
	 UUaK5rmrSDZmCG0EssNX7rnk4rQsz6U3TrwDabeBIFOi+Rc+y3Fu2IQm07jS2UqvQcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000014;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=O7W59fPRA9IVczBhXDVrEyNcpVnZdkQBqZXcPHp+bxo=;
	b=CK8VzUeoR5AiPVENA1xS/j+A5a5KUOsHz3T7+vkIFVDLl++IXVvxSuWPQfzqxYVpHb7X
	 +BW4F/Mdhyxzc9B6StmwFPLRDFApJqVaxxtBoi0Hl7ysq5h4n9E/xC5mYsaMN7ygpjUcM
	 V62dKaPoN/Yg95m4P7f/MWZIgmflkSpF8bB2mVzFHVoZqlgFe9Ua5q4HmY3irG78aY/D8
	 KI8V0Agc+8t4nDwV/MG4GSzv3+VjDgYYIHMufbQ4Yv5hVBfSMVrUPVX9ndPq+9QhyEW8F
	 lbZCZCznVQcimay4vNtNssK8MreJ3zcEmlEfOp+ChHbSYBVOaG5smkYMsk9wWA9RibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S7hhKpQ0;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8787E606A31A;
	Fri, 11 Dec 2026 14:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8787E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S7hhKpQ0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797000013; x=1828536013;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=O7W59fPRA9IVczBhXDVrEyNcpVnZdkQBqZXcPHp+bxo=;
  b=S7hhKpQ0aQp8bAn75lU+LptIkjwmZWAVNBVxxhxUjuVKyUDH32FKdamD
   +1bLAJFGkZfps5s4SEzII4BlZ5dSz1FnLpbYmnQfovD1VFxJJcCUZ0wHE
   qu0mk+jgaAH1zCVO/XhauMzT0gR2jhWuRmz0A8o4UUUGUA0RT/6tQ5CWA
   GiiIjbuqskavQWrYaHBYwd6CJKFhpijCcrL4xDqhoxaXVnZ7wsXtxrLuk
   G3LjLx+CzBuylfr5k07dXyLhTOmLOk5S7OD8MkQZWrltWJjQ63GqWmL0h
   vQX3FRrhygZ+C0bRORDJ+m5e4oSg4wd0VuOU3ZttKbGxCXAhjqQpyn4xd
   g==;
X-CSE-ConnectionGUID: P034UoqyR3ut9I3Zzw99Xg==
X-CSE-MsgGUID: oP8tJzd+S9mHQ2R4CQrkNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6139487"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6139487"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:40:12 -0800
X-CSE-ConnectionGUID: k14ELh3PRoKVWUWELmFt6Q==
X-CSE-MsgGUID: 1nLDR1utSSW9VseMoAGmWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16435250"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:40:04 -0800
Date: Fri, 11 Dec 2026 16:40:02 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Tapas Rana <tapas.rana@oss.qualcomm.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
	abelvesa@kernel.org, krishna.kurapati@oss.qualcomm.com,
	sboyd@kernel.org, angelogioacchino.delregno@collabora.com,
	wesley.cheng@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
	Siva Rebbagondla <svr@qti.qualcomm.com>
Subject: Re: [PATCH] phy: qcom: eusb2-repeater: Enable babble timer on
 SMB2370 Barrington V2
Message-ID: <axwLQoSwsHkobBb3@ashevche-desk.local>
References: <20261211044541.473776-1-tapas.rana@oss.qualcomm.com>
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
In-Reply-To: <20261211044541.473776-1-tapas.rana@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 10:15:41AM +0530, Tapas Rana wrote:
> When an SMB2370 eUSB2 repeater runs in host mode, transient glitches on
> the USB 2.0 DP/DM lines - for example from ground bounce or supply
> disturbances when a charger is attached - can drive the bus into an
> invalid line state. Without any protection the repeater keeps forwarding
> this abnormal activity downstream, so an attached low-speed or
> full-speed device loses its connection and the port never recovers: the
> device is not re-enumerated and the link stays dead until the cable is
> re-plugged.
> 
> The repeater provides a babble timer to contain this. When LS/FS babble
> detection is enabled, the repeater stops repeating LS/FS bus activity
> that persists beyond the configured timeout instead of propagating it
> indefinitely, which lets the stalled port recover and the device
> re-enumerate. Enable it with an 800us timeout so that genuine LS/FS
> traffic is unaffected while a stuck line state is still caught quickly.
> 
> The babble timer must only be enabled in host mode. On Barrington V2 the
> hardware does not force the timer off in HS mode, so if LS/FS babble
> detection is left enabled while the port acts as an HS peripheral the
> host starts the HS chirp handshake but the link instead drops into
> suspend and enumeration fails. This breaks peripheral-mode use such as
> USB download and flashing, so BABBLE_TMR_LSFS_EN must never be set in HS
> peripheral mode. Later Barrington revisions gate the timer off in HS
> mode in hardware and need no such programming.
> 
> Read EUSB2_REVISION1 to detect Barrington V2, and only on V2 program the
> babble timer by USB role: enable it with an 800us timeout and LS/FS
> detection (0x0b) in host mode, and disable it (0x00) in any other mode.
> Leave the register untouched on other revisions and on other repeaters.

You sent two separate patches against this driver AFAIU.
Do they have any dependencies?

...

> +static int eusb2_repeater_set_babble_tmr(struct eusb2_repeater *rptr,
> +					 enum phy_mode mode)
> +{
> +	if (!rptr->has_babble_tmr)
> +		return 0;
> +
> +	return regmap_update_bits(rptr->regmap, EUSB2_BABBLE_TMR,
> +				  BABBLE_TMR_MASK,
> +				  mode == PHY_MODE_USB_HOST ?
> +				  BABBLE_TMR_HOST_VAL : 0);

We have regmap_assign_bits().

> +}

...

> +err_disable:
> +	regmap_write(regmap, EUSB2_EN_CTL1, 0);

Respectively, regmap_clear_bits().

> +	regulator_bulk_disable(rptr->cfg->num_vregs, rptr->vregs);
> +

...

> +		dev_dbg(dev, "eUSB2 revision 0x%02x, babble timer %s\n",
> +			rev, rptr->has_babble_tmr ? "present" : "absent");

Don't you want to add the string choice to string_choices.h?

-- 
With Best Regards,
Andy Shevchenko


