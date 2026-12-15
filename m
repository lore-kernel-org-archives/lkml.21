Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351042;
	b=hZemPQj4QWtzgQf5smUGA2jmgcbVHNtZ+1iH/MkMojGEDdmp0gDH4UmO6zJ920UJIItY
	 CDi/fPefEk4GGf+jhI7VhrYP7VPhdMwZ+8aFidzAav2dlbr+daVWf1tZi/FUS+/SA+CO2
	 td9VJaF9XTJNr5FZlVV2nx6HUWdifSxUa2MYgcNmXM8NqHT5U++oyjBJWIYWrkxBCwCWd
	 07PfFI3eEQV9r69BEUHfR7R4tiOlbcB28IdEec18y8KGsYNvBaGfGP/ibojM6+NGsEUYx
	 OskCrXHHNsktWGFu0bm0JqoW/cBhtbR2qYXtE9cU/advVe5d1ZKZyVYLUI5bDkZa/Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
	b=bLprR6EMhkOidXLwDgTXuAK9NT2gTr/DNIPIGWFtIJ4D+0nPgxwY6yH/kSiaHnNHfQ3D
	 JjcgVijzJWoPWOF9ybFIZMIVGRpNRKeftldfxhyRbBuV8sM9TCfVd462jxtHhAeh42Lzx
	 RILhcUhvcYqz+kJ84+pPOOnyET+53wWECb2KraEEhPPZ4QWp3sPxySTaSLmcHn25rl5Mz
	 wq7witGrtkBfKtQ8aQrGcHtCc9AHVkJdFQABqYo7WMRt2I8EJiIXH3J4BQ9nePyTNZLnN
	 xj+LjivuwpiwUPJjqAMZTOAOQDGd+ktpH/WzDMkV1Kfl/04uT5GhSW8M5snYAchWjkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4w1fR8m;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD3C606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD3C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4w1fR8m
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1360354eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351041; x=1797955841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
        b=T4w1fR8mFWa4Rk1+JrEt8gqZdg0iPR+bKhgkQkuxJJb0vlCrZ49Z7bk9emqdCOKSkl
         jjwFzaElq6azkPSvMv+i054oBxHfx11nSl2D1yfq6obEbe9Xeu0t7IgczgKaRs12eWK9
         jRNV5ljrVkBuYh9OQ0xexRntKCw3oXQBt91yvJ9MEvk+6O7B9/dg1mJb4Mt/wkaDk34r
         sl0A4ijoH+2KdXs3YX56M5JDONcffXLugpZib8asKnToF3hw38W6d7ddp/eRY5oxSIdQ
         oh0rNJgN01oYJxUdxmH4VOZ8N5PbVTpbgAbUCgk0mWClxGtlsZX0Wt9iPN7U5ld7oVdO
         +4zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351041; x=1797955841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
        b=NcXTCWDuJeqwkaHokwaRevgdiNyukakE9O65DdemjDQN+tx2vk4rc3jZ4yT8tqw1x5
         UXdI2ZFKr2r7+z17sa8A1yTj5Q+ynMJ3lQiqBEX5It/1EthhvniY6nx75eB/HdfPd58Z
         uGv+3IBPQ5wPCTx6qiRL/VIlpFamlLTNxVsk0Ns0MI6H4D3NUK38aXZUSza3Ljb3St/t
         yU/RNQnTLPxFiLmoFGgNFlY9FsmTN9RAhtk/D1zRo433mPy5wAOF8uH8L9WM+xpb7aeT
         2AJV8MXjmezYhZf2pzsB1hW0ah9+pzrhZvLgEb162uZt5OX0WShGYNBH0EtjgUTy86Q4
         iMRg==
X-Forwarded-Encrypted: i=1; AL+hErEcCxrWH5fhhDX7YuCLPysOcF5t74hV4clm/0U2ntFJO1rrx/zYc07MO3a8KRFlC/GY/RzEI2sepJObICo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIGdDynVxAE++mdz1vctTMAqvlBDO7NEIZz4nvMnNj+fVpigCG
	4oqLMQ/bjdQZUddu82sF6FAC2KkSbV7FwSaW2NehjXOPA4SKH1W1kCyz
X-Gm-Gg: AZFdTZeCjUmbok8q5Qa32I6tW+/MHU6CnDG9Go1ILQxAoPR/IuG8t9tYGnD1Qant4oH
	Wcg+VfPSPxQPn9FrFEyLI0aT/LcaLJvzrnkfBpKI5L+c2COCrmLEv3nIZWT9BZJmW+OVmepjxuE
	dS6FOB3hgT9MAduYn6Ej9M0t1GTgJOXA6HFqZn8TPY1lTou01AubeJ2055959fUGYhBaP7aCX9B
	tveRTQMe5vWojlfOMeznNg8X2v2cdCzHgZxLiybOLaZN9zppVLcUgEhwe7FunhclwsIskfHekaa
	dXyYVBsarE9duZ9fwweQe50SxK8YnYCUXeTXoF6baW2Ci+yMGiW4/MteCDbrk7edmJGHp+onCdi
	8Z6uncSRxCcSDhkDtNFaQjV5JAFo2FtqwIQdXenZZKGYGEzskHOIDt2O2WDno2LZaIxBxJ9rAv3
	n4u1WlCMb+VCSsEQ2kOvHGq6nSqcwj7c5xUAet6Txel1Sdmd0Bb7hgvg7zI19ZG5v+7NuLkEOMa
	YUAUC86VqVr8eA/HV15TY9soJjPt+3mL7nr9aBkjqtlwD/tvPMS3O3/Zixbd59CeVSULLpgGRBt
	3FMnC2WC3gbWAqMIuaMvk3s3IQeBo+6FGIpSqbQGKvS3U07Bs/lmUIMPSC/LhjdpNM5IkRg8ouo
	=
X-Received: by 2002:a05:7300:8ba9:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-389fc4bc94fmr11792664eec.0.1797351040525;
        Tue, 15 Dec 2026 08:10:40 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:39 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Tue, 15 Dec 2026 16:10:16 +0000
Message-ID: <20261215161023.2055073-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-5-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-5-jerrysteve1101@gmail.com>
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

Hi Jun,

On the SC8886: the charger reports "Southchip Semiconductor", and the
charge voltage is set in 8 mV steps (ChargeVoltage, 0x04, = 0x21f8:
8696 mV for the battery's 8.70 V). Details on 6/8.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
