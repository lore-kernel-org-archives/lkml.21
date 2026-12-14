Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246034;
	b=j189rE7CRZxUTcCIL3pEthVD9sMHnhh/75LKF4TCS/t+E+PBiam8uoXapjIlml905AJ8
	 W1kicDeX5/NKOwwIjyr2JfZ3KzL+ZC+Ioapv6nHqmCCjqESUuQeqzGg3dNEC2QVhUJerY
	 mQ/6s82Jkl5GLwmLjuMNvYuTcrBv/TuP+UjjW4yXJT3yHMGtrPJggLmem13eG/YUr36D8
	 sstCeXes3GxWZ8R8gy0iatzOhlDGrTjirxYudSerK9jtY5ATJMZ6EmWXCdcxnaI1EM8Zk
	 FdMrrT3CxX14bBsXeWpvMUYkw4xirnFG47Xjv8fp5Gg4DHXaBLlDBd6N+rmd2YN7NZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
	b=VDbd2nt6NytW6yALUMcCo6wy1WwdkwNLLeSI7k4UDFUXkwYUi0AWMy5kuUDwGgvFzy91
	 /xFRoR8vC2NbR6ruqnrdmYSTCGDm9Q35hHqnb12VMU1NGFQGTGOZ53pjuFQ2F6VqPNyfH
	 oWZein4JBq6g9t0AQAc5XR1xxc9icCTy0kNi9R7jzre4gHKFGMYFtRC3JHuXTsly0zT64
	 yHdhMVEi7BfS/RbWONJJ9VEMKZjJ4Bisgg0pdwObqHB6tpwil7rPbd7rkkoeO41fuZZEz
	 AaCdNR/YEG//aEqVZSDbH6JuNyPQQhl6qX0b3BgRxG4gAW7mCRHTZVBbcBO8JpPZzFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=foaj0CJB;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584AD606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 584AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=foaj0CJB
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso358624066b.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797246033; x=1797850833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
        b=foaj0CJB75DXjZuB0iplv0UTU9dRmZpgptMxPcGdTphjh5SpYBMkZ8SWwd5VJnZh2o
         BgSn0lHjrj/vfY9xc2DUB9B1NXe+y9W27xKfAa4smP86VB8DcP9moVM82B64pqVmg0RW
         l2fKIST4KJlUmDu3SjVlmR7B2vC3RWjZg2621AVHzY1SkSKDYFUdggEn4vDR9tefTNWw
         ga4hSfZPCTjJs7MKAi/5bsPEtpGDizxyj3reUm/1O2ulgLTYLPJfVg/T9Eabt3dwOtlm
         JorCLRIOVjDgmofeYKtBNr11D88umhJ2oIKz5IySKVE9MlT6f0moGdzOa66lLUPTa/Vt
         D0Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246033; x=1797850833;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
        b=lf71lR8z6elKaUrpHC3+wQNh3Cnjj+PVVuC5Hyn4udEuDzKLKdEPmLZiRgnwK7tANC
         SdRSV6doWRwglZY7lWV/nKC4JUoXEFC4uUEGsxl/hjL1zX9nrfCwsdmUzlM7DlFMtjTv
         AICNkwxrccPx7X/fGtkA4UcT0Bp7jpHiCC7AW1RkGhvcf0Ixziz+8fCysgEZk/U0mvrY
         2ZyH1u+fzdkVxbfkMN5aGmtXBJ4hIEFkATN6hWZVH8HYysL3mSGjpCwzlsEQgAauSNmC
         e/kNf6mAn229+CdRQTY9ss0r4DOiWtAtQ5ligj3hdl/MiXwciYO9K0XzpfbTVE9bjZD3
         071A==
