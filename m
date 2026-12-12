Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037448;
	b=ySQN8CYWI6jEatXZzS9WFAB3Mu92YmVZqdM5kknE7Vb6P3YxkVdvtStIqYwvvdp/jZ8E
	 tYEBTRmt7SonyMCiFllRMeCI5I2sC+jCCviG2cujsIhsQKfF5vlxXOif4BkLgeLDaingG
	 VptGTSJ62FT0PStbFxEJfydS28NTRWNCrvUiJcn66Q/kieN9b8gi1SKwI0UYeEzCknfyI
	 20xp/EG0xWe5+vJGR6Fs7m83VV8CGtx1N+pQLTp7fRHht044v9oNBM34wo8uGnGrBGEGh
	 JM4izsFXktePfu0IbJQQ9vlgNRjcp03r5M7NjzmcwswVHkswiztEqat2MHQ6x4BPH1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
	b=0gMZgYH6vYb39ttf3GKbxtCw1pVavci30oiq9ljyqWlpYplpg6ddBv/uyTbdARnz3bxC
	 mOtg/CoYk/j5M39Hfg41YGa9OEXq0ffmOug5uDMLgu2snmiZpkAxQLx40OztsmzgFqUdZ
	 LA7zBtMbz4noz+kQhV9BE5e6xxl/G9NWlq8TgYWs1KsAhPNaWxaBlfPP6UF19d1kKi2LL
	 EelKEBR9m3M7ph739c1+C2vtWArnX77sPXz4wILnMyVaGvK3q0xtCcD6cWHKrxvxBNrQR
	 7ExoFXo12Ut5U6QQqlQRGLrOd9yHMv0CA6tbOJps1L30OqJdZxJDevLPDETJ27AvNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="faxX/NJC";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87135606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87135606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faxX/NJC
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so950898b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037447; x=1797642247; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
        b=faxX/NJCJcL40OM6/sYOitcLHf5cW8oLItJ9a7EBVGwFJCzJ/GoKZdt+AOj9ahm5NX
         SruMnP/fU2knDE1Il94V8Ibl3nB+RBN1MlSWjaa5SOU8k/6n3MWPu8PClB/TxAdO/Bpq
         VP5rMCR5WhQMgO2aTlYWL+WWCnhfAUkJ/ufXq/M89Z4QR6Jbbj+8l+3WN8jKAOmbJCTQ
         dkcIKzZBm8BEZuX5yr/jTAhaVitIXZE7csEouEl7serdm75HuQ8TsKqdqLwQ5airwlYc
         f5HON60AjBEM7A1iidMHjJ+fBy67kU6X5YcZO/PZYglf4ooMwAqdlnJ2QmtLLYqdlOUc
         eshw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037447; x=1797642247;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
        b=UJrAGGlpf5TzXqfopmEsEpQggbiQ+IZWGicH6Rk5EPMb3PO8+PNj4SNF0UZauEsmzY
         5Ojm25UYfmzyK/ym+V51VLNQWB7s0b1QCVZBp22TFJXdOxpK6VzD+LUreV9aw5aY8ehU
         CgxmxJI/34OjnU84RMY7ZtAyVRcJmHHiVhYDWEB5YkbXMuVodEfPuULbS8tWXI/U+DWv
         Z7+j5n4K4QLGGgYtbuJ9b0R2jmmVlqz9KqktoCQ61Wd+mXPtird150CZNeWkDVhyqwt/
         CHfKa069ZfQuUYqREAtr7aTtdZQSkhVV/njKFYWSQEbf6p4Im5LfH5P4lUihxGN5bsYi
         L84A==
X-Forwarded-Encrypted: i=1; AL+hErFdu8FWvPHx8i/GYiUX6ILb4xlv5HaPiQxp43rQNa8KfnV8d1n6cFrA67LkBDepPOv+QuStPYqIKNWU2A4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYqMbdib9WU6D9IWbyJhS0o17X3Yxoqcz/vBzA4sQMPDuqctEx
	nCappwJeH1pM0+AWnw5L8eYJCtwH6an7c51FR/9h65Ip//EobO4U5p8N
X-Gm-Gg: AZFdTZcBaL6rLcRgV2shk2NsXx2dixBIU8MZcGltUnWrQAdKOo8O0FfQz5O4v0zX9nV
	nSswflipPk7CL03EwqxeBofoLWqVttFoDZSYgQWYLhMI/RmdRG7Wuseweo/ZN2WWs0SwMCE7uaZ
	43nG6Cni/RSrGHUrjch0sMV6zMVTvFnx96vwgV/zgZF/0pwFCcFtLx+iKWdJnU3/bGkJGMDgR7p
	RkjrF9wdN2cXH8jfMhxIBSvwXxiM3hO/IxADW8stAZpsr169gHNG6rmUTACF6KHCgVgBP1YCqAu
	wri+nF8S6n0ZExUw8Cl3uI/3/v0mQ7ywEe+MwivMqrlyEB8+2D/n/zACCdB0+aO/S5Ft3jYSfTN
	kIA5mSuctUzEHCv+qn7vofP6vdQ5IOMSefYh2rwCr/NXo422Ni1z57F1AjluxBv9IUnp1cN6bgu
	2nVdw5OxV6jPqawtdMXx0ziWPVsV9MVxmqWJPgm50U//+c33/jR319hHwpx2NGIHK7Quv3MSm74
	8jAA6IwZH4+FGn80lc2i0TAKItCvOG6Uues47MqXU7vEbC330ftyakcjAaakyIU4oa+SpnfDtPg
	PGRlsbCeOZ5CX4WQQoEmNslGDRPGrBzXWLTCOU7gknMVNcqGEleTKI8dTA8k7O91sFJnEzZDost
	0PpK+L1Fk8ALWYV5yhWtJFFQbOelI2vMP/j2BIR2Y+bctwCRr6HF9wInbSFSK
X-Received: by 2002:a17:90b:5690:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b8ba1c7373mr3917757a91.9.1797037446748;
        Fri, 11 Dec 2026 17:04:06 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2400:2410:bf75:9000:f002:185f:e0ac:bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm4460657a91.2.2026.12.11.17.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:04:06 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: broonie@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 leilk.liu@mediatek.com, me@adomerle.pw, Roman Vivchar <rva333@protonmail.com>,
 devicetree@vger.kernel.org, linux-spi@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible
 for MT6789
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
 <20261201-futuristic-complex-koel-37ee1e@quoll> <7OBf8-EX63pSAPtqHY5XnBUbcG6tlajPzw45yI-jcCFLyElAXEW_Q_htwmvm3IEcsqPdThsKP3EabLGgsLIO88SSCwdDVxzrNPLLgB3F-Cc=@protonmail.com>
 <06979e95-93a6-41a9-b1e7-019fdb01d721@collabora.com>
Content-Type: text/plain; charset=utf-8
Date: Sat, 12 Dec 2026 10:04:00 +0900
Message-ID: <179703744063.99178.14380896636830179432@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Mark,

Gentle ping on this v4 binding patch. It has collected Krzysztof's
Acked-by along with Reviewed-by tags from Roman and AngeloGioacchino.
Please let me know if anything else is needed for spi/for-next.

Best,
Ilia
