Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834885;
	b=PnRmZ3b2JqW+ChXWZ/GyxWNbGvZGzQ2juTi5QGGrFUERTQa8LTa17n55w2O+i3u1r1lQ
	 2EDPbqosxg4y7XoBHh2Se9rhTgcTUWFu23C0vrmU7aUaFoZHv8vBE5L9wa91lXO9qvbG1
	 l2E+YCQf8Z14ROBKseJn70U2fqnOyH1ZwQSgDfvH4MUBFVR4PyH8F/dXidZs+vFBmgcSZ
	 zmpmgjJZmP3WmBpVrlmdPiNHymGYcXoxdXmy+aDZRepslMH9Jl2ne8EpE52OhIgAMk+Dq
	 C1A3GtQcvtepEvw0DJ8HWgurBlitaB6sJAVBV3rX6DrO1SrhJIarNqfji5Ld476HzqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gr3RZJD9vmr40GM1RdT+UxA0WyBbTcckvl/tQSdltdE=;
	b=IDwlbMO0tqxwwUjyWco8UWIcZ6gfiSrjHFRS+iUkyopF1d1I46qYtipMmgjjklldPPWp
	 NKQBX5Cvwc8Ao3aAjpL2e4Kvfp12JBeaywdnMMJl9eHEejEfLH5LD/PztagVHuKo8P9fv
	 EWdvgSH5rMUsiNGm5P6gVFVEQLEeliJCHwlVweGwj0fv2VA1S3zXNRj4LrLEEYgQMA6VN
	 5SJXwuVHm61l/KPcKRY8+rljYoFtrSH/17G6qo4XTrwBa2Oso9MRQfagSgp9hIvy4OSPt
	 dEkOw7n26F7PWdS/mlJcNyEvpoH8TIFLz7xWic55/ZaU4gGrFLtFwOvODIyJwLiEe8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="r9VdTBf/";
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0D3606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0D3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=r9VdTBf/
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71bec1453ddso1015201eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796834884; x=1797439684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gr3RZJD9vmr40GM1RdT+UxA0WyBbTcckvl/tQSdltdE=;
        b=r9VdTBf/nQm5JPNVVy4FuE273Wfi9vCiOC7v2IL6PPm7o+RV+QRghsfciejPAdQrtc
         HS7kyK/GnK4fgC/BaACzduaPZLhOAF7TNus1O8uWPKxUPfsATgxwHeuY+/TFaObsAREv
         O++sPfkExOnBFdEQosVq2Sn7lM5IIVMWRmgPWgU1s32Sb0PSfL8RKcGEK5YL9Jii9nx2
         ZZTsx1gD91+BCTwioH4uAq/WCTSdwU9wQroTDRkMEK2zQ7yGPrAnEbnGZu5qFEtLnbXu
         ERJDBEfj3MmtxzfXUKxwReZ7/hcRTlXQNbh4SjL9ACg40PMFTlmsEHAS0zY1mIgssI88
         jh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834884; x=1797439684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gr3RZJD9vmr40GM1RdT+UxA0WyBbTcckvl/tQSdltdE=;
        b=A6EWsfay6fybHypHrQhDL4XjPommpkzwof59c6ib0szwiCe9D8ecjZgkvRA7f+b0T9
         M2mT6KUl8vAcOakHEBrW3XBnUZ89cqgOKprWQfimXicDPy6GsfIDi770b+1R+U/Y2aDk
         Jzc0BW22s9c9ehbbMwsBzi+MFnuINyB8dG19nhhmgdZ820eC78YkJCgPq8p3Z+NZgro1
         WRx28nDm0sto+K/rIUVyeiwgj54al+sIyAe9OA94SKGJe34y9A1Wmh1Mp1Mzj/zAio0Y
         OPQ8ENzNcVdDnWBQ8KHShxnBGMw/dhpj+N0wJR99nMStWDabJxeiL4FVX4HYSG+3m2H8
         CfwQ==
