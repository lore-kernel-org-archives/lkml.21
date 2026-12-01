Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112865;
	b=QyW0Hax78aaOu8CeOFJpc9FZu/gXvoBvzV42c6rS6u67RUqHiCvRsRxFme1RqeqDxd4m
	 C0eoY2fD4KXlSmFsiMISBQgltYZ1ut4NSg4VgjLHWHBXt7X/7xqNEalY3++zgBiWVO+B4
	 EzslP9Qv9pey6pKDEI2XqLjeFhc/0DLKyLfnUa9qhxQqJnaiUacbxgQhTabFGRy16vxN/
	 tm/gex2dJC30Hfhh8KJHL/oeb2Qwnuu+17+wl8U1qWDU6JQrvylHIF9B/6u8xRClZGGkI
	 2tfqPt/uc3IssWsKVzm8uEiyBEioUqDcyp1GOg1GA8P3g7f19JAUxpO5Q4GVqTrxSjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112865;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=qffwCnGGOjugJrygI28e+mSG5/BCANt4GY/Yo0Y7+WQ=;
	b=kvf5/m4U0ZuxwWoW0CADYw9/23t0VTrHtilj7ehbSTxQdjDtW0gA5OwTszxbCNvOsItB
	 tRpOB5lQ/7WgQrJsfPKtQmkZIWZKVXOrV2CZGxv1Pj3VItq01Gc8A+l6uriEWnsC+MFFw
	 nqzABjZbA4Xw4TnE+JtYzNqOvMKo/uRmPOAd2Yqgtp0OrrHUuY7/gWsz3yNGcCU4ncrkV
	 L9k3gGbe72MDRRqUwqz1Dz1xKmgnAsRilfLbrV+MjyI7/zIGB8Q+K2rhc6BDvNLy8/fTc
	 aGeKvG595dm2W3gA2c9t893leSI+LE94I16OK5SaJ+4Dw0vkVeIdT7ambFg5vCTOVig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=AAc1QqwN;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D7E606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D7E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=AAc1QqwN
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EFC041A1878;
	Tue,  1 Dec 2026 08:14:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B852F603CB;
	Tue,  1 Dec 2026 08:14:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4F31311EA07AF;
	Tue, 01 Dec 2026 09:14:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796112861; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qffwCnGGOjugJrygI28e+mSG5/BCANt4GY/Yo0Y7+WQ=;
	b=AAc1QqwNAUvp08Xmpz68Jj/N7TbBYen5UGqfZMvCeceO4kGpBTmQzzN94OoVV5seiXh2L0
	x3cvmDr+W9kkkgFF7yUE6bGVvdR6jg912ut/8xTgXqdjD7fN5O7VGu0o7T5sv3SPEU8SFg
	UoD4E+j+kyWQ3/EPaTDg4mn0QFcoMVqsyS4Xzp7oFzbaxw8IDuitmmxP5qK/1YHksMVPhM
	HT0Ch6+7SWTXzXuKcHwEk6KuImA9vwZeljJQtDwP/TjplGvQl4njkTe0Yfieo2A1NDsYod
	adB3r8AvPNm1iX4j5HZJ4cNVDitKthN1veyr0UeJTB+lAsRpkjYhgY3aMgVM5Q==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 09:14:12 +0100
Message-Id: <DN98V9LZ8UM9.1R3Z3BMO802WA@bootlin.com>
Subject: Re: [PATCH v3] drm/bridge: analogix_dp: Drop dead error check for
 analogix_dp_init_analog_func()
Cc: <Laurent.pinchart@ideasonboard.com>, <jonas@kwiboo.se>,
 <jernej.skrabec@gmail.com>, <luca.ceresoli@bootlin.com>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
To: "Xiangwu Lai" <laixiangwu@cmss.chinamobile.com>,
 <andrzej.hajda@intel.com>, <neil.armstrong@linaro.org>, <rfoss@kernel.org>,
 <maarten.lankhorst@linux.intel.com>, <mripard@kernel.org>,
 <tzimmermann@suse.de>, <airlied@gmail.com>, <simona@ffwll.ch>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261111094845.1673-1-laixiangwu@cmss.chinamobile.com>
In-Reply-To: <20261111094845.1673-1-laixiangwu@cmss.chinamobile.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed Nov 11, 2026 at 10:48 AM CET, Xiangwu Lai wrote:
> analogix_dp_init_analog_func() cannot fail: since commit 917c8d192ba6ad
> ("drm/bridge: analogix_dp: don't wait for PLL lock too early") removed
> the PLL lock polling loop, the function only performs register writes
> and always returns 0.  The error check on its return value in
> analogix_dp_set_bridge() is therefore dead code.
>
> Drop the dead check and make the function void.
>
> Signed-off-by: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
