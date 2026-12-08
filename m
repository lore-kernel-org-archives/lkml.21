Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721887;
	b=MMj5t/SXY0QZN6oSOlFakIMKFt56Ksbf5QeMtMmSCVfGqf7hYrSdPryN0dmllvV3p7D6
	 zQOk2sCTPGHs6yY/MH4GbkU+Y38xaWUUHHGx6uv8u1z30vOkRjQ1rxq+VqdTJIfn0GUsD
	 8hPbCZ8a1vFO2mIgdq+tNjYFfXFrdyh3oIGJ8Iq9qyxo13EpkLL3yZ3oMPINnFhnG+4pL
	 5lBleWY2gpky6Aae91xwm/CWl5TAY0fEvloGpgE6ljDueDBKOMpd1zvb7WrrdA3/ZXaiZ
	 8298mR0OlAOw/iXqpM4HlYIQeymaEoykzuLQjQIp0H1HMu1hNoghqfps6JtiojvCz4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721887;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=D2Ozo0QqZP5h5o40HIGQFHimiPlH/m7zB2QpVxqcWX0=;
	b=dwbWeuMvfOVevwd2Kao0rCmi+rA9BeaSPYVtvMTu0jU3SLAAauWAyxbExhWHfvZJ5MjK
	 ww5LIZuMGH7VW8zx9TgAOxbOdZxq3iLFHGiOei7wb22YXt5NQ7B75QVZg8XNRI33PgzJ2
	 DOw/4v2z1X6NDjfC8ylpaunSRHf91wePKXbLk4hwWgryeY9ZeXIW0Kvjc3DXJejoGLidH
	 TMH4mooh5C9/d6Tn2JyKXO2Cj06dqYCaP1w8NmIKGrIqR8koB0L7KxE+KCkzPEaZ0ws1z
	 mcTBiZ54AyH9hQQ+6lQ3WfOaAN8mS6DSjtnFMHj3jt9/IjJ2qj9TxOWlA7hqoKySktw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=amfoHgZ2;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01582606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01582606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=amfoHgZ2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 422E21A18FD;
	Tue,  8 Dec 2026 09:24:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0E4A760259;
	Tue,  8 Dec 2026 09:24:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D69AD11EA0A2C;
	Tue, 08 Dec 2026 10:24:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796721884; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=D2Ozo0QqZP5h5o40HIGQFHimiPlH/m7zB2QpVxqcWX0=;
	b=amfoHgZ20H9/HTzpO50z0+hGvWM9QEUDCY29ioqU+IJ9L2uigHkxf361daqcwG5yo9GzQY
	HwrJd6XTjrnUU3FzIKA+45dlCJc9XWNR123VSFo4vdjlv0FN1330w0Pu93uhl0Wg7BKdWT
	/+WYQ38z6t2h8CjcEfmHsle3gB8uo3lnuiaS0gWUGR4lhAa3i4LAO6VZ9MEUy9USUq5aC8
	figfeE1F6TzJifo2t0TxJ7go9iL/Cg6cMvmp4ATUjj11X/p80tY8/IBskCgBnaNON6P+oG
	0SCCMKJ0ycqQXApxR9PwFL9WD8y0wgNPKMLNez9/6eBL3I1nGz8AaG3FTF/EcA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>,  Neil Armstrong
 <neil.armstrong@linaro.org>,  Manivannan Sadhasivam <mani@kernel.org>,
  linux-phy@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: marvell: comphy: use PHY_MODE_USB_HOST/DEVICE
 instead of _SS variants
In-Reply-To: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>
	(Krishna Kurapati's message of "Sun, 06 Dec 2026 03:18:00 +0530")
References: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 10:24:41 +0100
Message-ID: <87qzfs86qu.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

On 06/12/2026 at 03:18:00 +0530, Krishna Kurapati <krishna.kurapati@oss.qualcomm.com> wrote:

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
> ---

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
