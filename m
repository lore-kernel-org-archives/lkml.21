Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042717;
	b=aK6+d7CfnYtT2zBpNoZU2p3Y8Al/FCh+aMp0Z5Q0MZbEpp/o6MApr2oqY3vnXZbTCuQp
	 NnI7YNx6xFsw2hPn/zUSF4MLSfslAlfjz57GulRj4k3KEnxHSvFPKvQTcN8WsCmPgz+qp
	 W3ENoemdbFQmTgABFrVfF7m9jcGgGaITzE0/nfFM9I9rbubCmQBv0wlCVvzI1tnrbpApf
	 BuJEswbGLgVsjKj4Py3SzgHSRIFk3nIQJnUwoC0MwsZ/zFGQpgfrAa0NmAp7JIx8mlTKw
	 IzYEgpuPsBgcipo+Or3PDnWgUquCDbhyZbfYxrcR2xp7GiKf2zhqUVa1WVtC1OZhRuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042717;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=TRriIocoKmX85JJcTtmw1bCo2lRiujJAuFSh4xU7zIw=;
	b=NkbA3tffbAPelvRgEWZKSpixpHxOwJW0geSE6uZIaLveGWUvCa5/XONv6fz60VdYMQSo
	 MW12Y1dIuqoHNKt9PYy4FQLUfQ0yqDxOaICqFtSdEomuqVLFCVzrCsV/VG/5qlqvPiM8b
	 prfih+6PjPkuEXrlXLf/RC3C0gP5y8gTGNf/AGu17u7HADcz49OcQm06nOiHUPy7j3RIs
	 TAhX+SnhoU+I1spQ3AWtQsN55eQPpeUDR2igQTDEq51h/IYiGviCNCbeXTE/tByODiBF2
	 tnow4mZtmHd5ZGCxH35uno361jmTz+JNp3CLVSjkxcFWENU2u1otettntxTX6yXIc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWAotUvR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E77E606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWAotUvR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157511F000D9;
	Wed, 23 Dec 2026 16:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042717;
	bh=TRriIocoKmX85JJcTtmw1bCo2lRiujJAuFSh4xU7zIw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VWAotUvRv6hqKL52OYBXN3e7ETn9WyutEiX5XMazxi0IJ7+9qO4+tH3weXJXRAqaq
	 RUx3KyF4BGNRAIayLUdSOqVnGcB76nWWYAQOppWOzkwaxWSu3dt87VTRFZWGBS+NWi
	 SXFmyqbSDae2E59tetjIdn4F8k38JeO7+Vxy/fdeb1fzSjb3q3k+12+qrW0wTNwB6U
	 CzIfWT0egwDuO/rnxE0I8AXqn1yRNiWJkalARfeffYUHNUA1b3pCgkPPNZlL/4w8uZ
	 YY7FEqCR6hhgO4uJSmC+v7bq9cRGOKqQCmMS/UyfdPvCQnpRsfXEWqKJ7KZ/TFLcc3
	 0sDfQ04shQ/CA==
Date: Wed, 23 Dec 2026 21:48:29 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Xia Yan <yanxia@cmss.chinamobile.com>
Cc: vkoul@kernel.org, linux-phy@lists.infradead.org, 
	neil.armstrong@linaro.org, heiko@sntech.de, p.zabel@pengutronix.de, ayaka@soulik.info, 
	kishon@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, yana06070@163.com, 
	sebastian.reichel@collabora.com
Subject: Re: [PATCH v3] phy: rockchip-usb: fix reset control leak
Message-ID: <ayv0Tl-22gRC86c0@debian>
References: <20261202073210.a9da63275a6d9eff.patch@cmss.chinamobile.com>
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
In-Reply-To: <20261202073210.a9da63275a6d9eff.patch@cmss.chinamobile.com>

On Wed, Dec 02, 2026 at 03:32:10PM +0800, Xia Yan wrote:
> rockchip_usb_phy_init() acquires a reset control from each PHY child
> node but never releases it on probe failure or driver detach.
> 
> The leaked exclusive control prevents a later probe from acquiring
> the same reset. Since lookup errors are converted to NULL, subsequent
> PHY reset calls silently skip the hardware reset.
> 
> Move the lookup after devm_phy_create() and use
> devm_reset_control_get_exclusive() with the PHY device. Its firmware
> node is the original PHY child node,
> so this keeps the lookup on the same node and releases the control
> when the PHY device is released. Keep the existing handling of lookup
> errors.
> 
> Found during review of reset-control lifetimes.
> 
> Build-tested the driver object directly on x86_64 with W=1 and reset
> support enabled. No ARM or hardware testing.
> 
> Fixes: 0f74ab59ce87 ("phy: rockchip-usb: use rockchip_usb_phy_reset to reset phy during wakeup")
> Signed-off-by: Xia Yan <yanxia@cmss.chinamobile.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
