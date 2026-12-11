Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949051;
	b=eGJpSGb9VXbbwlJtpvsKzAjlwfIxu5rXhqNAk2dLLjDXYMeH8aeg+Z8ZeV9C14ufmJCN
	 fP79eg25JO8g7/xL7ntVLUigt7jsvP/uueLnYKFHHqn5DmUaIjGhlYG3LDV0FQv9Du/eC
	 7amU5BsKCxNkGOp5ybtvcdk++rW6AdDjYVkdBlULH3TLhOKkC+SLytV0mNDjmi5NMBUE5
	 cdDtl2FK8T73v7QdjuRx0v/yUpYST7LTwY/LkoUi6y6TC8yk4bbHAP52af+zyd/tXd+2J
	 QGGOQ1Bpq6KbLuRCmy2cjpaBgY/Q/+BgRcX4fyL7RQduhW6BZ3GXQKElquIDrjhTpAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
	b=RRCraeug1zu7mn+VQt7k+al09dqwpZf7NwCx6eG5BCQTAGJTEWwdj6W9C4vzUTWMGnAV
	 k2fF15BwIjc+rIrMjGqo/5YnfXT1T/kgZxfYGjBAUZ7PwUapHbn9ecWSbmoEho+ZZUZ3X
	 Z6fMnH9vkggwEAzhHl5O7rGIPEAjr/4VQz2g9As0wikvZq838m/EoMAvRA2SsX0eXQ6Px
	 GlwYrrbgqzpCqO1GIUKh7iK1ZoIUJOfvpjSk9YfVz0HGHQ54XQVceFiuJ5AXSz53c2xIt
	 8up7IUg/l5BqpaUm2KfctKz9wzwUf0AVDkPqyNhsdE+yhv9aXp9tCyurM+J/52h6TNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=djYtzq+P;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70C5606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70C5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=djYtzq+P
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so2155575e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796949049; x=1797553849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
        b=djYtzq+PMg1E8sb2FF4MoGzg2GVqu+ZxM7FMRTr7sBnOVMzFuCNdaRnQNGsv02/Y47
         4yVuXnxWgR84x0DxAJkceq/jY74nDC0lz5nOr3+L444GC/RV/cWYpZHgJ6FP0WwH4H8J
         08zyXfaXxuD4aN87ZJEJ6Ml55B0EAb9PcvkLXLSSJ2qxPjnFcSstZq4D3HZpFZt3UVb3
         9j7NqSG3mv2fbp3PX6maeS4UTHhz3qBXXRLUfBqUOQBS2ym9raR88BsvUhRWhnoGhM2T
         8cHD/Mw3J9Qr7JcAqCDmBFm8jQ5aDk3IwuMkdW3pGwXFodf+WkKnadi7gfhUCtPo7CuL
         LFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949049; x=1797553849;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
        b=jcGGA2osFzcazRG4ncXI+w9iZ6aSfduwkohta1gOa6mtM+u7Du/FdE0VgSGZuipeFZ
         uPg6QHHngUJvvpTvdAFpuuhHGtRdjY6eF0wVbakULCSbGUCOoG8eiwYKfb9XA375bbWA
         Lqo4h4iQXaQL5UGuLwk+/I5WyxAW/5sUMpcQSrSVVdHOq7O4fEiG6KFtIgjn2bDnqRkI
         I1/pAyDXRZ5we51qrbWOKjgO3YAKnj3k4b4hFIjOWy5UwyOSapQwcfrw3IckuOD8N17g
         V0KDf2fBmwBZzkeTsZv2hbFxLO3U4DKwFNNk5w1Ruvm0z4q8z/5LirH5y0ymDdfgD0Pb
         gRug==
X-Forwarded-Encrypted: i=1; AL+hErHjHj9U17/RfuNH6WjT+27lxrV2usgtJn7LswKBitLen8rZfgxL9S/Nj0eHfdZM21mb09cNFfFn6FC3GZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TbIwEtu9vxD2JY5rUxMfbs93WibLC6bmkDrty4vOv6AKqR7Y5
	0n7KTqNnriDJql1DGVs6vrWPe64gkhFO0GXX4czw9XGu2jZoFS6s0PbIZIP6p0NWdAI=
X-Gm-Gg: AZFdTZfn5SGDnMT+NaLk2PotwZ5DaR1CCQHftGo7tY7B+CK09y/QRSXP1klD+Mbbo5B
	da4BTBT32DeQWzqc6jAbqaw9vSm8Vd2+fC2cJ5CwzmefKyuWPCpfchYjukbVL6efrFyl9RMRLod
	q8iXfm9zXRKYAZvgjnSGBTsGnz1VUNZwchgvxNqhZht4h9myT1SuZq+OjQZg27YnB7mvvPbCzah
	FHLaVUEc0QIEFeNiwLJyFE9BgH7jboADEkY+3+btT+NBK71O9nCxiIFMduU6hNNyQ6DughMvQzH
	Jf7yO+HUJaHRifvpBUqzLAl39iypFz8PDkfGyiZc0OYWTeHZGKk2lUkOSRXmYUita3jsO/UN8xf
	WnXNSyPZW+FLNj8LvOWEO+N10xXQmVZ5m767xwUeL6QyCIcTIsTVK87u0z7k+jkenEFfjqRyeCK
	/3MP9h9i879QglsnYFqndGuUb7sGl9AJvEtN4lVqz3awH3T67noqjsiBOj7fxWesMJaglWriyCt
	Vh1LfD0/SdMoedLIrATg18cqM8pT8r2Uxi2rYsdHpnm4tlJ2ZqsGQNlGiniG5rth90nrSLKfO/f
	ml1GJ8qMJexlcCSxoqHiV7xA1js31WIaEssylN8TgfxlzN4Hqm2Jseu1vu2VQg==
X-Received: by 2002:a05:600c:5486:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc27a34021mr17016715e9.20.1796949049315;
        Thu, 10 Dec 2026 16:30:49 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm1808097f8f.16.2026.12.10.16.30.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:30:48 -0800 (PST)
Message-ID: <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Date: Fri, 11 Dec 2026 00:30:47 +0000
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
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
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> The decoder instance init uses the format structures right after
> allocating them, without checking for NULL, so a failed allocation
> crashes when a decoder node is opened. The open error paths also leak
> memory. If the instance init fails after the formats were allocated,
> they are not freed. If adding the session fails, the control handler is
> not freed.

Break up your NULL pointer checks and your error path fixes. Also nice 
catch on the free() of NULL can't believe that code slipped in.

---
bod
