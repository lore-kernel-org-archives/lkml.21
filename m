Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797412197;
	b=MT+M1w7f0EQXzN7yXoC+fv7clZdY08GVgmkoR5aJxogM+UQYruK9XFlx7gj2E3ur1I4P
	 zGR7AjraLJlbacb75rDcOCMtNCESLqJw0yHr/weZ7zeJrDGZn7L09sN6vqpAMHXRnZvgu
	 3RHN7N8Sx5qfdoS1xhb2nwd9zVeuJdCeZlQRZPvyEz4uPX9m1ZCn981iA3QULqedGbIgu
	 9Nmhkz4iD+vAnTXi7weS2XaZy2LHuZETygYfRWKr8qNV0TXl70yuwiI7/WUppfUILxGWN
	 +0+27tcnqv2zntBFj4kZDNLAFhPoUhIZjjuoEOVcSdWJ3slqA7JYx226RUzbWYzswMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
	b=g8fuR46M64XFdBX+aadzUe3eKRgCLnsP81AxpmYlQEMoXja3V06L9Plof4VaGPHp9cKA
	 1b5CtMSwyewgE2/vmalKCL64RReyruhcS3evZElf15rgWtGzOb97r5l32EbwU7wbJ3lJB
	 WJVLHmOfXTNNx61Ak8yXWY+Lr4snm1dTJOcuQEOWgVnj3UYbXZXh+1efsynXI8bUFrcwR
	 l1Hb42GKF96AvTjW+DpxVlvHK/etk5Z8A6zLUcibCATVqg4pqllGdotPLkRkJJuSNHMyd
	 prgAyp+1EUnSx+27eqFrQ5Z5ZlIHibLCNW1WzrgPqiEu5GGYrmflNd9Ze5xDt9ib+sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=vqVNrMjz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7FC606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=vqVNrMjz
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so2640601c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:09:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797412196; cv=none;
        d=google.com; s=arc-20260327;
        b=Sd1HnGovi2v2J0N0QkWfndw4OxTiUKtB+FYAfNpcLX6r8alMjYRsIzCzV3kvWcgO9s
         BQ/EucTmNxtOABNEZWhXqTFJ6MCOoaUNqpJvo2YYU5bAlcnD5aUNwh1nDn4TEz2YXiL4
         3Ta/LX+JiE9wHD7B48urnNNI/Dt2GoAsg4t/+7F2EjzX6z0bLWxj1HFg9MVySWnHnSaK
         mUUyqEVOajfqlqwH21pc7rnqlRrRVWRPMuUAobxE86EcWKheGBxYRevym7bQfxVx47Ty
         c/B0Jd+UcWPHCx87Di66AFT6HKvx0NYiPZeBr/jjMRLiYOs15R26sObCJ/3iZ8V41kJa
         KGgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
        fh=Vif+LkzHR6j4s0ReiEMtEv188Lh904TEiVU0jivPcgY=;
        b=iD1PAAtL06oHWL/gjhAChINILtGhgrW9Bij1sY1fws/YeWlTRD3SyqcWeOKpgs7aBC
         F1swa2hyI1AGR7we5j2rTju+s8mjvkST3xN9FxlYuCN+CH9O2wN8SEL1ST1A4T/tlaJ0
         7on2+hv7SSqGYKvQ6NwBJvqX7K7jXX0d7ZfS5Q84jwQQnfSdrY4r15/IMnZieHSyoILh
         BF3HNmtK2MVNXO0qmvXoqjhjqN0R9ee2NidVhKWI7/yeC0ZOb4gJ6eh+vXpxKC6jwjdE
         alZKUopVF+iX+wGjn+NqsccvGHnmCc1nH8QlDMmsVXMIPF0LfeuzTZcmdh+4vRL993St
         352Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797412196; x=1798016996; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
        b=vqVNrMjzRWK7ps/CO7+kEjAZZgElfFvinLadaOb05Xbmg+Z/lTrABY1XNg8H22Z7n/
         M048UJiK+Dp2XvKRloKPZeKnZZjtqgjwbLY1D/a5X2ezg/hB+nDGwe9Ynd9AvPFKPsDs
         Gnedt65w7JQyPojST0bfDCzcGU+ic5buSrTB0oWyXAlp0EZYW/06VtniL+e2o/RRThp9
         ov53GLcJUIa6wMQuFgzDiz6J0KGL8LNbcivQwY1jx0JY+Wta6CuusO6jZ2Nxn75fs0qm
         tZSxL+cilm2EdFpxyRAWbyMjpk6U78Kob7E+djRznEDayIhaYFdap0mDaMymcijyGchb
         0dyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412196; x=1798016996;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
        b=IGrWcqPdIBXMK9E4s49CrRfq5WlKbcv58PaQwr2gHjpjfXkLI8aZtjQ9LcVN3e+s0S
         rCFGBT64aa+P+cSt+bETjyU7pd+Rmv0s3PXi+D8i5siyCO2xqMuhoE6oyCXJl3l5t8lo
         iIcRTOXIL9k4yYzx7RtMlxERR2dbJVqCEpzX0FXGeWnkzcNVmnyoGFCfWSMywp2hzmCi
         7Lqb3yW/K3UTn5Ylr9iI8g86B99C9ZTaUMk+DMRXVwMpB9FHUw+T1HPFJxrAbb8lqy+N
         L0S/UHTXKcDWEwsG/d4KW7DD4Vj++3qHoB3RhTp9D8DoqmQsxCGrXQg6ao6LH2txUS+7
         49Zg==
