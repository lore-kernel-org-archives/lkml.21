Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346074;
	b=ir6DLI9fEKcolCS8zuwWhBY0XvaxGfXcTgIBoBgjlUW+uq+4sJ3sbXKXb+1WiS/Q76Om
	 OPvqPKv72nKHdgKMLi9/hr+30j8VHL2oQft8noZyOhhuPP2cz/4Z9JcgmR/TdFL0TffEU
	 4wwCglCzR9em9siY201JCVCsHegULTWYbtBU2jfuVi+vqB5lnW2RMQjuhdxI8t/nSEzJ8
	 fbVtaaxbzwIovPdNtxPjRPN+/qZS1WEAp46CczOvgZAz231dS7MXa0Y7SPVHL8iVhJkBD
	 6PkxH9o0XmL5vNhSVMy8Qsn+1zBeYPY2oorXh26Ngyp1j6iJA75d4KsOVZtglsx9Asw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=44D+JzldEbwibTQ4ApRgcADXOm0qOXe9agT5EJZ4Gd4=;
	b=thaS3AqzKoLlROOFUdzNRT8uLHIyPztHhiUueNT96GlRbfw5U6obLqHnC8WO451oV1F7
	 Vdo1QFLIZf5X7U4k7zPAb9DNO2wjRi2lwfslsfjiWX3L+BBExSUGbLPhuAIexCOng077/
	 s9mzhLanh3j0LMEtozriyuMJsPvEelUy97JSjgOMIPxo4vG075yQTWHQFp4MGCGsunORD
	 WysstQYy4Kyhr0T7Ihnm+xfyXZLTJPa5CJdDxarZSrlFkYWtf0+DPvEpUrBbvz9tWtMmY
	 gqHJ3ZGhX26a6A+JqcVNKRIXcwbv72AgLXgnVxktBzlOC7Yyk3TQG4PEJ77F7ivvkNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2avsysA;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F31606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F31606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2avsysA
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso460673f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797346072; x=1797950872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=44D+JzldEbwibTQ4ApRgcADXOm0qOXe9agT5EJZ4Gd4=;
        b=o2avsysACzSlsQzYR0APupj3SaH4CdznFdv0SgzAwhsbq89UJsAdoLZ+VHm+W3KjFd
         mempJ1gACwHGeyNev6O6pyaQ+K5N+2uv9ZR+G2I6p81YHgqJVpcgsdIp4atnrGADjadP
         vSkNb//NVFjPAf0yXcTpHNlPLjffNRU6ReyUDlMMxr5pW9jxjesfu+npyV6hXLAXQJWP
         vi6KtFp3yZtFCYrHqKsSPVsJHDIv9AtmIa6JC8wEQAIR7BmvgyoyKJX6Bvm1v/N4Xad0
         twALwEBbO1xBRpql48emVPsTGGNBwdlJAEM3R3tTMdSi612JI9wGrGKOFimUfhaZPhPX
         3cjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346072; x=1797950872;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44D+JzldEbwibTQ4ApRgcADXOm0qOXe9agT5EJZ4Gd4=;
        b=bs8dzg2nwjP/o+CV+iOYfpK6cpRvLwuFWUakxPsVGfU5quLS49TyOva+r6dN07uHr/
         SpuUkJUbnP8lnekczK+o8mO+6P2lQ4zxm1QgwXJJ2jmDKVF2KdXGQjSfBzFyeBImQUow
         LBQ40cjXANoFpkzOjFKS7Qe2VgJyf84axd+1BcaUOm/ffoIA6eQjeQQhfQ0simMUixKi
         Coap5cjaoM37ZNDRW9H7J/u4zLaaaChEIyskP4CTN0JP6jKjjhQbR8J315iNK4uhWJGx
         oyAz9Ulm1tKk7YeMmRb2j3DzToPETDtfw33yCkp4u+CaIRoLkTNLN4SIxYX3BoM2iwik
         pNIA==
