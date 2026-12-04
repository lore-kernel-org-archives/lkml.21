Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398208;
	b=gxx6vuftBuXKIYbxows2sCBDyGC1KGXxwYQ/jvmx4w1+/3KnswaFD37JNLGKg0DFwULr
	 +o/tH/1kPvVofPSR7sShB1XttzS2NRqmfP/oB3FnMlYTO3YWZ/qkEgkGEiA3jiQdUoyoV
	 RBaAaTJ3P/YTSlDstB8yr+aTIvrbOnd+LeJkFq/BB2gPcxc//AncSP8ndDQQr6nRvrr3K
	 zxvH9YCoKVOIlifADm5Z5PBmuQ1xH7sx//JmZVbd2X7Eo6dVnsPkm8yKvjW1vJgyuRa1G
	 4K9+C3oKYLAU4ExIcmS3nTD5vxrvAI28hiNXh2wtm9OVWn1WJWdCvxYne3BuXj7UniA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398208;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XrMoDg16vR8WV8uYNuCCW99FFkJsk3N2/EasROB8QcI=;
	b=lZ+cvaF1fgSKMoDaZzcbrOJbSB/jIlpjXY9wZJe2wTe4GzK33fEbYJAiW8i8I5jhLxzC
	 prY8CwYLmGQN+WN4B5yFCOJdRVEksWHwjmHhBHJ82fIMCmAlhQXIYKrJ+7m3O3008kq2Y
	 MFHA54l/e2DhuSneQ/kVdT2MgT8f7G67GlmeAIQHuUkklAvj+ZgcP0Sk9KQwh+xAiTZgp
	 1yCyLHYqikYNskoylm4mZgKbbxkFFU76ODzWry61nhJ/5KwQq+Ii7A5XLkcJj/Y8A1mVW
	 NP8TeARR8BWI5haKd2Fw7RBVJEaL/PDGoKT3D63Z0faf4fSwP7QFEMA/kQWOEHvehmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Og3x2yoH;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F198F606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F198F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Og3x2yoH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796398208; x=1827934208;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=XrMoDg16vR8WV8uYNuCCW99FFkJsk3N2/EasROB8QcI=;
  b=Og3x2yoHwTN9uqcjO7brcEXH2XLz4H0gsf+/AUzOpTuUHKx3sjSaCerq
   QjaBYhwk8jSMTRVJYyTsXgesVcG7P3fBYLYAmE4naKJM/bDF33fmhicGv
   MJGs7nNZ8KHQFW70kfwIZqneMghqiZP1itWoL8URukVUFXXE6washSbX0
   8G8/kvaFvO+qaJTxRCg2sfJsFLQTmqFoM636X4dIK4wikWcLhgiQPOr4k
   Y3uWxO3gAFuTOUUERWDcepfyaGlJRsBSCRqOmL/EmePZXUGqWwuNBJKGB
   WcF6KAcO5zamP6yreO+LXAEJkp33Fle1QMHfNddFJAV/oprBnPFo+QDO6
   w==;
X-CSE-ConnectionGUID: YY1XZZNnT9WCcSk0Io9uww==
X-CSE-MsgGUID: tWRyjj4qRvuscWHLAI5k1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5400414"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5400414"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 07:30:07 -0800
X-CSE-ConnectionGUID: dGMhLEUlQYizETw6+WIdnQ==
X-CSE-MsgGUID: e9+Ja3jvSE2hRIyhDoIXaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14130006"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.108.12]) ([10.125.108.12])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 07:30:07 -0800
Message-ID: <b7a73c94-07cc-47a8-9666-7bd028effde6@intel.com>
Date: Fri, 4 Dec 2026 07:30:06 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/boot/tboot: Fix off-by-one AP WFS wait count and
 timeout check
To: "Sun, Ning" <ning.sun@intel.com>, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 "H. Peter Anvin" <hpa@zytor.com>
Cc: Frederic Weisbecker <frederic@kernel.org>, "x86@kernel.org"
 <x86@kernel.org>,
 "tboot-devel@lists.sourceforge.net" <tboot-devel@lists.sourceforge.net>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <PH8PR11MB6878E3E31D150EF91A22B361874A2@PH8PR11MB6878.namprd11.prod.outlook.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <PH8PR11MB6878E3E31D150EF91A22B361874A2@PH8PR11MB6878.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 21:39, Sun, Ning wrote:
> In tboot_dying_cpu(), ap_wfs_count is incremented before checking
> whether this is the last secondary CPU going offline and calling
> tboot_wait_for_aps(). However, the currently dying CPU is still
> executing the hotplug teardown path and has not yet halted into
> Wait-For-SIPI (WFS) mode.
> 
> Consequently, tboot->num_in_wfs can only equal (ap_wfs_count - 1)
> at this point, causing tboot_wait_for_aps() to unconditionally busy-wait
> for the full AP_WAIT_TIMEOUT duration (1 second) and fail when
> offlining the final secondary CPU.
> 
> Furthermore, tboot_wait_for_aps() checks `if (timeout)` instead of
> `if (!timeout)` when logging a timeout warning-an inverted condition
> that was previously masked because the off-by-one bug always forced
> `timeout` down to zero.
> 
> Pass `atomic_read(&ap_wfs_count) - 1` to tboot_wait_for_aps() in
> tboot_dying_cpu() (while keeping ap_wfs_count incremented for the
> subsequent WFS transition), and fix the inverted timeout warning
> condition in tboot_wait_for_aps().
> 
> Tested on an Intel TXT platform with tboot 1.12.2 by offlining all
> secondary CPUs and verifying that no timeout warning occurs.

The changelog appears to have become rather contaminated with AI
detritus. Could you clean it up a bit please?

What is the end user visible effect of this bug and of the fix?

What's up with this fixes tag?

How long has this bug been there, how did you find it, and why do you
think it persisted so long?

Fixes: 5527c230f3d7 ("intel_txt: Intel(R) TXT and tboot kernel support")

linux.git$ git show 5527c230f3d7
fatal: ambiguous argument '5527c230f3d7': unknown revision or path ...

My tree has:

commit 3162534069597e34dd0ac9eb711be8dc23835ae7
Author: Joseph Cihula <joseph.cihula@intel.com>
Date:   Tue Jun 30 19:30:59 2009 -0700

    x86, intel_txt: Intel TXT boot support

but that doesn't match the SHA1 *or* the commit summary exactly.

What's up?
