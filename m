Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627954;
	b=FuWbetU2+7aV4rK55vDjdKsxUW0EXgOyrCUExfh54dEhsqv9QYhI6QsEIY779YsKhZxl
	 DZggz21D46c39lplo2m45e16P/t7pVeqPKZYD9oQO1uvnBO+6sC3t8lfnpB2o3dbid2KA
	 F/NqGs83de3I8OYOQsAiI8JKZjmmeXy6jNgXn+3yJD7i7tcdMQnmgcOeaOwf4wVYXwPhK
	 x4YPeTJ0IgfeocabSR8uLNgnEHWdudlWH/BiLQR6+ckGAeHHNt+frbH9nyPTxQwXMhGsf
	 fZjUeXqMrQtLO5aP3a4I7wxUxHpIOrGOTmqbi4V/dUXdYZG1k2iU0tDfxuDW5x+9fGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627954;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mRSaOJDs9IdP6OrxVACstriVL5K8Zm16omInYTK1aN4=;
	b=ZWmwOKRV+41LhGzMb7YLYrEIiQuEXKjH64seftjPDwXrWiWWrKzqLh53KMxQxmE6mNLh
	 6fdzv6NqIa0DZbQeExYaX5OwHv8ACJfrDor1atZWy0Mm1lPA/uaMdwMXQHu8Tr+tzWlvA
	 doMj+UYXnCmsbWxrpXemJdGmZEGe5Ys5w0bTflLAuJwLcAWAVzYXIRhwCl0lYKqHUlytB
	 dn7Ewfzk28SZ4Vthbg6rEJR5Rqlqd4um6XeY8P+K0G9uKKup74Me4+jNNP7X2Pe9dOq9E
	 zh+f1XwDAHPYc8zSsJxdSjcpBtgAmpF00LmmXnfRy9hCWlFaTBzx9ULfW8rOf2SLKyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIyAjzdM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CC8606A31D;
	Mon,  7 Dec 2026 07:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIyAjzdM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6F61F00936;
	Mon,  7 Dec 2026 07:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627954;
	bh=mRSaOJDs9IdP6OrxVACstriVL5K8Zm16omInYTK1aN4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kIyAjzdMqWg2dl1kUuUPUArhp3Ukk9DT8wZdzSDdg1/2xLWAAj5C33YpCiYLW7/f3
	 iv1U2B7qdYO4hpxwc+ycRpvvzfFQWebI5no9e+PT7cJ/YnbQVWwLQ4EZG1jQkFWCZ2
	 SXfPUMg56PMYdZzWpBZo6KodE1d1nj2+pTVkwvG+nMnpsBQ3ZOZeCfr8qgsSD/NoUT
	 XTU0/BFEZBPNOJ8JI9+KaMTLBwTcRDhr6P3HvRoj0/FnUyJf8enV/wRzxn6F4kaoLn
	 UxKenpRDnrx5ySizy5vFZctW8NNuNiEkMBy+ehttks3qYXN2AFgZxTdfygKrjeKzoC
	 EMzmgpM7n/Qug==
Message-ID: <99c3b96a-e7f5-43a7-a682-49c16459a957@kernel.org>
Date: Mon, 7 Dec 2026 08:19:10 +0100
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
Subject: Re: [PATCH v5] devfreq: qcom: bwmon: Reduce zone1 threshold count to
 3
To: Pushpendra Singh <pushpendra.singh@oss.qualcomm.com>
Cc: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207061041.2195621-1-pushpendra.singh@oss.qualcomm.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261207061041.2195621-1-pushpendra.singh@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07/12/2026 07:10, Pushpendra Singh wrote:
> Reduce zone1_thres_count from 16 to 3 to allow BWMON to lower the bus
> vote after three sampling windows instead of waiting for 16. With the
> current sampling interval, 16 windows correspond to roughly 64 ms,
> which delays downscaling and keeps the bus at a higher vote longer than
> necessary for workloads with rapidly changing bandwidth requirements.
> 
> Power and performance were evaluated on SC8480XP (Glymur) using a
> v7.3-rc5 based kernel, comparing zone1_thres_count values of 16 and 3.
> with the following results::
> 
> Usecase                         zone1_cnt=16    zone1_cnt=3       Delta
> YouTube streaming (power)       4126.49 mW      3991.30 mW      -3.28%
> Google Meet audio (power)       3058.79 mW      2929.73 mW      -4.22%
> Speedometer 3.1(perf)           25.8            26.5            +2.7%
> Geekbench 6.5 ST(perf)          3907            3905            -0.1%
> Geekbench 6.5 MT(perf)          18636           18680           +0.2%
> 
> The reduced threshold therefore allows BWMON to react sooner to falling
> bandwidth demand, providing measurable power savings in the tested
> workloads without a meaningful performance regression.
> 
> Signed-off-by: Pushpendra Singh <pushpendra.singh@oss.qualcomm.com>
> 

Missing changelog separator ---.

> Changes in v5:
> - Update the commit message to specify the target used for validation.
> - Link to v4:
>   https://lore.kernel.org/all/4edb20e7-d0fe-4963-a20a-e5acbaf13f63@oss.qualcomm.com/
> 
Best regards,
Krzysztof
