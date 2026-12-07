Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629274;
	b=Q3su1/e55jGQQ7p9W2sBaTDVo5ozefcNfLrNkbOkNyduZtZYIzqNZMAR+wGKSJ5nRil3
	 w8x5XrkIVxACq4b7UYRx644SJQiF1dcapg3EImdBsxVvM1JRJAzmRZxNrdwyA2d7afvXZ
	 Fjw1mFmSVwsAf5kpAuCMi1rAoHm2uf3CCcsyZ/ux0LR3aVQTcldfM8Yc1EHtTRZ01+rOO
	 E7Veiyb/ghd3KVIgNh8lN4geJxDcEuTg/OOKHxoRDLPZxspup2KlZ2q33+pHRkt3HJfAk
	 ZjM5DeEZRhVYpDnQg3VSbAU96V2LWo9qhEs85dWYClbE/q3zINOSPA2IuTEL/GFm4DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fgn5y/zkpNvQuXj5BBmIfInsZJlzd35CS6bX+r0y9+k=;
	b=QHbAp/rWE/ydMu+cjwJpaVH9xJocAim5skspSG6OYmB+t/BxhTXV6qIZ6aqr6VmgnG1f
	 Np7TQ+bhM4DMo7w3WVlXW2VeN31eyk9OnPQxRvAvWg7EZ85Lol7F3fHryUZiQwZ2zm07p
	 lcykqDcGmQWSXoz/GEitlcI8+PaqZv8t/Yw9veRn55tphUZp+Q8BIeVL6PV3vF7H20jDO
	 l4tlNgySXzoUbajYGi++GbIluyYUPXb1iQ4XcvUobHTr4dawSnETShxOvMeSsUO+FShVv
	 ECPB12Ev4kXtPBv0WFnx87klF3MmHl5eQcNwxnpj5Sl9l8lTtm0fML8a4LgO5w2LHEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iAGjTfLs;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80863606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80863606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iAGjTfLs
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf36e63so4638834eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796629274; x=1797234074; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fgn5y/zkpNvQuXj5BBmIfInsZJlzd35CS6bX+r0y9+k=;
        b=iAGjTfLsvd6UWoTSOdnCCM4/y1+38atzvyTO/D0OmKSPMAPXERkgqgI6f9YaWl6pij
         QenG5Jyu+bhX4521m9fZ4niGYOLxtbKfkbZ5w1+pluh+UI2V7AE+1m999/VXorbxwArP
         rW/9DrwQb/Ki8IFoMSUHFD+aNT7f36sauMkxz2YSfAj5Q97yRIAYVfyJ759Tmtmu1d/M
         F4r2RM9EoIqoEOCj50qi/pNdDvCqNX6EosnGiaDbtHXfBGavmUi7xDrYlwXyn1NFLVcE
         tjrH0F3NDH04WjPV3z929TX/YCMu+oajjQq/2guavGPRXk4nBNHFaiKpgB0yBiitD+y+
         yqKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629274; x=1797234074;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fgn5y/zkpNvQuXj5BBmIfInsZJlzd35CS6bX+r0y9+k=;
        b=SD1RuU4puiivl6YPvNahDNoxcCNejGTtmghZeHlrar4HbhsCBY3TAzMwQC0JdVTqmi
         mD1ijjwDJjtqXFGDKeDt3z+S+3hBmsBPB/kX0bqwxK77DEbdD29x0SwV4Il71StIb6JY
         ddeUrKJR1I8aol//K1UEX3hVxg1yoKTkOThL0mldCumsUhD86AowFm2GifNBxAxM1Uhz
         F20MWnqFN1XKH3lrR2ds/xK+RRGYvhND6048UYHBnxwYwY7OuBEZTFbRFRoBapRYoHxn
         hzTRH7Hi2RprRfwY8O/QH/XP+E6ifClXDcvzqsIIkZoTVGugmp9QUSFlisocTPdf6J1g
         V30Q==
X-Forwarded-Encrypted: i=1; AL+hErF7Aa78S2sJ67SQA4s1e3EF3ofaH6EmfLKGZCBdZbJnJ2QG5lOEgX1VOWWNx9Aw4KZXjeVeDB4NFDLTetQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTUhxo6kIppht8uznvLu/29Xo0IZXGltKevkD7bznIZZkPr5sg
	bBiY/OwGsBmW4Pql/b6wo/MS4zaBk9CUvhLu+ud0oG0KQ1l7fvm7PoZI1eABI4KXUKY=
X-Gm-Gg: AZFdTZfSrfTe8irhphY5W+TJVVlYT5pmVPDLcDoYvnqHYkj1xk3TKqjoQU109ci3Uob
	XlWK4pq7QhEaK4o6JdmIsbvCrU29NcroSZh8R5N8aPoWNpeQX/hwqM1SfR9m7uioujXBDWRqcNO
	UOdpAZaXYMjNxl6vMoI74zbe5TO6yYz2DYmWmBc9QhalqbOfqBK0Uze9U++isUX3LBAwHfgvmzr
	hRFizHors6VJPUvwVqSjy+yomxYxtB3yC84YbjS3SLu552bhKNWZOWf0hElMxI7PYwElgeXvj1Y
	vg7MxR7ANI7/v/595qVnrzbGzvv23MVuSXVyBzFRbOOjHlhituSLQV9RNsr5gPr+xe1iC0532Wc
	7tA2pyyYmDeJ2fPsLx5aL1mvuYKkYGYpBmso0wtd/WBKc4dm7K2qvvnByyB/PhnlenUFND+PORf
	3+QHkGYnIARSpRmhw8rLEuqOobicl5l6PmMBTZze1+n9u0i4VlScqBDsVFWScK5J1Krzx704x8U
	8fsYwzVEbA3WqfsDEhFFIAbD/YDoo3Bvi2O7pLEn4Xq7PfPovjja5pYM0P+J7wO1vOI0aiHEFsl
	xLfdWoydJkX2AsvAEkimFKun1sYVKtWDDnwri/QU4DJQ5KhT5w==
X-Received: by 2002:a05:7300:d0b0:b0:387:5482:9e1d with SMTP id 5a478bee46e88-3875482a737mr9093885eec.36.1796629273122;
        Sun, 06 Dec 2026 23:41:13 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm39100609eec.20.2026.12.06.23.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:41:12 -0800 (PST)
Date: Mon, 7 Dec 2026 13:11:09 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Chuan Liu <chuan.liu@amlogic.com>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, kelvin.zhang@amlogic.com,
	Xianwei Zhao <xianwei.zhao@amlogic.com>
Subject: Re: [PATCH] opp: Allow multiple clocks for primary clock operations
Message-ID: <axZjFenQlhbtgEnz@vireshk-B250M-D3H>
References: <20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com>
 <aw6dn9ogupAM9n8P@vireshk-B250M-D3H>
 <142270f1-f22c-4264-b141-6b67c3d3fc61@amlogic.com>
 <axFFEsXCqN0JyPPF@vireshk-B250M-D3H>
 <d162aba9-9f42-43c5-9eef-72cdde5732b8@amlogic.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d162aba9-9f42-43c5-9eef-72cdde5732b8@amlogic.com>

On 04-12-26, 15:14, Chuan Liu wrote:
> I think we should keep the existing single-clock OPP APIs unchanged and
> introduce indexed variants, this will also keep the assert_single_clk() in
> the function that supports single-clk, for example:
> 
>   - dev_pm_opp_init_cpufreq_table_indexed()
>   - dev_pm_opp_set_rate_indexed()

Okay, lets try this once.. Get working patches and lets see how they look or if
they break anything.

-- 
viresh
