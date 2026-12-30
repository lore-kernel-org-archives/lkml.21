Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593821;
	b=IIQqtZUCaA4pmqz9tWkEf63FZlTkfMf+Ui31jA97DawF2RrzYoI24cKdPoPjoVrsKEf7
	 NpV17SRtsSnyW5f+rANLb3wLLTdMf8GN/bEPJDFNjj0GCQq2wzOd4OzbPK4ljSO190gPb
	 sZoO5yVqTQCA6HJ2D1jAV38uQVqj3k1wLq7s1Z4M+ZQiwd0Jak1npqvcl+m6XAzU43hnn
	 lIhZajSbb3MMvpZu+Son3UEgo/7Sx/Tj5Mz31QWFsqNp8Oc4O9H36xBjZDwNkW8c8D6Yx
	 7Q7h5xiS7IfXb3QAnNMNNzwy0+5+BFSw6rNp5ykLw+n9Wp+/hOSEJV9nSHPA+DwYx+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593821;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8XdrRIVxVwBIU+CRwmU5ruhE2fXJtZ50VfRYpLpN4mU=;
	b=WW4YfcANAoxRI0/SDSo8W4WQwk/EjZBQCZxWtXGdpOOKRxqGaGMJy4Rem37y6I1q2Zsw
	 fh9Sd4e0MmrtXJxACBeHVcriFnmJuCq34Ph0zWriPENbX6fnB7GONVOgRpKCV8HqwQ4mf
	 up48zSGoudy7cbR9vW0+OmkSXc4zCVXD+LtuLYU6a53hvIPAU8VMJNdPpUVuNzMdEu99O
	 Tn3pFqKQ3NF1uoB3sMr9DuhUbduhiMR0jmRlGfZg++lNnFQJHVUPAM3pJrNXVTtCQuRju
	 wA53fIsd/W31s3Jtt12j4WCQpsZMUqiJT7uaw5JLjI2Ya0PfnKxB+Qd+QxnYyLmIqIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DIrA49Qa;
	arc=none smtp.remote-ip=91.218.175.74
Received: from out-74.mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04934606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04934606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DIrA49Qa
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dmK76GIOwM1rOFrfkU4Ivuh3e6wKbZ4oSaKlqF9PTkM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798593819; v=1; x=1799198619;
 b=DIrA49Qab9kZYSqLlZbibTVuYkrLWILiCK4O8yx2lYQVZ2CJVTV78+14zUCgVqdFtbQgVvri
 UidlLXssK0gLwaq5G+mghJ5B2cvSZrWaELK6+HQ09WylIGUZpjogi1n6aUV6WoSaLMT7WyAYYUL
 aFoXB6fsoZ/wrWKIcmPeILe0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 43df5f95b5129f23;
	Wed, 30 Dec 2026 01:23:38 +0000
X-Mizu-Trace-ID: 43df5f95b5129f23
X-Migadu-Flow: FLOW_OUT
Message-ID: <88380a3d-2b95-48a8-adf7-71c8f6aca269@linux.dev>
Date: Wed, 30 Dec 2026 09:23:24 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/12] clk: sophgo: sg2042-clkgen: Handle
 divider_get_val() errors
To: jian.hu@amlogic.com, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, =?UTF-8?Q?Andreas_F=C3=A4rber?=
 <afaerber@suse.de>, Manivannan Sadhasivam <mani@kernel.org>,
 Biju Das <biju.das.jz@bp.renesas.com>, Zhangfei Gao
 <zhangfei.gao@linaro.org>, Haojian Zhuang <haojian.zhuang@linaro.org>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Bintian Wang <bintian.wang@huawei.com>,
 Michael Turquette <mturquette@linaro.org>, Jacky Huang
 <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Vladimir Zapolskiy <vz@mleia.com>,
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
 Michael Turquette <mturquette@baylibre.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
 Inochi Amaoto <inochiama@gmail.com>, Orson Zhai <orsonzhai@gmail.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Archit Taneja <architt@codeaurora.org>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-actions@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, Inochi Amaoto <inochiama@outlook.com>,
 sophgo@lists.linux.dev, Chen Wang <unicorn_wang@outlook.com>,
 Stephen Boyd <sboyd@codeaurora.org>, linux-sunxi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
 <20261229-clk-divider-get-val-checks-v1-8-7a2384e5ab56@amlogic.com>
From: Chen Wang <chen.wang@linux.dev>
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-8-7a2384e5ab56@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/29/2026 7:44 PM, Jian Hu via B4 Relay wrote:
> From: Jian Hu <jian.hu@amlogic.com>
>
> divider_get_val() returns -EINVAL when the requested rate cannot be
> represented by the divider table or flags. sg2042_clk_divider_set_rate()
> stores the result in a u32 and writes it shifted into the divider
> register without checking for an error, so an invalid rate corrupts the
> register instead of failing.
>
> Store the result in an int and return the error before updating the
> register.
>
> Fixes: 48cf7e01386e ("clk: sophgo: Add SG2042 clock driver")
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>

Reviewed-by: Chen Wang <chen.wang@linux.dev>

Nice catch, thanks.

Chen

> ---
>   drivers/clk/sophgo/clk-sg2042-clkgen.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/clk/sophgo/clk-sg2042-clkgen.c b/drivers/clk/sophgo/clk-sg2042-clkgen.c
> index 9725ac4e050a..1fa8afa710df 100644
> --- a/drivers/clk/sophgo/clk-sg2042-clkgen.c
> +++ b/drivers/clk/sophgo/clk-sg2042-clkgen.c
> @@ -205,10 +205,13 @@ static int sg2042_clk_divider_set_rate(struct clk_hw *hw,
>   {
>   	struct sg2042_divider_clock *divider = to_sg2042_clk_divider(hw);
>   	unsigned long flags = 0;
> -	u32 val, val2, value;
> +	u32 val, val2;
> +	int value;
>   
>   	value = divider_get_val(rate, parent_rate, NULL,
>   				divider->width, divider->div_flags);
> +	if (value < 0)
> +		return value;
>   
>   	if (divider->lock)
>   		spin_lock_irqsave(divider->lock, flags);
> @@ -233,7 +236,7 @@ static int sg2042_clk_divider_set_rate(struct clk_hw *hw,
>   		val = readl(divider->reg);
>   		val &= ~(clk_div_mask(divider->width) << divider->shift);
>   	}
> -	val |= value << divider->shift;
> +	val |= (u32)value << divider->shift;
>   	val |= BIT(SHIFT_DIV_FACTOR_SEL);
>   	writel(val, divider->reg);
>   	val2 = val;
>
