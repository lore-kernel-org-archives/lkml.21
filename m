Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361872;
	b=YkpwIrzk2fRtrPEj3sJfwTI14ec6FDgI33ZyYO0yoRUV8AhvJxK0GikPNE6fji6p56BK
	 TN2kQg6mtZIa9DbGixRqKY0Lm4twcLt25qx3bf02ItH1uqxvBM9Ji4X5JrBhnSaeyuXCx
	 iGYU3iDIxY6tryzqc96C/IYfQCvcySSEDgkk3LUr/GumLNcDWe4K7mI+CwQcIexxOSy5c
	 8Ax25DLB5TQQSzW+b94CBafODZQjtRD/J01oq+uP4B2+45CX7stNvHb/xtwBNFnMQyxH1
	 YkEpvNWMHwagj2Tt4rkudNEyeQx4bBu9U1H6bKEZgB5b94EqwA/Luej15NnN91LTPHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=lrY9wtegiMLWWhmaYnssWDSRzClG09N3WYpKl7wARwo=;
	b=uDFz0rslzJhhTxTDF+OI1pVAcrs52Qa9pZGvm/Kg4ccILu4gaxnLWeRPEOfxuKXfPoaf
	 B0Z3fzMPN6nKxh4Gz7wgZRxEYGMkwHSZ7sZDHECewlgptR8Io92XGhKG5E15cmvy1tcP4
	 BZpM08Ivy/ToVJL5mNQmnu2kjROoMpWtoZ6Wh0Cpt7grtDYpu+kJaVxhmXrMpann9p9QN
	 tgcMFP5uKKWfoXNEen/viSr2xpwWkNaRNlxh2h3P4tCdmR+DE2+L0j2itCiqx4LlerD4Q
	 nJDG6MNStowHYrQjEFr34GNLHWczKL3RuY4spnfoSCSGhutpCKJ4DBlkKjBZA0pkB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A8ftpMUs;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9249C606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9249C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A8ftpMUs
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so564509b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797361871; x=1797966671; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lrY9wtegiMLWWhmaYnssWDSRzClG09N3WYpKl7wARwo=;
        b=A8ftpMUscN1+Q7LYuljiWoMPOZOESxx2Jg/vwQWZIE0KsGObYsYfVOcG8Twj8YFx9K
         lkLN3NCqB46WSlRPru+SvLkgU6CjZApGPzcYE2zJbqVQM0LhSNFh4Owkv6X17jp7Sndf
         d+Dlwyz4qhJ6xR57mZQ/np089oeqgpcb6RPVoE7K0wKNYqrIPlG6M1IoR8WcDE3ScDS8
         OH3OsgOB2jStUUbIxVmr0HbPmHy9x7ZCPiEWKMUB68G65ER8FCXI0ZeBz3CvREgZdZC5
         9zuDgAkam4hvQMnc9C2Kt1SQwPcuimuUwzgNfxfM4gH1y2xhd2wDYoWSvFWc/vXNM3UP
         wbQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361871; x=1797966671;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lrY9wtegiMLWWhmaYnssWDSRzClG09N3WYpKl7wARwo=;
        b=FI/a8UF+tV8eaZMWkhYbXymNew7n8/YmgQ6jtJCoRCp/cTCD/c7aR0iKCdYvV4RO7H
         9803zY45vRtEVwuu05eZI215Wjemu7qwfVTVT23d8B8rE+jEfnos+0F7SSE8TqYrsHJ6
         99+2QNX0LO5/LHNiDEXo/qE5SM15xmxIk4HIChHdq2MdNyNdFtyTVfwT7r53qfPdyjA9
         157FB3sbsOiXBYAzDcjw31TZdZ1B/7kXYvkG/dF8lxBIA2YX7P9EUj/Qp2pAztI5swLz
         eLB5viyl1ndiO6ZXgCyA49RhH//68nwZjFFz77/i+NImWKVFA7MAgFkrZUDz3Z/Euuuz
         jS8Q==
