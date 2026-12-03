Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311876;
	b=5OvL4Cexrd8hilwwc0eREMuOL7yLn48OZxKebZjzOJOZ1P/9kTh6bH4ljNa+1Teq2vt8
	 wIcC4vHeDPPhGOyoeXlEc0PbovB+i7/H2Cr0D0bhvSyXyun0F8C5oH6Oha3ag55Vu1rhA
	 9DZqKToE5bmfbWHxmM3ee/PBFVoRv+POHxzlu4UHroa9bxeD+2Z4/QeLX/vBVYCk3esop
	 dYGiynbJYrpY61QAYMiQprIK1JOIxczy1EgWEtFNbAsSqGtohJqFcsbaGZFZlgl/ec0g0
	 YUGwfVcR1I3ByQngpxGueWK45l6E5yK1eEffr86cSBJ0FTtUN/rU/l1tQmJ71FqU8qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=;
	b=kDUZMMMavHygIBXRt1XVSZROPx0Ebtshw8fpIj3sbU3jR2QVyGmJQ2N2KfueKea6XUur
	 x4JC90cT5qxMLcJwbk6MGF+7WlrMjqnLKZjnzejjvngf5AopfPPk2DoHSWtyrzJY/8+4g
	 fCKySmXpgJLxa/Dp7eDrzfW98wbaVq8NabCT6A0V7eEdrjYf+LRqoRvIb69iuvkE322HQ
	 cb0eboc+Nj3AUI+DPHZmVQKuX9S49pQkCetrD7yuJkd5r/TZ8hJFuuSAT+0EWValArvQD
	 T0WENpRtlf7bhSXUjMsTvJ39uWdzj4yWTqwNERkPdw2Y1JDbBh9v93VyGHdtgZr1PwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WxgQsjes;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9B7606A6B5
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED9B7606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WxgQsjes
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so102276245e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311874; x=1796916674; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=;
        b=WxgQsjesFJKmhtrEJfDTd56qol1HckJpjDGRfnHBlPYgiACc9ZCN2egc0zw2D8iqgw
         l3p7J+QwNWGBeecuzJODWrHcZPoZy6nDLynTVo6UaEhAZFUdo82JJFhwdx814sjtLqpH
         1/mWhMTB7m23hbIvSLI8bEvttaB5DVAzf4zd40qA5/A2CP/JfHcCzM+q+RbDJRB+BFJZ
         MdsQ620QmahC3vtIU7zLFRMB/LO/W9sIBSf8HUlpaLSO8JGONYhblMhUh/sRdoadfMOL
         IjA7epnTGb74muCUveNPNT9ahyjjkk+R0JTJuz+peE4dmPSncDEuz39N+qajIyTy08jK
         gPEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311874; x=1796916674;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=;
        b=Gc/Oz7Xtog9G1xDbjogvJIMzR4aeGukdlHAeCNQGmLYlC4j155oy60lwTjykGtV6iq
         D2TwayBzNUXbCSf7URVp/Ytcrk7pUtEFTYDMJ6yRL5J7bih9okKRVCzL3plbE2q2P7Ad
         V78d1IAeI4PYm+fATi/5v5joS9d6tU6kU24BqFfFszU4jzdTb9NxCu9j2SRdTgxEPU1/
         AQ/SQVpVee/3EiATcifax0eQyxNRkIQg5tTBic50k+h3NHNnacgYYxElfIA7tVlPHWYi
         0LeGF4hu6ki4hTwnZFPi9DUYc+rkFv9G0l4pgVOiWYIAB/auWBIqRq+9YUax1ebzG0k7
         JNDQ==
X-Forwarded-Encrypted: i=1; AL+hErG3iw7OwTygYZl5UqO4i2SmezFE0CMhTiWy6dx4t0Yh6rqPxV+Zm1RCNIO3JP4Ciof9fOlBSJ0UIgmm5kQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s1jtBHKJKNllyq1phkWEHOBHaRO1GmWcqiZeyMM8Bm4+EBCT4
	Xts9JrkboQJNyElvVUdO8hg7xPh93mVInmgSP0D5yz6PDed9WHUA3Z36jNqwQ96EpGo=
X-Gm-Gg: AZFdTZc2EqHaB3X5slzITenhdxspL8rtywRMYapdFJOdEJGFKhQMSt9AAaDG2JTV2/s
	mlWaURmgxfYl8U4WT2R5zbKDeMwcJa6/cUBteAs/Jd4aV44F2tzHImu9RVMe3+Z2+DnvYlR2lPM
	YA+A/tHV9+6rOzlo0ChvuwyBqSlmYzGO1Kh7P8McGqcRaRvYnfIZijsgsEWgoUsDAgeBRiIw3IX
	zmPTsfDdcs/tkRnXbq89/a5tmlVHkmB98Ad1lqFuLyzxVCEwXqjR9934Nnhl+oZPDfBnhT5gc8P
	vbs32br3U5E8lBgdgYfepCyLVZ2SG8I9FZCMX0KIVZ7ztvOVLboEoEjxi3URjVpk9pELwGTCIuG
	LX6s4EJ+Jb8s1Awe0qK1bztq+t5BqheIAXSXoh07sIXFgcflV/1JNqF1brjUU/hSJUj+nuC/CYO
	TaeGUGQ8taJj0B3ulMBwYHqCRfpA0AhxKwBwLcrGRl115uBaBnv57owl7MQf5Oi2iavRshu0skK
	3+cYGUAqFvWlYHuZHHscETaL3Jnpzdu9EUk/UiiTTVfnMyyO3MjwT5vfghfDhMSk6SkswepT7BW
	TAmr6zE9Pl9oazZ55zm9mgG3BN0srM1bfpsv/DN33/BXKsi+
X-Received: by 2002:a05:600c:b85:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bb8892ca5amr866236955e9.24.1796311874327;
        Thu, 03 Dec 2026 07:31:14 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00664e8sm81718435e9.12.2026.12.03.07.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:13 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 07/13] clk: meson: gxbb: Model the PLL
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
In-Reply-To: <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.16469582315273042322.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1268; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=iJ3lBBGABd6jTFFiK4t+j78iQqBVJBVdvmrPlO7U0Rc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3Vacd5UTVOpLbaomz0its5hc3D9VZJ1P53bXbUmt6
 btvrBHqKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQE+Bj+l3/UWHo948GPixPO
 bNfI3TDh1IurX65t2Sn2oLtba/nP09cZGY4meRp3uZtcuf69mVXJpnN9ylzhtoaZHfMsTOzUV6w
 RYQYA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> The GP0 PLL table lists contiguous multipliers, describe it with a
> pll_mult_range instead of a table.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/gxbb.c | 260 ++++++++++++++++++++++++++++-------------------
>  1 file changed, 158 insertions(+), 102 deletions(-)
>
> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 2d5128c0bf9e..b7350788b73e 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -115,6 +115,29 @@
>  #define HHI_BT656_CLK_CNTL		0x3d4
>  #define HHI_SAR_CLK_CNTL		0x3d8
>  
> +static struct clk_regmap gxbb_fixed_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_MPLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 3 gives a divisor of 3.
> +		 * The hardware design sets the division factor of this prescaler
> +		 * to 3 to produce a 2G output.
> +		 */

Again paraphrasing doc.

-- 
Jerome

