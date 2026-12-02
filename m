Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246928;
	b=CFZ+csaJbK4gmZLccPhBl4twqAPcP16brjM0RbmyL7gKDMppNPYkL1KEwYJx+2Tw9tFt
	 FQl7kijvBa0s8wJuEAAaUQ9x1BVytSBbrRUjBLnm+W2dzfz6C+CcV/Pr2zL4BnJi1qTWn
	 oV1KF1gWwQzyoIfJLivEJpxYrC2bkjKREfebvKtjZvV3hJjHvKkebRB9Z19+QDCNxu7hP
	 5Z0Nny/zoKYMn48KzEnE4qG1DA3nBsymFsnAKbDEdmh0t5ID1SVjT2bFrml5JWG05Qvzo
	 wj4JluU/Vjb8Rt97dE+WlxkVa5nCuaElB9lWNFS3/+vySW6dWCJwzwxh7hzPC5/txWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4u/J+qpPnKdHrBz8vz8ftbE83ej1C7At6HBzaqmSroY=;
	b=a1xlUQF5uhdbSrl/gp7v/dWdykpFzVdJnvX59tNoFMDms/UKZ4TjwQ2KZ+8TzLLfyHR4
	 ntmthBx6ePaGUllnuGiV1DZVoo1CO8HV0Zd0howVN/VgqM6zUqY1Obetaojik1t/uvRZ3
	 L5GQ/USpbGC1TFGFmDtiiGVDsloua1Pwbt9mTktNDMYkxr79v31ur1IP4K0qLmRsS5Mnq
	 r6Fn1daq/IdzEA93DHu3rk44wjvz1N4aMDFizX7LgFKVXwDdbtPOuAaDLnRx8Episl6wo
	 Hr7Rk+Tsg2UOaZNKK4EnWdj5TbgFXJdHgv3PYyA/ZVrLGMSXxAtb6amV/8KRqd7Cnzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1OOjeih;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F39606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F39606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1OOjeih
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso97844465e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246926; x=1796851726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4u/J+qpPnKdHrBz8vz8ftbE83ej1C7At6HBzaqmSroY=;
        b=s1OOjeihYsOw54VDSb/Y/hJdRzsZ7z9wUb1fqnvd0BpMkBNjSrTxr9vkCNdVBODd+r
         9K1GytsHRJnsmqLS2mXAHVE0mGWniXeiNao4/p4rE3VQE+YEiQwfU0XgVAexKuvWK8PW
         KyHdymA/ugByore40Lrv7t8lsSLNb2cml0yDTHmlorHvci7Dmch9oI33a7zeZLmUWy+J
         d/wjLdhyfyK2Vkn7iecOrgeaUD6its7lFKriTqBpu4Q9ZgSASg1rm2Ge/pFfgzY0xmZR
         wKF13IwQIgGnXMdVGzvHMbeeIS+xPHGuOVidCIGcWacuKA1e4g+UVUNUf6CSK8PxEeMw
         ZlBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246926; x=1796851726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4u/J+qpPnKdHrBz8vz8ftbE83ej1C7At6HBzaqmSroY=;
        b=cXCTh/Mqf+4NDEylTUWlE7akkP1qGq+nkAjxFqNpYypmnaKsGwEkVR/NKI8iYlu+6l
         ru+fUBhLoAWtUJATX/PE7eNJ6+L4OzJFYRkOzkeSoYxeACdEnNB7TV4uQaPX/kiZ34op
         rhZXojLnt3kevYwHwBxIRXEuKtX94fwNU2gy1CUhz7xrkB1CxggcolzbgLm7IpEIJWH6
         0dpcGBhx3PZ+aWYh6SgdHvYagaABoNKeAafE3PKSt3rn9suW1o4LIOmU3klLq2cTK+Lj
         Pmm7EJwp0JnEbucSUfYyUQIZ5eu4uVd+d4R+zScVdVTD/lJOe5d2/Nd7Ic5p6xctY7JF
         rEZQ==
X-Forwarded-Encrypted: i=1; AL+hErHV4rTncMghSNO7FqmYfAAXkRJYFg500/pRxBadO6s543urizzinS5EjtRu9/Jpu0z7N4E3O1oHdvDuoA4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bxy4bDAH0r/odLddltfMihfu4roGji7q7NwL7y5BoVWf/fRKz
	dSeoZYcDc4brirLL645iFbP59rWIpzid7msAcBoUZosrL1eem3nlSCNi
X-Gm-Gg: AZFdTZf2/ujdCkaO8VGg3GdxgRXjAU3xSV2X8HNa1iFG529ogUSVehiCrACsfbwmgvf
	4WpjIpQN7dBvPpOXsKOuTtmxuA/yZBpZef2lHIgoU9PHI9grFf3UPbK12qZQy5gOHUvdHs3q0Yx
	nWDOWlYBbnTuOEvzPxmaSM/Od63eEOnPkR7cCd58N+vwizGP5k9k/0BOzvdO5LbP1krAZSRz7h7
	iWM5TnM0qKPceuSViibu7j/UKxM6wQpV2XCpx1XdIG36I8KeVRW1GNwbcoG22Y4SHXSgqDFO4C6
	PlRL1Q/d14aclVdIURgVnjs53pdll2G+Xat9IxT/eEok+fWb2zG/+CrIok3hTPJCYRx3XgmUj/e
	SSjv4W5bzUh0t6pBOmubo3JWWs/muo3yUdiztFpHi72nsDDnzkt3ovUY8p9zoD6Q+NrinLyPlyq
	3cS95ohn9eJMST/BhjGecui7a3Lruty7HlI4syxlah3f75idWcSfd+qrADRLQYU0R9aCn5ndyFd
	ATkYDo47WhzrirTVg5ONK1f31ZOIxfoqPAmhIGgffaWNf1VFSHZcAM+MMsNfL2J3TQ1he+yPoKY
	V2JVYKrKcDSZ3ugWvpYTmF7X/jwM7JXpmXRYRSO31Lu/uCUEcE+VDvkxbrsuPmgR7dsTdppAd1Y
	ToNxFfT0gZ3d/8IoI1/g5HV/WOxmLTR8Ko1kpnopcxfLI6JcUvFOOI/5OgUcxoAGmzcBXKfKnYt
	Y31utA+iDdg8ct
X-Received: by 2002:a05:600c:1d03:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bb888130cfmr933938955e9.18.1796246926108;
        Wed, 02 Dec 2026 13:28:46 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm16659225e9.13.2026.12.02.13.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:28:45 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/sun4i: dsi: set the connector orientation from the panel node
Date: Wed,  2 Dec 2026 22:28:42 +0100
Message-ID: <20261202212844.3032693-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261101203406.1360656-1-romain.tisserand@gmail.com>
References: <20261101203406.1360656-1-romain.tisserand@gmail.com>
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

Hi,

Gentle ping on this one, sent a month ago. It still applies as is on
today's drm-misc-next.

Thanks,
Romain
