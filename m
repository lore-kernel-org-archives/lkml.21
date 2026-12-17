Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491523;
	b=wKpNRyG8Fz53CrzYmNtat89zPWfmqr70imSwhUSa9AOWaNjr1jLQ7FJxDKseGRQuXmve
	 zOYdfTJx+o0jmQmFOnvvSt8ojcOPYcz/o35rt7SsiJTJr9SB7hW2pxE/f5BwEP5xgCRCq
	 Vnuzhw8lbRMjzwlcxGIO3xzcvjTSP8bXkyv0Wc94isPtKKAEaY7GxodY/DI6KXWXrGP7j
	 RDnI88HFs8rzzlaDXxYW/ZR5fR1m64Zr8RRumoo5zogkxl7GDVNPunSTu2lDZ5rfb2R/C
	 PSoQlMskOEAIQNVe93YrXoDttw/HSRU21IUWi5zL8p9RRrLsoxad+2LGI0HA9LYRemg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QTVQYyBhmQDNGN+Cv7hFGUL40i6OSnre5G5Yzpd5WxY=;
	b=aeal17E3g2h6t58vi981lRDIjopRV6o+WcR5pleMnXkn8ASPcg+3uAt7nA+01YoQsM5c
	 33oetIhCfaiGEsdq7OCsahN72LafUaw7J5TPmpAjEnO/LUx/RVll/I123/GJ9d+8QYD+9
	 xht35fjS2+x2kaZ2QFWBNu+y48L4RdGCTs08rs0bWCAFtmEAPZ36cjLA5MtcDIoVxOYuj
	 BjAHf0GTV6RA4/pZevBlQrzPUwwETNXfqGYWB8w9TFo+GpX3V2uGXctymxL1Gxwz50EFm
	 ux0aOvWpobfUjKV5DtAvB6I1P358yA0QpCCkzzFjcxMFn8HZpN8i2N4H5B3NEZjorRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PikP56ge;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73643606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73643606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PikP56ge
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1ded16011so258181a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797491523; x=1798096323; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QTVQYyBhmQDNGN+Cv7hFGUL40i6OSnre5G5Yzpd5WxY=;
        b=PikP56geBdU/aRVugzpBxIcodCQYnnj8IN4+lrXYlmo27IxC3jmdaWzXIAfwwmVm01
         pvacUVrT8DCyTE9mgTwFGkoSYyVX3/Bpp4E49oKSGP7zDLUsOha+/F6snNrkP+mObYmI
         nOFU8kOCVWhSwAWIdeDLF9p4uGSjjG1W0UKSohGNZjVqvCXyKsA0wXVsv8XVotV0C7E3
         AZGYuiVXkSJo+/K2RsPQh89iSkvVn9z4IukvitPZKo8yva1MDkKBtp6ffrOzLsjwyoIP
         Sdx9Cv1QoL1IrrMxDYEM8QLmy8K1Z9QVYxSgo3OcOZQr1E1RpsnrgVPNZGHzN7ppW8MY
         o6kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491523; x=1798096323;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QTVQYyBhmQDNGN+Cv7hFGUL40i6OSnre5G5Yzpd5WxY=;
        b=SxDcJV32QmoeUHBz59g6O+uIdKob8EhiVM9XE7VaG5K+WdsCtICP9xR0ev5pNJdVqU
         74pyEw3zywjTYIqtFCU5GiXWqbo4Xpr7cq1hEWhWzYf/qmUYEnjAJuu+1nYEZpy6eKIp
         3lDgen8ue2yMtGKxPNuksGRkL4cF6mVaRc4jRoJwAOPFftosVBbtrii05yNTiMW6qejr
         BO4qEJlaOCccdURw+wFwtdtz2rnUAqPzoCMbeCBiWI1pgqaLUsAWcOmmG098IxmB3kOT
         vk9xO28KDi3h6eNmgMlJ8+S80pY4yVXlQQ5Hm6uzr+dq1CGeUsFUsfIfZv5WIoOaBipS
         9hSw==
X-Forwarded-Encrypted: i=1; AL+hErGI2X3tXxxge6JDNjtl+WPRbCWnH+ryrp45H0UMIyrtgUTio8xImprpoqZBePgxgewgTdhs/OCTak2jn4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE51Zynla0mfraLpSnbl4EWK1lZ8pNCnFv9naUIPDZvL8UISRsS
	0nMEGLP0o+FVtb6G+nrovu/96qbyibL/rH/wxSneJhCuTroL8zZoY9sQMoAUQAgvWT8=
