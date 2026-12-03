Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289835;
	b=06TgaAgt90vbLfZ7CUM0OAVZvXNrejA0bUal98LDKAX0hRuuRTLLh5n3TzUFGiJ1JDWa
	 mxH6v7ELIrPEUA+LSSKpCBcMhxDBzgHbbbocLe+jEkEBIVUh3d0WJ/Daq08X8m66gk1ZH
	 pszrITNHj9zmB9wB3K8hEMpzYOvFas5nwlbNMs9LHyCPLx3hACr8XEgbYwX9s/dsXQtTX
	 MTRh0gI2TwLEVqh642j36ivhZLT2vR1DjrzXAeUkHVC6+n9ocBH23AfvlEq56C49GvbPp
	 Cjq0A+Bh41pEk6wU1Hgn6kvwKu986rLlYhlJ/UJbsq73Fzo1iGy25C/0aeBjpBUQvZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
	b=BFccEg3qImPZYUU9BcgQ4GZ0sXoG4Er5jzbLyY+bGOtD6dYsBLvbbP3y1Pf5mbPN9h11
	 cYYWNWIn65wgSdjnHO8QHxh8rTUMQtcwFzjmrRgurSehwwLlMKxSt8vqOj0MNPqTkIM/P
	 GjaDRSILQDmOtGUwUbXFuoDIzdZzBkqo1V7HzLEfXV1UyZCTop6IfyHlYJxzRZ4HFxRmx
	 M4CJ8aeEEhm3r+9LvbzjouR31bVF4gRvmRIp/0WkcQ389BD417ajZ7yqkTQEJ1hcLKrL4
	 BM26q0rmzNoYArF8FYujJ2SH5Vu3kLi8QuTbMk/PR+Ml2MJM1KlUzzwsv7pLR2TE5oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rE2TAerr;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5F3606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F5F3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rE2TAerr
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3aff85737d8so113381fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796289833; x=1796894633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
        b=rE2TAerrnCu3Qwiqs5UDSRYRBfgPNo5cJVTLWl9me5ZvSARpBUQUFn1evYi38ogkWQ
         vXCvgYJNFpimCB86PIASN2YHmzgXer0EiBrkTyYky6rfu5owMHyG46C6+pvjbr2pqmME
         Q/W7WIYHS599Q5A6zvpj8nrq8i0pH5xm2RLzFkRDuoHe+t/wdYr6+w/VdKwvay/c5DZK
         yIdIRFj1/2fj9Be+Mjs+GS5bKXbx1kVgcgvjyFqnFRTiSYIcMGjdBDJD9iF3aQ+O78B7
         HYpNFY01xmOGlNxGViTdUtQ/uPoXYfBLWOVq8hW54nLNco+0OYTrmH8KdHuvdoo+xl49
         4tVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289833; x=1796894633;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
        b=T6VsqNNVUbQgQ0GAKWYcJsAu5YnSoLm5AWwmwe30HorkZR3S1zpFPVITkAiXjJy3yl
         u1nHhwpuU3ZuNtKsz8a4ItQf4cp1tSUuW/MbcU0EqGDIFHhyweL6E9XxNn722HQA0jwJ
         GwsRPy5QZV09hMAzzUXl2SEmJNH4V5WLdwl0jOJ2V7cTjGQWWcKURvExIinm72zZce+p
         b6Kc0rPEW6KGLPnKNn0bQx3Kj9XbAlL1sFz6bxp29H5NKQfStFzcOW+hda4WfKECK8WO
         m3o23PudYzBQrl2mkHxNcgoxHX+b3sE7z0P+gAnQYzp8oXe6vLiPJYX93sUelTTv/jIe
         mVTg==
X-Forwarded-Encrypted: i=1; AL+hErG2O+UJdU+s004ScsJ1gU81u/cF3DUCxLsHhLEKrAOrci5F5CV07UmzbAZXaDE+BcKNmhgqCzPVjcHCSEo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b39hF3yvkl0n4qbnIj0MQl06EeNHS9DfAODZPlMjmsfGpiW60
	d1/mKxHjsYqbLrazdQcKC9IX58r5VRXr/gAHMIQhnJgOUCDCcA9flRPyrLVpB0y/GjQ=
