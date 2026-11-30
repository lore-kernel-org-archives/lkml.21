Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032247;
	b=Q7YNgpWhxIHn/Dt3FJ93vdwapxWO6yqZtIQNOh/naC+7ih+kTJRq9C41rwEl5IkvlcQY
	 y+jwY8gvuiofL4ofp8dMZgjz1qqXIuvM3aqHyHNOgq44hjL0W+jlI07ayXymqZ6TjwpVt
	 PwO1kymi5zK+5FfeqmEWigEvSQSElvtLoHYPQ/eZHSjKHBntf4YEoQeeheqM2d7g7gd0o
	 5GGv5OOhqgh/dPPMkiTJY/2n/btQu8ZD+ePo328TCcHazoKCyFDM5bJmzWOR0ApjM94A7
	 /tpvQdXLRLhPyC9aiw1372RBKgznXYtcSXifumrmvd4otgQNcWWsslNim0nYPi+XUHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032247;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2CsDImx7BNxB9GIYlv5SmFcKQHqeof0EA+xzMapaN4w=;
	b=WPS4cSUD/E2iRxkX0d8N4dylYsGGKf29gZDVl4rBFx9YsfUNpD8t1ahG7e8Al+2QTl3J
	 6eJLCxiULse4UhSuCmznq3mlLZhe1yHqG/+9xtlEc6gK+69L0u4EdIg3tJNuJRkXlQ+gS
	 nH3aTXqy7E7lUbs0hqjwbBs6L2z36h2HgS/X7HGRU0mBxBkQDJGThzy1EtezUuve9ZHwL
	 o6JYXWiTWoFgzZ/zk4wxIv50H2cq83KRHy0NmoU7XJSKCu8vidn15rYm6vXKasEePYfTT
	 L26XQ1+WZDeWl4FX+1h2KSztpmGMlgvf/zsdjASlNlec61r0cJAXppomuF6hYMT+8CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=yv8aRBTp;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053DB606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 053DB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=yv8aRBTp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796032244; x=1796291444;
	bh=2CsDImx7BNxB9GIYlv5SmFcKQHqeof0EA+xzMapaN4w=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=yv8aRBTp0wDOKleCuoRCYGmYkGE34dwmvfuzQsSSB6I8t5GElCSoKUNHuJfoqtrgb
	 bb8jy2Jy2/yKaiK8zGlCEho89nUbK+3jjYBmaXEv89b+zHdtY0yKdT3o/APeP/fzX8
	 UbMIZT24GO5w1HxCnMzlv41aubEu0pKIXdnPX032ZKNFZmvgeQP7q5I3nEj2Fu3Dw4
	 bPcVxwvzqYQWR5A9tNykKUO16xtYCvG0lMeXpPGor0soEHlGm4VGPqAD7lGVeaLkE5
	 pAWJHADz6wOXZQTkOCj+okkl7DPOsed3BV/Vn3ZNd3Ehuu7pBkIJQ8DgWmwP9JMiZ8
	 nIwndlpy1ArNQ==
Date: Mon, 30 Nov 2026 09:50:40 +0000
To: Tin Posavec <tin.posavec04@gmail.com>
From: GuyliandeJong <guyliandejong@proton.me>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Bingbu Cao <bingbu.cao@amd.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, Afonso Figuinha <afonso.figuinha@gmail.com>
Subject: Re: [PATCH v2 2/3] media: i2c: ov9734: Add power on/off sequencing support
Message-ID: <20261130095020.3717-1-guyliandejong@proton.me>
Feedback-ID: 112452169:user:proton
X-Pm-Message-ID: 8a369d3315c65707905d16fb3607b9741da09eb4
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
Content-Transfer-Encoding: quoted-printable

Hi Tin,

I tested v2 on a Microsoft Surface Laptop 2 (OV9734 behind an IPU3
CIO2, INT3472 discrete providing the reset GPIO and the clock, no
regulators), with patches 1 and 2 applied to the ov9734 driver of the
linux-surface kernel and built against 7.3.4-arch1-2-surface. The
ipu-bridge entry was already present, identical to patch 3.

With v2 the probe fails when reading the chip ID:

  ov9734 i2c-OVTI9734:00: failed to find sensor: -121
  ov9734 i2c-OVTI9734:00: probe with driver ov9734 failed with error -121

The 2 ms before releasing reset are fine, but 8192 cycles after it are
not enough here. I made the delay after releasing reset a module
parameter and loaded the module three times per value:

  delay after reset   chip ID read
  427 us (v2)         0/3
  600 us              0/3
  1 ms                3/3
  1.5, 2, 3, 5 ms     3/3 each

The clock is already running for 2 ms before reset is released, so this
doesn't look like oscillator start-up. A version of the driver that
waits 5 ms after reset has worked on every boot here.

With patch 1, the probe reached the chip ID read on every module load
and at boot, but I only have a single boot with v2, so I'm not adding a
Tested-by for it yet.

I'm happy to test a v3 on this machine.

Regards,
Guylian

