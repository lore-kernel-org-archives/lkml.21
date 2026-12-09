Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835237;
	b=Zl9yeBRPQAdJoEgl4B9zl2gMCCSvnxxc3CIgd/KjDZLmeq48v2grbl3FKwOB0aMn0i+L
	 ZSfXDdQVw8GWITBEkK7z1TI7Z0SPwnXBWLK4/d4217kO9lALkr0dFs/dDDBwr5/QydbPK
	 SZXiE+DMUP1hRhVfwhpujaxpiqXuHBhzvp0TzC+fI4oUi9o0kpHRp6Yzbk45h3VCDlImd
	 D3p/N7K3GfToC24H5azlMsKa4PZYoWpAhwS5PsdHVdi6Qgb5yXo+tqFpIDEgZQwaGAu+u
	 3vCbodgjQAHyY6wKlWdaX4ibGNGUvD+0r2cEEcp08lMsy2F8WxR8Xwiy1AuMojjyaqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xHAQz36F9PldNmK7QGtV4Z28ob6RK2g2NFRnY3lyH0Y=;
	b=Yvj8xBgP/wMsaPAAalKE92lx1ZzcryavIt/Pov4ls6xYL/UrLhWoRhtNhMfK+vimVAPn
	 AopXf/yTVVDcW+aCqqpCIKhZJUFvtjRWZxY8OsoT84tRD1v3DUcTvOgkbvcAFonkl+FZh
	 DxTQ4ZNSliwzaDPjAxhkYKuUalefD7FfCTv+QNyve66K5r4PymJLWgDZJz8xqiWNiHeis
	 cTu6J3efmvVARGwCHnB7Ff0UyvNqqH5nmadC8KN8WCeKaIo75xQM/fRZCrdOIzzrkz6Kz
	 O4XvpA9YLFzJZPjLAWr3v+ieum7taO9tbpvn3WNvOwubWoku27jqX4Ue7YFhJDkThcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bcZ4XQYT;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A44606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bcZ4XQYT
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb61185057so7726095e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796835235; x=1797440035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHAQz36F9PldNmK7QGtV4Z28ob6RK2g2NFRnY3lyH0Y=;
        b=bcZ4XQYTam43h1OwPuKsFzjJZNF50bOBmG/2KpgQOg3ayarcBVPBBwCPyAV89g+kUY
         1bKlot71VSU4hxYgFMrHW5D0mFjoVIeLp/1QmKjsZ8XJGra8Ck2822aLndNcXECkfU6p
         P8MTnftd5jl27yJUmMmou8eJXIPg6ZUQ90l7ZmPGr1iTShHWEcvtQPrWbMyKlQqQJxit
         ZOGM3Cz3ebtMBNn04y2WQ3gUChjQ+t/dedSDMX7ihsr/zHwdd3V3XapAgcdgYGTZGPLX
         2vhbjiJbGs3ey9Qmb2x8A98XCp/uLsE4k3aXhjkspD+bJd977HwKe8sLG5N1qvhs0KSf
         7IGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835235; x=1797440035;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xHAQz36F9PldNmK7QGtV4Z28ob6RK2g2NFRnY3lyH0Y=;
        b=071uYwYIkXxAMRuDjyQyWAQnAPlKm+tI8D492vU1kLvPgPDguxqIlI6/4aj79q73B6
         mW7rvBDhwCxqqrlcImaHYx8L/wgG22pN7hlcWbjjFxPigyzJLjnFiUWbr4dJ+id3lr0v
         NT1QvyKjyC9rbTgZVZ4vQ1SjvEs9aBHJIja+Gl3ETldXxQ00i1zIHvfWJynzC5FHOjLv
         XkNpZqm371O5TYcfpTsrH0mHkKea9jCoreQe1i7q1GvKrDYhDf34/7vMjITM9XDiTydM
         fNZ8rhQJBmmlB4Lp/XIdbieJkEfZHxb2bAR+O9KZhyQIxRASnwMCzPQx83tvQefp7S24
         0MSg==