X-Forwarded-Encrypted: i=1; AL+hErFi8bWAWZdneo7meWHWp7TuotHVbC25xV/N4+m7mWWhvbcycEW0SxZcJkvtlZQLZe0t1Cy9lOuIjJ93AnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV4O45bKr8vrasXWWAhwi4RT097E1sKhYS/fRyq14fY2O6R9HY
	uvKreZ3C1q02naHsMXFFwUoY7Qdjz3Gj+k2dVQHLV61WsFq20DRIzqwp+N7XEZdUPC0594OzOeY
	EkZGZ
X-Gm-Gg: AZFdTZcXHVuLx3yvTrdU3NZnuFc6G+/WuFmKWC1NL3OV8UyZsXkl3B6h5Rq/3ZR76sv
	BOO0J5KIHKGq2DDO7tJYzThTQOHnP6Xghpd3A6aFFosOQ2UWNh1Oa/j7O8Fd4iKFwTf7GZ0eaxW
	wEqrnfCBR+ygEhWnSmPxoZywHPZo9ai9C8LQY2D0/dV43rFww2YOqSGWZZobJYvpVeUuhz+0o8o
	qliHXwu+DiBcLbxGbKaB0fb0lT+BIygEFB2n72VLMQjtcrq712k/Pjn/5CKLH2kvGX3jCw0x6/0
	kRoIb2QbbXklNJNlNKLaLmRsASS0kA4BQZOX/ZTm/erCKXBsqk+9B3ckeTnIPswANFifeQjw+ek
	vMYCoeryvzYze1D9gyvdXMEA3eRoEyNqNzbPn/0D6x54Jj8PSyJ2Bcw1xjEiTENQQnS0LQXogYi
	rGeNHuzDI5jd8wZ4AgzwNyb1lI3zcW8rPUoKJ4OPK7K9Z/QAw3Rl8BpTcQDD+v2zSkJR3DM6Lde
	gjeIUHf3GmgQGx1O9lVjKMC2r95eRn6jtfrloE75v/8np1pIjMEvN4o1RjmGRJybjS626d0sAK3
	i7P1QO9MJ1mXgzN2mAq6IyLXKZfYnlcwxpTvBQtBHGk3Fzs=
X-Received: by 2002:a05:6a00:4511:b0:8e7:9bd8:5b2a with SMTP id d2e1a72fcca58-8f08c546f11mr30608b3a.12.1797361870937;
        Tue, 15 Dec 2026 11:11:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8ef79703654sm3011335b3a.19.2026.12.15.11.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:11:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Yaohan Li <shunsheng1218@gmail.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>
Cc: linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: ti-sysc: remove device from restored_modules on
 remove
In-Reply-To: <20261207070130.2593802-1-shunsheng1218@gmail.com>
References: <20261207070130.2593802-1-shunsheng1218@gmail.com>
Date: Tue, 15 Dec 2026 11:11:09 -0800
Message-ID: <7hjylal5pu.fsf@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Sun, 06 Dec 2026, Yaohan Li <shunsheng1218@gmail.com> wrote:
> For devices with SYSC_QUIRK_REINIT_ON_CTX_LOST, sysc_probe() allocates a
> struct sysc_module pointing to the devm-allocated ddata and adds it to
> sysc_soc->restored_modules, which sysc_reinit_modules() walks on
> CPU_CLUSTER_PM_EXIT.  sysc_remove() never unlinks or frees this entry,
> leaking the node and leaving a dangling ddata pointer once the device is
> unbound.
>
> Since sysc_context_notifier() runs under cpu_pm_notify() RCU read lock,
> convert sysc_soc->restored_modules to RCU list helpers and call a new
> sysc_del_restored() at the start of sysc_remove(), waiting for
> synchronize_rcu() before freeing the entry and tearing down the device.

Boot tested on top of omap/for-next (v7.4-rc1-34-g7f8780639fd8),
(omap2plus_defconfig and multi_v7_defconfig), booting to a buildroot
(armel) initramfs on:

  - TI AM335x BeagleBone Black
  - TI AM437x GP EVM
  - TI AM5728 BeagleBoard-X15
  - TI OMAP3 BeagleBoard xM
  - TI OMAP4 PandaBoard-ES

Tested-by: Kevin Hilman (TI) <khilman@baylibre.com>