X-Gm-Gg: AZFdTZdJ7KbmoXs6E6mm/e4EUbr30OaQdTT+5KYASPnKlaGXMs0iCT14koezdrEszN7
	MlnM0x5qrQy+M5HLDl8Kosb3FVNC+pCu2gRmDMshlZsRZRbgJUVhjDi2j77LPdaoLIxBK9KKb3q
	CR7Xcfxm1Esqkk6XFaDKHvqY1W2CWxwVUkirMaYwxLG9wEjUxHYr4DVGGmpu5cS5LCc8Y2yf+4Z
	25F6W2haXywMhX2ab/tRmfX9TErEwIMXKdc22Bqb+QRLBKkeMCp28SjCpr1F5FLWhm4wCouV32+
	GufG/Rkar99oInGuX/8ZjwLvD2N9R5FBsHfs0ljx0HGdkCfQzgJpQT7XoHFbL7LYpvmdWekrNAL
	jcttxGCWqugAKikDbKZXeF4uWjbC2r2Io3BCXN1XhJInyd/bJCGpUo1lDERS9SdoCj6geKVT0qk
	sHrpRjYM5R5+naYpAPUI6JpyekeKaRmc/HHgxEpKVk0Zk/s1DrFTvijz6+nNYkRdm2CYLnQxC2t
	yLPe5bD01T/4yAgCY15wjFD9aGTz9d1uJcCm4vsC+kylJFupubH2WPbdJqektH6l2p8WWfXatSH
	DKksUBBL8SmhjVfGd+sa2ioc4MWDR5LvX5izmFQdmTq9De6DRsZxxGXJhffwI2Xog2gH3AvAati
	pP+3XlDlPXDyKvkazDK+5zbHZdBdu
X-Received: by 2002:ac2:51cf:0:b0:5c1:57ce:d4b4 with SMTP id 2adb3069b0e04-5c37afa9cd9mr456462e87.2.1796289832969;
        Thu, 03 Dec 2026 01:23:52 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd079047sm10302679e87.76.2026.12.03.01.23.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:23:52 -0800 (PST)
Message-ID: <a17130c5-4ee8-4b0b-9d21-ac1bb6ee220e@linaro.org>
Date: Thu, 3 Dec 2026 11:23:51 +0200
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
Subject: Re: [PATCH 1/8] dt-bindings: media: Add qcom,sm8150-camss
To: gauravsuman007@gmail.com, Andrew Gigena <mail@andrewgigena.dev>
Cc: Bryan O'Donoghue <bod@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261109-sm8150-camera-v1-0-3d2e7b407516@gmail.com>
 <20261109-sm8150-camera-v1-1-3d2e7b407516@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261109-sm8150-camera-v1-1-3d2e7b407516@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Gaurav.

On 11/10/26 00:38, Gaurav Suman via B4 Relay wrote:
> From: Gaurav Suman <gauravsuman007@gmail.com>
> 
> Add bindings for the camera subsystem on the Qualcomm SM8150
> (Titan 175): four CSIPHYs, two CSIDs and two VFEs, plus two lite
> CSID/VFE pairs. Like the SDM670 binding, only the CAMSS core blocks
> are described.
> 
> SM8150's camera clock controller has no SOC_AHB branch clock; the
> slow AHB clock source is listed instead, as the downstream driver
> does.
> 
> This was written and tested with the help of an AI coding assistant
> (Claude Opus 5.5, Anthropic); I reviewed the change and the results.
> 
> Signed-off-by: Gaurav Suman <gauravsuman007@gmail.com>

Thank you for your time and efforts, apparently this series competes
with the SM8150 CAMSS support done by Andrew:

https://lore.kernel.org/linux-media/20261106-sm8150-v7.4-rc1-camss-v3-0-0103e8a0bbcd@andrewgigena.dev/

In many aspects the latter works seems to be cleaner than this one,
perphaps you would like to combine your efforts to bring the CAMSS up
on the SM8150 platform and boards, participate in patch reviews and
so on.

-- 
Best wishes,
Vladimir
