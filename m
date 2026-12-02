Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251229;
	b=0EtAq/I9N9po6OK2wxSFOhWW9LWMTyFesOWptBvcXO2XPuVmKT7N/IAv1S+/Ta/TzidT
	 PngTLE6GaIAY8XZS0GChGcWOPFk7KYa5vJGvup2fH+5+kF3rbZHImlXRr27wv5w9QgrDX
	 eV88+kGw3E5rWYMyNBuOuqMy9SDEio37REbGqtiAMFUjrBn4BluwWKT/Py8zURm0FgK21
	 vQqoUQl8z0WHKixl1iA/9+1wKcZK6bjwa67qyCey1OaHVPViIb/rg8Rxdez5a4hNZqJeX
	 YJkFEwsdh+1YabUy2f1Funff6pVEyvKbVDjOVwkhRNGhB5pANIMli2ryAREtrttRwag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
	b=OBD+zqjqelpcgMnQM8x8XnI5jHDtgyIITuZ+zdlxiOlBTuEt1vTvZN5DrrB9/io/R+I3
	 rxx+waNzqBxLYAP/WxvKpV3bra6JupJ238P2+2TVFZh0PboRbchdpfVvTTH5loJmJ2THH
	 +I38NcwOHKlhx/2t86JSbyGVNR2gFg5OQ2rui8/Cp8EuxKfmA8aNmMf88Ny9gcJJhSIJN
	 BUMWWrrhUNkXdNq3d3wg/qXEy0cKjo8DYDO1lj0JiekLu5AbD4FSBoIxrmpiN+4WcQ+V2
	 aNsxrY4Enn2gQu0/1BuobANaQKG/KayJYkBnQURq7cl/pA4TOj5q0GmS9WM5IeEIVQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXswzSS9;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E35606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E35606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXswzSS9
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so13008126f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251227; x=1796856027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
        b=sXswzSS9DN2CjxKM/UvARkUJVbOdIDWs3g8UsXopzaAVbe0AfocYdXpSy9U8JNmlL5
         8JgpGEUBo2u36Dcu3b+KLII2Uqm/knYnxM139UKLAPOmlPY1xvFAITNZlcStboVvidRJ
         O7pwDvxZjUHENobT92/SaHfbYqgdNHFHUlDxbjYDzuAC5wTdt9luQEB1SwxaZMtQ86Nj
         aOPxFqWB2CnKOb9eSR6nlEPNYrxvvsVx/ndV+JyrDxEihgaN3Z6932OpXyU8614hQmNe
         HDAY6v8v22WsaRMFbkCaTJcR5jV/MhI0OM6XyxESFjejQHtNRJ0wuFYLY9Q5FDqyv9Ds
         u8sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251227; x=1796856027;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
        b=sVgR3ZTw8x4lWRSdeh+kE7e10gVn9FfQTMrcfo4azLvutJf2Jh1Ic66vTxlo7gK/hk
         CvUXhbVZEq/LzPEFLtC99HGj2exP1O+jp4MBT7D2jwGD5ap8es2/FQ/vR95PPynwiXSC
         PScPF5aW5KFuvkQ8XETNLfwqCmssxvegustdcNEniXqCCCAYuRQ1rFpnUjrXCAXWei/X
         bd/c9I3+zaEgH95aLJO+fFI3R84sizI0SPLdtCdwZBoPGmrMyhahfErq6G9EddGQWcXz
         pp0RAd53kO46ILmIWKPwhRnDN6ZYbwlSxvkvzq9EGCgM0PBZeTWZUHTCqI/QGriuJIQZ
         ZRnA==
X-Forwarded-Encrypted: i=1; AL+hErGwbJFcs+r46i1nkkSFEKCBU2mnuAU7OtGIbeUi/OkXYjv5bhzSYx9ydAE8PEUV5Y2PQyrHdpIOuXQjuCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8T2tMdEIvDN5eWYSclKulWsRgmuBhpFbxgrFh0V6ER2IiJSmFQ
	I15UZKCvl2zTdl+cPK2zCoG65mZMlSM6ZK4TuEnkbJV92107IfREI3ja
