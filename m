Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520989;
	b=Nrzbz/R96a5K3FoZBUvpyntr++OPJ7pEk5mIvdhyvT1XeJDJ77WUgN6ahdIVE7X7GFp5
	 hT7/kMXZ2u3yI54qnpEc0IAaQQkHucz18QDiwIaYShsHLBAz+w//WJ158cOEI1Nhh9sky
	 oeTW/rt38dqWLAJi9CciVwO7NQOWT1urIYcsyh2sWprSJxEBOrE4Bx9/Bgq1cQt2ja2g/
	 ypwvKEej5iRlMh0NijfTgPCb4+DuXFenvnKXrHZbwtlFXT4r0IvGpaMahqaIO/serHc0D
	 u/siFlNHyQPd8KkSEf2aue/j70D6nQc9Kwy9TFjGt8k35kl7rhHBSVWaOGwqmZ75yvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XsLJGSTH2eMGkOP96wOvIjwd2lVxdtDFJnguVJA2wfY=;
	b=gQasFcgmCLR1PHDm4p7hlisTyaZ+dcVYv47BX0MU4/IQ5j+ei7iim2IktRmPL8mK7keQ
	 5vEEXdq7aVJywhW99sib26tIpvPkKIkPcZAc9YQAa+I2wkQo1lDza0xJnjf7b5dOO5aYz
	 aKAfE3he9Qk/kJfywuK3qXU68Y/2fDBRr7UCTNV5MybogQM64SMw6M46dAE/+Mkbw/cEz
	 moczehEOS+DWWTK4N01jzQftbHdoAROUWHWJw4OsmZv7MnzDAJx5dAFMeXRjq9lQkxn8M
	 Vq9IAjftVzHMxZQanioRstL7Wt/EtpyOgpye5wnh+XZnh6EmEGRv5s49M7SRst4Felg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c3vW8HSU;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5F2606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5F2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c3vW8HSU
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f55f911e36so1496835ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797520987; x=1798125787; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XsLJGSTH2eMGkOP96wOvIjwd2lVxdtDFJnguVJA2wfY=;
        b=c3vW8HSUoyo22cZLv7UfX2BQIxui3ju2nT7xb6WuyKYX3/wgFfSKh4IdQPIGS+5VGp
         YuhntnWXhn9mzSz0w/O5cY0oTVboxMTl/tPMXT2K6guf9HjwO11OGGsdN/T4JCMRtwuH
         WViIZoqjPRskELd7A2l3zuAbTpE9nxgcXRhNKpHI5hexZ3WkFk/4RLjJvg7d0YDMriMr
         F14RMvj6JjGkdkv8gzlWvbnlMalL7DVlEKY6OdTpHCbVfeTr36kYs4dr2e6RUELXrt6D
         NVHbHytm7aEvcMsJMV7HTPL8x7rgIsufgkgSHScqJ5o0RQ2xhfimDDkmWTIuvXIPko38
         fS/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520987; x=1798125787;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XsLJGSTH2eMGkOP96wOvIjwd2lVxdtDFJnguVJA2wfY=;
        b=tBMWup2NBm73eMQKTb5KYNbBSltQ8pJAIUP+/vblfHk2lytsNE/rEQzJ7eBHTRpF5Z
         7+JexuIFNJu0m4dJrk8XnavUSCVWEQo9uTLZBIcZfYG9HQKtKZDADeLeGW6ZPavikCYW
         OoluGt87lBg0ae5rjg5nCklT4Oju52p6drFd0tM17z5s4UO+/EIY2VLF3rVuyZVQ//NW
         MRHSMrRloavInvWwA5OVXHXW/TwYKNjnrh2kH6wQ9Xv3YuFLgtspKsiOBKg4bGc+zfR1
         exu291+KdFltLHH/7fDlmB8LOjWLdh7poKKeiXmysc+6vWkvRtQvM4K5DtwPGJwGTxeg
         9C5g==
X-Forwarded-Encrypted: i=1; AL+hErGI1XgYMqwFFKJHV8RC2PbmcCl9E24+CcVcpAC4TN4IQe/AN77stDvch3v6QtQwV05DmNB0cVYZYYHS7fQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxyXeW+5CRlGjZGcD8+eVOxfQ5qhQSR2NnPiLuhSNA1fDYxKWv
	M4UHoyHSttaYDSTjKh/JCMbN9DPEZonFpSgbik5IkVXInjzGP/dbwHoei3ykQ3umB7s=
