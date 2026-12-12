Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116546;
	b=Bbz27mxJwrxvim/yMGknuCLgf8jFCdT0f7u2CJJpCWA9rrtuQDMgDCZQjCeVMq5aAKJD
	 uQcLxJGO7wyTwgwoDPhjBy3GHM4Sd8BkJ+VKcyy9KhZqGS1GukNwZooBP/MUJNZ8H9pWl
	 v5TXlie5c5raqNF8smik9e2TEWCwSJLdKeYa+GCP1wgnBhwB3a4oqY5irm7UmHsw4VJWE
	 aCmNBvjeK/v2PvxD75xOPg99rLrsva/43rJQ0mLelGaYO6I5YC0GywpqYZTXucn6WvC1V
	 Cf6VdQ5nvd6jgumJDkoxANjmH3Sb2lcD8UvDTxJ+jwNHX3f1nn6f0EPm2SICZJvcmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
	b=4Kgi0s1sEpZrqPzpWitX9LLivASlOSJi4NwkbRxQFI0HwqJgh6bYgoP/jT7AbvezGBIG
	 leJddHmeA8nUPdLHKVgfQjE6FV6+uHaYRwLbyvY4o8UTWai4q14FSjHGdz09YBFPvjlax
	 Iz/D2FdMHZcbXkWKGIfkWOatyB6msCcx69ifdQ9ZYIrj3atMI8+1Qy7ZFnWlh0etGSwMR
	 LpWHFn/4O0xPayAz1fdTwq0T+p+Y4qPbAkKa7RmjS182Gn62/p4g9Iy9gQ6dTyRsc4exm
	 GwqDgZ2MWf5Mr+WUfQmvZlLfYv00iEzyecrY4IsYPVcdNZXoGFvo0CP/XBaiR8UO4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pZSmFYGQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799D0606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pZSmFYGQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so1036525e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797116545; x=1797721345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
        b=pZSmFYGQrJoxJho6gmrYuA9S+hcAfOWZPwS3kFsQtt/dGoPSHp4OJx5G4fAJUBgKqM
         GfpwPidMYgXzISESMSsIh0FhL+NwAaULFA+CQL/JuCN1LYrW6aMGpdkVuuvMVDE48eYS
         na9zMjQ7j7xRjlXldZGola4RiW+i3mvFAOAA2rF0KfvuW2ocYXRXKrCYUS/08mHvwQsv
         t8Wim0K+LVAbdINMbfbhSOAA0vu2/The5VGBXzoytGgM0ik8lC9hF1DpMh3WVPYP+AvF
         +lpY9A4gm6W9H0aoiVPEcwTC5YLHxbazYkLTo+RUKA6ycLOv13cdr+Pa+DDFWgsHwI+C
         CdMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797116545; x=1797721345;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvNDGKk8HNNYhGOnd0OHtfvfk7HFjKt6fkpkyGNRK+o=;
        b=SxpHBePsyhi/1pf+kTN2bV/UeNhpVrLwQnQoOvt+ptqeFXgyEpTU3iq9MzN2FFj4vc
         Fu6kP0wgMw8sRX/WE99OzJ2STr0zfkdCLSpzXmWEBSdrZo1F423+bzHneMznj/aiLLvR
         FauO+YJ+6eU+f1oWI4BRzUbgtJEGJBbnvWDL0jRcLvmnyzPw822Y4o8O1D3g6EO3oHso
         sPsq8iPOB0L8ep2po8NoVlEHOofEiTNZVTg3FXNNwBf+YlPQZWwLP4EPDjV2BH4NWirM
         makAoZvSuAIwcLmi8l3VmGU+ELX5EDDVm/c6iMXv/sjdMArI99bF+cSxFNlGKJHoa84w
         qPoA==
X-Forwarded-Encrypted: i=1; AL+hErEn1SBLxZlqUTIuvtpbelrxHJmo0eFMnfmtJ9cNSWc+W4mtk70sn9SxDXFe4odv8SQR/YwR4JI9LSjRfrw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/V7aaJisobr/srpBzhC8Wn4VoeNFU68pv0+U+ETlogINRPeZsu
	S7SW5bmP5JhM4WavE0BiBvZh6e+oj50hQaxx971S3gSKN0UGBewYzhh8h7YW9YwPQzw=
X-Gm-Gg: AZFdTZd5K87diiuDPha8SbS2lcfBDm8qO2J3OVQsuIl1W2ZQ1qEDnWlH9CCoG+OuFd7
	SgdtkHQDkvKeCBqXxa+4FV/5TB0dlWLoXa+PsTqe1YVdvxdhkdHeasVOM/hny76lEEWjsAcWfqS
	ciYTmzCPvIB/7CoQXOAhmFEZU2eSQJwdD+dA/nZfmc2+PbfhE7fPtnfWXhwnJNM5zYcDzYhg4e6
	rZMaU7uR0F4kDEvW+Wzk6s68RnstRaqa6l3Vk/AodIDhInzMhljSvr4pZLT4rfg0LfwHYVgIdFQ
	wKWM0ELOvjp+hnE3l3BUHL5Wd9bPxQBAVrnfOC7qhpz9ke+IHAkRL+651i4FXdp3BFMORF7UeHY
	aAlajoX1urhK6AnFqT6TkOX5zm9RJvAQlGLdJIc9vMfOL09wqitjolRlBJ1fmV83WGroPc1avCE
	pmU4CnfGsz6GP7UBaXaT0WLBEWebqagFxJeQ39bK1E/CmpkAdQ/HJjeakd/VrS2ZXUfUVg9S489
	H5LU7h/UVX2aBazSuXFAIMnSFICaB8Y4Vp4EOqf8SDLJRKgTd106RjWNYYlGK5lzMyDXMTXxloY
	sw4YagnfQYOMlp0ou+KG9lSo28iyc19ITBOGeuN21A==
X-Received: by 2002:a05:600c:5247:b0:4bc:e426:9550 with SMTP id 5b1f17b1804b1-4bce426981fmr4428985e9.26.1797116544535;
        Sat, 12 Dec 2026 15:02:24 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2615adsm262799f8f.47.2026.12.12.15.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 15:02:23 -0800 (PST)
Message-ID: <202f1240-87e7-4f6d-b594-172248c2eebf@linaro.org>
Date: Sat, 12 Dec 2026 23:02:19 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/2026 16:41, David Heidelberg wrote:
> I'm afraid this commit made a slideshow from imx519 and imx363 
> (downstream code, thou still, not shiny ccs driver yet 🙂 ).

What's the resolution you are running here ? Could you post your 
libcamera output ?

---
bod