X-Forwarded-Encrypted: i=1; AL+hErGjD03AElVv3QTsgXnq5dIwamDsR6C+YODneRjLzu66dJp8GWiEehR1tOI9skLfIGX4/j9kLf6n3GVsrcY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EsedfzvOoN+AdkWaQoMuuDXeEhCkY9wZEI25huTXjAnrbSj9Q
	dKrRDx4DOP0fmrhzE5eTvWehMtbdp8oMshLU56vAAInGLJIMjuURla9pC4c09TxeFGA=
X-Gm-Gg: AZFdTZeAgep3tdvriRPUTJ2PG6UVNtjWfxu32qv/wAgy9d3nrwJhgiDspePJfHXTabD
	dQIbOE9+VtryqM9k6pIdiJh1eIl/F+FcXxhQGxh8apyq7f2OubEpO78g2e5uU9Kr2nd6ketJmNf
	G2/m3FxuBxPEA3R3ExeWmi8TidMaxXibiK7oTvLkY/6nyX+Dq/+eSHJp6vBZX+KMKKDUDumhn9k
	+M60ozYdYVLPHzEa4SafaW90yK5v1SVJG/R8/ofjFashVlMNXHt2LnpuUF/3R/K0RF0Ibsa0pK6
	Z4FK8/W1pTW73OaUN8Zq0DlxwAgVKcJeo/zN1b0WUuk95zVzAFYG5qJXm94HXFCRm3c+UKFHu4+
	n+OpJjkOxDiErfz1dSQ3PWPkyl1p7nNmVgwDgEKStqpwJ2Q9aHSQhQVDkvz+Tun+Mn4vaQOPu90
	BYp17XllG9KP980uQL2tAzcyeOKAQdHHJcK70HV3UDWz/WocRxWBlaNakEzjxvSLTRIwkrAtKdw
	W5L0D0RXXOwgKnz1TPiQ3RPPoiEQMRVV/zzt8N5f2zi4gVOuEOmmxJ8BECq6mOnIhC2MKDBhKt2
	+QzXdCAbCdJecoSA9YHKVkLa2yfWLuce
X-Received: by 2002:a05:6820:c7c5:b0:6dc:e1c3:b2a7 with SMTP id 006d021491bc7-71c29a5cc1bmr1857076eaf.74.1796834884147;
        Wed, 09 Dec 2026 08:48:04 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d47aa27sm2920592a34.0.2026.12.09.08.48.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:48:03 -0800 (PST)
Message-ID: <3e591ef7-41a6-4171-a4d5-d8b4e18ff34e@riscstar.com>
Date: Wed, 9 Dec 2026 10:48:02 -0600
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
Subject: Re: [PATCH v4 1/2] PCI: of: introduce of_pci_build_prop_ranges()
To: Rob Herring <robh@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, bhelgaas@google.com,
 krzk+dt@kernel.org, conor+dt@kernel.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Andrea della Porta <andrea.porta@suse.com>
References: <20261105212412.591931-1-elder@riscstar.com>
 <20261105212412.591931-2-elder@riscstar.com>
 <179665171109.82809.12982423677725704055.b4-reply@b4>
 <b41ae534-a4d7-4b49-90ce-19a5f23f697f@riscstar.com>
 <CAL_JsqKXYDCDQpYu-uimOHpXhdprwW80fEQrU4gUjeS+tnMDpA@mail.gmail.com>
 <axeNsj2UpTgSCjji@debian>
 <CAL_JsqJ8ZgZ3+S__TB1602s-VvEDjSbZfYhyiZCOYs_dSSNAMg@mail.gmail.com>
 <73a5a2e7-d772-4401-a2cf-479d8624c6b8@riscstar.com>
 <CAL_Jsq+xz6oywHrGe9evnh66ggCSuoGtRGfUZ7QL=3P2Px3CrA@mail.gmail.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <CAL_Jsq+xz6oywHrGe9evnh66ggCSuoGtRGfUZ7QL=3P2Px3CrA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 10:32 AM, Rob Herring wrote:
>> dropped
>>       in the pci-ep-bus node name for a bus that supports
>>       multiple BARs.)
> You will find that that gives warnings. If you have 'reg' or non-bool
> 'ranges', you must have unit-address. When there are multiple entries,
> it should match the 1st one.

OK, thanks for the explanation.	-Alex
