Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132278;
	b=QEFKTu+yE4wPllounNnlTPOq2asAkSwplzb34R1s1jMjg6N3+kyEtQ/cArTx5cZimmnE
	 /2fHdEGlXLoCcCHG/Pc7ReRU3Hl1b9T3AdgKemi9aScmu0i8dDSslBKn3Be0ALPYaX8Qe
	 NKfAiu2OaG7nzz/eu5ObKEf8DfOIHwIrEoOoZhFH1KjCXAai/iX3EVDHb260y/5zrkPZ7
	 5oyDWGn2skL63KhZpUjXjHZZt1ESS0KPRu+5nrl6o3N/Ti5tA9+sDf4AL48nI5QM+kVPW
	 vF4KPa4mu2a8h6UJACp2hfl5bil5bRDDyHfO5XYNmGXwhlHKbCzv1nsrTMgZGPqGetw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
	b=zJiJOpKfzLrMlzF0z3Pg0f4hL4xyLlqyHYF2hc4PMy3HhX6oTXA5A7f3cN6m9QGbd4aI
	 sKDkPSJy8H8ORbr1UvliTbwmJhW65/i5xDVcdqSHEn7SATeIWmP20lpTyaqH7k425yIYM
	 OgrUwKZtzsudx6/3WPs226I3rO3ZYpbtK0tZdbUYB+ewLZG/UrBNNrjd9TLRnR7fQIYVY
	 P13DkftAjMqNiYGcrBrzodhj9H2rZiX2IlP8i8oXMYaLCQTAHNLEpVho5UA/lNAiT5qlH
	 jqbvEKJqXFHdkIN0L/zT59tFU20qZZ0R5m0Ex8WxYWORKjUxpcTVtVpSq9WoW5Hk9zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVPERAs0;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490DC606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 490DC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVPERAs0
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so21964685e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132277; x=1798737077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
        b=HVPERAs0QXfW/JSVs2M0npFcwGfEWrKnq7y71aY1YdcL2uAPIiyxD0k01oR/Y65r9p
         KCyphKfh8tkxyolZHgfndALUs15bVdbpqi0RZTag87JdMJxKfWrfXjIBju6HWTZ4ZAb+
         CZt9CRIPfGyX3VrNtk6alQRrly3zWBU9IIeskREYNLC+8DaU4X8z+9D5H/bmnZ7szVdQ
         sfKKJWpN+eTx/r//TyeGEbD8sS5scK0mBkid40TFBqjvIorf1rGC2MCRhi2wYXkBrBoK
         YyEcIP96s1092tSVr4eis0BUFvKX1YKa+RDYqXqIdYzPNVU4pNUx6p7mAS1j6ecSJNx2
         Uu3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132277; x=1798737077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
        b=eqFAzqdiBlCV2Amxcuc3bKoh1c5snqGP66rhcw0m3c8K9xOUM78S3S8k8NqRKAFxnV
         ztWVmvRSMXfkjQ/MB3bm2HZ6ajuJtN/xnquABVeJLZLxXSxI1etbnUwInHK/8JGvLHi4
         dO6AszOtES0IKP41aCs/nFbHD3iFnE/Mo/42dk+QDAh1mVobT6c9DAmFxgwYzhJ3zESW
         HoUdLZfE+RrFfuIsAdTZXCxtQtxdX2Fc3qmOExJ9eZrMul4hSyMR3URgZBRc6T7CjZ1U
         QBxj2RyVWMzKG/VaCFmpcy/UvTOr11lQHGRiqVYniDhzR5Kxh0Ji67pMjMm8ICV5AES4
         aMtw==
X-Forwarded-Encrypted: i=1; AL+hErG+G6VS5YIUvbvwT0FcrdweaHiFJAxJxX9IM/1BpAEpFo41ZDmDB8Vz+mu2hrKGWiOGHp4MHMV8UiJgt9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbfl894Stj+Y4QpOGXqssFKsmPxWUs7QloztT+9Bc9jfkXtBwC
	y49pr1wIFFWnzl5QSSpeeWAEp4G9VdSUcyvS1Tus5JAwehv5CFZIESaA
X-Gm-Gg: AZFdTZc0Tj1QyX4ggr46ZrCIxG9UHPqi2bs6/l57knHJaQp389vh3/+GLIxTnJd3xDt
	d5+pqffW2VizDyzro8sncgAW2AaQHBVxwYiiF31+jsFpBqZVVxhnAvutin28ghVC9OsADOBZuID
	XY+V3tsEO+am/z9Vs82Auk538L8Nda8msPwe+KtPxJ+WEMh+89pRg1MCZ9uq+OjK5vHclbCl8s9
	3sevNBf6PBEVFau/aUsQn9ENMKbWSjMcunaa4SMvKdmGqWt7VBDIZQlSoQsuM5TsdfiiYc+nReM
	O6wuGMBFMLeVwRNA3D3pg57NE/N3zvKgB1Nd48qlMGl2GwXfAOswBQM/xScpLA157Nz3M0s9ZtP
	Aj/1QVIzDsCNZAoA+Vr9V9tazJ5zsQ2jHNIQP9ZrKA0pVLgNVXXMvjpGDy7JCKm2Ls5m2oC/X90
	eZxP7NbPU44CWzlrvMdpXhxntAQ8BvzpH9rfYBrNt/ai/n2BIxpSYjk9g145pkowtf6F/+N2fbF
	/0g8Ymu0SCm00AVE/rwqklWT2Fa5/T92VWzkWWq2mUf71BuQd9CcuFOi3XJg4tRoB6LjiSfQ4kp
	Ha2EQ8iPhXfiUgFUz6ypl7Y7mUi6roVU1XeffBD5mrrgT8iNYALFImgok4Cb4ZrxENlcDnOf/Hw
	UPw==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr141415055e9.3.1798132276662;
        Thu, 24 Dec 2026 09:11:16 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm235276675e9.0.2026.12.24.09.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:11:16 -0800 (PST)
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
Subject: Re: [PATCH v6 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 18:11:13 +0100
Message-ID: <20261224171113.426680-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-287488@kernel.org>
References: <20261224153537.321345-1-mehmet.fide@gmail.com> <20261224153537.321345-3-mehmet.fide@gmail.com> <sashiko-outbox-287488@kernel.org>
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

> Can a second interrupt overwrite i2c_imx->i2csr and cause i2c_imx_dma_wait()
> to skip dmaengine_terminate_sync() while dma->chan_tx is still active?

Yes. v7 keeps the NACK in the state (IMX_I2C_STATE_FAILED) and
i2c_imx_dma_wait() tests that.

Mehmet
