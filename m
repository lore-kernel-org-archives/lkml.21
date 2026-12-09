Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813834;
	b=1hadWS4MkuX9otLDtT74hMRrgHglTjLCAXZiZwsqS+EJ1aFHNrcwiRtpYBp4wOTbybr5
	 YaPjY3V7xmx4jZKEjerdyl5WBoBhwHKtnqGskDHwxwEsrFy5+qnmSIUdUiahqNStIJjCc
	 lBEKE0reKiZiJd1i1KCj5sU+KeCCBpjYf/rsCPEn4ND1mE0VYAraWxjUEFoOjYbcOpmb2
	 +xKdoaQDESYkfFoBv4rNTn4xE3JTmO34MsPy0ozUImq0pGeBsBW/oy6pkpUabNb5x7rt/
	 bGhVw2Mg5HsWjUTw9HyH9lKA3sQ1uwjP3Bk+E3lxqURu12FEE5Zxqcemq4EaqMgyaAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813834;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Cb831iIBKuR7jSO5h+s+XSjsVUr/pfX2JMw2L9OOD6k=;
	b=OtSIqrZVa20w0DlYdZ16hJqG6LvHy0tdxuCndmEozpVa5FHGG12xvYJJs/3KWJ778d7u
	 k6m8gpJaRN7N5G0qo0wzmzbaZ3kifXpotbLk9gKnugI+ebIWObeKRlaZyv54QdcU4ogM4
	 g62kYL5Mg1RLIA+EzQUxDugPnnkEa99fhRMgJOdBSmhP+DyBj22gS7c6hdStecpMhEUXq
	 ThHM5zWCesZ0byT/KYwsvTmjHSs+MTW/ia1dHrzFH5oxX9E0FGbFn2cGG7926ZmLeOKf9
	 jAoh6y6n41N48+1Q+7tq0CxSRQXqfTgazrx9XAbgFCFGlZ3cYWBehXIgS7ShMHqwDgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gPFXM6Fv;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7C7606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gPFXM6Fv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A6D644E4192B;
	Wed,  9 Dec 2026 10:57:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7B9B9601DE;
	Wed,  9 Dec 2026 10:57:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BC93211ED0A45;
	Wed, 09 Dec 2026 11:57:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813831; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Cb831iIBKuR7jSO5h+s+XSjsVUr/pfX2JMw2L9OOD6k=;
	b=gPFXM6Fvf7Rj8FWZUMX9+DOx1qnLrN2FpQcE4dsQQ2h+LlL7SQ/7pf9HLuppf5m58nuZk7
	nBIDV5+ZpdjNhEGzlRGEOB7WCe0RVYHjPOyHIVTuoes0DNFdpUzi1JxGtJwPUQ4Xtc73+C
	9HZfvRdbC6iibrbLtshzNcVNPCFF6Bcl5szEKjeWLGXS37kyGIuH/s5ty5SVRx0px6Nr1s
	6WKCD+UzbB2p5YLJwLI3vDVk6dFq+SY56iRuuHBkYjXnGZAnLbJL59wmo5T9zkl733lkZU
	mu70fT5D3SKI42aGv1Vv73jr7rYBHWCgalmw/+uhFSKbeGF9faqMH/3x0FlIAA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: linux-mtd@lists.infradead.org, Pengji Li <wjjsn@qq.com>
Cc: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Daniel Palmer <daniel@0x0f.com>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <tencent_DC0BAFD4C669D2D7CCB436407E55E559F307@qq.com>
References: <tencent_DC0BAFD4C669D2D7CCB436407E55E559F307@qq.com>
Subject: Re: [PATCH v2] mtd: spinand: foresee: Add support for
 FS35ND01G-S1Y2
Message-Id: <179681382863.2410270.2501861559127816295.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:57:08 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 07 Dec 2026 14:02:30 +0800, Pengji Li wrote:
> Daniel Palmer <daniel@0x0f.com> wrote the original FS35ND01G support.
> This patch carries forward the CD EA 11 device ID, geometry and cache
> read operations from his submission. Reuse the existing FORESEE
> program-load and cache-update variants for single and quad writes.
> 
> List the device's 0x0b fast cache read before the 0x03 fallback.
> The QPIC controller accepts the 0x03 operation during selection but
> its page-read command mapping supports only 0x0b for single-bit cache
> reads. When both operations have the same estimated duration, the
> SPI-NAND core selects the first one.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
      commit: b239bcea9269b570adb51538bb2b90daf628e067

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

