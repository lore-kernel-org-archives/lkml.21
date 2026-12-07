Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655156;
	b=Z088bGqLdCiUszAX6uFcH0EIjqEVBG0GYT9MBequNoIVG8dPVUUzPqG2/XOYV2qKYNbL
	 V9Oqsuafs68H3TlVdoT+zxpsidX8tO8ZfErbBNUyjhpzTPCFahPHUo1eJwPsF9kC8kPbu
	 MLucTGm1A6hYwj5m2qab1gElVVkqEIiSvdzJZZtXKfJ+yHfaievLck0M4JpuzNDf9ME7+
	 elBuFchs0RgqclKMfCyRM6u8c96zTSyOCDYmVGUA4+wo3+oK6QG7LspA5FKnxV6q2KswV
	 /XDU6VZHq7acLMXgQsEERFp5hfDhv87+/rDo6XE6JNA71ig+7oaszqS03NXGGClhkrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
	b=5q+dZzsxUuGAOofynPFExlTs/vUxG8orZ0eyl9ZDdxBXac2pE0iwiszE/Ko2Tn3zCQ8V
	 ff/i+TFgpEQrRNbqueJhXfLW4v+8TCfwENQEVYgQsPacZtlwk13o93DPvYOU4vSsFHwfN
	 M3XZQcqTLTRL6miEYs9tJGWas3FajDBiF2h+mbKWVb7JxNobI9oWaOB8prJizVHa5jxZX
	 hhyHuSX2oyjXFn+1ZPrH90NBN0/HNDdtaAUqPKM2gsL8bgQiYIPdb4YclyySiFYehQLk8
	 f4iTy5prLF/3cugKw+mRF2x9DJWgnRXiCAeIdR93HfQ0hPlqGj3Pp5oqr/1rnFCj4ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bE5hs59s;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60F8606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bE5hs59s
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso21675635e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655154; x=1797259954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
        b=bE5hs59sSiPRCnGKjP2gAc3gW+0xbRbv0qHI4JGZNYHOjJ81dhVosQz/SPacUTUzTZ
         DvCzdmPtgZrJVVeDGONh17ozfM9E8+uvuy7hFtpQMf1vvWhGe/MGK4e/YQLWqmpefjdn
         Wke3vF/AQb+oq9siuVOTvX4eoeraPb23atO7l3B1COIuCPSEY4BVgdUEh5/LtOB4JhUL
         DIZKhdAYYhyaeS35oPJ93p4mYDrpgUmnNkgKOLIZAcl1r+VWMROEEoriHyexXZ5vzFt/
         L+28iT79QtJ7k6caXkewC99BX3P8/bZCGgG+Wwsz0jTZNuAVmDEGvGU+QiOU+G/iKLvt
         xBGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655154; x=1797259954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
        b=SwPIMo25b/I9GxbNRi8v2lM9iv1tBZlDhcQkjxyJqAKQqnenFK/hn/PA2LIgWsDk6W
         Bf57FjkZbBx+NfGyN2SYyEUERH+L+ZiUb+lwCLnoOT25BEU2IDr7+4uCUuXEvytxerPp
         lBctiL5Q/tRjvu1VE30mdhbfvZ9qVIjpk5bIgOUNlpGpCIopqGcNjP68LYNRkaIsTgNg
         gi6NruIh2QHKSSZz4rKlVljlC8me5k7QLvtmtBmH02158Vo/KWtwXuqV7t8Iehs/fAbF
         r1RBbx45itoeSOmnZyCtK/K84eZxQSVqaH1IzydZs84sdfKd4LgHNeLBmuRSZUcL7VmG
         vNZA==
X-Forwarded-Encrypted: i=1; AL+hErHcKFUhCpIKIKD6mxFjZC3W9kFR1DE1oEXdnLSIevG9Ia/P+OKl1fuAKjKdYsBRMMSj4Lj48iJFjYsghdU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QYhCrxcPWytpioDfeWKsAh0ORp9vtbRe8fQ3O+4IIIi6yeRLO
	IWVT7K1Hr+D9awhOpIfxpdRZenVx3aIf9NFe2QgbFOYfFw3Z8kGIpB0Z
