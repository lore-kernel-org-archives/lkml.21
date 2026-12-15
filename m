Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328537;
	b=l2Z71RHG2F3SFXgos1g6qSiL2V1Zdq4JMxLsre8lzWX9AM3wdP1LD/UhD7fGk+kXCcqx
	 pll5OkS8ChPvJksfGFheEcCBnnVTN0FGKLxfWyEkhBlVSy72t/Y4NVxgBAaNu1o8zMexv
	 AXmWIHK1dUIFl0UHTB3IrxqmSZVOIO5IGQsqsOUu4XeOTzx9Au4uagMagJNw7nOE/5C+c
	 EDID/PSJ/L2rDQxuEUwQnjYVgfgpePxticUVE8XhkRwVqpLcfT+BaHHCMriV6s9IfbIcU
	 AXcArAPzN2Gxf7tmr0x5IavRWqwMY6mxJyzfaY1/Tgq3ADL0HPZROvvShW7a2BYKMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328537;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=zX6WbciQ260amNLVVFOCqxNUzhuCaRIZ3SNw1FPivnE=;
	b=4jBpKp/czInBoaoGCeZx8bI6v4565FqNWQQeQ54p5B9naUk4aQQDSNHYpqMOKBdriZuM
	 WRalw6Yp3IosKu3GM1ECxnw5Wcvpr5OoXGh0gT1wc3iv+29dcYx8YAwqoQ7VXOVs5W7jP
	 BU231AW+MCaWuxQvXAgExc8C88NN54abBjMCtQFNXaLmXUPbf6we4ABOTnRk0W03PPC+5
	 ZGa1WTGrLx5W4e27j7Mj+YVxsUuucups2gcuzLdtytgroMQFfMEo747HVcLSUlVtilZRk
	 Hk4EdJe34QkwUCzTANfi0ufj1FyORI7HLB57HVjrWwebm2/cn+MSDJVdf/hpkDf5+Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G7iVYdo+;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30FB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G7iVYdo+
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 004E61A1AB6;
	Tue, 15 Dec 2026 09:55:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BE3A160080;
	Tue, 15 Dec 2026 09:55:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C9FE103C1C3A;
	Tue, 15 Dec 2026 10:55:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328533; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zX6WbciQ260amNLVVFOCqxNUzhuCaRIZ3SNw1FPivnE=;
	b=G7iVYdo+cpN8oKhFfXvtD5tA13g4TjA0pC41tzbQaiG+Kz7Kn4RuiIVjFOMIfc24F+/Wog
	nn2nMQTxboE5G70S4E9HY8y68uZi2P/ZEJjDnjMRw//ikBtn1EKuYv3rLNFYK8DJDEp+a2
	FXLrV/nQwIM+y0A8c0HJvmGJ4mGkbABE7WEYCAf0zglOwoeVdvB0FRumyNJBs660wmOu4D
	qVL+3WO5fxhdYdyxcL6IUgg0cCwElxHJ2ZfMY08mKfMnhznkhf9045iq6TRNjR0yNh2NVQ
	6xOa64JB2Q9UCzmAsNeA3I8aOP7WZRHxi0atlWbhBrG1onf+o8qSnNdkA3d1RQ==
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
Subject: Re: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Maxime Ripard <mripard@kernel.org>, linux-amarula@amarulasolutions.com, 
 michael@amarulasolutions.com, 
 =?utf-8?q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
 simon.holesch@bshg.com, David Airlie <airlied@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Marek Vasut <marex@denx.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Simona Vetter <simona@ffwll.ch>, 
 Stefan Agner <stefan@agner.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
 <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
Date: Tue, 15 Dec 2026 10:55:25 +0100
Message-Id: <179732852525.298758.15646485013440395581.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Dario,

On 2026-12-11 15:35 +0100, Dario Binacchi wrote:
> The state readout of a connector is implemented by the bridge
> connector helper.

Even if you didn't need SRO, this patch would definitely be worthwhile! :)

> Use it, as the LCDIF driver already does, in place
> of the connector each bridge creates on its own.
>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> ---
> The bridges used with this driver have not been checked one by one
> for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.

Thanks for clarifying that. I'll be glad to add by R-by when that is done.

Thanks for converting yet another driver to the drm_bridge_connector!

Luca

