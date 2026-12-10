Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941643;
	b=TT3SWmP9AJivsxQcaUL6T61a4+JMzWIdUCSE6OjeALV/okkpy3nEuTQRs/NAeV2k1Trx
	 sbapgqtmnyLW5L9lwUohtdSg2NO+HoyagiQFmpg4npvYAmH5VRo/NcDjoHOmMr7xqgW/+
	 v+jkflmDYLtsGMQmUxcER3WgQ7b2zVoCZcB/K/+XOFyl7uUz7elZrOmHgh6UUtm8yG9S1
	 bjkWWPYVxVV4DN5cqk7gTl6hJwp96G7JuN3IU7arh5182AOsiWpcMEgL/S/rzu+ORZwDh
	 JdKOHQokR65UfmbbqP8n5pPcqAxiwKXUS7Wq6ntA4ztWFGZlGFPfKsqtRwHsVbbokeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hATiFZIj+C8M0qgpU8VUCh4n5o64b7Vrh6hRYLLTzN8=;
	b=PeZ0E4zA0id8jKtdexIi9V+LA2qCM5ulV4oLvWEe62261j6KTpF6rFAXYhkIUfGurOV7
	 8ScFMzLJRJMO8uDWCUpC+5Z47PR5fhbPjZQO9RHsFZo1uvGjymETgUHpfHyJC/Squslsz
	 52G52nOuxvSDuH5iUS5GZfhMIVYU64MWoeKdt//SGXSSiajvNWh/LZOB+t3+iItE+1agz
	 V4AVkj8o+zkEeslhuIYUKSpAzC8noEbNsWyZJ3LE3cS4iWC6UEd7tGE6TWl+G2JXpzdo7
	 w2hS4n7WY1a8fFgyJXGRUy4NWDoEXZ/20FsqeCDNdDvbp7ARaa1K05MywvLaVsiPywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eXT5hbOw;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7106F606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7106F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eXT5hbOw
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so130281f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941642; x=1797546442; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hATiFZIj+C8M0qgpU8VUCh4n5o64b7Vrh6hRYLLTzN8=;
        b=eXT5hbOwRRd2N/bQpuBCsLYtMQs1kejpyrk+QqSlh1k82b4wCTDPNuHVzKbW8HsHuD
         RpIJq+V4vN7+OHyzmvI79cseUSmvRXDF1S08gmcG91SfpZFG8+d1ZS58KWxdjhYGWKCr
         FdsRJ5B+ULEa3m/0/mhB83JYCYdmAMeat8tZYIMawa7VNyBfyufexR4UvB0swrUgpnpz
         BtD6srjpCBL16fRhXPWdblisnfQn9d3m2l6W6+bb1+JGVRas71EQLAbpV5XJTZyaeYd8
         qEiTa+XkjLlS/wIEaxeV5WviH9WRs4e3hlWQFieqvaIKkVwUlWOOQ7RhFqppCK9s4R84
         ZluQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941642; x=1797546442;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hATiFZIj+C8M0qgpU8VUCh4n5o64b7Vrh6hRYLLTzN8=;
        b=qKpVoBYHWEO5YJ8H9nMmrOmeH9iQG7C5XP14vw4FYVesQNFpzEz57fzX/WA2cM5WWf
         9Y2VPJEFcwG9ZNms1bRVMu8l36ONyJwR9lYQhLtpJaarEwzaSnBjaqz4v2C3W8OHu4CL
         J5voZfcC9qQaOhl66nYB5Tpi1DZFdsenWw3PGD9C5ahl8XPKPTAJc9AxiUZx3nN05RZh
         1PtUqRw8V3lBqiD7kX6M/399OGnk9B+a91MLSns9jpE6E2mQVIi5cg53trbk6CcBy7Jb
         WBeKwFx8cIjxvFHlha3LZE2KsDMrKcKka1RebGm/kEaaMiGfQjqhXFOzwJAUuyt9Zjh5
         Wabg==
X-Forwarded-Encrypted: i=1; AL+hErGg3JEMrLEecC8PSEIGwpGu+gVJfRzi/7XRnb+v/mU56DGvti3k4LGVb/2kmR8oOgUs/mwhTzrx3k+8Vb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGferkPwbmDrCb04ghKj9BneFor8ZeKW/yKgYTiAcMfgNMR7Axq
	wYe1c2sLhhZkWk8gSI0KLUuzKIDWgF6A6EetvbFRWA8IrrVmUwUfIRyZU7fzeCVfi/k=
X-Gm-Gg: AZFdTZcbc4lCNrMGaOKLC6Me0Y4Se712RycnmfEgTw4l9NCUuLhNartxq7i4yS5ib6d
	jS1VIV//bbths8hp+myapiyx1/Mbut0VW47vEEgR16LyLghfc1zrHCkwqxJ/X07NMiwM1S9Cd+v
	EYuJs0jmCXs+sZSfBPIDiakxwjVSWvYIuGlkg1XpZxkpI9DOFzyG0LZJ8KKKpUu1V1+IyOWY09/
	phnr9ys7wkp6xb4ot8NuvGIzad2sMCrKOMGq6UbK6hokotHEoaXsk5d6sqn2Q7ImrptSq5x4Xup
	rAhQcTOMpdZnTCjrLGD+jIjvIBy4Lbbb7a6FYRN3Q740GOZ/Ak1weO4QfRo8KyMEoAKBqd8gyI9
	qy/cKSGiiFOVh0JFKPQ1JAU9yNrFcDMVmWw8uXkusHsyueDCImRNN0DzTeV/E/CmO3NZLjiUZGx
	VR7anLG+PjDWZhYspF262tY05zAp+h6QTrY05tBfsFItTNTNROp/zAagwRK5Q0JdR1DB3Z1hJzV
	65R4StgNVZZ6MwdSKqhbOtHmyrWEuyYPcIp6tF2zionYQZy+UeFwyYZw21PbS45slH96SpEmcKc
	oFKNeyHNxpYVOuVIN5gbsVGzgn9xT9d/xddQPNzJHogrStzqAAeq06r5rRCtC+Q=
X-Received: by 2002:adf:e002:0:10b0:4a7:ed95:7c9f with SMTP id ffacd0b85a97d-4e33f8db6damr687031f8f.22.1796941641800;
        Thu, 10 Dec 2026 14:27:21 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cae4sm1410275f8f.36.2026.12.10.14.27.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:27:21 -0800 (PST)
Message-ID: <244e5656-b761-45f1-9fc2-8f595f59ba0e@linaro.org>
Date: Thu, 10 Dec 2026 22:27:20 +0000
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
Subject: Re: [PATCH v4 09/14] media: qcom: camss: Tell userspace we're using
 start-of-frame timestamps
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> On the SoCs whose CSID can track the start of frame, the buffer
> timestamp is taken when the reception of the frame begins, not once it
> has been written out to memory. Show this to userspace with the
> V4L2_BUF_FLAG_TSTAMP_SRC_SOE buffer flag, the closest the API has to
> offer, it is defined as the start of the exposure, which on a rolling
> shutter sensor precedes the start of the readout by the exposure time
> of the first row.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