X-Gm-Gg: AZFdTZdzIc3Ne6MKgF7Y8ghwOveyfazTGZH9QTwGxuNu4jtfevJPrAKMI+7nzHZhxLw
	4ii2/hI03Mfo2fwiQSw+6R8EFT3KAHr4ChwC24plG/KHrzCoBBdbB7u7HXBJDIm7vrulFFUC4Tc
	ZbBURoetkDvmdOO6kpEVG6y+DwPs8GD7wFjAV6F6CKW8slXynm9oJ7dw6JCeRaIDi872k6b7sJr
	ojOD2Rq53ZfDJMykdv8ZVikcDm30hGXl4xE5dWOCjC4qTEeo2ZKRjDc4gBp9CVKrAlxvZgDcdF/
	6LdsaYEOiZlPnizZrFbrP0L7rQ57FeIrOCl2PSotQzp6kjvHkW07hTtz2ygtJ89jIXBQ6wQcQiA
	aSGY36+W732Hrj197nZqxgaJMSlqKu1DYvF0/o2GzCp/w89CIBo5uGoLS/AmqvJ2K8QjOolyMk5
	KrW/ts10rDZm8N5whUXmMb04zBiEYGbr5KU9Ge9lzL/UbqqrpqB62jBnq4jGGi2N3rh/N7pIyEJ
	mfod/QVsnI4zVZ3KGj51wm19NGlr4k+GfwSOWK8C/YAA0pNhJNNFDrz0rUbEtYiqpq+gD+FPJr3
	EvC6K3cg11UzD3GOigy74VDwG7WYTupQ2vPxoA3z3CGLvLnkUpY=
X-Received: by 2002:a17:90b:33d2:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b970171497mr757996a91.34.1797491522127;
        Wed, 16 Dec 2026 23:12:02 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b957abb34esm6465826a91.4.2026.12.16.23.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:12:01 -0800 (PST)
Date: Thu, 17 Dec 2026 12:41:58 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Chuan Liu <chuan.liu@amlogic.com>
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Subject: Re: [PATCH v2 1/3] opp: Use the first clock for multi-clock
 frequency lookup
Message-ID: <ayOLPoVclvD2mG6h@vireshk-B250M-D3H>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
 <20261210-opp_core-v2-1-ee08f482ac24@amlogic.com>
 <def3cb80-7bfc-4011-96ac-ea1bf2239582@oss.qualcomm.com>
 <f6b8951e-3629-4a5a-9141-91b2a7a67c3c@amlogic.com>
 <dabaa604-5375-43a5-add4-3f66c2d5b6ee@oss.qualcomm.com>
 <c80baa1b-362d-4617-8a23-1e39204c7430@amlogic.com>
 <3c628151-b794-4077-9ff5-20f9f121b611@oss.qualcomm.com>
 <86775261-ba4f-4583-b046-412cb1b5480f@amlogic.com>
 <70ae3424-479e-422d-b561-88d7914abcf9@amlogic.com>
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
In-Reply-To: <70ae3424-479e-422d-b561-88d7914abcf9@amlogic.com>

On 15-12-26, 18:26, Chuan Liu wrote:
> To make it easier for everyone to assess the impact of changing
> assert_single_clk to assert_clk_index in dev_pm_opp_find_freq_ceil(), the
> following is a modification that does not change dev_pm_opp_find_freq_ceil()
> but instead directly adapts cpufreq-dt to support multi-clock. The following
> changes have passed testing in both single-clock and multi-clock cases:

IIUC, this is an alternative to the current patchset ?

> diff --git a/drivers/opp/cpu.c b/drivers/opp/cpu.c
> index 0ea69c5c50016..3070c81fbe6ef 100644
> --- a/drivers/opp/cpu.c
> +++ b/drivers/opp/cpu.c
> @@ -57,9 +57,12 @@ int dev_pm_opp_init_cpufreq_table(struct device *dev,
> 
>         for (i = 0, rate = 0; i < max_opps; i++, rate++) {
>                 /* find next rate */
> -               struct dev_pm_opp *opp __free(put_opp) =
> -                       dev_pm_opp_find_freq_ceil(dev, &rate);
> +               struct dev_pm_opp *opp __free(put_opp);
> 
> +               if (dev_pm_opp_get_clk_count(dev) > 1)
> +                       opp = dev_pm_opp_find_freq_ceil_indexed(dev, &rate,
> 0);
> +               else
> +                       opp = dev_pm_opp_find_freq_ceil(dev, &rate);

I think you can just call the indexed version directly without an
if/else. That should work for a single clk case too ?

I am more inclined to this now. It simplifies things a lot TBH.

-- 
viresh