X-Gm-Gg: AZFdTZfOECky+7AqNAQ6Qi/3bvtfFuIrIFd6c0P2wmYxot3FbJIMCmINyUUz4E/xNxv
	VrDYWfwiArwmWFkYxWtPQOyRB9sYTJTMJwG2J5jwa9wvgepDGiU9SKbTaj2HYtS5E47knYwHCks
	1xE+E3DW+D014nTNwHemK9um3TSxW6QAcFUfptS6Fm17vt4LSjX+gPZXtybXOeceRXA9+UWyz4I
	4RtGmEv8sPBwMQm4g54w/l4rBiBh0PccNer6qTl6I3sZ2u/jddgo01wPf8/d2PkGudnkW+osp1k
	5nUBNaZ7xpk4KTjjGH+PcBEdDzWMEWp2tOwWdZ1bYK3GC2hP51/zW981fPVfy2MRxpG2BYTm2bI
	ayPWkXKin4IgUBE9noozaUDXwmXM50et9gYfcqmlGQx3ie6j7rXnBBmUciEwd6OOiW+nfDLWjs3
	XtseNIne92mt24Y4ZuClmQQBJTVJlTV3Xoe9Y0fVbL5FyxpF37lcZ6h0zkyWSvq7X5ixzE+uZL0
	zoUfdL+g1BxX7HTmisv2nXUXIZiIO+3NVH4bmOILE3LXhfsx7AYYPH/M0F1DmYVJMMpKKe1VOvH
	y6Je1EPN1eSXPYWNtpWNDmodpPfZtzWRp/sFxv0ZuNWPYkdbvFpG0Zvng+tY9Nnc
X-Received: by 2002:a05:600c:3509:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bb88814d16mr852652075e9.21.1796251226530;
        Wed, 02 Dec 2026 14:40:26 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm23486525e9.0.2026.12.02.14.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:40:26 -0800 (PST)
Date: Wed, 2 Dec 2026 22:40:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome
 Brunet <jbrunet+clk@baylibre.com>, Maxime Ripard <mripard@kernel.org>,
 Frank Oltmanns <frank@oltmanns.dev>, linux-clk@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate
 divisions
Message-ID: <20261202224025.07df2dd1@pumpkin>
In-Reply-To: <20261118162237.1664352-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 18 Nov 2026 17:22:37 +0100
Romain TISSERAND <romain.tisserand@gmail.com> wrote:

> ccu_nkm_calc_rate() and ccu_nkm_calc_parent_rate() divide their 64-bit
> products by an unsigned long (m, n * k) with do_div(), whose divisor is
> 32 bits: on 64-bit it would be truncated. The N, K and M factors keep
> it far below 2^32, so the results do not change, but use div64_ul(),
> which takes an unsigned long divisor, as coccinelle suggests. On 32-bit
> it is the same do_div() as before.

Exactly when does the truncation happen?
That is what actual values cause a truncation?
And if there is one, why does it only happen on 64bit.

David

> 
> Fixes: e9d9dae0d248 ("clk: sunxi-ng: nkm: avoid 32-bit overflow in rate calculations")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202611151822.QXTOs54d-lkp@intel.com/
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> ---
> Notes:
> - Follow-up to e9d9dae0d248 in sunxi/clk-for-7.5, for the coccinelle
>   report of the kernel test robot (do_div() with an unsigned long
>   divisor); squash it into that commit if you prefer.
> - No functional change: m and n * k stay far below 2^32 for every NKM
>   clock, so do_div() never saw a truncated divisor.
> - Testing: built with W=1 for arm (multi_v7_defconfig with the A31 and
>   A33 CCUs) and arm64 (defconfig), no warnings; on arm the divisions
>   still go through __do_div64 (no __aeabi_uldivmod). Not run on
>   hardware: the generated code for the rates the hardware uses is the
>   same division as before.
> - Tool disclosure: prepared with Claude Opus 5.5 (Anthropic) as a coding
>   assistant, from the robot report; I reviewed and understand the change.
> 
>  drivers/clk/sunxi-ng/ccu_nkm.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/clk/sunxi-ng/ccu_nkm.c b/drivers/clk/sunxi-ng/ccu_nkm.c
> index e5a8f22d50f5..a11d51dd0f2a 100644
> --- a/drivers/clk/sunxi-ng/ccu_nkm.c
> +++ b/drivers/clk/sunxi-ng/ccu_nkm.c
> @@ -35,9 +35,8 @@ static unsigned long ccu_nkm_calc_rate(unsigned long parent,
>  				       unsigned long n, unsigned long k,
>  				       unsigned long m)
>  {
> -	u64 rate = (u64)parent * n * k;
> +	u64 rate = div64_ul((u64)parent * n * k, m);
>  
> -	do_div(rate, m);
>  	return min_t(u64, rate, ULONG_MAX);
>  }
>  
> @@ -45,9 +44,8 @@ static unsigned long ccu_nkm_calc_parent_rate(unsigned long rate,
>  					      unsigned long n, unsigned long k,
>  					      unsigned long m)
>  {
> -	u64 parent = (u64)rate * m;
> +	u64 parent = div64_ul((u64)rate * m, n * k);
>  
> -	do_div(parent, n * k);
>  	return min_t(u64, parent, ULONG_MAX);
>  }
>  
> 
> base-commit: 3f8438336a3b340ffbda9e89480630436423782d

