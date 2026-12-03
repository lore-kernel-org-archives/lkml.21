Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311880;
	b=MNaVw3nWFooDhwXqJThjaf5TpaOWoGY8Ow4aYoQKkttP3FokcGKhkqGzw9Sj0mujljDJ
	 pOVMhcipgwGev72fd3xMOsnEpwAsFotzxNAl6P6xnpbhOLW8vxA+3E2ARNEfFFyzfnd6f
	 bcuy9CcjMoNmmEOVlnkkcJIXDFn9UQO8SsQk+4LkrBAbLWNtcFH2E7rFKkMOht72W2ZgX
	 7LurgV9sapQShP4YOEK+zq3G/WQjv1zEEgQk7phbzBAq1/eYQPnqi6VGETWC9yyrq9Q78
	 wWhTIk5WvDRjlzl8UYIfrK0yQk3dkMgY35uLSUL2pMjbbtlngWujZ200iLehuoreUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pAZjrA7vaDdz4nx9smaFEHsoU1cheUAeYFstoC9Ea3g=;
	b=ABQfZDh2d8PZp+PNZPf1y9pkXrxS1ip+ZkncR9WTRfXFqDPmEN8NrxUS/5H8qLv7A5fE
	 5vji1cVzBwCcljqFXrWQNyvguyGo08Yl2DfxEaIt8xURzf2/O1Bk7xuDLIiZ6FSukRrlW
	 4huj6dMgOZ+THJ0fNEWrNh5aLaScEQDwR/K8OadsRMc9hamugZbXlkxvj8Buk3YwBdzTv
	 8VGM30S1n1fiIwBF9qvsLikiRs6slM0Uu1UyX4iuKkJNwqkL2h5HE9UQdAqWQqYdbZthn
	 5LYwMmP5CZyAbHp2WxrUWLbJOxYmY1pvZGcIshxCeFmX0E0DmQI/6pHVs19a7C+wvCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BeDix+Jg;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B34060A2619
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B34060A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BeDix+Jg
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so119418605e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311879; x=1796916679; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pAZjrA7vaDdz4nx9smaFEHsoU1cheUAeYFstoC9Ea3g=;
        b=BeDix+JgKjJETgkngM7JoyWHuD20Q9xvtXtGlRdraihqWDHdQqDMnXgABPs+JL99Yx
         YG6juXE2wlzzgUcTtG7HW1DYtOmB2GhKNToivfu0RmfD5PNBCgRh4Lk0vPacm5F6yN6u
         /ra0QfJNwTWjkIM/+TOgvb3c803DdVurqVbaJTTYFgAudH54k/MHbiXuQAKMvK5LKD+R
         zBtLaUFAeo0j96jdcSyptOaBvODRSPGsixiySeJgymiXMwpUaqSkI/81Nv+3bC9d9DA/
         i3UI62XvhMtZiKhXTyzifZpUHMRMknAq7I02Qwq3M/5ZhkH66yDuXrrLrPdt5V7Sagys
         J/dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311879; x=1796916679;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pAZjrA7vaDdz4nx9smaFEHsoU1cheUAeYFstoC9Ea3g=;
        b=gtV4ZczVyr6RLbh00XIqc84ZOZP3sVVhGO98S38000iBhmI9dy3c8eqM2oMHOX0HKX
         XL8iV0mYiu1R7DbKB89bbVILIKZZajQBsv0Kxo+tzgjO9xDMXQEyQ+XRTyBmrZUxCy1k
         ZuhCiQgLgAZ8wrkTT+huT7YOyOadAOrIRXRcDTsj346DZGP6RLEtasJu4L6atyjr2uBa
         AxlhWqZmljD9hHjfiWzE4eFujOlMNwC9n0MWtgJpETWcJnltsoDxwT0QvUUmCvGxyKle
         HaSY9AFZHelkNCwtDyAunREF4KCTP9oXRa6/vrxpnJU5mbzXUycz1uCJFrdduUJhWa+0
         erWA==
