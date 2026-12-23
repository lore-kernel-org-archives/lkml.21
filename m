Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044797;
	b=Had/jgamEG2t6ccdKx03X2XYptvrR6/eFn5uLYS1V8KSPo3ijhS+7c/G5WekNXXXXWIB
	 kReKmps4HWCWHWXseyyHwQzWfa0vrx343VkrcSbRzqavJnsJE5SlT87stVJQ2PdVM+dXD
	 ZbfHmsDdSl+rzv9gf/Qvpr544EABndAarQNVVJBprFXMPjEEXJWoms+NWxkreGe5rag+u
	 igmCpqLXNrwZZcbs4USyvEHGKuyIQOL2ZXjXUSEgIPbZbCy1G7wm84BX19XuWw2tef4bT
	 qcZA/it4zW8ortktE2jbQ0WNsrOdhiDELyE63Wujf38ovgabmkwT6IlbmZhAjdnPJ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044797;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=s6/jvqbk5x1I8TkxvVtFxR50pYG/1cXvD+wBKMyQ3P8=;
	b=JLJu7Zj3rv4dCFKlc6VLqqxEVuFI/PX6tWh2Qp+/lrMjJCQd7v6nnJ69mMzvOIr9JW3h
	 gKKmdVoC9/552e2CEDABBcjuwYq8PT2DnaZnh6WdwIzZ6JNCXX2X4B4OYhB3oZB045TDD
	 dpneWKMK8f3Uu0Js1ymHih4lWXMGDMKQWYC93dGf4I7ohYGSWUHiQ34CS4GrByNzkzktr
	 3e+wN6eXfshYR0tXgHSKqFhk2Rb9P+pvkQ//Pjn3e3lFLFWOVH5TF7y8Y0pqVC580Z09m
	 RavbzL/gbIQBOMieT9yMi5lEl0yIMLaaPKyuaLS4xHibJJCHz2iVCOo1LMZTBuPLiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nz4aXIdZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46396606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nz4aXIdZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9379F1F000D9;
	Wed, 23 Dec 2026 16:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044796;
	bh=s6/jvqbk5x1I8TkxvVtFxR50pYG/1cXvD+wBKMyQ3P8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nz4aXIdZ/CTQD1wxbYntPQWdcjeNp0y7zEWomV26VGhuTaPe54rRDNdnWCsXs+9Rp
	 QWpBJcyN4/O2wFb5KQkbIB5jHL7ZW4JBKxTduMzxZyS+mnNrNiTNWv3ZvHMvnR82zZ
	 sI12ufPAt/CpaCXNh21aoV8eikgA4XcGlo3worMHEgKIITR+I3u59QwOUK+eM37fTG
	 XLt7aq6bc0XZj1PQwtTGT4Y5SZiIRU4dYQhhcznzUSwo2UHy2vwYoXMfqRfHlRJhzs
	 oREZdu84GeHCuycAOQVcPkBEOIVLydVnlkTSeTYZ6q7rMrFNSWMdK7KjONGNVJ3uL2
	 0FgFtNGNxuorQ==
Date: Wed, 23 Dec 2026 22:23:10 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: marvell: comphy: use PHY_MODE_USB_HOST/DEVICE
 instead of _SS variants
Message-ID: <ayv8MXlbyGlLOawz@debian>
References: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>

On Sun, Dec 06, 2026 at 03:18:00AM +0530, Krishna Kurapati wrote:
> Both the A3700 and CP110 comphy drivers used PHY_MODE_USB_HOST_SS and
> PHY_MODE_USB_DEVICE_SS in their lane configuration tables and dispatch
> switches. These _SS (SuperSpeed) variants were used purely as structural
> markers meaning 'this comphy lane carries USB3', but the USB3-vs-USB2
> distinction is already conveyed through a separate mechanism in each
> driver:
> 
>   - CP110: the firmware mode field (COMPHY_FW_MODE_USB3H /
>     COMPHY_FW_MODE_USB3D) in the same configuration table row tells
>     firmware the lane is USB3.
>   - A3700: the lane hardware is inherently USB3; USB2 is handled by a
>     separate UTMI PHY driver.
> 
> The USB controllers on these platforms are XHCI-based (marvell,armada-
> 3700-xhci / marvell,armada-8k-xhci / generic-xhci). The generic HCD layer
> in usb_add_hcd() (drivers/usb/core/hcd.c) first attempts phy_set_mode
> (PHY_MODE_USB_HOST_SS), and if that fails it falls back to phy_set_mode
> (PHY_MODE_USB_HOST).  After this change the _SS call returns -EINVAL and
> the fallback to PHY_MODE_USB_HOST succeeds, so there is no functional
> regression.
> 
> PHY_MODE_USB_DEVICE_SS was never called by any upstream consumer for
> these PHYs: the XHCI host controller only sets host-mode, and there is
> no gadget/device-mode caller that uses the comphy _SS variant.
> 
> As a prerequisite to removing the eight speed-suffixed enum phy modes:
> PHY_MODE_USB_{HOST,DEVICE}_{LS,FS,HS,SS} in favour of communicating link
> speed through phy_configure(), remove the dead _SS arms here.
> 
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
