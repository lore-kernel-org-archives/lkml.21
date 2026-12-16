Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426146;
	b=F3KOOBJ8OZi/x/U/6V1fEwuGYUPm0AF0N5bQGEDe5GCuGgkUCqE+r/MP4nUwc5eH6tUt
	 QdwnYG0ExbaKZWrokJLECj7uHDimImyFg0A3uvuM8tE/ye+vvxtBHuFyzB8iAfcXOOZOS
	 0TItbL6gHQgKrCL1SMIT5NtAKEPv/TRDhptU9TCv3DOEVZE42yVE7vxy1hgn+VMMUwcSU
	 wXKt+Q7Kr4u5moa+cxBgm3+n5oyqsl/NmR/YR0i6V143/1PUYDEJJxJQoukLT2Hjn4ZNO
	 ttZyeYlBSigu00Ovf+mxhE/RiSX+ImVACRRoW6Q8tWBlXA+DFZ/sC1rvQ09+JD0Y5Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426146;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LcZgCFaGiOV+dR5Dr4dtewHNOOZT+pqOfhZgB/hBwbs=;
	b=dcl+2wx7gpDrjnxyoqceAw9CRnmIuCf9G/tNJqTjmEDpJU4/zfuHgS8Tbed+hWqH8CqF
	 3M9HDNVCWNqw05r1OZJ9iScsWQmrys7sRPLHcz7coSURfqnPl8wd5OfkNK9ZuEv3vLsdk
	 wTkA9v4C9zJYtC/Q++Q5Yt9XIoISl3Z4CTKajHZhesxQ/mRRko0obibJobozONE3fqucA
	 eGZX2AAigsESXoAF3l1naH/Ee1mZXlLzUCEwq3SwOgvWQ5OkBbIsCw5Xi8doITROKPM9a
	 0gPIv65EqXjIAjEn8BSc1xnOxWH6Wip13m9Fijku0u515ZeF50uvebcAeqzW1KtlVkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBthBjce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27A6606A31D;
	Wed, 16 Dec 2026 13:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBthBjce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85D4E1F00936;
	Wed, 16 Dec 2026 13:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426145;
	bh=LcZgCFaGiOV+dR5Dr4dtewHNOOZT+pqOfhZgB/hBwbs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eBthBjceNwam39u+TwPIVSCOWiYU1rg/3dfKl2EL+3fOFxrEAaThSlTREUsZNGW/i
	 zxqMwz9xnLGfoAUKj9Lfrp07pgQL3BYsLW/kj3a55V5RjswCE31s+MixJ5osDsPSeD
	 lQA25GrL2Vd/kZe1Bz4vStFwh5pyf7TxayVNHtj5iY658lCjksEjiV+jqVDdsz7wEI
	 Pa2tnEZKzlyL0XNBs43tIFokTnxXWSGIkNJaYEudrn1OxcFC47yBDp2tFO5dmWp4j3
	 hOK7ErpjQL5Fwuifhpdcgxlf4X5CE86Ri6nxpPhdwpUZcT7cIMQL+p1r94+HcSueLj
	 YvmTnYtOWO1tQ==
Date: Wed, 16 Dec 2026 13:02:21 +0000
From: Lee Jones <lee@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v2 0/6] mfd: max8907: for Lee
Message-ID: <20261216130221.GN87716@kernel.org>
References: <20261209180645.22996-1-clamor95@gmail.com>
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
In-Reply-To: <20261209180645.22996-1-clamor95@gmail.com>

On Wed, 09 Dec 2026, Svyatoslav Ryhel wrote:

> These are all MFD related patches collected from my MAX8907 related
> patchsets.
> 
> ---
> Changes in v2:
> - rebased on top of 15908e5a31434
>   (tag: next-20261209, next/master, next/HEAD)
>   "Add linux-next specific files for 20261209"
> ---
> 
> Svyatoslav Ryhel (6):
>   mfd: max8907: Remove platform_data based probing
>   mfd: max8907: Switch to resource-managed versions of helpers
>   mfd: max8907: Convert to use device managed poweroff handler
>   mfd: max8907: Add restart handler
>   mfd: max8907: Add ADC client support
>   mfd: max8907: Add ADC cell
> 
>  drivers/mfd/max8907.c                 | 243 +++++++++++++++-----------
>  drivers/regulator/max8907-regulator.c |   8 +-
>  include/linux/mfd/max8907.h           |  57 +++++-
>  3 files changed, 193 insertions(+), 115 deletions(-)

I'll take after the next merge-window.

-- 
Lee Jones