X-Forwarded-Encrypted: i=1; AL+hErEc4xEhXNhBL41IkATwKm4mVpWGrkBjamJBhSSYH2q3oFqxQmbRNyRK3ixmMRZKl7TsodG2Szw2UGnVz+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VNxhOjeN1lfeXzf9Fg0TSJq1PVLRiADaIz9ZLp8eovgvFod9T
	sj9QxP60BEJwyVNvJ0Fm3OhuvEv+OowaRnFGUd+7XMRFxu4MAvf4lHbRR6lOyYlFRwU=
X-Gm-Gg: AZFdTZd1uuMzWdhW31bAW2xLkioapK3ZGEXJoMisRyeLfVDPyubAJ1PhTCcY+av2J+I
	zJSKiTihQj/aw1FzUNOyFXmGVbjKQTAmGia2By/BaZfOwh1dnZaPoSGyGjF0R2OIpJFakByfuN+
	WhqB7scSz41vCDDU7SVXAg3XH02spbtK0HCqnSfGxbPEp/DdL0ksIn02z/J+wB5j5/lNIOHF9Qh
	EADV/YfU2VmWUvdVTpErCDw5YGdrxReW8a1wY6xEmh02SZXzlHl/Aunwgbja71ey/1DnFWG/uUL
	5lHEUqItNyA1ziCj/zbTnZGhQnX++q6th4Alr+SNrHbDXZkIwMRLodx4pGQ7hPHtCw3t/P8JDfJ
	dwWqIyCPF/FwltVs32zdxn5pvjQqOH9dUst3QSNPgvOP+UyRiQy9de/Y0/rv2sjCxlJPwuNvMmt
	gLhiSurRGWQ1Po5O/SZS9eTiKE2SFExYEcjVyGHu9TaugMdTzKuJQB8ye71PrlOaixuEJV2nk0z
	CyFcmeRm9KStIXu8hCPpM5rEcb9stULFp9MdER6JSu7YG53blTE2QqV8K32VKAadGppFFRSVRHp
	8ZUHRH2ha6gEDsgpOnXhbDxvuExCbvpjUqI8g8GBI6OP7+ri
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr907379125e9.13.1796311878747;
        Thu, 03 Dec 2026 07:31:18 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005fa80sm80284245e9.8.2026.12.03.07.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:18 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 13/13] clk: meson: pll: Remove the dedicated
 n parameter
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
In-Reply-To: <20261201-meson_refactor_n-v3-13-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-13-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.17231959955084064873.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8234; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=PWjFAtlKst5yjIqPkm7vxP/ShrQqNEFXa9TR42dUS1E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3Va73v1mbzmzfP/12XPPrzAuqNfddL9xvzpnt9bdn
 q/3l/3v6yhlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBEzq5lZNjC1lbId+ZDeHtt
 el33U/30Mqs/iyJuKTemmd0Nje5ZOoGRYaM92zX/HZs26H3e41yaz9V9onK+/ddVpY8YD8hJlrb
 84gAA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The Meson PLL framework models the PLL pre-divider (N) using a dedicated
