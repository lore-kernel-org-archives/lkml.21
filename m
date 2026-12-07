Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613351;
	b=qFAqgdwTjKUdtr7iDdVzS79zMfPRdqYljQrLQMeESifxhWFtoZDaO/JXmacqUYjoteUn
	 lsTu9YLhfIjrjQBQRAk+FIIOA0QFMtm2WYGZ+qmWJEPtPwS+t9Y81s/AhIiVMcPxrUcA/
	 gbNfBKHb64ojh870S/4k9SykFxTggrRk09nb+ovGXgs6hOtzjYoUIS0BXDn7aqv7V96lU
	 7oRqPOp2T+TMMNUuy3zVBCcA+uk8m3zKTmaOhEaABbbDWq5/gc//w30d4iAJXbOa8aEqq
	 sWkIq0SHiePgHUjiE7k7x4lPfcUkcG+iyEqkne6YrWk+OAehp/rDol6uZyyZFq/7zZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=i4s7arDMmZ2PvT4U0CAg93KePnC7kXVp++LbklPYOtY=;
	b=nXxCU/3M+8X3HycqzOo71nIvFwrpjG1IxcEZ4DjHMQFmVoXb/GyXd6T8BDJCaUTi/Gu/
	 DGLLXUs3nKo/cb0NWV4ryj9cWxjx8jefUWlYFLi+4SGVZMrySRLo5z+v/Go45fasR7uqT
	 gqguikHTiH3+90DWa/7b/GZ9vxUZu8tcQub2RfuUe2j8shD+OY9pY3X7A290Rcf61BuEa
	 V0b2h4a072VNjUQ4K/3NFb0pPHlBlbT01xL5VKC+4tdm+nItlsV7dGsSDUgmQr3p1eqEc
	 WuHssQvR/EkjLEQypG3gzPGlmPBV27rrkkxGHyntqEubxjxiZhAdDl1uipOnQN8iM0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1na74Jx;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F68E606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F68E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1na74Jx
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1149455a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613350; x=1797218150; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i4s7arDMmZ2PvT4U0CAg93KePnC7kXVp++LbklPYOtY=;
        b=D1na74Jxqay0Evggkuoi6XUQwcdxMGSxoUis6v0ByDlhyz+5kUSZ6MOAQjKCGkwWtO
         +b+bnLph2l6YkSxhASNXAu+Hd0H7DiBRr9AqV3ebXJmkxrt7d+Y6yAHYl27fXsK2XPjl
         tQWrwq8+g7RF4FD2xPkoyw9izKNrWVYkBaZGjvr0iLkWMZAz/4OJjLdGQ9wLuTK0rBHY
         BlQ1JjHFvEn1KhfQnWaCuDjINiUbVgnsDgilu9FYwSeMJRyPnScsjnAea0+HPjRI9uKo
         uh7YsV8c4yhqxsmXEogKQP5E0YhwOdyZUcjT7PnVi4MQHVP102/4e2Z0UdpS+GS9mWUC
         mrvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613350; x=1797218150;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4s7arDMmZ2PvT4U0CAg93KePnC7kXVp++LbklPYOtY=;
        b=zy2vTmxMIKk9YENGPEVzPTRDTTO1/bVYrEZHvgpZqOyJxndD2PLa5iBHUHH148JbkP
         Vvq9z/wBa8lVojKfrxwFLBcHTv/5hVUfqeN17qExHZrwYw+66ldrn+qbGDepmJpBkXWi
         X8W9Hojuxt8H+heeulYCNntnvv2XWunOnGPyQNmou6gK7TgNQ6sI3/pHrfDkGuhsPRW9
         lTpkssIwnIA6YoaUwKwfbL7jbmKGu8om3fznBGmo6z1jLUvhqTJm3UUpLI9eZA/sQ0l8
         gQP2mdhlLNICHuYL5Eo0gHt4fjfCRsi803Q5vL/0alwocwKb//T/VEh17UKep+OtAB/n
         xYJg==
