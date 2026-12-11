Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947996;
	b=qwP43O70t2uPY1V8zzFYJIRO4wwpgRLbrJF28p5/YtnbperGvbCKkJ773bIIiyoTwGa8
	 HSn+tWqzqmriAGWeSFDWY9dzOljgrplVkQFx5dD1fX9QhMNZ+WEXYMfFTLkWKJ4xW/TmL
	 xR3nCU4mODl3DihUoOT0WARfJ4+5PRtUjR4id5Cgpxy5YUqjCLYoeQXPwbumLjP9DCA++
	 /TYu0aoxf/nb8a98z6Akwwy0NDMe4dPxi1y16P+8B+qP/GX2Z1RuMa1kObzp+FgZAPcYA
	 BNGmm+ZFpasTIgkShvDrzB+TXsio4Tzc+OB4tYrmLP+Mvm4PpJ4FAnelgeeGEOamPww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
	b=IaIysqnXMQ1X9tZQnwGJkmB+/iNeIUlE+8uFCmRSrbVFdDUFxsSJ98GSraCuUxoDHC3b
	 YzsISMVySY6GeN2pjP3xBCFfcyEHI/85/aEwEeJrKOFkeB027/hNpwvi5P5Z3kq8Jrepk
	 uK0okuG2NPznT4vCayytZdPMjC8QoWJbmnlpjnlVBKeSwWJFPCJ3WWyLT8u9CKlhJ8nsY
	 nMNxUR1Qx5XxT+ehCDyNhX2BvE3rt+CEh0a/+N/5i350o0mTL7fxD5ritH1S1EcCmSrqh
	 KZ2G144IrHCOb4F1Z/65QEz09xQ6TJiztxZOEIWSfBa1B6yPoI30VD2RyfUADUCGJhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rDEk2NxO;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8E7606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8E7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rDEk2NxO
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc26abb0b0so3961265e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796947994; x=1797552794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
        b=rDEk2NxOvPqVtfUYhrWG3QmXtEkUtSVupaNjA7kMk6kTta8cfyCYzT6uN9awXo4R2x
         G1Q37Qo+3G//DriCrXUTUjoIzIohY8S9dZtJgXKjU5R/AYCm8ETfgIYQZCUyaDPKqPCC
         Cxlx+o9kG7FKNb2lk7ZJkW2WVj/jW8cMij0FDwYBXU+0F53hNx565DXCgs+mXiWJb4w5
         ZiclbMTzdfpYseDai784Uw9BgXOaMZIvwt+o46bKHBN14ny1gZUaRzkKR0rDKc9b+lMU
         /FqGo7qkTT4O943CJBIiFW+iZKn//hMXTVAEQ9e+BjoVXS5iTJ2hC/K9oBTT5CXCCtmo
         YQvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947994; x=1797552794;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
        b=yzXpY8F6Os7mq7l0IwNFN9PU7HBHgcamNT/5JLpayO4aGWkcppu+7FhNlrj/zR0159
         ZRLtnigh7hp6VFE3punkePM8KuAc+VlsvL5wH2+yFVBQwZ6aZqyuIPUCIvaiV5fyYkPd
         8ZPUwGCx5UXHaxVEgXMkyquWK6XapZiWxSNjo8E/ijhYPiK2iBHqQI5ie1PQHXnXN1u7
         1f8C1LyOrQvwZEBGht9PA743IpcadX4J/Rnfozld7faVn2d7chQr3isE2QWbKeYusZ2b
         AT9d1O0cEwk430a54jYN5QDbtUUoGm/JxiI06Qy96clioQ5XiM67etxDmWAIWO2ZfAaC
         bDDg==
X-Forwarded-Encrypted: i=1; AL+hErHCjpvWaak6Q6XJ7e13MOTTumLa2h6bUMO3WwMeaKSWWZzTLAigYgl9lypvZqcWl8WNwnWUqzUQGFP8zws=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RMbFOlQGSqokYI0J4xczdcxe8FEcrx01fO6si/plpgEjEPDu2
	F7lBqWxD+fTgmN19Q77/G2xWT7vHreKuqZG1y5uA4SYJWKwNJ3k2qsn2IOhY3KEXh/Q=
