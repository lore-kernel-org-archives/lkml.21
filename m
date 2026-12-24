Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121857;
	b=foL4KKEXDTYiyEXg0xHT90GA881vTBu/eEIPHLLMHSUKL80b9kT3ZzsC3zFIZ2dILk95
	 GZdj4PFvlqr7aDiiXKClkKI/kOjQXN5vMay3zpGHggD5TUfbx2ouvt8IusA+dsrFQyHIn
	 ewNl0bjVlXC+srzVX1PBpFMnY06bC+sRVydaPlBrjzCgO2VsYzEnqv69rupketEWC6aQ8
	 2x4Siq6nmS7fYRRmDXVRfl7kT8auWLradtib43/3mqiW2EtD5aUSKktZBdY4O6KzCtqJg
	 3KO6uUijeQNF9a6bRRoTOVFyIgj6WR2c0pElpITteUtYtfiALO/RdeIJLD/8+ULnbsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121857;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=pKIchq/jg/TxTCjJffBhSW+n92cybcXMQJkcSAbipaA=;
	b=jIRx3FmhDxEetZ1gObtOgWZH3uDuw8UWosE3FMQAwK7MZOICj6iuxhmsJr43oSxy6VHS
	 a0pcQgsYVhpSYdFFsZBpqWBOpS/3Uu7TADx+arme4fo+0iu8mSta6Q5Ke8QIXyWcO5OW6
	 IJfCuU8GQa+QQn9v/ayCHceLWwH69Gme4EXGtk1hXDsY1PKJNJAf55VkCsMtZflx5vFn9
	 MtncUnwAunuiFBAe01cZdliyCcWe5cvfpCRx/2hCkxXUEUicGmSYP9U2OCsM9WDn/bUsl
	 ftI3sy5hfxOEswPblAAfclo/9iUXNy6wHl2WLKBMumbOkgCRr0HMBF7mLoQj+BbmN2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=t0rS821R;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2488B606A31A;
	Thu, 24 Dec 2026 14:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2488B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=t0rS821R
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 278504E41A84;
	Thu, 24 Dec 2026 14:17:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C79A2604ED;
	Thu, 24 Dec 2026 14:17:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 47F61102F1ED1;
	Thu, 24 Dec 2026 15:17:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798121853; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=pKIchq/jg/TxTCjJffBhSW+n92cybcXMQJkcSAbipaA=;
	b=t0rS821R2Ov96t/N4YpaMwatWLsq8AXr5n+Oez55CAvDI5mzcvEEKMSeSRZFhg1dzBSbF6
	MdNKMNb1VC9XUFLD7hO0Ij+AQVjyQuv/LM6Xxsz/PWqTOgpndTT/5vya1CTdyMCZX+nUqP
	MnqOd+um3UQQRYXHNDYDZ0lmEPpGj0f9Zt7juik2F+xwdTqp0Ehb1XLCCYGQRjYbM2hUO+
	4ZOVwJdenA57QZkwkK5iPBL8g0djEjFFxm+bh2JVvrGjm33hlk75E6jgQm9UMyQflGjftm
	dyDMMmz6acmVjHLBet7RtB+veZdPJri6tydJrsyDW4srb5d9fdotFuob8SSmPg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,  Brian Masney <bmasney+clk@redhat.com>,
  Jerome Brunet <jbrunet+clk@baylibre.com>,  James Hogan
 <jhogan@kernel.org>,  Mike Turquette <mturquette@linaro.org>,  Michael
 Turquette <mturquette@baylibre.com>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Marek Szyprowski <m.szyprowski@samsung.com>,  Ulf
 Hansson <ulfh@kernel.org>,  Sergio Paracuellos
 <sergio.paracuellos@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,  Neil
 Armstrong <neil.armstrong@linaro.org>,  Kevin Hilman
 <khilman@baylibre.com>,  Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>,  Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
  linux-clk@vger.kernel.org,  linux-kernel@vger.kernel.org,  Stephen Boyd
 <sboyd@codeaurora.org>,  linux-arm-kernel@lists.infradead.org,
  linux-rockchip@lists.infradead.org,  linux-amlogic@lists.infradead.org,
  linux-doc@vger.kernel.org
Subject: Re: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:15 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 15:17:27 +0100
Message-ID: <87bj6a4vbc.fsf@bootlin.com>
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

Hello,

> --- a/Documentation/driver-api/clk.rst
> +++ b/Documentation/driver-api/clk.rst

...

> +A clock without ``.recalc_rate`` runs at the rate of its parent, and a
> +rate request made to it is passed unchanged to the parent if the clock
> +has ``CLK_SET_RATE_PARENT``.

Isn't this colliding with the existing definition (clk-provider.h) which
recommends to initialize the clock rate to 0 if there is no
.recalc_rate? Maybe this kdoc shall be updated as well.