X-Forwarded-Encrypted: i=1; AL+hErEYRLPvzVreneTdSTljwD4IIfHFfXHx34PAEm563wtx3NcjCxCa0AleQJM11gL8mt+495GT9S1JLIiUexU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQsx3VrQNWSUyFdL9UrbgC9Hp8ccs2q7pTeV6kn05RgcEuYnH9
	WQ6xytIPk61zKmnQVJC0Hh1toR9vLIw5Mqz7yKndJU8mC8ZpvYOx6xogK70Vsq0kX3Y=
X-Gm-Gg: AZFdTZf/456bd8sWs5cHplWy9VH5shdcrqlqeTm2+Fw64ZLpI0q32TmPKo0ejYehYr/
	QNDUkbmy0Qkb3gmPqc+UYdJ5NcjLWtoeTktiffMSFFtrj3ARplWNiIgP8gZuW9vwzYQzdwQL9Mw
	m/sg8H7cS75qnPL1hNaatKq4z2pWNxSd5jIKkptwO0c+CByRsecI6RoRe02EzUpVOmGnCaLpavf
	UUL8o18/n+a7Znu9nG+7cUJKFpK0xTpgbmAIYVhXx8aiLfap5f3TpvqTHJe/ISbWzi34WsMBhaS
	51sM6nivRoEtrYlxuV8NAoxQLqnyH/UzvV9jgdlrrDSBMMpXrvUTyK98tU7NcEi/6wEwd4jaTav
	skM1sSDwwmLOJjBvx839PEcOsd84cPFciTZ83ZAO6F9jW+yLpvMSZqOB1lUgvY8BwDtuU5dSYY2
	p9d/6RCMylJrdiM0SlA1H4w04zt4lwlR3yrQ+v/QbzYjik2KMpiZuYVJoe4DGjz4ELHXYVM/zo5
	TtxSYIdg7hCG7qtI/1aGh/SMnbjB77HMdgHJML9cOf6uIOGHbPJOETBks7vvyjBdLxY+/qYTq+k
	hRzc/TO9uRIFLsm8eZD9gElf670veWw8ZBnBmBvOuREg8lhjLpC4FcHCYA0tERU=
X-Received: by 2002:a17:907:7b86:b0:c51:268c:a129 with SMTP id a640c23a62f3a-c55f3981842mr367042366b.25.1797246032482;
        Mon, 14 Dec 2026 03:00:32 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016814absm162881866b.7.2026.12.14.03.00.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:00:31 -0800 (PST)
Message-ID: <fc9f15e3-8167-41c7-aba9-1ebc4aa7e9bf@linaro.org>
Date: Mon, 14 Dec 2026 11:00:28 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] media: qcom: iris: Fix DCI-P3 color primaries mapping
To: gollusciolorenzo@gmail.com,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <v9_cNFWcijA9fOdmCQdSkYWFoERxYdDDhW6efuYEe5AkZ2wBtBZEOPTBEKOIo7w6sp36to1uL7Y_Few8T2x5Qg==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-4-f056af12509f@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-4-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> iris_hfi_get_v4l2_color_primaries() maps HFI primary values to V4L2
> colorspace constants, but the DCI-P3 branch swapped the case and return
> values, matching V4L2_COLORSPACE_DCI_P3 and returning
> HFI_PRIMARIES_SMPTE_RP431_2.
> 
> Match HFI_PRIMARIES_SMPTE_RP431_2 and return V4L2_COLORSPACE_DCI_P3.
> 
> Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
>   drivers/media/platform/qcom/iris/iris_hfi_common.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> index 8c8f5c34a..36a66335c 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> @@ -27,8 +27,8 @@ u32 iris_hfi_get_v4l2_color_primaries(u32 hfi_primaries)
>   		return V4L2_COLORSPACE_SMPTE240M;
>   	case HFI_PRIMARIES_BT2020:
>   		return V4L2_COLORSPACE_BT2020;
> -	case V4L2_COLORSPACE_DCI_P3:
> -		return HFI_PRIMARIES_SMPTE_RP431_2;
> +	case HFI_PRIMARIES_SMPTE_RP431_2:
> +		return V4L2_COLORSPACE_DCI_P3;Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

