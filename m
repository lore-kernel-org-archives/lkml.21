Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309364;
	b=O/4z40t7qQyiBYxDWEsuoRdadQobBiQrqL23U9bUDv06PQjcUvJ11lbSdo150prGCSD/
	 PURkqQvkmcK/R6ZatPZn3qkumJW36RbE4Ul84I1SzWYBVrO8/1lvnGZrmQ/oxWHEyw+Gh
	 WbZro9b5BLilPExa4RwSToeCR/Xrr3jVLoYXBPfxaEhVytaun/yjaXTZktf11lli0Qh28
	 YTrpv4Q2MPy+HLZCzvgSktaKynep9AUZg6fmoCwF+2s3Srhk6RxWbnF7LdC1mtKgPMt2I
	 iQ5wGfWbf+D9a3thMGVunMfceV0urFbErNuprH5vj7rVvMdurOJo5aGP7UbNAlajkWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
	b=FOgmGjcpJAfwElBS0y2L1YGka3Lg1upaCeFskn+dnFKXzX9JMTWL/4R558gu83BP8zmJ
	 d0hodPsXN3hqlx54Ui4Ey7SxE6OYHSHATifY3jYwSMYyvHVbtJ2zNOPuCMXWE8/60f6xN
	 izW+pJRRYw/COaxNQTXwL7WbAaueMCIjfUroi2GG90jIiWE4x/MpIDrXel0r2cEutNWj1
	 40743kkwNsQ4Kd3S+PBQMNV22RR8rg1P1NyTcetbwHNIXKr2jgeBRSw+tOUVUUhiWycYL
	 rYVfTmwPYOktlj0aZQbL1JAGs5kKNSkzLAX7p9kNJXpg2N/lYAxK7NUtxbgXx/fViiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EUzDNy5m;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD84606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD84606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EUzDNy5m
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso6739644f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309362; x=1796914162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
        b=EUzDNy5mR1kgTMmqIb4t/cuXrtZ63GUzE2O3BiAEEVvYO4BGBUOQ7iGYf+jr30hUA6
         jhLFJUrlR6X6MqzB73pG/NATkubb7NpJ9UajZdvWjemMi38q6TIAroR5YQytoc/LD7vc
         TaCwGzuuYnvv9wWpmc/3op8RE+7b3Y6YYpHHA3uu5PssgGnnUAQ7oI0Z8Rr9zn4+HFSG
         zNFMgwDQvxuThh5zCN7Zr6gldqP05nvBwnKj3/VrAnTL2So6gtmd8fR/Pr3ktv9kKBqK
         mi5O+s4STyV6VuS2GBKLP+PAScqg3wj8bZkdbFRteCZQwjS6h0goXOM8G7YTSH3xYOYT
         1giA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309362; x=1796914162;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
        b=XVx3VkRS3hPcu6BVfbuCYlQo/eoLL6nvSlB2YaPHyo+z9kP/9XyLNl0rBlqdI8i2Up
         1m+QJ2NWYuSsG10G3e8GwKVB9yE718D18sb+FvRPUPYx4ImahUv5L3XjYsqrLsoBHox2
         UJZGdLiodK6RqwSROJUqWLXCvw9WUqJ+kGFAzwYg9dneTnfy+rDheEV5fWgI0UPJUsu9
         Ux3Qc8PRi+16nNbyguxEbzchWy3vVrufYY99ov5/gSObpOkg4YC4fRba4rOHUeq+QECi
         t2xuxImDkuNcM1OXyol7+paP6exiQOuNjQE0KAabDWrjWw9mQhDmVUTzebxrXCxvWM5o
         63bg==
X-Forwarded-Encrypted: i=1; AL+hErFLQiHOWFJSi6J4t7GMKn+co/Rdiv7Lk3vI6v6h35jTPPNlDzzbbiaLfSL9wc6+a5EmJzkX6/h2qMkW8rY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8o1hpHnxj3YpIgXctbYSyGBOTZr5VPJm8iP0+avNiK75scKeVe
	PsNpz4MmIyCttqR8VZcYoWo7s9szeSk/TvSIQr8BPn3S15vLdk7V/8Y=
X-Gm-Gg: AZFdTZf5kyqlDiP1KUK8kZV3m+3G9ZSyg0OvR1vtCPFPWjqyTFUFU1sPFIodKFw022j
	GoTCvIbxBlIEZ9utmwXvkkrBWYpC2sibiq7P54AvO7L0KiznHHApLlgQUcKDGhJntao9BtX3ifz
	13KDfswPTcHhz1sQ2fJBb1NHtQ/xy0loSK7DbVhJkmpft+Vlf5ab+y3wsE0iAG68GqkKhT5yqE8
	JB3r7jGl7vh7snaNg4z1mqP47/+/3D1UKXyz83yVdfWEs9kK426F+UbIS7IDhO7D0qhxknefJWJ
	5kF9DZUKjAL+NzbRk0mjSGBRe36+R2HGpkUWfjgBaCTu0U4tXQWkgBHtXpMtYvwKw56IcpU/21R
	infjaWqMvL+UX76iNi3L7tLCZ1EniJs0gB0dYhV60dc+GLmFU3o8+UwWqHYCx2iIGyRW1ke0zwE
	qfDVYcvd6lHp1+NxwtrSL5B2iAPNWu6du6YbejjF6uWsFZc+wHfjUiC+cdRGkw36K0HiXDp0Tks
	p3Wv8wDw0bgYlWvwGCU8+2iulu0FZSAzc7JvdZQLwdrj/aiqYoEKFkBTN+dmtJS+l2BQmMg1u7h
	ju28WteESPb63GSwBgh7AEhBcC1KivT2vjASHrfy+mYjjq+imafuHyUUxlo00WswTMYTfwyzfd8
	UCHOE/bjwr4dhaYMYL5dAIKSREQ==
X-Received: by 2002:a05:6000:25ca:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4abb831077amr86250543f8f.53.1796309362291;
        Thu, 03 Dec 2026 06:49:22 -0800 (PST)
Received: from gm-5411.seco.it ([94.32.53.128])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm71927084f8f.19.2026.12.03.06.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:49:21 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: u.kleine-koenig@baylibre.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	heiko@sntech.de,
	jernej.skrabec@gmail.com,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	robh@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Thu,  3 Dec 2026 15:49:09 +0100
Message-Id: <20261203144909.22899-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <axEqRBm9EJc4PtVe@monoceros>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com> <20261203013324.30650-3-gianfranco.mariotti94@gmail.com> <axEqRBm9EJc4PtVe@monoceros>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Uwe,

On Thu, Dec 03, 2026 at 09:39:42AM +0100, Uwe Kleine-König wrote:
> On Thu, Dec 03, 2026 at 02:33:24AM +0100, Gianfranco Mariotti wrote:
> > +#include <linux/i2c.h>
> > [...]
> > +#include <linux/mod_devicetable.h>
>
> <linux/i2c.h> already provides i2c_device_id and of_device_id and does
> that more effectively than <linux/mod_devicetable.h> which ships all
> *_device_id structs and thus introduces a bunch of unneeded build
> dependencies.
>
> Please drop the latter, also because I work on removing that header.

Thanks for pointing this out, I will drop <linux/mod_devicetable.h> in
v2.

Best regards,
Gianfranco
