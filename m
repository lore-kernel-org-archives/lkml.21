Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538259;
	b=rY8JBSlGTC2gfNN2hVNltioQwOAOWZI+Z/NyiYIInspoVHun5y7NNGmsuaCzAU9Co+xK
	 xadIJk+bF8XqaED5uVGkw+J9N3l/zvUUFrpzCunMmeadGhb+ypuVrYcnxp7OX1UOgWOSt
	 x8ELUXqqVlkHXJu0NMMibdmi/SdLYuXGUyvaNk/syxoYIF+IT5uO7CBUOeDaxlg7vP5zA
	 07kQ+28PCCffBlPIz5V1ePwp+Og7l21TEMvyFAIEjOdTGcojYz+Inhezz4f37xxZ2PypJ
	 GTx9imVzd0kY8HLEX5h9wYzE4ftdUQR6jkjYrpwh3FAF8vxv6vu3q4FrM7bSB2X3RWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538259;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=nLzPzEuFaVidT3a707oqXbIx7bVefcvidDlyOmXxseI=;
	b=PJiiMcJ67rxjRJB7Yyf//k/WoRmu7oqhF9Hifvehwi84CMVrc8WqBQ+KxzVcU9IIyzWU
	 Sw/jCf2Bk/JGR1K5o0HxDXonQXnOktigoKa26rQQAZPLPK3MVfKQjHBEgB5wMmfA906tp
	 5rW6Aou7BiCI/S57y0Q+qzkr6GiRIU0UzZxp6CHfmSE3j4XfmusWLptwLJX0CHeye+xpM
	 h+YyQ1+POHRBQtBG78otvSA51HFtl5VxOHHrsA6ipaCGeDh54jmif7qTf5XQEWJS5I9+q
	 NeB7iR8FHJ4pNZxh0J6A/UQvsOtIiDK7zM/8bvDHoD9xw1Xu23vphSATGoKvAbVnacw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PTFXQ93G;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1845D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1845D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PTFXQ93G
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A9090C17B7A;
	Tue, 29 Dec 2026 09:57:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 46E7E60772;
	Tue, 29 Dec 2026 09:57:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6A12A11550051;
	Tue, 29 Dec 2026 10:57:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798538255; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nLzPzEuFaVidT3a707oqXbIx7bVefcvidDlyOmXxseI=;
	b=PTFXQ93GYKbvNaAsEdt8R6Vgee/bDvJd60fRfm6svv8mqEUeLfUA8INi++jkJ0i4vk6uVo
	G1O0HDGLHnZTewhZgf8L4kyn+fS1xEPM/ZY+PQchmRfAWlRp1TwzMdYO3qUml4PljLioEd
	w05Wi8RhvY6TG0Angml9UyOs0PK1u1JqUV/Q2Dk11MWZElh74WcQa88W8Z2kC5b6OOG5wr
	RoiSHSgpcid2iapt+UCqb06cKGKKM58ysk4jZW/jYDagcmEHNFCgaQt1PiBo1RJUMTyn7Q
	sXXb7512Ah/NfI91KEvqqOH0n4J39lumg3y0ctL+qPHR+UpUc7wigzRnw1Z+vw==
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
Date: Tue, 29 Dec 2026 10:57:28 +0100
Message-Id: <DNX4LL453RUB.1ZVM9P9WPUATI@bootlin.com>
To: "Dominique Belhachemi" <domibel@debian.org>, "Andy Yan"
 <andyshrk@163.com>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Dmitry
 Baryshkov" <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>,
 "Robert Foss" <rfoss@kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v2] drm/bridge: inno-hdmi: reset DDC segment pointer per
 I2C transfer
Cc: "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Michal Wilczynski"
 <m.wilczynski@samsung.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261214202652.12746-1-domibel@debian.org>
In-Reply-To: <20261214202652.12746-1-domibel@debian.org>
X-Last-TLS-Session-Version: TLSv1.3

On Mon Dec 14, 2026 at 9:26 PM CET, Dominique Belhachemi wrote:
> The segment_addr and ddc_addr fields need to be reset per I2C transfer
> to avoid stale values. The reset wasn't required on simple displays with
> only one segment, but modern displays with two or more segments end up
> with corrupt EDIDs.
>
> This was found on a StarFive VisionFive 2 SBC.
>
> Signed-off-by: Dominique Belhachemi <domibel@debian.org>
> Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
