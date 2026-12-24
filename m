Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126484;
	b=QPlCwd25X0XFyBlLYsVyyutaFBcfJkECGj2aGlCkb64BN6O6dLXyxI/fjyggGLTBkxSV
	 sq+krKs5+BmJ1vGMjllUAbug9uekR9sXz3f4iI/Ta9DSWuFSc7751AoW8O6ftNtq+b0Ud
	 +YhmcI8J7gNda7qT1S0VFB2WqGsDhv+5FjgXUZqVurb39ZHboby5oW26EjRlAbAlzvFse
	 V2UNeWud+5uvPyibQLT9kRDTa0I3+omco86ERw5igQ/I0vVsx4mCg//t4glVo2JaAZjzT
	 M8c+XN4v0BGuesYetZxF1T42q+T1hFUey2AE5cVlEi7PWus2NuO6AtXb7Ri/mSIjHEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
	b=i9fQBc73Hlc0wrP2B3b94FIjHrKXYAS6MNh04tQ99YxwYLLQR+GlevJVvGI2Xk5MgZn2
	 5kKoX9gZyNj0cx3R8iHz8WviL7TsW2s4+DSvCgLGHYJ7rTj1tJcQkaNNQreURpsYJNGMX
	 NdqNB4UPew73Y9VGtYd+eZVzwDipce4t9S3Bz/fSq+ma9NVp9eWsqLB+kw6UgreZkbpSP
	 qYbh8F8JEceu93A5mlKuZa5IAKbL6I9LJQPmRqS1Vg4M1JNSsYRkVAjW/drsf8lQM3Bp1
	 QUQFDePCZa30YaMkKjZ6hC9vQc0MOX7pxf6ZVU2jxqHaDsjYeKFxElaF/+VDWxYniAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjDyTlVW;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18A7606A326
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D18A7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjDyTlVW
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1771086f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126482; x=1798731282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
        b=cjDyTlVW+fYaCRz46/8rpAofYI3LPm/cBeKEfbIvI/bysMkD9bcaEyyM90QUwefJv9
         7rcy7pi6Xrq7t2ClFOckl5UrujgZN1OxQagbBAQQadx/xoXrseMQpeOu/0Zssy7HEgKX
         LR/eugCck7TUGWqE0la8duxBllH9oQAfJFD3SVpQ2mMsjp0LTHP6aJfu6VZcJVOb4shG
         7HAf8Jlu+mDcsSr7ECJwWfY/YPSOlGzvjQrg3jVElMedKUtMOlAON69xWUYD5hIu6E3I
         hV8ck05NpKXhqnCb2mP8Ua01LbX59iWfrit487oyJZn/hWfP1guqv5Dxz1c7z96YR5sP
         ZMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126482; x=1798731282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
        b=Z/4+FFo7bRNVZHeo05iyb2xXnYqQ+wLz5thaQ0jad2QflAStBxxbp4mC4yjw0MDV7o
         W6yvvPQZ6H7hUfrKMLaJrMq4qfIQ9P9RbEl4iHfieUKilNnKCV4qtQzsNyfIyKzkNS1d
         RI1kb1pV9JJ5dVnCAm8PneCT3uYswfuvYlfEdXbW76nwlhadhy/1/CrtCqNqXoLpppPh
         eUZdWkII1kXr/q+PmnkvsTyCfpX75kgSiyen0jjeO90BlxQRrRXmSmYPSHt2JHmDxR0u
         iZ1M96aP0M4U4CKLToLRDD5NMvDeYq+a1OI4VUuwxj2txAy0gTrCNeofvtmrD2bwvbcc
         EbUg==
X-Forwarded-Encrypted: i=1; AL+hErFOEvwOhn/zbQ8XtaeqC7G6i5V0yzhK9HWhwA0qwbwYb3zfBFznb3y8flTrfnZdE639nj93CXXXXftOSRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbGpQERVMcGwCcZL3Hbr7Nq1VL5spF9n1eSaBea0dbdE022sEP
	Qs+uTMfNp1PAcNtGid0ebBLXxFnFWCeeeRQVDpGVjjGKjw9ZQPCQmkQ3
X-Gm-Gg: AZFdTZc3mOJxL4JiyvU9rwXom0wG3Fx1NGOtFltr4FafML2vk8sxmcbEDztfJCAPiDI
	+QAIgDh4ckeBUetDZNBvc3Tly/rh0Yonw7QdFnZkukXDYhIexR6i1nCAtLlQKocB8AoRUyFSx7Y
	AzmLqUsf3HxSlXJC/e8nFMMuEHDgYG/mQDAEXduFCMNZeZAD4hpT9Z67b0vAByqBFl1cswUR3t0
	NvdJprGR/YFM65trUe+8iqp2T418eUWqT7zMUSK3fw/vs5yNcB8BMVGo8EgdlYxbZt6yEVMt/F4
	TYGftmwwkpUl0KNU68VCoio9k4bgSFy8xigYlCe9FGU8eGwWngseRT+GkbIv6XzWGqAZ03JVBtt
	i/Qkxtdnj9H2dot+rnqaGLBIuQoEGsqC7xfH9mye8bd7JE1VTUtLPupc41rnqqaCU7bNw24BvGs
	ANBMhppO4pbKi7CaBhc2eQtgUuyUn9ROB0t72qICuGJFW5zsSAVA9Ny/eodh4RZtG1GUgHCwF7W
	QtwBgynNTpX6Q9TZUj368D/r3jGEHXFeK4rWYQp+FhIGyqL3YAVd08VByJxPjwc/HzltfXh0FVV
	Iqe38H4uyDKOjAkwEZj6CSouMs7QGKX/kQdOTeVbDfxQBzCcgnOey+W70TT2egSscT0Q+nHtnce
	02g==
X-Received: by 2002:a5d:5f46:0:b0:4ef:9d48:116b with SMTP id ffacd0b85a97d-4f00dbfa426mr16841225f8f.51.1798126482320;
        Thu, 24 Dec 2026 07:34:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:41 -0800 (PST)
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
Subject: Re: [PATCH v5 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 16:34:37 +0100
Message-ID: <20261224153438.320788-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-271258@kernel.org>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <20261215182952.2883404-3-mehmet.fide@gmail.com> <sashiko-outbox-271258@kernel.org>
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

> Does returning -ENXIO directly from the polling loop leave the NACK interrupt
> (I2SR_IIF) pending while entering i2c_imx_stop()?

Yes. In v6 i2c_imx_stop() clears it under the handler's lock, in the same
step as I2CR_MSTA.

> Can this read of i2c_imx->i2csr race with i2c_imx_master_isr()?

v6 reads it under the lock.

Mehmet
