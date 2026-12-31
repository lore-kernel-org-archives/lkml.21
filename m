Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798698923;
	b=4SDnCwILuuH/EGMkPlcviiz+4c/qvrwsxjFSlCiEw1K12X4I3THo66ICaPNiqAdTRJOm
	 xIr/gujmp6Z+2b2YlzcOegklLBQ6O/Sg11AJLkxXCRtqVPb6xfttlEAw6BShe6RFd4zXd
	 0k7GkO7zlvMO8KU569Tl5xgjzEeQqO5JjcQdd0GJ0V1MAkItnEgcIcWD8Vm9nqX6GhatG
	 0y02pnrvIsW8ngqafw0DAO1R694yaDiVVjU3c1H/TUqBw8kMlk9/zwUrET8om9d7Jihw3
	 ktlx1wwWwBuaXFfP2jlXGo2Fj1zID1vS/h+S3N99zQ34/oa5Ah7IWffYw3gdF9FAPrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
	b=l8RGSq5dkUfr1QvzZHmmRyiM02ZKaw6ppZPA931tWHphEkVySa2SRbanupnwPW+h+/4C
	 LHHiJ/mxz3ygTVebtplnVMpTAAgkW9rXpWurNwroXIhFJvO3AFY7Z1EnbYQBUqfoX7wZH
	 1sqi7npuir6ZA5uISIZ3rQzVdsNJ/7B4sQuzXqAI7h8RUM+1DLj4GFGSkVfpbrqqfMIJo
	 2nqbNP/Infj6V8RTDlc+gDYEVdSKFo1NM2FkOwDT3H6p/xB1Nm62OalLQcGG3TMu2TpFd
	 /5RartpLKKEyhCdp+ZToyCpO9dGy2CTSm5g6VWPGx4+oXKK4fkyE7I1nfdCW9TlNSAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=summations.net;
	spf=pass smtp.mailfrom=summations.net;
	dkim=pass header.d=summations.net header.i=@summations.net header.a=rsa-sha256 header.s=google header.b=OBkAuckT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822F5606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 822F5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=summations.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=summations.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=summations.net header.i=@summations.net header.a=rsa-sha256 header.s=google header.b=OBkAuckT
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso5413275b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798698922; cv=none;
        d=google.com; s=arc-20260327;
        b=bj5upaUVjCO86+hwg/zuaMJjLxbDZ1s0ne+CV8RLueJnvQs28DXh6YfjATSD6x1cJp
         GNQ8U2vLU11/BE3/v7H8+pkf2MxQ8aO7htlcIc2ONRwy3JpZ9j8s+cjJrQOTrzYveqLt
         WLse6ibNL105yfXBVbN+uRUpB3YUzxJLPB4Up41ibeyBu5G2z2n4p6XuWZQiRVlY08HO
         T2QnynCVY2gRiDqDe1CWVXC3/t/mIVu1AdshDg2sXWhSsiPyJoVEhjx8Uen1UpyYPwOV
         58UOnIo1dz2b7EKDfYw23MUGYGbB8T8BF0oX+qaA/gHNp3dPtSaPuFjXDSyACMm6MATP
         CZ/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        fh=gk+jmIJPscbYilcyfP81qTPvISDqRbrG7ywxG9LHciE=;
        b=Bwp48IMExH5NyCyLUfGvYh0cEQIPxECYPmBSXelVv8Fj9HJkTqvzv9bbCECoxMN5Cc
         BZQatq1ygt/EM6/Dg/0hMmswuFcvpKY/qqh7CECTX+vS2G0WWvyV+Vu8ZmJA0RhTLiqo
         XseEfaxdHZ8uQvekIUttS6eHDXH1IK5gOe6sHuIedxA/QqA+2uMq2OoR3YPy6YJzuVSD
         lyuVqvlTMMMRcAGlB+FT4fQHzgyyz0PRVhtLKrXt8zUVg57gKVDaINXjiKhsRWc6Dm5A
         1Xag6jDoeVWc3m1isFUtVLUAaLkw7AlDQQJA5e9TOKOy71sJ99pYsJDbMcpjx+ot+BJh
         JTWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=summations.net; s=google; t=1798698922; x=1799303722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        b=OBkAuckTwOrjvAKx6Ikuua+3W5ThNKEmhxoaosIHVLrvFM7/jPEUmOhIaPB3YSMI7W
         XhJZavvX6DLP2tM2W4Jgy2sCrgq+TzVZ6LRJLThWUCoGVlKC2jCaxuT1NJ6isr+SiNlF
         HnMoURa8bUDlFRXCfaT73okiHwGGyRqqfZlZ+PkUPFCKiiuoME7pgml/mjGGsEF1YY6f
         GZiKmW/pyL/Gg0RLdIZvRVrEJ/VYVcYE8dIfJraBfax3aeOrh9b5snVavkOpU/Fpx1Qy
         EK/XqzEFEL3Mxk4s7yWRe5AOpbe2n+CAQBvZGDFvR2I0SBqydJLZRJ3CcBSrJ+8BeQKU
         o6Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698922; x=1799303722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        b=qg9m4d1UZ/gy7ormb8tX9yEm+TG+fgP4uHj9PsAhCIphc7lxBgcOOzEVuK79w/XZbw
         5EWyuLc7gfnrtzmlvaVtK1BsiCQm8Fre9zZQuvJnxZp8grAvr1n+j8hZOFIIKtrYtMLH
         NF18Rz1QIPyiQlfE8qpyDtFCLHFY31DhICHFvRJoRDa0Iu9pBo2CyBv2sm+k/MEGXHMo
         N5nvIq4IfAso2AAyS8PQYq852LrCVE+YHiP+LvUElToeJJ2x1ly2fdG+YMxCnne8WoSt
         41sePhWvGRjinmE+52UF16uzgI8SCs+iJJZDql1z8wFM1gdGu4STlXZieOPW6ob7gAtk
         4Mgg==
