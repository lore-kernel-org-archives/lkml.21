Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958951;
	b=4Mm6U1L0LZ55PH5rut6rX4SgTy1CPTFqGElmbCZne8P8WA4pS94zKux/TpsDTYQdeRhf
	 bSvXz4Qqcvesbz95odY63p48UvBu5EYtMDnUKrQMQXq7do1BGzSqlmiNDZ6pwSfYq+xue
	 iNEb7E9cbf3CMB28oWJeZXjPfsJbkWvlKrftx8o7fPNee1qYVUjYnyJO+xrAOm/+fq813
	 tbpqBInOis6OU0xZUSXea3Mvf7pLCKWbf1vq1Ws46X5XrN8JHf3fdFIKL61y8OY5cQGDl
	 p5o3ocdd5L8HuVdDFoZBkMjs1/CZMzNYpORS+rray3qD+EregPzDAXlk4Fl1s/gXtZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958951;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=OuGLE6fN86SzceeZdHCC7QK7oTr6QVVCP0BfOJFo1xo=;
	b=ZuMpYURKA88UObNP2NH5nQLEF3eITaCbl/zt92i1f+wkarndouPx5cOjwF+O9yXUs17m
	 KRpj9f/VnZEo+okQMAqdanmSqYjvc1sOGgdIZXNrPGaPCamcYVQtWOOyoqZDqruPVcuJz
	 UEGvdy9AVMOo74KMsHq72TVY+4U+9Dv44ITnPc3slX2oFtrO5AcTZ9mULDeWICRCidKtX
	 U2sBFhqw/GkR/C6obTMzPB/8q6FnT5xSyeXhpD5o/BTv44ryp/WDlpiVHgucsVBUpBm2I
	 bwM/H84x3Ngd8jKcIdHAjQhXewncphDDz5wmAz8RENE0QpvwOOxpfr6cvJYV5sVKtRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=qXOhR21N;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Tq7prg8f;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E577B606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E577B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=qXOhR21N;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Tq7prg8f
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 36DCE1D0005D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:02:30 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 12:02:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797958947;
	 x=1798045347; bh=OuGLE6fN86SzceeZdHCC7QK7oTr6QVVCP0BfOJFo1xo=; b=
	qXOhR21NhmtyUjXglPdTnhfaLfzNc59uofAsofMHuOEZ3uXNRrVcb9QJKI/p/HD+
	0GDvSNLOM1iphLXNeJiLcmWk00wXb0RulaSF99wVHaoEqIT1VaFY79PiHaSBnvJA
	GuGJdzOxJfiPpav+wV3Vqm3Ix8EwRBtIFmge77FqR83/ud9X2utli+ZhA7mGx78/
	ZIviEkw9ncNJGAEJi1ZWTmJPXP8jIwiCjgLamx+zX2PaElGIf2eZTVgW187+sDjC
	rlnfnkGJQs0ntJbd4whbe+GO7Xh3axxjo0sbyGW9iaK+t3iKwHc8Dnmq8bMye1WR
	DhdeK5A2NjsOtWv9WtJ9Wg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797958947; x=
	1798045347; bh=OuGLE6fN86SzceeZdHCC7QK7oTr6QVVCP0BfOJFo1xo=; b=T
	q7prg8fPFNN1Xms5xQAKDr72qk+TuwxVbrR5Ur4gm01DGpvXUNEj1HEIOY+5O6Pe
	0qsIugukQ7Vl57NYOhGCmnWIX+T+61acjunRQ1HK2yaIDXez7+6WD2/7dTgCYDVi
	UlzQvTwWfjEA2HUTinYlI8RVyVU7GeCE2v6WfcFRwDMPdv+BUAvVyzZXF4THzJAC
	/wjKC+sSQQp8prQ96NN+82m5QA0QxAxWe6lOTTT+kxmq1cXAWIJ///fA7BjjOBoq
	ppD8qFaC/BpATgJ6oapiFFB7jEvgcXqqQx7LOMfYrkZKOHWQ9SRivzt598uUszRG
	0u6vxakAh5TA4CrvuXxZA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797958947; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:NI8DZB35RVX/IwxjnccDsd1okXj/8dSPo6tElKyzsdHu5x3
	nocD10Lt0tj9h80PNmCw2RtqlSm6+sxuxN/5Li+nxd+alypYEvk1EGsr39PlJC8W
	NWQrv7UTMqWtxTk/1+gQqMYbTGV2dtQ1DiGUB01hkhK1YqoLlOS/RRqH3rUeM0fS
	tcKMIHmzCyuxIg+Pj9ctUh2CHYOYRd7CS1dncdXjUxwrIEABIpFCVggfbOVSesnH
	YXczZXAjdP7LxyoX5PHV/yJZrAmoMEY9mC7Q9JVPOdTUyYu+IzQoK41eIfzt4Hie
	EIVY26lJ0gIlrNB7uH+ubn6G8YGAJCOfvxIf7Lg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rq0t5gHP65yL0Qhb1xBnepmvQsxxE5zF8hDdUHz9xXU=:b9ENPgbRysC+0tCyEGHIYBgIdKuy63BxZ+rA6JtSr0o=;
X-ME-Sender: <xms:IK0qa5ajkZGjQAzCRHET8sAN9eUZ0NzAwKVJDtf-uf4-_xHHwedNxQ>
    <xme:IK0qa7M-0pGsmnkMZAM0a6v2CwtfYTDqp354MogOIf2LhQmnqzkRQN2_4sOnaM8p-
    HBGZ8580x0A1PdVHUMH85emEeGrmANIyqr_T6KkWBzAdAKZfZjDdA>
