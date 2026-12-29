Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555753;
	b=USYFFtQ6X/ZHwDbfgUy1iHv+8LZoa+ka0hveEoIzjvg3gudenYvqKnS6oqiVkdooSfIz
	 ZCgozKJ1Mab5bpDOvBxTdTn0pKrZ2GYM7E4opWDnU8FuE14VHeQpSW40ggrqhTfCgtuTr
	 N2lWxdUj07t4Jv+84nQ/qXInvh5AQP15KjCqHqNAMoLIUTjWclKxGNKwS7ls7hS1+AlDr
	 9oS3q7o3IExN8S1xqMyeLy/atAiWITtrgQJlsdmHgGWkK5poHkcrXXrQw+EwpEQ6KMAVr
	 WBoB8aWXEr8VfJByd4zXwFW5Z/Y/IlljYMxpV4tI17LC0rCtdMDZlHnGRRreEKz5hiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555753;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=THM2luUXbVZXxgLuuNABpDHR4hmbK1SZpejWAHYfs7A=;
	b=DdyoNdBpeIclskC3Ak6aBefU06qr3jok8rTJeEW6aB/eWLDRD9V5Oj4huzFMzw7nOmVh
	 4Uwfv5JcOj3PtwaUIAHOxJ76wJs1pHYohz5NoE4UJwGcyp7IM6kSioFPmj0xPz/C+BkJ+
	 n4GLy1Zja42KdRJhmLuyhYY/aEpzhXFHJLdpL/T1C4scQbNnir/4z3hjJ3tGVbeCS+Jl5
	 R3scdWWO/iPqi9C/m6oj/gwp4UaxYiNSHfAArlzj8ZZzUsDfQBHRHXUQhRteZ1wIdcLt/
	 Crs2wxYUUylRD2iKmS0a5hnSXPkkGCdEWA1TFHHKFY0KffHl1/02m8tK/F4nt2qj3bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JeElOcU7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6644A606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JeElOcU7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04C81F000DD
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555752;
	bh=THM2luUXbVZXxgLuuNABpDHR4hmbK1SZpejWAHYfs7A=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=JeElOcU77NBPCoLjxt3vTH8U80zz74K8q79VURRWqp2LlLl1uN/Z0yXtEWLMede0a
	 94kV4xsSBfwkNnhidifgKwur42pyGefFOzCia4MEKAzr3u87s0cFR9N2wYJSKxry2n
	 dqiT/bkJR0RRNB+FsPH5rdqUoJhCXg9LAXUEPvm22Z9nFnSr59ha3M24uVqrTpD17e
	 yw3F+Gbm/u6697Ldbfwl2PzR82IIfItoXWSNCuOOIWoxWKGOXEAQOhbE9c0NfedjaX
	 uvY7risR4//p8B9h5x8oChGzj0YvytB6MDJOZw7fw+mtA1+piwC13C669p34InKr9+
	 XcFj51rPGCsQg==
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so1307577241.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:49:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGSKLLuTrljbMT1FVqUALhosRPw8kvUn/i7Zb+PayChEgSSxdj2iKdk4Eh1b6TijiJcW2/fT1q2PnfwRcc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVCgTXrQygLCsSa4hC134Dqm7u6lSqe7sRklsiY9NUtDphBq/x
	FGr/j2woII+ZOsnY78rmF3ZtEYIjaUQPK4JxaGPiVp2F2kMMvXB7a6T/6HHpc/CkmYBG3zqyJC2
	GwFuW9292mR13xIS2CiBoR6b1PngEVJU=
X-Received: by 2002:a05:6102:5345:b0:7db:2cf2:cf04 with SMTP id
 ada2fe7eead31-7ddc00495d0mr4943116137.12.1798555752071; Tue, 29 Dec 2026
 06:49:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
 <20261229-clk-divider-get-val-checks-v1-11-7a2384e5ab56@amlogic.com>
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-11-7a2384e5ab56@amlogic.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 29 Dec 2026 22:48:59 +0800
X-Gmail-Original-Message-ID: <CAGb2v67R7LDV7uv83VQrn+xTfHpTZSuBLqxqwuN1fVnujpi7ng@mail.gmail.com>
X-Gm-Features: Aa3M54oziBiTWlsOfvQ8QqfhhMpkrMiySbCq8ihHTFPPUM3lcW-jzel_od2l_dg
Message-ID: <CAGb2v67R7LDV7uv83VQrn+xTfHpTZSuBLqxqwuN1fVnujpi7ng@mail.gmail.com>
Subject: Re: [PATCH 11/12] clk: sunxi-ng: Handle divider_get_val() errors
To: jian.hu@amlogic.com
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, =?UTF-8?Q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
	Manivannan Sadhasivam <mani@kernel.org>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Zhangfei Gao <zhangfei.gao@linaro.org>, Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, Bintian Wang <bintian.wang@huawei.com>, 
	Michael Turquette <mturquette@linaro.org>, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Krzysztof Kozlowski <krzk@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Vladimir Zapolskiy <vz@mleia.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Michael Turquette <mturquette@baylibre.com>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
	Marijn Suijten <marijn.suijten@somainline.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Archit Taneja <architt@codeaurora.org>, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-actions@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Inochi Amaoto <inochiama@outlook.com>, sophgo@lists.linux.dev, 
	Chen Wang <unicorn_wang@outlook.com>, Stephen Boyd <sboyd@codeaurora.org>, 
	linux-sunxi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 7:44=E2=80=AFPM Jian Hu via B4 Relay
<devnull+jian.hu.amlogic.com@kernel.org> wrote:
>
> From: Jian Hu <jian.hu@amlogic.com>
>
> divider_get_val() returns -EINVAL when the requested rate cannot be
> represented by the divider table or flags. ccu_div_set_rate() stores the
> result in an unsigned long and writes it shifted into the register
> without checking for an error, so an invalid rate corrupts the divider
> field instead of failing.
>
> Store the result in an int and return the error before updating the
> register.
>
> Fixes: e9b93213103f ("clk: sunxi-ng: Add divider")
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