X-Gm-Gg: AZFdTZcQdMa8GN/MU9SCBKiWz2LmVJh9Tt02xpht9CP8tD7Q2mCEKTIXW4lZoeqtBY1
	iJGsLknG9Y5pGp1HBKD5rD7LsAJwhSgFjmyVJwjXrZr1hRAK7f672/T10gaMBaWklPPMeR9Wfar
	c/wlFhKBV2riB8RZ7AxQ1vUJscVGWty+Qlk5a2vvWk7Rnooipay2wJ5DENqqcXaJwDZI5W9s4op
	H5DRSqjXr4Tl3YbIHYTxEMc1Ajtg7qsb3PZhZn9j5+ewqjF5WzBlW0lkKbhdtjup2P7DNQFv+YL
	HdCV4dSflaeGhzF82ZsKmZQqAMqpLCTHyQ4PpxeHL1CeBjt+KVzf3wkblJLX21somVfJtNkRf5m
	a4bWMqoDw8tS4WS1sTOc5H4grvMF85+cnChQRs9+uY+Qd5f/q5VkNiDmK+UN564KrdW27H22+te
	U9y+kphC10MGgnrcxEK7yCKADjnbI7QAsuAGhm6hnhQ3aKN7+IItNm9FUpTX558vm97Wpl4UkAT
	Rov1VVsWPUkTqD4PrU1QPFcJ66wFCCCQDiGB73Ag97iTgSjRXSd2aDERQGsPq/cid59sdCUyqJv
	DveK1+dBBBnrQDFRpvTl21nab7QMY+sYSKSl3cXC88rkuId887WYaQ==
X-Received: by 2002:a17:902:c94a:b0:2f3:e277:448c with SMTP id d9443c01a7336-2f548eb7122mr15226795ad.35.1797520987463;
        Thu, 17 Dec 2026 07:23:07 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm85498905ad.31.2026.12.17.07.23.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:23:07 -0800 (PST)
Date: Thu, 17 Dec 2026 09:23:05 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Hari Nagalla <hnagalla@ti.com>
Cc: devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, andersson@kernel.org
Subject: Re: [PATCH] dt-bindings: remoteproc: ti,k3-r5f-rproc: Clarify AM64x
 Single-CPU mode requirements
Message-ID: <ayP-WXG7yxqJPwUo@p14s>
References: <20261207091133.2114692-1-hnagalla@ti.com>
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
In-Reply-To: <20261207091133.2114692-1-hnagalla@ti.com>

On Mon, Dec 07, 2026 at 03:11:33AM -0600, Hari Nagalla wrote:
> Improve documentation clarity for the mboxes and memory-region properties
> by explicitly mentioning AM64x Single-CPU mode in R5F Core0 configuration.
> 
> The updated comment specifies that these properties are mandatory for R5F
> Core0 in LockStep, Split, and Single-CPU modes, while for R5F Core1 they
> are only mandatory in Split mode and unused in LockStep and single-CPU modes.
> 
> Signed-off-by: Hari Nagalla <hnagalla@ti.com>
> ---
>  .../devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml    | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

Applied.

Thanks,
Mathieu

> 
> diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> index 14e6b2f817b3..49012e50ab2c 100644
> --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> @@ -140,9 +140,10 @@ patternProperties:
>            Should contain the name of the default firmware image
>            file located on the firmware search path
>  
> -# The following properties are mandatory for R5F Core0 in both LockStep and Split
> -# modes, and are mandatory for R5F Core1 _only_ in Split mode. They are unused for
> -# R5F Core1 in LockStep mode:
> +# The mboxes and memory-region properties are mandatory for R5F Core0 in LockStep,
> +# Split, and Single-CPU modes. The mboxes and memory-region properties are mandatory
> +# for R5F Core1 _only_ in Split mode. They are unused for R5F Core1 in LockStep and
> +# single-CPU mode.
>  
>        mboxes:
>          description: |
> -- 
> 2.34.1
> 