> field in struct meson_clk_pll_data. Since the common clock framework
> already provides a generic divider implementation, there is no need to
> keep PLL-specific support for it.
> 
> Remove the dedicated n parameter from the framework and simplify the PLL
> rate calculation accordingly.
> 
> The parent rate is now negotiated on every rate request: the middle of the
> multiplier range is tried first, then the boundary the computed multiplier
> overflowed, and the request is rejected if the multiplier still does not fit.
> 
> The PLL tables are arrays of struct pll_params_table entries, which only
> carry a multiplier now that the pre-divider is gone. Replace them with
> 0-terminated arrays of unsigned int.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/axg.c     |  10 +-
>  drivers/clk/meson/clk-pll.c | 241 +++++++++++++++++++++++++-------------------
>  drivers/clk/meson/clk-pll.h |  14 +--
>  drivers/clk/meson/g12a.c    |   7 +-
>  drivers/clk/meson/meson8b.c |  58 ++---------
>  5 files changed, 150 insertions(+), 180 deletions(-)
>
> diff --git a/drivers/clk/meson/axg.c b/drivers/clk/meson/axg.c
> index 8c5a2640324c..55c0f4ffb075 100644
> --- a/drivers/clk/meson/axg.c
> +++ b/drivers/clk/meson/axg.c
> @@ -838,13 +838,7 @@ static struct clk_regmap axg_pcie_prediv = {
>  	},
>  };
>  
> -static const struct pll_params_table axg_pcie_pll_params_table[] = {
> -	{
> -		.m = 200,
> -		.n = 3,
> -	},
> -	{ /* sentinel */ },
> -};
> +static const unsigned int axg_pcie_pll_mult_table[] = { 200, 0 };
>  
>  static const struct reg_sequence axg_pcie_pll_init_regs[] = {
>  	{ .reg = HHI_PCIE_PLL_CNTL1,	.def = 0x0084a2aa },
> @@ -883,7 +877,7 @@ static struct clk_regmap axg_pcie_pll_dco = {
>  			.shift   = 29,
>  			.width   = 1,
>  		},
> -		.table = axg_pcie_pll_params_table,
> +		.table = axg_pcie_pll_mult_table,
>  		.init_regs = axg_pcie_pll_init_regs,
>  		.init_count = ARRAY_SIZE(axg_pcie_pll_init_regs),
>  	},
> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index 29b5222983df..cbe1da6fe636 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c
> @@ -14,7 +14,7 @@
>   *        +--------------------------------+
>   *        |                                |
>   *        |             +--+               |
> - *  in >>-----[ /N ]--->|  |      +-----+  |
> + *  in >>-------------->|  |      +-----+  |
>   *        |             |  |------| DCO |---->> out
>   *        |  +--------->|  |      +--v--+  |
>   *        |  |          +--+         |     |
> @@ -23,7 +23,7 @@
>   *        |                                |
>   *        +--------------------------------+
>   *
> - * out = in * (m + frac / frac_max) / n
> + * out = in * (m + frac / frac_max)
>   */
>  
>  #include <linux/clk-provider.h>
> @@ -31,6 +31,7 @@
>  #include <linux/err.h>
>  #include <linux/io.h>
>  #include <linux/math64.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
>  
>  #include "clk-regmap.h"
> @@ -52,8 +53,7 @@ static int __pll_round_closest_mult(struct meson_clk_pll_data *pll)
>  }
>  
>  static unsigned long __pll_params_to_rate(unsigned long parent_rate,
> -					  unsigned int m, unsigned int n,
> -					  unsigned int frac,
> +					  unsigned int m, unsigned int frac,
>  					  struct meson_clk_pll_data *pll)
>  {
>  	u64 rate = (u64)parent_rate * m;
> @@ -66,7 +66,7 @@ static unsigned long __pll_params_to_rate(unsigned long parent_rate,
>  		rate += DIV_ROUND_UP_ULL(frac_rate, frac_max);
>  	}
>  
> -	return DIV_ROUND_UP_ULL(rate, n);
> +	return rate;
>  }
>  
>  static unsigned long meson_clk_pll_recalc_rate(struct clk_hw *hw,
> @@ -74,19 +74,7 @@ static unsigned long meson_clk_pll_recalc_rate(struct clk_hw *hw,
>  {
>  	struct clk_regmap *clk = to_clk_regmap(hw);
>  	struct meson_clk_pll_data *pll = meson_clk_pll_data(clk);
> -	unsigned int m, n, frac;
> -
> -	n = MESON_PARM_APPLICABLE(&pll->n) ?
> -		meson_parm_read(clk->map, &pll->n) :
> -		1;
> -
> -	/*
> -	 * On some HW, N is set to zero on init. This value is invalid as
> -	 * it would result in a division by zero. The rate can't be
> -	 * calculated in this case
> -	 */
> -	if (n == 0)
> -		return 0;
> +	unsigned int m, frac;
>  
>  	m = meson_parm_read(clk->map, &pll->m);
>  
> @@ -94,21 +82,20 @@ static unsigned long meson_clk_pll_recalc_rate(struct clk_hw *hw,
>  		meson_parm_read(clk->map, &pll->frac) :
>  		0;
>  
> -	return __pll_params_to_rate(parent_rate, m, n, frac, pll);
> +	return __pll_params_to_rate(parent_rate, m, frac, pll);
>  }
>  
>  static unsigned int __pll_params_with_frac(unsigned long rate,
>  					   unsigned long parent_rate,
>  					   unsigned int m,
> -					   unsigned int n,
>  					   struct meson_clk_pll_data *pll)
>  {
>  	unsigned int frac_max = pll->frac_max ? pll->frac_max :
>  						(1 << pll->frac.width);
> -	u64 val = (u64)rate * n;
> +	u64 val = (u64)rate;
>  
>  	/* Bail out if we are already over the requested rate */
> -	if (rate < parent_rate * m / n)
> +	if (rate < parent_rate * m)
>  		return 0;
>  
>  	if (pll->flags & CLK_MESON_PLL_ROUND_CLOSEST)
> @@ -139,58 +126,77 @@ static bool meson_clk_pll_is_better(unsigned long rate,
>  	return false;
>  }
>  
> -static int meson_clk_get_pll_table_index(unsigned int index,
> -					 unsigned int *m,
> -					 unsigned int *n,
> -					 struct meson_clk_pll_data *pll)
> +static unsigned int meson_clk_pll_min_mult(struct meson_clk_pll_data *pll)
>  {
> -	if (!pll->table[index].n)
> -		return -EINVAL;
> +	unsigned int i, min_mult = UINT_MAX;
>  
> -	*m = pll->table[index].m;
> -	*n = pll->table[index].n;
> +	if (pll->range)
> +		return pll->range->min;
>  
> -	return 0;
> +	for (i = 0; pll->table && pll->table[i]; i++)
> +		min_mult = min(min_mult, pll->table[i]);
> +
> +	return min_mult == UINT_MAX ? 0 : min_mult;
>  }
>  
> -static unsigned int meson_clk_get_pll_range_m(unsigned long rate,
> -					      unsigned long parent_rate,
> -					      unsigned int n,
> -					      struct meson_clk_pll_data *pll)
> +static unsigned int meson_clk_pll_max_mult(struct meson_clk_pll_data *pll)
>  {
> -	u64 val = (u64)rate * n;
> +	unsigned int i, max_mult = 0;
> +
> +	if (pll->range)
> +		return pll->range->max;
> +
> +	for (i = 0; pll->table && pll->table[i]; i++)
> +		max_mult = max(max_mult, pll->table[i]);
> +
> +	return max_mult;
> +}
>  
> +static unsigned int meson_clk_pll_rate_to_mult(unsigned long rate,
> +					       unsigned long parent_rate,
> +					       struct meson_clk_pll_data *pll)
> +{
>  	if (__pll_round_closest_mult(pll))
> -		return DIV_ROUND_CLOSEST_ULL(val, parent_rate);
> +		return DIV_ROUND_CLOSEST_ULL(rate, parent_rate);
>  
> -	return div_u64(val,  parent_rate);
> +	return div_u64(rate, parent_rate);
>  }
>  
> -static int meson_clk_get_pll_range_index(unsigned long rate,
> -					 unsigned long parent_rate,
> -					 unsigned int index,
> +/* m_hint must be non-zero */
> +static int meson_clk_get_pll_parent_rate(struct clk_rate_request *req,
> +					 unsigned int m_hint,
> +					 unsigned long *parent_rate,
>  					 unsigned int *m,
> -					 unsigned int *n,
>  					 struct meson_clk_pll_data *pll)
>  {
> -	*n = index + 1;
> +	unsigned long pr;
>  
> -	/* Check the predivider range */
> -	if (*n >= (MESON_PARM_APPLICABLE(&pll->n) ? 1 << pll->n.width : 2))
> +	pr = clk_hw_round_rate(req->best_parent_hw,
> +			       DIV_ROUND_UP_ULL(req->rate, m_hint));
> +	if (!pr)
>  		return -EINVAL;
>  
> -	if (*n == 1) {
> -		/* Get the boundaries out the way */
> -		if (rate <= pll->range->min * parent_rate) {
> -			*m = pll->range->min;
> -			return -ENODATA;

The correct error would be EINVAL and what you are doing is incorrect

CCF determine rate is a best effort operation so you don't error out
on this. Simply compute the multiplication resquested and round it
to the best the PLL can acheive according the tables, values, frac
and boundary.

-- 
Jerome

