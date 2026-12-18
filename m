Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797553194;
	b=oh+mP7TSFBYwwbWdj4oC+Om4DZQfUnbLXLWZH7LzJ0fiHoR9NJ9yiWfecy+nt5R5Niwv
	 kkIdYFHVhzMC3huGcn2apRVMWJM2S7etBOdnYkA7AtIxOggCa/s0jCzXV9CRhsrdoaQ1H
	 RC9OUUywXBcvfbbzRZFS9WLsG6gOD5XHCmYur/7o8rGlQ9h7K1B+XTMaW3Ks8QXdVccm3
	 Uj/V/+ymyX+Rjr3oPvskoEpPy71XWJgDYsTuH/Y/TzzHLGciOvG7as4oGDCBu3LFec000
	 w5r4o/eHfC07b9tE4CxF3c29dw7fkRJ5CoJvtVLR85me2roaja2XaRKrfuRImGaSEdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
	b=QLgJxvNxpnS79Pyvf90hA/xhuGMti2Sp0w+up4ZGNrjSnqbQ2fzXov8cMYzu8P03IwLE
	 iB0dYyg1Lf8WZpX9MrTseJUdEqJ9fSvpDYNuyGn4z2ljDXWRzhSBHve83c3eWPlkVmO7p
	 /K6QZPd+izIRkqXEeuv4YUbkZeEzXQ3Ee9IUWP1pvQiJnuREeDUP6oc97nPPc7K+Z2Eip
	 sZ6puNncXaPvlQdaE6+iw2NRpnoMLZB9B4MRw8GOIGpZZzROlEf+iZh0zEHXJIUepdp2n
	 xxFYAaYmFqsqM5qF8SQvELBTuzDQxTElxrvVdIiUFD1bgzEClkEf9lu6CPnmtAyibCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjBb7OeS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C74606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C74606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjBb7OeS
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3bc7a073c26so6533481fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:19:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797553193; cv=none;
        d=google.com; s=arc-20260327;
        b=rkzaG+uj7i13sNz1CHMnOeyQX3v6ic7rusAE3Q4FT3Av60875hJ51FT9/d7lfrd1UX
         UunW2h5KNkCx/3uKAVqLciVxWAHCigZ8uFRDaaYyYM9Jts8svQEIuy647/S3V/2yRJ9k
         MuGrFmX0gN7O2SWhSbrTM953bXkWpT5XbrCFK8/ja5IuCox9aJgkj2zgUxXpcbhlILmJ
         9UnlVBMn6K7lUdCpB+V/m+xIUoklMOmIwSdctDUMlveWhlzUaKZ1At9V9Rj+KoTgy85K
         lV0xYuKmHE038k8up+ztnw5t67Hi6xNLGsyPgGYVEsBuHAW9pJg8/jSSvApLyl9qnmO/
         8xLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        fh=Qjs/yw/9jJfAuM/pIRuWMVD6gnReeiz6udMewYjxXqY=;
        b=j66bWAEHVt7ias8WdMH6CCGsfNd85YKFI3oUasta1BoOZGuu1tUP9/84g9wehdZO4c
         RpcE4/AXICxkwb9Gj1ewDR+Di9vCwQZBkDFIEqbMtN21tw8k6MZrU0+HJhMRLFQcLoHd
         aSgAv6u3BUBEVlCRDQWBABavsSBxtyhwIEA2FBYx9GCYVvIZ8ls9JUlJzMS/zbTnduru
         7LvpOnNjrZ1qWIcRYWxlNO9cn3IpdcdmMp2S6BHMKVwA/03L3ye4tSCq7P1jcRRPp++V
         2C5xCFLQrEIKBzJSd+/avJ2Csie2ODj3AuxeC0P0r9rJbygAYuZGsDESDggj866ICsfq
         ZgIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797553193; x=1798157993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        b=kjBb7OeSY0ONrgsRet6r9IAaj2UeKD4SckhHEWxIz7rNR/n0LYJk+ElElbeSYueb0A
         0lYNgQiIuQdFYiAhhBL25sr0KOJDIpmvYbIb//uZkKa+YcG20xz58QfFvkMu/Rrl89RG
         mdwjxgiMWSfmA+GmZwlev12gQHiS3ckQDnNbOq2c2BpxbOiHDJG4cyl9BD/fa0OkGp0a
         Ghl0WY2bQFg9eJYeHAxT2XQ/nnJWlCbLd+N180qnBhYJVvXZUvQ8k5QscrO5YBiJd6qn
         OyGei5Ua3qCAcUz5jdvHdOuglomhGinXNcSJQK44g5kKJy5+S3zzZHrnpHcX0Ezs3PHc
         Te3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553193; x=1798157993;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        b=qgoQrQo/T9WkhosdBZEX+3MkuFBktzaLEbmMSz6LMSGW7IgQl8x5K4CEfIU97N6LeY
         tD3BVFQgv1WdG17eVgB47wDpVlLs7yo5nfF1jPYfsk2PNWeiKkq/OqzMoWk7+DpKmpx3
         7sMrgn34QsPpZmHti+ELytL7W/zMneSua4JOOqaQ4ZLZxb103lNGD+eKU8CFCaHE0FKY
         pgWCmmol1EX1UhPnvF69vD3Btr1a8GBWsln6hLKbsPaJ5h84p98rzikJvLJlc6f8R/+U
         k+ALydrYZ6UnYGL00nliPhnqlm/TcRJZVQTp2b/OJcrensKlRrNCnuyUuHP+xnMp27ei
         254A==
