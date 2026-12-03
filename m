Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311874;
	b=w0qgmIXsj4Ej2Ko8xn7a/o7m+MpLzqsDsXmJQqz5NARPCnzINOrpdeiVG5kEb5bfhd1U
	 xgPi8cdUjgbd04Ag03OAxP8IVIQMfR1Evofob/SCZDMLbocEObWy18Ua4rtKAWVbZJYFz
	 P+J6UAnwaXKTxFsmNABwNiVC8+Tu46C6YXzZPAdGVmHqBAFR1m/FWa13669FX/6aYKkD0
	 2Gp4BekBFGGuPTs6OLwxchTiYkQjS3QeU+uyjO6zwG6NqXQwuGUQqtgBOrmIPcg24/G9f
	 36ckZ0YHckcJvW4YKA1wnE51aMprlTrwGNYjZJdfFFaoF7cHbVVMqwoog2pFnGXXIzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bKA4FShNggEuCGsT1ACFR4DgluZT2T8F1eE+pCjvhmw=;
	b=W57Xy3glIwKO0pvWayWoX5b9cEnMRALDj03uvDrQ/MiCbqYFexHv3UoXr2nvtr3OKLAJ
	 twnCurzF9BGrlp/nXLxFky2DOqvmVfTI5C0ArHHvyy6FThP1/XHOVXVewWpthv14wwgBq
	 NLBEApR3UZd/xN0hyFIU0R0ftNvT/RyYWqYeu47MqcK/npw4fLVa0GHEhgANmeX2+jMZi
	 raqEjnH9fOPqzoIuRWSatn1YIaAyDSOlNe+dsxAWiX8g+ycsDwFOVO+ytfxd8x/Q5pG9a
	 PhYKibx04FB38y0pE22GAW42wl4mWhItmA8iJIUkvjDmLEFROBYuOnDtY8iLVGPVPjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=V1XmNXRv;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED40606A68E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED40606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=V1XmNXRv
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a357b1c649so8199119f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311873; x=1796916673; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bKA4FShNggEuCGsT1ACFR4DgluZT2T8F1eE+pCjvhmw=;
        b=V1XmNXRvQhc1+CHfkDvWqERnuA80YkigfP0l2xL58ifcBJ1alINtbvYNDA1E9oCmB2
         aD/183ZNRU8FftdgwKf5PDy5we/LVRbfcL9COz6Ys7I7RnHZJqltqiCLBhzvBrt2leXh
         MuIL/c4W2M75ujkVYsfJPFAQ+hY4ESWz/QuVRy2ljgxe3Un7P7N3Wc7cxyQT/Cnh2lAY
         VZ/Ti46tf70IlZ5q6UWg9/ecwhH4BVXjOVckLRRwtjuHc2aGrlZ18eYDAh/1pUe/rXya
         p7DoU19qNCjaL0pRnpD9rxAwCH6Mr3rGVPIiA6tYdCJLJZjBxGc7WQ874Bi6a2P8JwaQ
         gegQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311873; x=1796916673;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bKA4FShNggEuCGsT1ACFR4DgluZT2T8F1eE+pCjvhmw=;
        b=DXAjF7EwRGPCFvUHUCcYEjvnH3taTTok9Cojj/X8vOoSQqcifmQ7DY5WOLUb0iO28n
         n8j33x4uqU48fN4OkP6r9eAp2OkeNeafwv4eIj3vdorqk7kBk8AUK47FfECtvmKN6ujv
         kLGmSGgS+asQ34mMx0cxLwOUYHdH5aeYWMX2cnV2bkOtkAcer+m7nzwNuxXX1U/JcNIr
         oHROgTOI6fVA+x8sWjbii2lfHMvjoT1X2XEAQ1ZrndcUNxVCJ5xEmflXu0LUrk77LYxu
         Hx7L8ZkkediyEJMKAxnuz0bkgnNQwGwoMUaldwDzU3noXoJfRMGsVKGjtEOlk2F72QqW
         PNAw==
