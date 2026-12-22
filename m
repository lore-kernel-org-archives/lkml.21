Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898928;
	b=h8O8/G/ilY1Jwh/Wj6UF7zDtjGJNfGt8Jk++Oat+iA3N8Ub9IK2s6Y+TY+2PGbflNRWD
	 O+TfDSw9MgF8UXuxrz+FdF/N8U5QtIQQ1izzWUqNB4NcfS5kI5etaUlZt4SjeCovPY//y
	 r0L9J79C09/4XhCPFGKrjnopzUmAZanNuo6qxyaNae8VEaTBIm7wRU/Wpkh0Ufpnj3zf2
	 X5JVfF65ofTPzK4RAizzj7HHMev5jnpJVBBAA27cabtbgtXqJr+ORBMDIMwH8SAQaDxLn
	 TPHMfuR8dvnjG3H4LWpV9iYOc4tgpzoCyXTh0oa+a3ehK2RvHHFanYgEeBLPCJjFk2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XJV/fLe8yb0ZjOSgYIP+O+Y/YugHicpX7eqLLvJ5sys=;
	b=gbMTQ+dZV/LB89dWgIMmfIFTeI6VOH9ZkNiFniYVd+iG5NMuXr6FfEQvBo0OHn2SOUg6
	 81ppI1AgCTkBY6cvWGrjE3cXf2WB5JzZEj9jnerVWay+C9FYRoI48c3KDK4WAS1B193Ez
	 tVQDGxlXg2LhQWNO2ndZoEZvNolcenYHlv9tqxBBUgFOZe9cs/F1QYrY9rLRjAjY5kAyx
	 xdXwJvDzJbXijlWcqXm+yTS2Pj+GHDcrDLmDOaz2uHdyjBDNf211Yc9VaSxGdM1e79b4a
	 NBPvUF68VSbIZofWIPDg/wq93HnmzQtB5+R2nMtrdaBXfIun8PECuOADEWPCTQQ3QJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExvCy87A;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA825606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA825606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExvCy87A
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so2317045e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797898926; x=1798503726; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XJV/fLe8yb0ZjOSgYIP+O+Y/YugHicpX7eqLLvJ5sys=;
        b=ExvCy87AI/kboQ4PXZaSpp4LF9k8J5uKNlBmQHSDXUDvCc4EOdPTPcUztkY/8lbLcm
         HNCAqwIH4zzw0JeWg3xE+9B0D0RgGPhPyT/FR7jWdMxXELorh+yhPel0BdzauxtQmpse
         l9We4DVPBRdWKRThMVFoCvkBJtlBplPb9J7q9jEcXkXSIRTxoWOpGNN7mNYGfM7AzrY7
         yCFWV/M7IpmIhjm+WTtA3tjahPsGjJHxw9HUDEwIfr1Pr8dhQYrBtHMEnjz1+dB9eWuV
         FdPaPPByxe2h006G7aFpGxam+SioW5jpXputZBzNj80q7NoFG4KMxWl8GST/sVyVwiDs
         ShwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898926; x=1798503726;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJV/fLe8yb0ZjOSgYIP+O+Y/YugHicpX7eqLLvJ5sys=;
        b=YHCiaiOfkP1UfVTT1GHx5peXAAjZVgPk15C09lcMITo7wGL2seuLvEkmuhIPUPK18x
         Ew2Yljquruxiq+0+xjHNCinAHaf9FVK425vBS7YwCwPHRPiz+gxgEg2UbOS885i2qS7u
         M0+UIqM4P6KnoF7z2tsp9XcnpEvLvK3P3vFgXMuZk/OWilurJ8/hvkHwrD6aCV0DHAXO
         WL6k/8uxBQNzZlJ22yBz3amTqixyyIWT5Kp7aqkniSgbKjLu4Q3bDh1epoBRNb3uusL9
         WUcslu8qp2LMfUT4GOv3skSlsfsyv6DbP1Iy6t3z/k34HhxoiSuoH6ljEEVloiiR1SUp
         r5tA==
X-Forwarded-Encrypted: i=1; AL+hErEhxXG11TjBjjLi06xBKnzMbYuiznZaSwyd3BW5Z7q4kynV4jy+7iVFddske6BFJsoRT5C0A8sndWpf2pA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa5ucWYMdAwAgZ+AmU6QgXpt/S11kFT05adGBt37EL+3N3OU9k
	SZaL4pXVhY44a3vtjfmOvqca34/dMSguoVNA6GNW/gD0KxbGgz0ekvf4APVh0w==
X-Gm-Gg: AZFdTZfFtnBylH201ZP80L2c+dDNt5jCg7pqE1LGXeBzDuO5HPadWeQwFprtCPaoba/
	E8HqAxABqzB1t52BPk2ldAk293TAy5w3fb4+2y5dJ3mRGv4c0E8dTL1TXObpuSG6s5sWpvejEOy
	kX1zlqKgsdsn7ZvlhNx8NFzyvxN8i4a/lN6jdLZ0L3mUyjzsPqkXicEKHer1A2Fxtfd+6zjD1Ja
	DTHLLEaFkWW9B97+fBZGbJVQYxoWGmaNKNcC+nN09N1kAsWsshZbNcHVSdJBqkOCsn+gT10Ud3S
	X5Mr0ra5XQfbWzKyFfRx2ZAztHuzlSKdoK5zpwOZT8avCQQrDCZFRaH4eJ5r1JIPPUcjOHFe7Ii
	IvZrtII0xsROlGOp0mErhlZLRztclQTJfyU169pDL0+2A0qRa9+ANwsXMDJGUWK00zIEYMNYKVz
	pLvvIs55aMyVEMlD7HohbfJowWRCjhlFUUK6RpjfD6EsyAbPSFW1tpL0N+rorh64eoETFfMWV4f
	nYUf6rTJMmX1leuThFttec9op/FX5VRzc4n1etNMwe24oyictRhBG+iwIVqd+AsaR8PzTWsH6Tl
	PhjkuPGqy2z4cPPj8ciigLt+ONX2QnDhOSY9bzRVQ1lKyHT1z9l+xUfadkQpspLdCKeVajdOhod
	8Tg0TrBAwEA==
X-Received: by 2002:a05:600d:6504:20b0:4bd:ca55:719c with SMTP id 5b1f17b1804b1-4bdcf85c449mr3900375e9.3.1797898925828;
        Mon, 21 Dec 2026 16:22:05 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm259671035e9.0.2026.12.21.16.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:04 -0800 (PST)
Date: Tue, 22 Dec 2026 02:22:02 +0200
From: Michail Tatas <michail.tatas@gmail.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Douglas Anderson <dianders@chromium.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] drm/panel: feixin-k101-im2ba02: Use _multi variants
Message-ID: <aynCqixMmSfBTFm7@michalis-linux>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
 <20261221140439.916486-3-michail.tatas@gmail.com>
 <94456797a5a63946194f1a681c07163c68dbe57f.camel@iscas.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <94456797a5a63946194f1a681c07163c68dbe57f.camel@iscas.ac.cn>

> > +	mipi_dsi_msleep(&dsi_ctx, 50);
> > +	mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
> 
> Maybe this could be also converted to mipi_dsi_dcs_set_tear_on_multi .
> 
> Thanks,
> Icenowy

Hi Icenowy,

This is changed to mipi_dsi_dcs_set_tear_on_multi() in patch 3 of the
series. I put it there because it is tied to dropping timed_cmds. If
you prefer it in this patch, I can move it and send a v2.

Best regards,
Michail 