X-Gm-Gg: AZFdTZc0Lc6jJ8EayJOCCr7ZZA9vqw8AOVkktZbQLKV8GUtRYc4zGcJyVSjI5IVHvHU
	eEx+AZ5nY02fDhzOTRUWBIv76fBhrQIfptfR6H1iXUAvwglv/uTRG7i+n4CkHOlB92k1Ou53VTt
	ExBaD+q/aYFPiaG7g8wSAGwB2mSe6DlbwzEqay/5IFjW24ge6NzdvoptzsXp6TxUvyPzKrpYwg9
	CH6xq0itRiKnvqeSKhMeWHqs/zuefASsWO4HGx3SERKmGJYA4Tj50PsdBcYXrDxbYl93t9tb1g7
	WFbbxEp6iR0KZP6efsQckKylgvJ9oEa9sp+YJhRAUmWQ8yx5X7KKVWxjOv059GBuAdqNn6C0dAn
	WYOOQaD8113EJZ5fzWssD9z4T8iZ4gX0y4AY+dcYxKL8zyTj5pavKgXk9lvLLTN5HxbL4vlesms
	/hR/hnGMhrK1QM1sIJGwOs4mTs0kguQ62WvLrLroFFAfRJCLVWSDWBkkxoK9dGktXZuMgKg15SY
	m5e4lTrZAj+AjmYt8SDJC3zg4lbuJk5ccJOJ6js+xi78QVwXBoF49cV+tyIod2K+TgQs2rksPyH
	AsxbsjQMYgIakxDOIj5x5LINLyAU9NJVd7xd34Jl
X-Received: by 2002:a05:600c:4f15:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bc279f9bf9mr16466205e9.8.1796947994170;
        Thu, 10 Dec 2026 16:13:14 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm5585895e9.14.2026.12.10.16.13.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:13:13 -0800 (PST)
Message-ID: <496fadab-9751-4134-bfcc-d5ca1fcff655@linaro.org>
Date: Fri, 11 Dec 2026 00:13:12 +0000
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
Subject: Re: [PATCH 1/4] media: iris: Tear the core down when the firmware
 does not become ready
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> If the firmware does not report ready in time, core init returns an
> error but leaves the core powered, with the firmware loaded and the
> queues allocated, and the state set to error. The next open only resets
> the state, and the one after that repeats the whole initialisation on
> top of the old one. The queue DMA buffers are leaked, clocks and power
> domains are enabled twice, and the firmware is loaded again while it is
> still running.
> 
> Deinitialise the core when the wait fails, so that the next open starts
> from a clean state.
> 
> Cc: stable@vger.kernel.org
> Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_core.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
> index d558475986ff0..e9b2c11f255ff 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c
> @@ -98,7 +98,11 @@ int iris_core_init(struct iris_core *core)
>   
>   	mutex_unlock(&core->lock);
>   
> -	return iris_wait_for_system_response(core);
> +	ret = iris_wait_for_system_response(core);
> +	if (ret)
> +		iris_core_deinit(core);
> +
> +	return ret;
>   
>   error_unload_fw:
>   	iris_fw_unload(core);
> 

The git log doesn't scan for me, in particular looking at the deinit() 
function, this will unload the firmware no ?

void iris_core_deinit(struct iris_core *core)
{
         int ret;

         ret = pm_runtime_resume_and_get(core->dev);

         mutex_lock(&core->lock);
         if (core->state != IRIS_CORE_DEINIT) {
                 iris_fw_unload(core);

                 if (!ret)
                         iris_vpu_power_off(core);

                 iris_hfi_queues_deinit(core);
                 core->state = IRIS_CORE_DEINIT;
         }
         mutex_unlock(&core->lock);

         if (!ret)
                 pm_runtime_put_sync(core->dev);
}

BTW it looks extremely dodgy to unlock the mutex resume and get lock the 
mutex and then deinit.

---
bod