X-Forwarded-Encrypted: i=1; AL+hErEjrVLuc587HlM8b+v5zzFptoSwG1ffp09ckTQGdu89IyGr6c9Mw4yyEyxviKZfwAXrxYlkldpgRQOUO5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5oA9JByV8cNfMBIjCq4oRW4muVC0LtyZSRfpPGbLHmzWW3zLx
	FT5578HaL4qbGSmKrX/pO/yh01M2rsS3wRnfMK5tY2kY1lYH4PhmEy6H
X-Gm-Gg: AZFdTZc+uYN4SSA5lzOphMJhRVBc4Jc6MGl+y7N19M0m4I4MMZCNoceqWV1avZEVgfo
	9Ae7reahiVcOeiFLK8Kyowf67z7XLGPShtZuTAxwN2bI5J6XmWNXPPZ68kmO730q+IM5qvCofm2
	59QRLVpFpY2eWKSb4ZfhqAS+pznx841nqENqCvAgenEf8ibPcnEWOPnV5QBqCVuQhYKrTG67mhh
	yEUaZMG4W9+pERLKRH08m+QniVpMMWq9AohEva3qhcbM9lBwTuNd/kmD26iCLdpX/vao0IWsTXY
	pnyYShPXntLFjN597fo8LtYwELyY00Ipo74lj8RzqLXH3ZGAaI2llH17zhEDqCnplOJ71oxR503
	jwIP/JmK/cuEwDW22Tk6pgZdqGlumv4QM0GJ1OeZLPD3l3E8tRDFc7wE7PnBtm0MajuY1jgHwMX
	vzD2e4M2ikKS2dlWgA0psciD1f43ntIdas9VN3tsfjWuhjrWJLO3hDe36u5nHKBWKnAdw0FmITz
	JIbD7eRSQT3+veFGCNyVUnOPCt3R2TviP8gvrf7GP0C91YddY1D1yumrHcyuvWUYJO6xNa1BLcz
	UPmKhM+BPh34qI7/6ktMdDfobfFyLy0hw1lG6vBLzw==
X-Received: by 2002:a17:90b:4a84:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b5e0636945mr8741942a91.27.1796613350177;
        Sun, 06 Dec 2026 19:15:50 -0800 (PST)
Received: from localhost ([20.89.137.63])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm20102845a91.9.2026.12.06.19.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:15:49 -0800 (PST)
Date: Mon, 7 Dec 2026 11:15:47 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/4] platform/x86: bitland-mifs-wmi: Allow skipping
 profile restoration on resume
Message-ID: <axYj9CeGhEVWkGy8@qby-laptop>
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
 <8e70ca3d-213c-4dc8-9f93-79246ca0c760@gmail.com>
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
Content-Disposition: attachment
In-Reply-To: <8e70ca3d-213c-4dc8-9f93-79246ca0c760@gmail.com>

On 26/12/06 02:35PM, Bozhen Peng wrote:
> I found that HPT firmware handles the profile across s2idle: it keeps
> performance on AC and selects balanced if I unplug the charger during
> sleep. I observed both cases with the resume profile writes disabled.
> 
> Add a quirk to let such models keep the firmware-selected profile.
> Existing models continue to restore the saved profile.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index a0665b6b224725f9400b7c2847f33dcf564b78da..1ba7375ae025261122797ca87b4a71ee0d4d5fa1 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -120,6 +120,7 @@ struct bitland_mifs_quirks {
>  
>  	bool return_code_at_end;
>  	bool skip_ac_type_check;
> +	bool skip_profile_restore; /* Firmware handles the profile on resume */
>  };
>  
>  static const struct bitland_profile_entry default_profile_entries[] = {
> @@ -588,8 +589,9 @@ static int bitland_mifs_wmi_resume(struct device *dev)
>  	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
>  	int ret;
>  
> -	/* Skip event device, or nothing was saved on suspend */
> -	if (!data->pp_dev || !data->profile_saved)
> +	/* Skip event device, firmware-managed profiles, or missing saved state */
> +	if (!data->pp_dev || data->quirks->skip_profile_restore ||
> +	    !data->profile_saved)
>  		return 0;
>  
>  	ret = laptop_profile_set(dev, data->saved_profile);
I think we can drop the pm ops entirely.
On my device it still memorizes the profile after resume (I removed the
pm ops in the custom kernel)

The behavior should be verified on the redmi devices before we do this refactor.
