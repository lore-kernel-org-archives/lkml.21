Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711343;
	b=J7OUYIASZUD3IQfxO99kU5OQaAy54O7gcnHBE31vumo63Tud5kaNQAhpM4e2lZheLB8E
	 SIq6ZpdiYs2gdi8V6C65RHU9qOfHzefY91vlpl9XkBMJ29HEaYUBCxqwTHIIK42fqW92E
	 BQnINonZdBdxMowztW1pOuyXF70hoKddZ1R44eh65OFE+9gffbK5gJdNvLBXyvzA8fYe2
	 5PuMd8odlHuq9XA2SrrgkBDibqTlb2mbGiruFw8GVftXgENHWkwpnB2b2gqaLe0s6/EDI
	 uFrI/dcTgLxiaGo53tUSN1lxEFNi5xseiQ7VoYTMn/lSTCn6KpVX7hZaWW5sJmNPLWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HYL/w6cuEAl4hEe+gtn3TdWQqmBre0g0nhndz2kikww=;
	b=LK83tS3tLxPb2AusnNxevqos5FNgmi4YLUiKX0zk3CH0DY+ZuL0oJJcnkzWpbsW3a9lv
	 gd2yFFv8vZrM3oPEutIYP4vC+XMsllwaGeMKDrjrmDNl1ZeECMaHlljXFTctgoEZXz+s1
	 uyBt8bgUuGsJZ9rHutUIoLlN4M2LydCOcUQ0Eb8srNeN5R+50lFjtp9+bnjUwVAP+OZ0U
	 pPYP/dnCAHB0p4nSDri8/92AfMgOMQcOYDKNmEJXZ7WNVFss5+TkdDOfrda4OMBV4mV+7
	 8eVYxU+aXwMDBhkxjGnT//2bgS7LQbZznMxFGb0j91Iq4EnywXcAUBrca35iLD5tEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="FctpM7u/";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BAE606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BAE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FctpM7u/
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c336eab8so687620eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796711342; x=1797316142; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HYL/w6cuEAl4hEe+gtn3TdWQqmBre0g0nhndz2kikww=;
        b=FctpM7u//CZc/V6wMHZxOQ7aXZTeSyoYHzSpG7HqB5dusDOyBj3dFrQeINysisojd0
         y2RTfbPyDlRXknD9Rfc0f1+Jav4aOQJdBQKEOaD6F/ErlKZ/7fivlj+HF/qhk4kp8VUE
         ItfPLXmO5vj5P//XQm19knOeIYjR/ccdL6kPRoXqHswWLvXxa3zidmGVO19NX3edH9j8
         5gWzCPej3WJDV2JecYCwCbA3a4rKW7+QlfLRgsqhBDgH7ONkQuKFXhFoIBKeumTXeBtW
         YR3rjU+26ndtSPUViVKUgvK8bC7D0uxroIHf3jfgjRumDFT+FCcruqB/iewetwqJ+yfL
         sIVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711342; x=1797316142;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HYL/w6cuEAl4hEe+gtn3TdWQqmBre0g0nhndz2kikww=;
        b=BwNdJf9bdnsxKYZhXFrnIo1Gt1zyZpXfhaJVf8ynPBqX6t2cqD8Kh4nyEM36TJs3/X
         HgcQrAaPxB/2QiEj9aEbRXgOW20xJdMiurJ7cd44uGlEljCtKp+4FYI6sbOIYJ2x3E4y
         qepB6t3JnPeGWScJ9hd7b5UXAJD/3RXV1FHsUo70SuZYcb/snIVqtn6K1G6RUMlw7p9q
         TNs8MQfQs7JpL+0fG8jt5DbS0XeNvnOh2S05K3BOv9VXfBmb4/vpaa4BxvYXXE/E/RjP
         RZ6pcsZUGzlpi38kYPJWeGacFa2S8nzTunmDho2+rVA5L+IYoAgsh+P2j938jJONlPQO
         h33g==
X-Forwarded-Encrypted: i=1; AL+hErEaRpAUGxBj1WPvO5zVKi0XNon/jTJttFSerOTD4JL44qVsipyzIt16WRXjxQtaHdvxTaGWH4ZenNkhAEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnk5wcqZji1p70LFwgnX8iJ3kklEX82cl8dL7In5y7vPOGeBfy
	3P26mxXGt7dcUIaPrGwpKK6exsIDCUWQNgku6UXCk5CgCeDSA3ZdDnh+AyQKBHa4ApMB7x0z38G
	neMQT
X-Gm-Gg: AZFdTZcyY1uYfosL1ceWeQlPQrodFzTDOmMnoB6cmF0t0yh7wLcyJcUIOXJlMKZCR7l
	LravioaAdTNIdtU++pOgvyWzVrnQMa6I8GYWlc70W5ypeJmNBd7thDXqFm8nb/oOD2oAIv5eUz+
	3YIbAg1dTGEqF5N3lMHpWdwdFK8hQxcXmZNbpe4YPG30vpxYjxef17Vfla+0qn2J8UDH1QOJQBU
	c6qy6B/083bWf0qcKILphD2b0WG7M1SZbna8p+QLqV5Sib09KJRBcYgJ6JKEJgm/uX8ix7UKNB6
	yA0kzOtKgWgFPn4KriCj0oY1OdXf6qzh+U0IFnA/0tCrSRb5Yy7sYv8EWQ0ET48R7hZ6BHDTwv7
	pkAQexfu8IcWUNzGy7Gr4WLBqET8tRG8PGFP4yUapeITcG52lSMTuS9rzHG+AGD7bvbO/H2wofi
	RSED2NWhGtXSXoVon7Gx1ZmGQltFHxYvg4kRfdrwGMHyi87WgdGm/DaKtgipqEofNn02kzZwY1E
	k/vN/Qlb/tM6mn8V4Yqh4WBHgeIqOooNuDV6KuCcp0Y+nIFk8UQsyBWrqSSiR+sQSB1Ywk+/AWU
	pddbEDJiHHI5/NPNWT8iJ7YNLoldwYOpeuqZQywkHtFykcCTiA==
X-Received: by 2002:a05:693c:65cd:b0:386:ac78:a2c4 with SMTP id 5a478bee46e88-389abfeabddmr1728230eec.17.1796711341841;
        Mon, 07 Dec 2026 22:29:01 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm49208603eec.27.2026.12.07.22.29.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:29:00 -0800 (PST)
Date: Tue, 8 Dec 2026 11:58:58 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: rafael@kernel.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Add myself as cpufreq reviewer
Message-ID: <axejqgU72nVuYqCi@vireshk-B250M-D3H>
References: <20261208061140.48723-1-zhongqiu.han@oss.qualcomm.com>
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
In-Reply-To: <20261208061140.48723-1-zhongqiu.han@oss.qualcomm.com>

On 08-12-26, 14:11, Zhongqiu Han wrote:
> I've been actively reviewing cpufreq changes across the core, governors
> and drivers, and will continue to do so.
> 
> Signed-off-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0b3804f6b3a5..b9f86c425593 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -7085,6 +7085,7 @@ F:	drivers/cpufreq/virtual-cpufreq.c
>  CPU FREQUENCY SCALING FRAMEWORK
>  M:	"Rafael J. Wysocki" <rafael@kernel.org>
>  M:	Viresh Kumar <viresh.kumar@linaro.org>
> +R:	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
>  L:	linux-pm@vger.kernel.org
>  S:	Maintained
>  B:	https://bugzilla.kernel.org

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