X-Forwarded-Encrypted: i=1; AL+hErHMtxcvdY0zvsZcIBQRv4WkAVijoK3VpuDi+2GxoGjzU0+dgiVC0jllN2G9EKQaT2wX8+Z9nQZ9Z/dsZv8=@vger.kernel.org
X-Gm-Message-State: APuU4Z93lL62hep9XD/vXRucfxccOtZ1URjGPWqSZGDP+BuJRuN1f9yK
	UpzPZcYbG1Xx1pdGlCy2hg5ULD0iijkftEMaIN67AarBrGEnnPqgJVUX31nkrAceTi789z45DzF
	m8A21
X-Gm-Gg: AZFdTZfRxbp6U17Bhr7cMhOeck9da9MrZfhSMAT1jGdmH18qWQ2owhW1elAhaOjKI+c
	W2T4yewJcoFCbFi+VnRVmJfALjgyfQSI84oXIU+pjxUk2OhcgApYsrxsl6KDcKODRsKPmwKIUPR
	Z8qpQ2gzTaJ5E87thflJ+Ffoz0SNKypWVAPKUhFnYlAzgCCOkfOjCvOQ8m3qv1ieooZsfhpfcSG
	0mTJnsiQrnELBiWM5f/DGtaS4PQmvW0d+dVUW/0Y/a8IZc1w1Xvry1FmdDNesjIjzHcCqovuusx
	mpLqHhLegv0YnYonc2CA1jQDEpdPOXdu+JHe1C9OgNpcPwLUVWnKW/FBmFHx/VyDEb8gMVrccLZ
	FrfakwJKSSHvvmOorv/Osj3xCTiq/sARREpIs8x4wVXuK+OBG0WiWTifcD2ZtSv8vOH9Ml4HDAm
	ukBB8RLoUz2PEd0mwRgfd8l9lVnu+4qJDbPOfBWagPO3IQd+OU/o3RhmbTi5hipyy9C+gk9+9Gm
	x2f0nhf3y4RAWk5kmvX8j1l/0EG/YlfLe+p80SUUIpDCnJU3lw4xir8/sp4JWpjSlE9a2R3ek/n
	kSWJQwDatojAhEhHMFW4OU4uxdgmix3JSfCd8bY5zJArqVdifAyKiIWIS7epFEf2funKEw==
X-Received: by 2002:a05:600c:4eca:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc0ed4beffmr67957715e9.34.1796835235177;
        Wed, 09 Dec 2026 08:53:55 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02867144csm7539043f8f.22.2026.12.09.08.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:53:54 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Brian Masney <bmasney@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261128083554.2993-1-changhuang.liang@starfivetech.com>
References: <20261128083554.2993-1-changhuang.liang@starfivetech.com>
Subject: Re: [PATCH v1 0/2] Add System-1 CRG for JHB100 SoC
Message-Id: <179683522756.3916230.18314415840802127385.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:53:47 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=326; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=VNypHeAP0UY9TatG0Y8kmWMaf4jpdlSDV8EioDEkrWs=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmS7QsD9j/cwKDc6jXRaqH9LfF181M+S7czZ06YJ2BRw
 vgyuH9/RykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACby4zbDH/4a9Sy7I/8L/B8b
 Pq6ZvWdJw3+DMwbZBjZBb72/hXped2Zk+FERovDZmuvdNCmJak3DQ5tvXvHeNGGVYei++Be6N/+
 pMwEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to clk/linux.git (clk-starfive), thanks!

[1/2] clk: starfive: Add JHB100 System-1 clock generator driver
      https://git.kernel.org/clk/linux/c/f9e3c645d92a
[2/2] reset: starfive: jhb100: Add System-1 reset controller support
      https://git.kernel.org/clk/linux/c/81385ceba340

Best regards,
--
Jerome

