Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613571;
	b=WUxCm2K9qN7pFpLbj5zXlng6iikAZmzJCsGRSrgtIcrHJCLHjHLJ9wU8NdierykuAqiQ
	 X/oYIIUSdIuMJ3dS+os1IigoaIrT7gYEYig4lMBM2N/vjh/Cmi5I/t/BO+j5QeXRt5cP3
	 SGfekCLdLaIBGTjDpK1FhSYeIhNo0Sx3Y792w/PQ2YfswMkbBC8khE3808pnLCBZpbBkF
	 aHylmjqDfXUuhVZvMmDniz+H5hYeRniXbqMpA84mawUR4tCorPFZJ2IUEfmPfn35tEt0Y
	 WfRvMeWlL+W59B64dWoLVkGahqCCinOdOmEeQ3/uBVeAnQDts+cl6N2s+4sndtq9o2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=;
	b=A2KtePxtMa7tpg6j/ZnHAobksytFsMToFxC9rTGC47jjr8IhCkaoWpn+8DCEK6Hxeece
	 sbNJV5LolyJoXRJYF3kzLxCRE7r/W6rnIyyq4FOSd66QVM0ZfkZ/aNA/XTRXrgGdVONa8
	 CKpuIKtVVbgibxD8JowXgkcX6LZEShaMLR3XBMdhjgglrBf527ko/x9SZLDtezkIDN73F
	 dzR9htUZmNQB40LK+0uVjhWuL5JawWF2p7OzJyDFWnYs7rQoRjmOTv0qrlExRkLGHf4l2
	 fF/mvHBGPoij4iVCD/GeUTGPrCfwfZbqvv5LbFicrQVJMJYcTZebTF9KfqmFP6uFYQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="Anwq/v5t";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3819606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3819606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Anwq/v5t
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso3022216c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797613569; x=1798218369; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=;
        b=Anwq/v5tfXbtliYfWmBbu78aMOK6FVO6DWM+lJrDZbV+/EAr5zyPYOuyoMKTi8n/gF
         tYDpnTQm5p3wVxtD0H5evaSC1QcU74NEE1QLFzrYXyczlVMGxuyi10cSE8beC/2Qf0xT
         5XdARAtbDf2pWofYG5bnzy84XaaOjnWiSbTlk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613569; x=1798218369;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=;
        b=GSys1KgY5ppiuYk8bls4TAZXbowEyKctbCfCbB68vntnWgc7d0TBj/lZE+zmuucc8b
         9hBiP7FaNQqaKtu8DLS98nyCYhdqCkzJgCbVYblxbmN2DfFZHxiqF5/Vep6uD4AA2NFL
         0WQsvnlsvebqdytuoWFiHmju1iUGSkGy6+XfoC3qsQT8JYYaCjz391hYnNNwp2Zoza2M
         M1voaE4qoCWGTivByUIfzMlP7NOoO37aR7BJgc6dYjnZQ1v4Ez2il/R8Hb0r6VuuOGW5
         NCOQPsBFpO8dBJCosjYeKq4Zf9r+bnS69xDdM9UOo397dbdBF5CBGJZbWT7G1BzqOFPo
         vRNw==
X-Forwarded-Encrypted: i=1; AL+hErGCRuU7y0F1WmvlxD06cECej+SdUFG+ae4rPKdu/1KJt7kCfacR1lnAPv0YD2WNfIy631rOdynvHwaZ82c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDjY8t4SDn9rIJKTujM5QVvI6xozcr1UDll06ZM+MEz/76Pjnr
	h+BdSDqxvCxxIo/FhyaqSQCsj94ynbv0ciBPS8veG56t/n2uMPwah9q5zxnkV3rPBw==
X-Gm-Gg: AZFdTZd7syTf5NKTxIIlU+sXvDjSJE3XguhZtxBKICq/cmG3g5OiOjbqiaxkdcRnYDZ
	bjLpQ6fCw1mgIBEcdgpMxjWvBo9iX+eEdFRAkn8EOX9Kpnz37eoamrm0CxFXwfkEyrNCpbBaW1x
	9FH/x+oNljQ8nZH6TTEtbwHq/kuEGaXYdONmuOO5xaNXVw6FDd/ol6uYk4zz1I8ffwXC42MCStI
	uO3c2msKNPMBSUGxRyi928BzqND4s9tl5Qo0snZsq5I8YfnZ5cVm9TRF1wGs+mZclAR1inoUBbR
	b2C5/oTTmsV5EbEAnzGPKuRaU9XMWN+NjNse+DXo38+OHpdhtnMGOjIbdQLTUcN8A1MiPEuUeyq
	O4jkPLSfFfEXgI38zZ6FGNXyVbMN0qTT2nyx3//OT3jdPT4my2mJO8DvLPndNE13hYar2a7GdMY
	PkXxA/srm/4Jbz1NIXwvDWhXRX76zjismdzGj1GldhlQ9In0HvrUWxp/lYX7qovfpv01DiAFbzs
	D/ED9FuNaQAZff8XLd1V4Cu2GSb0fw4Eteh9dib9GsWTxPN5wgveKNup0uGH7cyWG8yROqFG/nx
	MjFOvkvJ7bQCfp3/9HQ3qCczFQkK9MYy5FmfAYz3YouUG+gKdVNd29S/0/OCEXzBtwkkvrf6IK0
	0bbQU1KBrsr2hGg==
X-Received: by 2002:a05:7023:c9d0:10b0:1bb:8e57:ef0d with SMTP id a92af1059eb24-1bc0a40ceb9mr6027305c88.8.1797613568977;
        Fri, 18 Dec 2026 09:06:08 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:e8a:679b:13ee:ac57])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b7841bdb5csm27383161c88.9.2026.12.18.09.06.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:06:08 -0800 (PST)
Date: Fri, 18 Dec 2026 09:06:06 -0800
From: Brian Norris <briannorris@chromium.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Douglas Anderson <dianders@chromium.org>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	google-soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
Message-ID: <ayVn_tMn2vUQ8Z0C@google.com>
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>

On Fri, Dec 18, 2026 at 03:46:45PM +0000, André Draszik wrote:
> A dedicated mailing list for Google Tensor SoC development is now
> available at google-soc@lists.linux.dev, archived at
> https://lore.kernel.org/google-soc.
> 
> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> alongside the existing lists.
> 
> Signed-off-by: André Draszik <andre.draszik@linaro.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 08f70fe7acaa..409e4e1b0fe7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
>  M:	Peter Griffin <peter.griffin@linaro.org>
>  R:	André Draszik <andre.draszik@linaro.org>
>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
> +L:	google-soc@lists.linux.dev
>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>  L:	linux-samsung-soc@vger.kernel.org

Since we'll have two soc lists (Samsung and Google), does that mean it
doesn't really matter if Google SoC stuff all goes to both, even though
there's a pretty distinct line between "Tensor built on Samsung designs"
and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
etc)?

As a developer of "Google SoC" stuff, I don't care -- I probably want to
see both. But I wonder if a developer/maintainer of "Samsung SoC" stuff
would think differently about the non-Samsung-Tensor work.

Or maybe I'm thinking too hard. Information overload is the default, and
everyone always has to apply their own filtering (manual or automated)
regardless.

If we did care though, I suppose we'd want to split the MAINTAINERS
entries.

Brian

>  S:	Maintained
> 
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-google-soc-list-dd95a929a40f
> 
> Best regards,
> --  
> André Draszik <andre.draszik@linaro.org>
> 
