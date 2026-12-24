Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115408;
	b=iQUDP66KxJKXqcRLM7w1iQAB2uyB6VLZjtoyhfD4Q6RNeKdjduI32KCEwDUQFdkt2EVM
	 pSWi44VcnWefTmdLYRwuevGD1FHrM18dmDYzw+JW+SngBlqHiQpCcfZqT/EdPZDLBUQhH
	 drzYf+K/s9gWBjC/vy3mxDw+m592o37iXab/qpeqLJJMHKVw+HDXoavXudR5j2yHv1U7C
	 0D3Fe+fu0bIcJQrg2XlJ6dtRVGHlT4TfQHM/vYk1FjsusiQQvFeg+0OyiQmybNDIYuEye
	 6dvojCIOMe6ioY4djK2HcV0f46BWl7XA38OJFx2Uqtt26EnDjk7blEWyEBQy1b+db8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q7M0w/XWtMAX+I57gz9CCihB8N8a6tiUdeMj00EnDHA=;
	b=rZbEWc6PR8EW/MMGv5kyoDJEoProePpu8/FF90RJysSesS+ezT3+DDXehLQDaZsRvlfX
	 LCh7ABdss+b3rQosfj6iMch9pgdFzK2qu7lz18zXOWEJ68BkhzjggNAFwU4UdxOaTtYP8
	 QsYbchdOemL5RDAelB23v1VvzCXfFmcWyWlskD6fHMswxXk2qJa5a0CsprVPCZZTYrGBd
	 MCEbvLo5cbe3f9n+w/YmhXyzbn/cmH4fxWclVkLXk8LMSVrNyfpp8uf1eNBGAm0YQ6l4v
	 d3Co6UF1MhVfTD/nNr+aJnCBPPVP3rH5S1xjeslXlX6HAKWLAiU3ks5aNn16QVZuFig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAfBSLv9;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E965606A326
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E965606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAfBSLv9
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1540b4945so73906f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115406; x=1798720206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7M0w/XWtMAX+I57gz9CCihB8N8a6tiUdeMj00EnDHA=;
        b=EAfBSLv9qoPEgX6PUF014SB/drP3Tc0mLo0ZG9qZ1gIMbmbAqdKtvUWyQLDvMEH6p1
         Ty1BLRhGol7X2W8gVThqKFcOk+b8ghpQD3jRMRm2+mcukAO/E5ZDxm0cLYpMHA+e1YEE
         MA5tNBVNNiE3uC0WKpBUu4WQOEIznIpIrAyuH+D+8ED/2EpxgvqddBW5N/wVHImZE988
         vBySCxDPkKZWs3pgqGDtI4EHuHEmMrN2jgtFQElsxrPue8l9sV40rKgcb06gecuBKec6
         xb0TTBByGqPKh8kFBn/V3khmZ+dKLce/1NFIQV2UldOTFnAaDj3hqB5BV+tU2mhm7Pam
         147w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115406; x=1798720206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7M0w/XWtMAX+I57gz9CCihB8N8a6tiUdeMj00EnDHA=;
        b=r03gqpO4fKPU1dKrMqO7IrXZSqxhQysIZzjoSm+PFFv2kAiSn0FzSHZ6YlDZegSQoZ
         a1eeHdAPIiJWtFGgtrcWodAKo88d+3iyBaeh3LOGRwp3oiA7r4n3sqADjbk6IOEIf7wa
         +dU2GzdWKeTr1B3i0HAeUxsIoPeVTxEVhqc7u8DnEA4qvQyp/TXCAjVlS/p/kvwPBf9L
         SLQEtsGQbNf9i9Q0CJTgyGTKGmRF8YGgov0DFwZdalU0Ke52DWtSoxaN8h0Ch9oW06dq
         k+bfGd+5GxaQkH1rg1payTnvRCaUIcOqDDH71Av0ndddi/78g9fo4sVxGsCHjSHj8Oga
         4yWQ==
X-Forwarded-Encrypted: i=1; AL+hErGj0yYptx/RGoOVLKONMzZhR119mXPrcV6BP0+IV977FA0xnUY/t4HTyXE+yRmj2URfYvLvDGZIOpwhRpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3pwpZ0Yam1E68GVL/2O1xemTeKT/2VKZy7c7ZZk2sS/eXxNef
	FzRqThpjezHSbc7UmZ13Jtw9L3p3SmNObmkoSZ5SMb8P57Jr9ALViJJ1
X-Gm-Gg: AZFdTZd9uRLTBZu3TDkpv5BZG+V4NI/gpuhkLcnFBnthi7EdmOEJMNPTrlqUF+SIIV2
	sf3bpDVMja81UPtLJnEbgWXh6hKVqNEXrZ9mhEgwOBDd6skMLv3H9Cv++3Fw0AHJ8Fq1g19DsKH
	093aqquiwzLQ535u4KpnbSCn87rGuKZitux/eE0yH+n+YjBIoB28acCFNqy6mMkTlVv2h83hweA
	GK448IbDhRLC+RKxM5gEqk/kOxleH0P1PeS9YBUlell6Ryf12uEgZbj5IoSV3SUnkZtrY2hyQko
	U58bnvTh/ZkFhTrOdfNS25CBqJxX222b1ETwSUj0dQ+O+1EEhWvIdyHzyuAbo3pvqXS52xulRUm
	sFBciIzPlXnGpjeJYMK+QivXbX2jV0zj9nuIQ1Xs9eINcfQL03uqyr0Dt4NvXo29HPpOMzjVL9f
	E0XawTwab9WnS0/FrnkIX/W/irSxmTWsdz8OdbiiGSejIdxK2A4Rih0mU+ABI7Qkr4vcNsVfVPJ
	FiBMYgkCQFMXnA1FRIpGQel31PNFab4cdmZg6oXFNkdmEDRx0R3VrOtnIFlhbesWkhIEHHEJ3pJ
	0e4Zi6pCTQT/qXwXJVbri7jz23JWLVCLDwp87Ij6JIY34R6zZrNIJN/h
X-Received: by 2002:a05:6000:652:b0:4ef:f2ca:97a0 with SMTP id ffacd0b85a97d-4f00e1d50f6mr13788478f8f.41.1798115405823;
        Thu, 24 Dec 2026 04:30:05 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm15501991f8f.10.2026.12.24.04.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:30:04 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <stefan.eichenberger@toradex.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] i2c: imx: keep the error of a failed read
Date: Thu, 24 Dec 2026 13:30:03 +0100
Message-ID: <20261224123003.221478-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ayt8_a0UDoGJroBl@zenone.zhora.eu>
References: <20261116125940.1368194-1-mehmet.fide@gmail.com> <ayt8_a0UDoGJroBl@zenone.zhora.eu>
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

> this issue became visible only after b126097b0327 ("i2c: imx:
> preserve error state in block data length handler"), as the error
> state is now preserved and the next interrupt ends up in the
> default case, hence your patch.

Right, before b126097b0327 the state went to READ_CONTINUE. Thanks.

Mehmet