X-Forwarded-Encrypted: i=1; AL+hErFRg9+oJvPc/VhaQeM2mi8dIUoc86FhJ90JPEB/T2Mwc0L356ZMYfVHpYXpLD5HR4HLq0Xe3GqU13+jbSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx++O8HY1zBzCBL26UFI14TKZVciIq4qcUOnmhkA1LqPT4xmPg
	263ZOmrarBn9IZGWB9pvFUjJWwsKSKLnLNJZv9iucGgJY3z2OAQXtsW4zYlaiUoz3tCUX0aA2Hc
	UJSp0iT4=
X-Gm-Gg: AZFdTZfZtfIgvZ9zauQmVSvQ70rO4A+/i3QUonUN9ZD9mUESPEfPLyb01ocm6NURFKh
	LOVyZIZTpci/RqXqu88CrMJQSBQJfUpzs/10qjzP1owAH+TFb7Z5K2NVVKzZMbAet6p03VFqKfO
	NEG4/FOC5FzhNoWs8ZLIcZz39AteE9BdxGC9KxiYAjrZmfdIK/g4SLz6eu2vlvl2df6slu2nZgD
	x1qwXMLXeh82XpSgvhQzaWV6e5BRkp3tS50+uKJog8fiLB3NtDfs8oZnPVhjXwKD1gGWz4zNq/F
	awHQYxQuaIVzG3lg3BVhdhwEX5lZ5VPpn37Jp9FoPNZtvjL2Gy/XRTPxsDTsaZxpmOJIZi2aBRy
	5QMjc+J6r0s5Vc98Tq6PTNUasJ+eSCJNhLp9tSMmGEms1/ufMUH5YziHEKDd58q2jeoTuRAjnt0
	+WC1zXykU3wEZm0oiMZ6NiUao+PPEx+vVSKbNAk5+TXsFj66aOyXUARK8qQFQZ5hFSxREJEW0IU
	59J4qaDfmcCtbkjSSZlKobDyNdFKiP3Lzk6qTrO2MmQoG2ZoDna7dRXm2wsEG7c7peDYrPGh9cT
	SULqd6LokNT/9OeKTuq/REufyENYbkClLcf869pbnO+0dMA6UMew+Web/Tv1uATO
X-Received: by 2002:a05:6000:4545:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4e9256e9c35mr3339537f8f.36.1797346071933;
        Tue, 15 Dec 2026 06:47:51 -0800 (PST)
Received: from [192.168.0.167] ([109.77.132.124])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29526esm3929730f8f.47.2026.12.15.06.47.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:47:51 -0800 (PST)
Message-ID: <7608bcf9-5328-4205-90e7-cab94c899394@linaro.org>
Date: Tue, 15 Dec 2026 14:47:50 +0000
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
Subject: Re: [PATCH 1/2] media: qcom: camss: Roll back interconnect votes on
 resume failure
To: gollusciolorenzo@gmail.com,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> When icc_set_bw() fails in camss_runtime_resume(), bandwidth votes on
> earlier paths stay active. Runtime PM leaves the device suspended and
> skips camss_runtime_suspend(), so nothing clears them.
> 
> Clear the earlier interconnect paths in reverse order before removing
> the CPU latency QoS request and returning the error.
> 
> Fixes: 5ba38efb2622 ("media: camss: Add SM8250 bandwdith configuration support")

That's not the correct fixes tag.

> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
>   drivers/media/platform/qcom/camss/camss.c | 14 ++++++++++----
>   1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
> index 189f4bada..f0125792e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6528,13 +6528,19 @@ static int __maybe_unused camss_runtime_resume(struct device *dev)
>   		ret = icc_set_bw(camss->icc_path[i],
>   				 icc_res[i].icc_bw_tbl.avg,
>   				 icc_res[i].icc_bw_tbl.peak);
> -		if (ret) {
> -			cpu_latency_qos_remove_request(&camss->cpu_latency);
> -			return ret;
> -		}
> +		if (ret)
> +			goto err_icc_set_bw;
>   	}
>   
>   	return 0;
> +
> +err_icc_set_bw:
> +	while (i--)
> +		icc_set_bw(camss->icc_path[i], 0, 0);
> +
> +	cpu_latency_qos_remove_request(&camss->cpu_latency);
> +
> +	return ret;
>   }
>   
>   static const struct dev_pm_ops camss_pm_ops = {
> 

Once remediated.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