X-Forwarded-Encrypted: i=1; AL+hErFrCioVNVk+KugJZAdzniC600CHnXyDyTVbUnYkYI6q/Wu2dk6ynwIati0hrB/R6+bNg6YbV8YYfZW2Glc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnLeKZL9q5hmDWR7nl0vhqVuvL+cWVOxCO3hnHTgIQJLZBnanj
	io4fe1ppLq5a1hZqPDNYOVdkN+/tdXsgcHqbxbnJVjLqFdRlar3KMOLu0rwLPko+hJguz8Qdkt5
	OVGzsf+mwuEtrXFIENs6jpvAWCiPY724PEHQVE5IKPA==
X-Gm-Gg: AZFdTZfpPk0z4Kt9IrI9GeSrRF2iJ92Q1uxkVGC7Yivx5EJ6nQAxZGWNYklAWyszR9B
	S1hCUponObxzYHAu02NcjFkUP9UmbYQPVzgp/8SGMicDCl1+u5ENBdEycz3Kmvi7W6mapr9yIS9
	gMundc+sWXOKnjcnGkAmZL8y95KnHWWiE21BK3aszIdZKEg97PhYnab5riscVv3skCp4gH+JhUe
	sks8dCA8BnU9IT7NUZYnefxOUrop9TG7ygN0AfRkXsSFQGnK/zWVyPH3hAfzCepzVYRj+Hat0Qx
	bcdULc8DF98dummxDyqwweponCVHMSS4CAAYOkAoYdwdOL98vAhcFPBwk8NOrgXA4g9EQ1LB98i
	PkBGfYOdGQVx/298ChSUtd8J9IykHwo2J6cD0G2aVN0opJkBomuU0X8GD+hdEZfeK+Gx4SV8gRD
	hlgog=
X-Received: by 2002:a05:7022:7f0c:b0:1b7:7922:68b8 with SMTP id
 a92af1059eb24-1b858b7267cmr1869105c88.5.1797412195873; Wed, 16 Dec 2026
 01:09:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Wed, 16 Dec 2026 14:39:43 +0530
X-Gm-Features: Aa3M54qqD895d2JF-Kd5FJUHYHiqSMYrmd0UHA9hoIjVyhKivC7sVa44kWkcyAc
Message-ID: <CAAPs2HQ+nqWL6a0htVK1qfFNhsdfTmPPrLW_zYRNANgaM6fBiw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] usb: dwc3: recover USB3 link after controller
 power loss
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
	Fabio Estevam <festevam@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, imx@lists.linux.dev, 
	jun.li@nxp.com, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-usb@vger.kernel.org, Sascha Hauer <s.hauer@pengutronix.de>
Content-Type: text/plain; charset="UTF-8"

Tested on i.MX8MP (Mecha Comet, onboard GL3523 hub) on top of
usb-testing. Without the series, the hub's SuperSpeed port stalled for
~2.5 s on every resume. With it, the SuperSpeed port resets once and never
disconnects. Kernel resume time goes from ~3 s to ~0.8 s.

Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
