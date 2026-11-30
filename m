Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061121;
	b=DQMtzTW1bi8z+A+sGaeaYtCjDbUMeQ7LiA1fEVZS/EepwC1s+RIr9KQoX5tDK2cmlo47
	 5z7gEr12p+AwJrI1l0QIlK2bMY9bK5AkkD/odLkoCrQOu1h5FhXOJpSr84UIJa5rh6ANN
	 O5Gm8EeKA+RRNptfx90jDE4zzIZXWJ0XRAYTpERWKsCwhS34FuhlcN9O8m8YWbG0K1rN1
	 jusY21227M78u+CKvn63RAS02jX6dp59LwtGfDdhzk5BJzOciVyiSGT3MxOQyAQq/Kxuk
	 T3Rww0x5Mm+J0OoW/nLnJuGejKBREVOSk45xRTzPaw0ichzz89lmcPHaoMFxB/k/HOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061121;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=Ph/vQNIyUX0KHlO3BV5AWBaKlsu5hT4dTipC6XGnsKo=;
	b=TIIcLHtIw3xyqJISk1yzGyJEL98QnTzBsZH+Nga/b8iDGE7nCiWo7rNMNnqB0FWLTWJ+
	 G1dXFuMLmEyYUn9J9sofKSsiQ7NhzZVvv9XCJAwJ0pTNdUaxi5Kc8zESEBa1BRhKc5GOc
	 4jYDA3Y0OCwnsfwwVz5lWwiVQgQO0Zi/e1oFqMrgsnJ4+NcaST9hs/Dhg+bJ02ioGnViG
	 czyBCQceHC6qrQRnonpN2YC7mi5iUM22pHbeOhPGdouxrLTpxlhyNfBAJs8s6KBzDue+5
	 MufpHb7NUQG203c8WK5D0uCWUfCANHL68t8DvMuwMWG5/Vlj7YsYqzYu7doWe8ywgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OL0bm+QV;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B897606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B897606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OL0bm+QV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5AB981A188B;
	Mon, 30 Nov 2026 17:51:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1C8186007C;
	Mon, 30 Nov 2026 17:51:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9441511EA0560;
	Mon, 30 Nov 2026 18:51:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796061113; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Ph/vQNIyUX0KHlO3BV5AWBaKlsu5hT4dTipC6XGnsKo=;
	b=OL0bm+QV79RjrjCfYVO83S36gBTCfc8L4+nqwUQ3wQUn1m/gvVlC4OEyynKcuWR1g6bV9v
	tRpzE8S+roVyN9FdPMlJmAm3lTbqRpQSXGnLLIi1Qs1KrwxPtD2XVis/2ChuKy7bRUOXCc
	Pw6KdTXTPPejSiJwUlxTEqIUN7FZUufbESkVkQEMUKseS4KcER6bDvcgNY12I4S5Z3a1Ut
	SRIDfhb2wi0z50jB9ReVc068pVElFQhA/fAkyvhteCAtLPvPQAmHaDDFgpWUQ+CzjCGg5x
	WGQUdGbdZdc166kWo9R7A6jhj07KRDEXcShJ1utKSqitst4O5oWDEaX4BBY+gA==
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
Subject: Re: [PATCH v5 4/5] pinctrl: upboard: fix I2C pinmux-select set
 CPLD GPIO OUT not function mode
From: Thomas Richard <thomas.richard@bootlin.com>
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniele Cleri <danielecleri@aaeon.eu>, JunYingLai <junyinglai@aaeon.com.tw>, 
 Louis Chen <louischen@aaeon.com.tw>, BillyChou <BillyChou@aaeon.com.tw>, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-4-2ca1440b4e5c@gmail.com>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
 <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-4-2ca1440b4e5c@gmail.com>
Date: Mon, 30 Nov 2026 18:51:36 +0100
Message-Id: <179606109674.3952238.833783133634181034.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 30 Nov 2026 19:25:37 +0800, Gary Wang <is0124@gmail.com> wrote:
> The CPLD I2C pin mode setting through pinmux-select is not correct.
> Should be set UPBOARD_PIN_MODE_FUNCTION on AANT0F04 devices.
> 
> Change UPBOARD_PIN_MODE_GPIO_OUT to UPBOARD_PIN_MODE_FUNCTION for both
> i2c0_grp and i2c1_grp. Additionally, replace the check variable `mode`
> with `modes` to prevent the value of `mode` from being 0.
> 
> [...]

Reviewed-by: Thomas Richard <thomas.richard@bootlin.com>

-- 
Best Regards,
Thomas Richard