X-Forwarded-Encrypted: i=1; AL+hErEQrVJu3e6wV+CD15a4tA8IrE8kq6FU/gAyM+H4uHFOGoH4tyxWmn7cAhlbItOj2T+BxYd9+blV4ryMtmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2gmbrEtWcP3yAYfRO3To6Zp4LkQmOzP0kWSg7+W9lqlOA8BAd
	OAq7pNm4Z6yPouhDFSEo2l46OuALJm7kJS1xcC4cXNiqZkCxskXSU6QC1szkGKtCTvjKXt/CBSR
	AEZFNfKZmyjSB7+E3mnSrhl8+BAbYV60iSTzXt9ZQAvp5g2wL+jSCzJPT
X-Gm-Gg: AZFdTZetOzNXlTx0Qymmusah7BWNd6J5zXijxSWFP1cxWsrrPevOKduV+MD3iBnr+K2
	e60yuNTL+M8iBHfIE0NLo5iUocbaTIfWtJHpnljQ1gx2zMUlX6c9PxrdywQNISkwrcOD9IsZlLV
	JMG0nOI1dFfauE/Yq1jNzpaB4dBeTU6KsDx/u8zyzXjFEUiizNzTM/9zXNSPhJ8q3ODWMGqiwRD
	Gs2zaqg9ztjGnTjXums5qDOvrolZ/zg662QxWpDzQKvdgfWUYPNfhBlLsWtmx1bJPtslPnFxvl+
	s5uk5Xhr9q1VjxopJ8u4Tkz44hsN50fqWMwpxop03t/5UXe65Ell8THe5HgBFH+IyZbKbMGrAJ9
	hfwnwgiaua+JTJ7sxk+QqKiIwhIsDJLEhP9wWOtJTiWwJsSI4oERJDeKaSSk/yBECfRnkiaJGgd
	m0F5blvFOkyl8xrA5sf/GqYbjiqjYnM1EvHEl8K+RXsuPg0BY=
