Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000088;
	b=kUKfdiPjT2Wlbt0wCMRKG9vbnmZaaYvNdTfT7DclwzIaqJgmfoSvYzJqLm6M+gbVpI9K
	 6uEPVeYtQslpwiPwZ6Xionxt+7GM/OMsJ5TN3ZB44zBNoNhLxKof4zxLTAMc6ew31egvN
	 QSdbMtoxVQzIqJsJxCFeIyv+OAhsMdbZXzpV0fz2DkYWOm8Qh55yEHeUhislcJQaEKcCw
	 t0r4AQi331E2ms9xzCFsWVXDp2cS5beFJHpd3l9HE/+FHTejjDOkx/yF+sC7wgbwfk4A3
	 voKEct+rO+o5bgqSryePx9BxmrXRYi2MtGPgcdKAK80Q5aRqPV49ROOfHlg6OFQ5OYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000088;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=UeCXbtubBdYmISVyFE+MUzkNbREDfq463f1HMP3TctI=;
	b=0GOYdIT1ZsxbV5laZx4Nlk1JfHLSMg6ogK9p6sCvLtrsTvBlvhkHhTIPy6a92pjQXdAr
	 vZTYtiMQiMjg2iuwwpn4ygltYPzRrxYTjQDa3B/UU+yf0RAh0iBTcjjNC7Wm68fFs6+in
	 LoKxJs3XAVeoW5SyK6J7Hs6Zbit0EQK2hikCRqqxNw9cXoARXAoRglhQ4udiKADJmVPUn
	 20XjPvH3JAo/zWtq672yPTu+tsUNJKxMKRZ5fOvB+g7WCV3ZXpoHPCGJZ9nQm/1T1Pc4g
	 YebSL8RchXrkHQOB2eGYa5FTs4f2yC5aGwz/2D1wbI+bbsSWbDW4TIup+91qkfJl9Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OZ0PyqjR;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66BC606A31A;
	Fri, 11 Dec 2026 14:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D66BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OZ0PyqjR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797000088; x=1828536088;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UeCXbtubBdYmISVyFE+MUzkNbREDfq463f1HMP3TctI=;
  b=OZ0PyqjRFa5HW62lRGOaF3V3ylaZz1/ePoeVaiiRY7Maq/o/vZ0mEF7U
   f9+/ilbAvKxoHHR42v+sdjxchGomTs2puIyxPz5FK3olv7eXrwXyypoq4
   M+Q75NRCVXEiFme75P0om3m3omc3zyjqCZeQBnu59dDRcay/V/ycXRqJN
   OAM0VBM6nTOWoDRc6HK4BlBoL+oQf18VDzpAQHWmIWG+zkIbHv9oXLfKw
   CMEAVlVe1rcwILHo2lDvU2+I55ByrZ0ZaUHkI/yoza658NYlkp3XhyZpc
   Crrk1BiUZzsHzU5Q0ADZ57I1nPuNq+s4o+88vXJ36UpYEMJ00b5B5ggvw
   Q==;
X-CSE-ConnectionGUID: u22I9i2xQfygbvwtM9lZhA==
X-CSE-MsgGUID: QHMnxp40SaOb6hmNp16Cnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5927317"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5927317"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:41:28 -0800
X-CSE-ConnectionGUID: i4cDZEB2QN6tKujpqYf6gw==
X-CSE-MsgGUID: 0msiWwCxSjm1ff/kAMkiLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15661397"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:41:25 -0800
Date: Fri, 11 Dec 2026 16:41:22 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Tapas Rana <tapas.rana@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: qcom: eusb2-repeater: reset the repeater and
 program host CM.Lx at init
Message-ID: <axwLkrceSW5FOavj@ashevche-desk.local>
References: <20261211065220.590630-1-tapas.rana@oss.qualcomm.com>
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
In-Reply-To: <20261211065220.590630-1-tapas.rana@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 12:22:20PM +0530, Tapas Rana wrote:
> The repeater init assumes the hardware powers up in a clean state and
> that the host-mode CM.Lx programming can wait until the first
> set_mode() call. Neither holds for a device that is already attached
> when the system boots.
> 
> The bootloader leaves the repeater enabled, and its supplies are shared
> and always on, so the repeater survives a warm reboot still holding the
> link state it had before. Unlike the PTN3222, this repeater has no reset
> line the driver can pulse, so a device attached across the reboot keeps
> the repeater wedged in its previous state and never re-enumerates. Force
> a clean state by toggling EUSB2_EN_CTL1 off and back on at the start of
> init, before the PHY re-initialises the eUSB2 link.
> 
> The host-mode CM.Lx programming is only done from
> set_mode(PHY_MODE_USB_HOST), which the USB stack invokes after xHCI has
> already powered the port. For a device attached at boot that is too
> late: the repeater has entered an Lx state and CM.Lx is then prohibited
> per the eUSB2 spec, so the programming never takes effect. Perform it
> during init as well, so it is in place before the PHY and controller
> come up; set_mode(PHY_MODE_USB_DEVICE) still clears it for peripheral
> operation.
> 
> While here, widen the RPTR_OK poll timeout from 5us to 1000us. The
> 5us timeout was smaller than the 10us poll interval, so the status
> register was effectively read only once; a device that is slightly slow
> to report ready could spuriously trip the "initialization timed-out"
> path.


Seems like AI generated stuff (previous patch has same issue).
Please, reword the commit messages to the point.

...

> +	regmap_write(regmap, EUSB2_EN_CTL1, 0);
> +	usleep_range(100, 200);

fsleep()

>  	regmap_write(regmap, EUSB2_EN_CTL1, EUSB2_RPTR_EN);

-- 
With Best Regards,
Andy Shevchenko


