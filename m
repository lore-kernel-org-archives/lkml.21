Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264299;
	b=5q4I8mNbt+6QiBDF3ru1n5LGhWy4/Xj9tepioHCVsaqGzx2O4rE6sCdv4QZt9BvPKtdf
	 ymCJQ0axZcorT3/JuSAUtcsUA6E0tC7mF2PcAVB5uC+Pxn9GZwoH6UGSnbvUp6a+zJhwi
	 nvjO1h2xpxnrOjZF9Y4hvERjEwp1vOA/wzL+Y/wHYzuidSGElZPyu6qbrvw6WeotT5rkw
	 /VyVuNo1Oh8kY9LXTytJOMScVKamKYzrEWn+qX6u27FJ1mm0urqFIDa0r9mXAGYU4b1wj
	 hsi/SRxy98jhdcCuc2SVql+3Cd7xv4smqgPHkX61Ce/tNXaJee7gDsacqAwGCwaaTYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264299;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=CB9GMhKPHVETMnVGYA/Y+IRPc/EJPHTl09EaOQ5OML0=;
	b=MSAAvjMK+c8IW2dwBklqc7S/4daQ5rXBTIFW5Caw6AYdDwK9XRZrpvjj9FOCcBckE2DI
	 qsEH6LXI/fNy7eHncmQbggDJgRJs+XoxhVYuhemQ61cgHKnZTB3BrFwgXxnxcyhRyMQub
	 iJoivzYMImo9l1+ZS3G5qYzKS+wo6hIWKw2atRszX19lXd6w6IXQQ/Nv7g1U7APF5Z0yJ
	 Qzfl5+xOEZRS9mxs5mYgaIlfXKzca9f8H8Dl9BHnrYH1NF3WBUD9awR/KaX2cT2w6kkhz
	 K1nlEmMq3mdg2iwXO5R3w4Tbof+dRXPgskZQ/BVGjtgBarFZE+d0093Dui/S1kDUBBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZgmG3Xx4;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC9E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZgmG3Xx4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CCA5FC0A2BA;
	Mon, 14 Dec 2026 16:05:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7020760223;
	Mon, 14 Dec 2026 16:04:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E2887103C1B8B;
	Mon, 14 Dec 2026 17:04:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797264291; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CB9GMhKPHVETMnVGYA/Y+IRPc/EJPHTl09EaOQ5OML0=;
	b=ZgmG3Xx4HLNkNLNYEXB6LqHRIjXjunEJ6/ldp2oB4Fnsqg8VN33zmM/qH9n33zdpT1hbl5
	/qRFJzUMqh+N5qB+i4A3/KmP+typyKAZxLg9nZ/a+7oAZrVamnlfq/ZTtKgYMsYzbsVcx4
	CMQtVJN66GeNyBkIMIRr2vAHav4bo/IKBZVySMw1Sc10Ui2IksAg0GmDYflnLDvPjOlaEw
	bnVo5kZsToJofOHVY+ouQgwI6Ho2eWSudhx/H7bdDsq0XypwpnU4Fu1kp7Fx4gyBh2UYiT
	qRQFTBP/SH5zwN3smV2rJOs7jgGrujcVdXEcI+kcpsjaaINOMgbPGXFcCv55SQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Heiko Stuebner <heiko@sntech.de>, Damon Ding <damon.ding@rock-chips.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Andy Yan <andyshrk@163.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>
In-Reply-To: <20261130094346.1776736-1-damon.ding@rock-chips.com>
References: <20261130094346.1776736-1-damon.ding@rock-chips.com>
Subject: Re: [PATCH v1] drm/bridge: analogix_dp: Drop the redundant
 plat_data NULL checks
Message-Id: <179726427760.265303.6101639863784816913.b4-ty@b4>
Date: Mon, 14 Dec 2026 17:04:37 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3


On Mon, 30 Nov 2026 17:43:46 +0800, Damon Ding wrote:
> The &analogix_dp_device.plat_data is always set by analogix_dp_probe(),
> which rejects a NULL pointer, and both platform drivers pass a pointer
> to an embedded struct member. The checks are therefore redundant.

Applied, thanks!

[1/1] drm/bridge: analogix_dp: Drop the redundant plat_data NULL checks
      commit: 4838cc2c41b5490b9c4e53fadba28fd946097495

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