X-Received: by 2002:a05:6a00:84c:b0:8e4:4784:d8bd with SMTP id
 d2e1a72fcca58-8f274c6bd08mr24642209b3a.14.1798698921725; Wed, 30 Dec 2026
 22:35:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219111841.3283114-1-liuc63@xiaopeng.com>
In-Reply-To: <20261219111841.3283114-1-liuc63@xiaopeng.com>
From: Rahul Pathak <rahul@summations.net>
Date: Thu, 31 Dec 2026 12:05:10 +0530
X-Gm-Features: Aa3M54rabZn7KqwKL7ayfDQErt0J5Qc2GEZQUy3ewojfXmkC8BzxZGil-V2MNAc
Message-ID: <CABdD5xmXPuu7ppQXTJE+HWTZVCqdQ=CGQs9vUfTqT=8NBzC11A@mail.gmail.com>
Subject: Re: [PATCH] clk: rpmi: keep the number of discrete rates within the array
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Anup Patel <anup@brainfault.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lin Qiaojie <linqj@xiaopeng.com>, Paul Walmsley <pjw@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, linux-riscv@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:48=E2=80=AFPM Liu Chao <liuc63@xiaopeng.com> wrot=
e:
>
> The discrete rate list returned by the firmware is stored in the
> rpmi_clk_rates union, whose discrete array holds
> RPMI_CLK_DISCRETE_MAX_NUM_RATES entries, and both the first reply and
> the follow up replies are copied without comparing their counts with that
> size.  A firmware that reports more rates than the array holds makes the
> driver write past the end of it.
>
> Refuse rate lists that do not fit into the array.
>
> Fixes: 5ba9f520f41a ("clk: Add clock driver for the RISC-V RPMI clock ser=
vice group")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> ---
>  drivers/clk/clk-rpmi.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/clk/clk-rpmi.c b/drivers/clk/clk-rpmi.c
> index 921296aafa68..a1bed834d927 100644
> --- a/drivers/clk/clk-rpmi.c
> +++ b/drivers/clk/clk-rpmi.c
> @@ -243,6 +243,9 @@ static int rpmi_clk_get_supported_rates(u32 clkid, st=
ruct rpmi_clk *rpmi_clk)
>         if (rpmi_clk->type =3D=3D RPMI_CLK_DISCRETE) {
>                 rate_discrete =3D (struct rpmi_clk_rate_discrete *)resp->=
rates;
>
> +               if (le32_to_cpu(resp->returned) > RPMI_CLK_DISCRETE_MAX_N=
UM_RATES)
> +                       return -EINVAL;
> +
>                 for (rateidx =3D 0; rateidx < le32_to_cpu(resp->returned)=
; rateidx++) {
>                         rpmi_clk->rates->discrete[rateidx] =3D
>                                 rpmi_clkrate_u64(le32_to_cpu(rate_discret=
e[rateidx].hi),
> @@ -275,6 +278,10 @@ static int rpmi_clk_get_supported_rates(u32 clkid, s=
truct rpmi_clk *rpmi_clk)
>                         if (!le32_to_cpu(resp->returned))
>                                 return -EINVAL;
>
> +                       if (clk_rate_idx + le32_to_cpu(resp->returned) >
> +                               RPMI_CLK_DISCRETE_MAX_NUM_RATES)
> +                               return -EINVAL;

You can rearrange this check like this -
le32_to_cpu(resp->returned) > RPMI_CLK_DISCRETE_MAX_NUM_RATES - clk_rate_id=
x
to avoid potential wrap around on RV32.

> +
>                         for (j =3D 0; j < le32_to_cpu(resp->returned); j+=
+) {
>                                 if (rateidx >=3D clk_rate_idx + le32_to_c=
pu(resp->returned))
>                                         break;
> --
> 2.50.1
>

With above minor comment -

Reviewed-by: Rahul Pathak <rahul@summations.net>