X-Gm-Gg: AZFdTZc3X/7w1Mz9XSwCYLyhgVenarlrQhaCArlGiAQgpTaHWSJdiX/aDusd6YNgx29
	aIbjARUMwAN5NZ8kvI5wyDSRvjsf0CCexqOTw2wQg4+nZkyQ56ko2xKwcJsiaIM/bQjlOHO1whu
	Pl5+D6xwnOKD+bfNVQV8vRlST+Uv7IjYGZef/6nvAMyzQZta933v4VXq63D2AW5vWYWM463rzuY
	xXUBS376HiTlmAJDBKm08PrXY/gCVZ6SMd4c9AjBGYPqyKMq77NWXpqfZ6O13Ju2bXqi47mThXo
	NamlCr9/luxK/kSE5io+KqrlQrcrI44hXTLOD3UG60PZpl8au00bLR9PVWt7GjSyR50Kte5CKpi
	8xgUnkIWjT5lHwbYY/OOwaBF3Ry64pxsmMheOEq3wY/0ct0pDaLzW3Mahnn0pvRCwTk6GMxXFtQ
	qAr0+5LBjV/TWWWfSPQlBO0km/KWu4ad1M49PbVM1nWo40yyNvOnzwyHYcfGsp2c6FhYpYMs0w0
	VJeu7YRSWpRe2Qe6AXrpHRQXGG7ti/AGTPKMLeD8w3P1F7lHgYunE1k2sF7OreYFinP67/FbyLe
	9jaaKTEaZGE2fohuvGxQo+nIqu65D9xsoFMX7iVO9plQ7wafOtauLh/mlP6sIDc+p2avBaHpQFN
	il1VIjq4BJh88o/f7QxZW8CZiMyjffzBwhUU=
X-Received: by 2002:a05:600c:3104:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bbeb8c8fcamr232176005e9.12.1796655153823;
        Mon, 07 Dec 2026 06:52:33 -0800 (PST)
Received: from zkzkzk-uk ([2a02:c207:3013:3986::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm24220424f8f.15.2026.12.07.06.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:52:33 -0800 (PST)
From: Denis Pisarev <pisarevden@gmail.com>
To: arnd@kernel.org,
	lee@kernel.org,
	mfd@lists.linux.dev
Cc: arnd@arndb.de,
	brgl@kernel.org,
	linusw@kernel.org,
	broonie@kernel.org,
	lgirdwood@gmail.com,
	alexandre.belloni@bootlin.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	Denis Pisarev <pisarevden@gmail.com>
Subject: Re: [PATCH 10/14] mfd: remove unused rc5t583 driver
Date: Mon,  7 Dec 2026 15:51:28 +0100
Message-ID: <20261207145128.19039-1-pisarevden@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20260909132153.1596191-11-arnd@kernel.org>
References: <20260909132153.1596191-11-arnd@kernel.org>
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

On Wed, Sep 09, 2026 at 03:21:47PM +0200, Arnd Bergmann wrote:
> Ricoh RC5T583 support was added in 2012, but no upstream code ever
> defined the corresponding platform_data, and there is no devicetree
> support, so this is all dead code.

I tried to disprove this and could not. On mfd/for-mfd-next the probe
still returns -EINVAL without platform data, and nothing in the tree
instantiates the device. The NVIDIA Tegra vendor kernels carry a copy
of this driver, but the board I found using this PMIC (Cardhu PM299)
registers a separate downstream "ricoh583" driver, so I found no user
there either.

One bookkeeping note on soc/board-remove-7.3 (1982025236bc): Bartosz's
cover-letter ack ("For GPIO:") is on no commit of the branch, including
the four patches of this series that remove a GPIO driver (rdc321x,
adp5520, rc5t583, wm8350). His reply predates the fold of
gpio-rc5t583.c into this patch and quotes a diffstat without it.

Build-tested on for-mfd-next (93360adf2793) with ARM tegra_defconfig
plus the four RC5T583 symbols enabled, then again after the patch: no
warnings in either build, and the rc5t583 objects are clean under W=1.

Reviewed-by: Denis Pisarev <pisarevden@gmail.com>

Thanks,
Denis