X-Forwarded-Encrypted: i=1; AL+hErFOgaXq30c93+KoK3yAQ0Uk2ZbdkPRILFRvaaKDqzVBFT+pnco7WaGumoV2PFxLaQrc2Uw1p24MLK7SuEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSn92gZ3T+hXfq6I6fFzethR0NpJ/9rw9s9V+oOr6N09fC3FgY
	WA+gVOEMFENdjmT0+42ZnGJ9juTi1bVT9uXqaks93cF7h99ud5TNKCwj2IPtc+P1ywF0mdfiKv2
	iNCH1monVC7W9y0fRjTyPJDBcC41vAwWs0g==
X-Gm-Gg: AZFdTZeEt2aFOfIFLsO2DXDMiIIvWHmsPXGU20bnAUFi7ZfDIUSK810oJr8ALRQ78p9
	1WSsE+8BNYK9W6S2hUrDKOa0hj/HyNDEnTkYnPM+cEGdzpVfMujUaKPJsQl9gS0ftzFI0nLrdX8
	4/cEzw+nJOkX1zveYoYGyKxM6D30YUOOpKMcEJlYwovQdFFvvk+puXEJS7BRoYm3OkG1lw7ZgOX
	QFhpJE+O8CiaB076w03pt9c7hWOh2WLjapifow6Lu5H+LRXVUWiPjWVndGi0bgO1aII/EkD3F8r
	kFEgS9jLZdtgohuHHSikOkcro6xTLjjG15jhz3hDfn4+3ctRdflQ4wfSUDlkhIv4lhoa/TsgpVY
	G3X3LRz1F0i1Qr/tGTPisn1wpcJtZAD2QIOovn8yqHSSd4FWlKDjh8fFQFo/2oC/OCF8boRsWM4
	doHKSOOH5n2j3gPEXHS8KakEfcFB5Jb9Bv2W3Pun8F/BNkqxw=
X-Received: by 2002:a05:6512:252a:b0:5c0:13f:9b6 with SMTP id
 2adb3069b0e04-5c55af1e6dfmr951616e87.54.1797553192409; Thu, 17 Dec 2026
 16:19:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260901193720.1066686-1-Frank.Li@oss.nxp.com>
 <20260902-wonderful-tangible-warthog-d927f3@quoll> <apmmRsFTqSIxvfi3@SMW015318>
In-Reply-To: <apmmRsFTqSIxvfi3@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 21:19:39 -0300
X-Gm-Features: Aa3M54rr0d2V78Fidp90di-6MQGhRmTyuoKyOY-xG_fwDZnS8xoSH8u3xeeuhkc
Message-ID: <CAOMZO5BZjMCGUyxxJ_jbV1Q+FR7MF7VepmxAixLCmszMcDH0-w@mail.gmail.com>
Subject: Re: [PATCH 1/1] dt-bindings: clock: imx5: add assigned-clock* properties
To: Frank Li <Frank.li@oss.nxp.com>, Marek Vasut <marek.vasut@mailbox.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	"open list:NXP i.MX CLOCK DRIVERS" <linux-clk@vger.kernel.org>, 
	"open list:NXP i.MX CLOCK DRIVERS" <imx@lists.linux.dev>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"moderated list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHIT..." <linux-arm-kernel@lists.infradead.org>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frank,

[Resurrecting this old thread, as the dtbs_check warning is still present]

On Thu, Sep 3, 2026 at 1:54=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wrot=
e:

> > > Without explicit declarations this triggers a dtbs_check error:
> > >   arch/arm/boot/dts/nxp/imx/imx53-m53menlo.dtb: ccm@53fd4000 (fsl,imx=
53-ccm): 'assigned-clock-parents', 'assigned-clock-rates', 'assigned-clocks=
' do not match any of the regexes: '^pinctrl-[0-9]+$'
> > >
> > > Assisted-by: Claude:claude-sonnet-4.6
> > > Signed-off-by: Frank Li <Frank.Li@nxp.com>
> >
> > Then the DTS is wrong. If this device does not have a parent clock
> > input, then assigning clock parents is wrong because it is either
> > contradictory (you said no parents) or misplaced (clock consumer should
> > set it).
>
> Make sense, CLKO may just use for debug to measure one of internal clock.
>
> The boards is too old, not sure if it is really used for some periphal.

I'm adding Marek, who has access to this board and knows the hardware detai=
ls.
