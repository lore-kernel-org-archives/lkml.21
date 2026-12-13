Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170861;
	b=L+NXp2BunK8Jw7LHX+Z5LY08Ra2YunH744eLvm/cFJiyc4TNgheg4ay5Gg/KVvLxhBdf
	 PXj9DKBW9/Q2GywgKm7et0C2d0rG4bSz7OO9+Emhsc7a7BrQrjMYCbH+FJ8YL2TqWqd/q
	 vXA37UyOjE51sa+aM0QnFd1KDRykf8sONJxyk1oU3F79QBi86DoI3vq4ZaNm+zBBLm6JX
	 w74wh3PlkLo10zd4ZaIQV3oJ6xAgLW1+GzR1hJSKO5P35JKHiSNUoZoQNFNnGddTqA452
	 rrtupGaMf8PW8Np+4F0aqZ43RGSFQRZhjoyej2paQim6MnyuwmO1de7AjoFzGFXgifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=;
	b=XFyWm3eVYNLfw9LfQ/XjWsda+oVPRK0QxlXXpHGkLhgaJiqvEdLsUDe5Wtt7cqj3kCVO
	 dXKBQf4X27YSvwAb5+HugXxK2NFWYHNfBfluxhcy3WpwDuRygqGS1wSA2YCZOY41QoPBU
	 3SSQ0T0p26bCW4SK6oYFKTtxe193huhkIj3sGgacCgze+4ZhqrsK2+WlkhmEvNCogjtKY
	 sk/wf27aUl+80EKfnBiHk6YPCL1cCR3kIsRl2SJNPwG8s5XbxcFQzWajMlHjKhJnSEVHv
	 lSEGIZ9TKoRi3QvWrhCqFI0jLxAInQo9KVvF9GLfPpaOjWQ8ub689FaWe1aicyaua4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvDOvFgB;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D30606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvDOvFgB
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1034718a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170860; x=1797775660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=;
        b=KvDOvFgBcuDmtxulAK7qLszA2kIdGz8igCPFPRgcjo7BDGUtsOHu6Gdj1xnOTEJJOd
         VECwUMaeJpKtK9IqxnftlO5dqKooAQYFSZZxQQSUlMRCKu0/GNma15vPBzAp3L3AWC5L
         1Pybsb6NROBxgjjBd1Wg1FlNSR3mkNO4rqjZt2Pf85AvFR3NwiBxbGvhGimOzui9QBkl
         BdeytPb4bhXf148w5ipoivTL8yV0T5t5i7L9zsRI0QZPLtLGb4dKaTfzejGPM+4VmG/T
         q7CL25MnPbkIMy6ylEwjv2hZaLe/Z1vDIpn7YJv+wmgSw3pAN6DgXGRkSuqnhTl/+s0S
         rOSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170860; x=1797775660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=;
        b=sIAj5p/TzfoWk+zA0rT08LQu+FotmgU1h2SuepnGPNg0lNOEp7BPlGt6ev7ANu/SdE
         wPbpYKIPWP29W+ea7MKW1HRBEZDnYLjl1xt2vDEsm4DmlL4IWhHVMhr9yeIJ5g/Fe2kM
         Uenh+300qgqNvq2TBKc2HvzV0Mr3WTVq1ymotaepCa84UzkJ5G+Xx5zQA9J1nvLLACKy
         rhP4zp2Ra7mRrgW5e5JeeSFWNn6mOcXSn8Zx0hfvndhUf3yyhsxJqnGkOt7yPZGMlW3q
         ySzgSJURU3MTikoJeWw64Nr1dd5XGhRg2OPHn933xdbdkSU2CBVJW/TfaNSDykY+a8A/
         wFxw==
X-Forwarded-Encrypted: i=1; AL+hErGcyW/FnFUJLlLMnQes4RMn6pfHl5kWNa1eUUhATLrL1SEeWoBqyHllz2IZnk3xBE6VBr0W+oUDVEIkAGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uESLBu/9h1I/j5w7uO4JaEp9oDRWSzqO08pOzfXrdX5cXhYgPXn
	bM4KCbhOX8j2dHTXOyxMQSxjTgKEbJAmQvAuRiqIjxiPBFejU1EIHZPN
X-Gm-Gg: AZFdTZf40WJVbz7FRyfRx4CGi4tD7Ij9Z8YZZCaPUBdmPfwCKNZ/fg6PJpYnT1v1WJP
	VTTuik84u1CmE6nbn6XbVhex+2Tbf5mNzleAV9Vk1Yv4q6cgpWfIAaRF9EPK/85I44lh6oZ3GbJ
	gDdR/TZVkb4On+gkcvGkZSTHVbkMJpXbxTWMI1MUzxpNvar5Ys+Bx5ybVFknFyQMOKAxr8hDvzS
	DUimMOF9eh4qksU1um9NWj0V7is0l6te4f8+JE7duxaTbZg2xHUv+thTNa4UlI8fk1Cb5Xw7vrq
	J76jHi9R+prU+MJoU++ezEwYpH0Lyd9FM+xrvcX/DcaSr1e7intgTo/E3UcfVE38qpdPe0hT9Gr
	RY9A2sjzK5/0xk5QBI1COJ5gElWBcWtFy8VTvVeARH/twR1gKvvNdQgw+vXU6nZ/V5LIMeB+tpW
	Z60llPEVxj2an+01NS0ZYzOHR/CtfFq6vzgt4TuUuAFAeujKzeGLTtpC8uZSIrilV1U8kdZCSgZ
	bJGTrYBWHdGqEgKXHeDDhswD6A686UkZ7etVkZ4XFolo0PrQxViHFgoJl275R94YdwUHJknLd31
	BtWF6Std213pXTWDjcyUoKWLlzuT4AhFwYuxO0S1THb9230MG2btmT9XXdhGt+X2B6ZqA0NLVH6
	kdw==
X-Received: by 2002:a17:90b:4d01:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8e0647c76mr2960541a91.22.1797170860144;
        Sun, 13 Dec 2026 06:07:40 -0800 (PST)
Received: from 192.168.0.11 ([2001:e68:5474:eac4:d039:4f6f:f988:cf5a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm11120100a91.13.2026.12.13.06.07.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 06:07:38 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-input@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: Re: [PATCH 1/2] Input: mtk-pmic-keys - fix MT6358 long-press reset bits
Date: Sun, 13 Dec 2026 22:06:51 +0800
Message-ID: <20261213140651.20702-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126000706.15649-2-iasnezhkov@gmail.com>
References: <20261126000706.15649-2-iasnezhkov@gmail.com>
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

Hi Ilia,

Compile-tested and verified on real MT6768 + MT6358 hardware (Xiaomi Redmi
Note 9 / merlin) running mainline Linux with mediatek,long-press-mode = <1>
and power-off-time-sec = <0>: holding Power reliably triggers a hardware
reset across cold reboots.

Tested-by: Dracen W <dracen1111@gmail.com>
