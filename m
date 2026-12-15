Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347847;
	b=FKo/2EKyUaSg5ljI5FPkKpfketzPCvGITLuz0B6W4PXvTv7farLosmUQ4BPCubDWHbyM
	 2QHXY+m1mxts/qnbDENJQ5aohMskuQTq7r8ZvTnOhNHVfM7RysgObLJdNlprfy75ytXJw
	 jmoS6bxSOOAgCwklk0DbCXZCvIPMUVzufruYkaRxk4nky+1SF9MzJew2ZU+VeS8wFgXPH
	 7A3p06T1uJllxXB/13O84vypMcxrFK7MXOxcyShwzevq7f963qIF8+WHtbin+aa4kcYzc
	 xMfq3SOrB9hs9zC+6vtiNU/Y/9jh2oqXbPRMZvPdTe1NBCov7Qt3DYyr3j0rqUyngIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
	b=CevKO10105qm8HbzU6PnuOO4SO4VRDpf87myF4qW/wFRpsUpEpt/dGLhvykSfjsmQ4Ym
	 v+FmefDwAqO17k2JYgC/YLRBO0wM38xBGgIgIK6mnrw8KEkjtqmA+nrqmQjgVcPQe+5RM
	 Xm59jK4RF4XrVSJrOzyRK/xeBxUMkqiF/0B0UQITvhv1HstYtdJhoZYorbHHc6gDkXSIb
	 gw6dDl4INEj9ydQBi/DCFJLnLLReIGzPhQncKYNR1zoo5ZrhdTgElzRcqHKm6dPm4KK2o
	 AjplqlFOBRLOh/wWJS0IsnOOffIcv0d6V42THTWQZLvLRDsqi4nD3KZPFrNMTrJSq7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj3iKQz7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BAB606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BAB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj3iKQz7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso8812465e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347846; x=1797952646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
        b=tj3iKQz77Rjr/iGPtH72VAi3MaHciGLhlkhkvVgwBM3j/xky1ec48ta90cKE51v4pK
         citrynSQ3Gwjbiw6KTbSl90AQsHlL2BikRfVVnyF0roLkY2cSYihDQ6Czr2V9ZUIlAaq
         CUmlq/qFsrMH6U8+NpVpgkgbEFQxjpTQZo/tQhD+IMzxGm99sbrVqbhvHtHKhMkQ1Gbg
         ep5qks7ioAgCSON8uQp8Diu/vkuvtLAfzG5GDYf6a041YDK5OaJcQUVMr+c5K4ikhnFr
         kn4fw3duvLq0yD75m9z2rFApDZHmhScFWMBF8obiXhCnM5nAMVBXrAEsebcQJ7bUcuI8
         Ci9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347846; x=1797952646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
        b=Kz0J7TGSCk5vqJcKYzyPoUdz+QOqS4QhhSJcoVISP6SBTDiQw0twuLQGIm2HxWkhJw
         wEZK8jnoUHtiyEXKpcgBYM5J1Y4HIcyCHedBQc9OERxerLL4gw+eCl40IfQrVV8BQ4jQ
         swd83EJfQCk5NY85MIrkzsvO0JyvVMRBTsqLgiiKNCRSZvPqQgt9akvNHrrDQIiy4egH
         ty3mFduDcQiuBNXzWxdFQs+fGJWJErLMGPbqbgbP/7YluSaQEEApuLl5VCHx6kWYOj6q
         JWglbKcSgOYJQDwWtxBwb9yE4JQFyY5gkbo4uYWtui64SKDATTRaQxAsFGyjnjOKYXb9
         QOEg==
X-Forwarded-Encrypted: i=1; AL+hErFdGyGgx/8h1psLW4da0YvVELAlwUyOboGTQRuCe+1l/PdU2Q5u5nUc2iOlIiG+TJRyRo2YQaJMs54IXsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg0vSLdtcZu5SLPrfRCx/Tsvy1BpyFyXu0gJN6nRBKzEENrMC9
	jannAfJvtGdqfVQU45xr2zeh3bwDRAttf07+5p2Y/o0++raEl+kdB6IK
X-Gm-Gg: AZFdTZeGK/F82tLJwsfB85LQ1eS5EhqG3r2IRdWTgGnIS6t9multBre4hO45CLN6F/t
	kqICH2EETUy8XFV2tEdCOoPqFi7HXaib4clBLyqL74q/TgsD90W7zwPaZ+2e4d/QD/3U6xBA1B3
	L2lT47CtHDLJMLSkMZSTAqkvkF5O0Gx//ayqtHPtabgQWtfjzdWoNA8lnv5D/6Yb1I0sHOEghOh
	lqMmRZjM0+t8FXhXC6s+TqTf/PWExoY+s83qCYqAQliLeSyUtoNUkhwYJBaSpZAnRRAUN5945DR
	E64nsfZTLf3SAaSB8sNjkX/OBt6JfHdUEyyW1gGIeuJGcUl/tOmYNkvOtfpu3t/h5MVMBwl4c6c
	rXrm4c9ADlTLv/FDBxBIQ+b5Jtj2NtJ9GIrIqeaZvygOgX+QhCSjsOI+zTEPKCwSh+/HiAb1W0a
	YPLJBlZKtVj+RNP7ULwRCDq5CEbdKLZkWqJLhdob5HCu1wp15o62332gT0rEXvC/0C7HqTOJft3
	D3xmmmdKykN4Upnu41v49pHLXD6GvsSs6LMpeM4lBwVyiQyFGDytgFvlhRii8ILWgj4fvmJPrje
	0WYyoDAh+32IjK8xttj6OVTtqq3C8h/u+vjXZiw8YmOOLG1+e+9mAKmr
X-Received: by 2002:a05:600c:3e17:b0:4bc:316f:8cb4 with SMTP id 5b1f17b1804b1-4bd8c4fbc79mr44673645e9.30.1797347845637;
        Tue, 15 Dec 2026 07:17:25 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm4624770f8f.10.2026.12.15.07.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:17:25 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue, 15 Dec 2026 16:17:23 +0100
Message-ID: <20261215151724.2641702-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com> <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andi,

> Sashiko's review here looks legit. Can you please check it?

Yes, it is. v5 of this patch will make i2c_imx_stop() wait for a
pending interrupt with synchronize_irq().

Mehmet