X-ME-Proxy-Cause: dmFkZTEa5o0zJEvDh6MGLADD0pnQCIB2o+1GvMoSYodTWs4BrbjbN7YCx1vg+sEpS7vonh
    paM69QK7tKcmiMU3YtvW8LgbQjs0WT5uvIx5e/sdQG6c/YPkae2Go6UsIjPAt47gZKjzAW
    ic6BbmOjWX1XkkRJ7qmCMf+R6fYPG9FpDj/nuQyf9zjOh1mlPXM/blug9Ey0a13gns+F/W
    htVCugMK+J2mL8DkWG9+ONbZjC6rkdWtfF1cBJb0cRB2M/ts0Z650Mq/x+sms5OW5QUTvh
    pAC875CmA0aDejCu3fiv79aYCslJ2FNOBBKe5KY2gx4IZ/AlxTeinp16KR18rzZzRG1Fnz
    8+JWAnoLKepGV0RR2Va8jENKPss5809VxlHljYyc7jbUOPtcQr4nVNsOVvLPGypZpCou6l
    c4S+Dtkk1rdjlXVIwvZ42z9fp4NgkoyDsb6p/2qF7tVhZm9I4aFUX8yfNADS+cKfgaig4c
    LlKp4+K/mP8YmPakJi1IY40PqEnwFXGnSiUigGWeoMoZ2mr7ReqZW2UfbHI3NwU7ZXtvEV
    cBODlqC0sknPqvE+vXR0aYGHIdN10bCyDbHLbOBLuZ6tpEsxnpHnwOw9VsWOWocIVFQg6j
    spmZu/K8DdCYtrhNl6zdjpWeMKZll0fTP7JGDEPL+9TXWfmFqM3ijWY19Rmw
X-ME-Proxy: <xmx:Ia0qazFBUYjBEEV7WO8ZEIFl52MCyo1WQ6tNne9xgQoKqywDeN1Etg>
    <xmx:Ia0qa3Oug72XqZLRIctjRdamnIz4p3OLwi1156OTb5Q9WtW-EFOLiw>
    <xmx:Ia0qa9cr4y5Mwy29-Ls3UK7wjTujidHHU9XKO2xQwFgCKtftn65I0w>
    <xmx:Ia0qa8v-8XGpmONDFagrkxPmg6SK0JcBFKo807l2xmZFRhPUX7zoEA>
    <xmx:I60qa-dU5OQVh18F2dPkZ44OIflhNJTM5APS82sbZx6DvtoieMTG30Fl>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EF3D332A009C; Tue, 22 Dec 2026 12:02:23 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:02:03 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 soc@lists.linux.dev
Message-Id: <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
In-Reply-To: <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
 <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
Subject: [GIT PULL 2/5] soc: new SoC support for Ambarella
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-newsoc-7.5

for you to fetch changes up to 210b99d3bf032594ef6beec3221d46946f4320e6:

  Merge branch 'newsoc/ambarella' into soc/newsoc (2026-11-19 15:03:26 +0100)

----------------------------------------------------------------
soc: new SoC support for Ambarella

The Ambarella SoC platform has been around for a long time but never
made it upstream. The CV75 SoC is a relatively recent machine vision
chip used in a number of markets. As the initial merge requires the
clock driver to work rather than just the devicetree, this branch
contains both.

----------------------------------------------------------------
There is a small conflict against the soc-dt-7.5 tag here

Arnd Bergmann (1):
      Merge branch 'newsoc/ambarella' into soc/newsoc

Long Zhao (6):
      dt-bindings: arm: add Ambarella CV75 platforms
      dt-bindings: clock: add Ambarella CV75 RCT
      arm64: add ARCH_AMBARELLA
      clk: ambarella: add CV75 RCT clock controller
      arm64: dts: ambarella: add CV75 SoC and EVK
      MAINTAINERS: add ARM/AMBARELLA SoC support

 .../devicetree/bindings/arm/ambarella.yaml         |  24 ++
 .../bindings/clock/ambarella,cv75-rct.yaml         |  64 ++++
 MAINTAINERS                                        |  14 +
 arch/arm64/Kconfig.platforms                       |   6 +
 arch/arm64/boot/dts/Makefile                       |   1 +
 arch/arm64/boot/dts/ambarella/Makefile             |   3 +
 arch/arm64/boot/dts/ambarella/cv75-evk.dts         |  30 ++
 arch/arm64/boot/dts/ambarella/cv75.dtsi            | 177 ++++++++++
 arch/arm64/configs/defconfig                       |   1 +
 drivers/clk/Kconfig                                |   1 +
 drivers/clk/Makefile                               |   1 +
 drivers/clk/ambarella/Kconfig                      |   8 +
 drivers/clk/ambarella/Makefile                     |   3 +
 drivers/clk/ambarella/clk-cv75.c                   | 361 +++++++++++++++++++++
 include/dt-bindings/clock/ambarella,cv75-rct.h     |  14 +
 15 files changed, 708 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/ambarella.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/ambarella,cv75-rct.yaml
 create mode 100644 arch/arm64/boot/dts/ambarella/Makefile
 create mode 100644 arch/arm64/boot/dts/ambarella/cv75-evk.dts
 create mode 100644 arch/arm64/boot/dts/ambarella/cv75.dtsi
 create mode 100644 drivers/clk/ambarella/Kconfig
 create mode 100644 drivers/clk/ambarella/Makefile
 create mode 100644 drivers/clk/ambarella/clk-cv75.c
 create mode 100644 include/dt-bindings/clock/ambarella,cv75-rct.h