X-Forwarded-Encrypted: i=1; AL+hErFq3XoqVXoukMFHQZV0R03rQRDZQJ3Ny0MHLhl0DCQoONeYW2qKbc5Bh6v/vDShTQosVgHDfpEUA74xrfM=@vger.kernel.org
X-Gm-Message-State: APuU4Z92MVOWrYYye8otEgv2qhwYlnTfQgEarx2nwkCUIbzI5UbDbQ+m
	PL+sHDk7rEFnQKG++CHZs0qZwvRAsLKKw86sooo6fgbROJ7R3rB683mZ9rt4idvCDng=
X-Gm-Gg: AZFdTZe7zSgoLjSG73K0LZX5esgKQF7zz0Hin2D7Vz/Gkbivfwx2sroExRZMbcJcGTB
	ZYxjaspuFH0MXW0hoZd5g0TBqP+WLEaYsGv0e0StrKhhjJqRXM6Sc1iuYCRQELjL5GafG4Pb88X
	1hhS+zTyu9qp1jq5OgiAFkzfiOyPNqseEKqqXO4WFLhIqx+gm9TnXDtZS7mwrXsTdvQMsLZCc2X
	laljYlx+StGV5NLk1VUvcHDUhmqHMATXw67/92+H0B6PeGrneOGsSvKjkVReGOa7/X5rIunc3Mq
	yHxFJ6BNqU6UccgxBY81Bcj1OvLZz09SxU2ZT4L1PzfeHWpbcQcjzD1VlIJ6JvXuuOZRkDJf4T+
	+/ZN18jE0awXElWOHE+9zLVn4WAq4BtKrjfMtefCX/7MXXAtJ1v8ZZXQqbkDirul7suqo1EFS4J
	q10iv0rUbyEcKvGLwvZzFPhdk1RMnWLeSUGjZyHjiclDIOP8x5faPyA1TFsh94wqB9G9xbKnYRc
	erLJXgQlXd3eHHsfGUwqH82EpF5hb30+LDSdJo48I2zcHWX/+lLgLr3prrhm2Tmp1edxl/4I5sJ
	gbaZ10dAWCaoYB4IelTm9k4NVgfg2sEgToQJ+2tbElVyVyoo
X-Received: by 2002:a05:6000:2406:b0:4af:e519:ccd1 with SMTP id ffacd0b85a97d-4afe519ced4mr83222362f8f.49.1796311872940;
        Thu, 03 Dec 2026 07:31:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85991912f8f.2.2026.12.03.07.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:12 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 06/13] clk: meson: c3: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-6-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-6-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.6102748928711133805.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1319; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=9jcEggjr/MQk91nAXdJ9/3kwADof3BGwaI4IZFqxE4s=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VaxSj945S3UP2oK7GgrK0pafvrGRSel8LmfQySCn
 9ll6/F0lLIwiHExyIopstRwV4u/k9T6Mmu6zm2YOaxMIEMYuDgFYCLz7zEyLBPf/jRZ9edB1QXa
 +5ss7gjnOPfcXHWE9/jOvKqkyt/NQQz/3bTTr7LtuHRm75vKEmdtha0+4ZsTf298YXpiVkZhUMJ
 dXgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/c3-pll.c | 97 ++++++++++++++++++++++++++++++++++++----------
>  1 file changed, 76 insertions(+), 21 deletions(-)
>
> diff --git a/drivers/clk/meson/c3-pll.c b/drivers/clk/meson/c3-pll.c
> index dd047d17488c..984f43f1c76c 100644
> --- a/drivers/clk/meson/c3-pll.c
> +++ b/drivers/clk/meson/c3-pll.c
> @@ -230,6 +230,34 @@ static struct clk_regmap c3_fclk_div7 = {
>  	},
>  };
>  
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table c3_pll_prediv_div_table[] = {
> +	{ .val = 1, .div = 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap c3_gp0_prediv = {
> +	.data = &(struct clk_regmap_div_data) {
> +		.offset = ANACTRL_GP0PLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= c3_pll_prediv_div_table,
> +		/*
> +		 * CLK_DIVIDER_INVALID_ZERO to report 0 Hz during registration.
> +		 * The same applies below.
> +		 */

Paraphrasing the flag doc. useless

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome

