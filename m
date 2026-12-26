Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311540;
	b=NMoC2QdQu9GKB+DGbxcJ2jT0feriXK7W8kzAwPDsl23IN706KdHXTncoLX4XksZ9//pY
	 BJmkaZdmXSz714+gVUvEqSdzrRZNUEIdMwi6EeCoMrJmQD/AlSS8haP+YVD+tNQo3uw+q
	 fbtX5UNbXYqNoWFwMRtm5gDnjB2n1T/zCcnxnPhC2gFOq8DzfKoJhZ6l3RKn267mbNbb4
	 FiFvv//ChnL6FfwclNGoEJcrC4ebDA7NTl0blsZlavORhI150h+gVCfIzmQQNE0HDurTg
	 wQDd/kuEa2jBmk4e2iphWWY5TLOqHfl5HDGIQPKDBNiYBsSdLU0lAnOSs5EBc3tva3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
	b=nSwxRROxEwfxZxy7VKrdr/pTOFdW0Ir0VQQxEgK2MIzx1lfLVZsis35Mypq4wj1ZX/E7
	 gUiQPKC+Uuzj1pZ0YCUcmJoBgZNeO40KuWQ0+HyW1HMEvw25qTi9OxWA+xYQWQXQpZifD
	 +fQs7dmsC0KxaseHI2ap7CKzak3eRMmLKG7rpRNiGw40i0s7hOI5icj0dt8ersFp9DM+d
	 7xA1pL01Vh7BVASXU1BXWJOEXGk6FDi1TUb+WY58f8KfvBOtg+3Y7y8G/7T0dsz5jCVyz
	 KgQhU+8F01Iypw87hHkgJFy1CVmVI+lnmzXHCiRY0GjV+QYB/GeF2pAcJQhI+gSP9SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mYViSR;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF77606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF77606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mYViSR
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so30232605e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798311538; x=1798916338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
        b=r6mYViSRVLsNbGKU42NZ5OclqQWcZt+XClj32fxrcUEt/cYHrJA9YWK7EUgaGaYYLM
         jvSydVCdWAPNvIDoiT1nRmgaXUIdxZs4jcyhBSN9mWOgsvER3yTAjt07KGZd0YDBgoPW
         88GUf9rhAYXG5GhUwKViGH9sgVvuost2/KI8bTWiKZrfvAVjemVqgNoKf8GZ9Xy+y7Yr
         Unk9CkQceTg5VlkFBY2s7ES5uHRL6NkMY4+Zdjh8dTa9LZeitx9cmLZsjgpEPwZp38ae
         IVoH+Luf6ijLGSJ5QLKZszhUMgV0sMSaLesoPaHBg5r9uFGkCUbLOaxfqLj+g2+N9gN+
         SBTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311538; x=1798916338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
        b=woDS729HLumtHzU6/IxIGKHsfGdSeyJbhHwS83vXVMW408j4BotxFwyeLDzpNqCGuz
         WI7HtxfL4+ZAWWhrA0yLNmZ8/5+0fB9fhFM5YIx5eF/yi/VWuLGrr1Qy3BHoQhC+oGOT
         gvtm/mjkKO5ftxOFG0dt3Q2T4A0PEN74BA+TFaYLBYvAdDusEGDA3VhRrLNVseQvCi0q
         so+SJvC2BajnaroRRO/PJ6SOfrtAKJDKRxsL4npP1Xj/pXQrms9BevE4QvFY1ibpboUL
         pDd7c6uu9Sx6/kJVptIuCZ2gkNQNoY4tVIejXPxDaruqAtYAN+toBYwc8bDwPhmwHiTk
         2gqA==
X-Forwarded-Encrypted: i=1; AL+hErHnnH2uotmff5wbl318RGfUk02FZbpe2Reyi7m7mjbJhk6DBjUpbPOWiRI8R493cOklsX2liaK+ILNot0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYQX5X9TC9i+lBMm0fh+lEYR9sncZIhCbYvX1k8TzIU3lANcsX
	TYwMiciOuj6J7RUjMkz1tITcbk5LawfHuIWDQ8xOlmtFUAEB1gwWk/VX
X-Gm-Gg: AZFdTZdJYv6jkOX52BtZWZwdk5B7/UdGrJ0rorZNhKfzNBT0/fV1//FOarHQFMgK/Ue
	ROyOkcvnZwfNTyDOB0Pax8nI03DkoEUDnADnNAINrb8Uy0TpErNItyFMCXRLpQOR13S0wM9OFf0
	BLv+RD8/Ue+p/7W1Au9DcGhrr66m/5SYM9UZDSYZBUAdb9IenNfLA69yPtFspKuWb2LGfD2i5co
	93lPavhUBJ48IW8KQSmnJbyExKi69o6ib2+pMZxaxk5So9Ik0t8i9LRD5Ov5pAi43tmuaYymlZz
	17Da8WaeLe8+2isR5KD9+3Re2JySZU+psKAJb5Y0NzV+GOq7rR1d3rDU7cDo5w/TCKtF1QrScpR
	NhzhqyJN0uzc1P79rcgXt2RKyrEGyEY7YJ8jFDbt9pNwdYcNgGJob74NWsyscp5721BLiSKzqAH
	H72zS7gSJm1Oxk20yku4ICFpNughU4eaEjA/fjeUnsusQdzEcezio1eFGLmG6spZaABVOxN2Lsq
	oZhaDFrmJhlvkBrb9pKgsSMMeqTgrt9gtrlM3XlZTaPBitMHsX5PGOUHpOryrpNgBlHV1MOMjdM
	2/miyXqUdnAZc19YKOQ0n9AE+wpkmJY18HaVfitZlkMit9kKAgpa86jG
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr258036985e9.20.1798311538271;
        Sat, 26 Dec 2026 10:58:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm52854443f8f.53.2026.12.26.10.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:58:57 -0800 (PST)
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
Subject: Re: [PATCH v8 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sat, 26 Dec 2026 19:58:56 +0100
Message-ID: <20261226185856.1602498-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-289093@kernel.org>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com> <20261226162231.1483233-3-mehmet.fide@gmail.com> <sashiko-outbox-289093@kernel.org>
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

> Can this check read a stale dma->dma_transfer_dir from an earlier DMA
> write during a DMA read?

Yes, between the dummy read and the assignment in i2c_imx_dma_read(). v9
tests I2CR_MTX instead.

Mehmet
