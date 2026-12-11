Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949418;
	b=0EGdr8tV7P1PaYw5TDK5sbMTWStTGveVToKolBwWxS7gogKoehWSv4pWhcV68qAZZ8HF
	 tw6/vCDBzyZWiffmpddC2bGm++0mSKzCFzLOhzXKLCaoiRVXTDVm7nLttme2fXDK9Z0Kc
	 TW70+ZWA70/WNixh/FEqE+JAX+b4XZ8+YfVetvPNpbzeLGW76PukRBcAMst7PX9HWT+9l
	 w16ptvHgDIfXzU9rBB2L0hxunh+akpP1PcfLZQ9obmAwcTGcwXmoXdj7e7QagMm2iTrWy
	 z45diF6T4pLLQreBfGTjxhLhpX0xihA56ElUc4hgkfwon6REk3ryJXxWW8yTOHU0AvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PSbk/bKSsNBb/08ieEvpecbtqnIOBvWfPrF82c3Qi+o=;
	b=Pqx/L8RAy/D/1HJNh92Wt6iFRSHyGRZ0n0nIWTEVBpg0URhVm2u8NpwyqCGp93w3HMTv
	 y5gyRTZfbyaXKJLDteq3qRc9ONW7PpX8XLJAQ/RULSjfWsgKGw40CpBUbyyEpUS79RUMi
	 7edVeNVdCS2MhKRxGICeIe6e1ThZu+onJRy+v9HJa0T//+bo1YCE04CcrY/uTjBaJG5cN
	 EijRtWVJDR10Crt/lAuFAalURFeRgxU+ca+3zMqQP77NzRzpc/EdR7QvFmgdYp46/yxul
	 PGzu7yZq2uMW/jiMAVAPb85UFypXzwfsOs8gTH/6WtpbnaC92eMUWHgDBCCCG+cE/Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="R1Mi/fiG";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B482F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B482F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R1Mi/fiG
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so3166465e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796949416; x=1797554216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSbk/bKSsNBb/08ieEvpecbtqnIOBvWfPrF82c3Qi+o=;
        b=R1Mi/fiG3h0JM9JpxFaUApXwxHkj+r1nGsccXr0QbH7tp4jNJfIeb9B2Qku5tDHrsa
         xI/QSp7//g26TTImQlElZorXBLX08o5qJKsAg0bG6BRfzadRumH6ab+uCAjQ0uEZYsXp
         t/7BV+/nPCJKRyBNVSiZiAgT6c+8Kl/z5I/bhARxp7z5ySW0ApT0vU+Ij4Eo8HX8POyd
         zS5eGA5FhrLENPsMO/aWeidMgP2D7wt5mN8wR2cdB1s6T1eqXlWdT9rvadFsp9UX8ur0
         YL8ONzZjLwOLNzcWtNJyZ1Es7obKTJyAJSs1e/xw5Jt1T2wJcuyrSyJrb3VpOyARH15m
         q9lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949416; x=1797554216;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSbk/bKSsNBb/08ieEvpecbtqnIOBvWfPrF82c3Qi+o=;
        b=co01mvdq3fKt5ay7+Svt55bAZXeDEpipFT28xYrIJ5lmumSMiLBTIDN94lVXoiPYdu
         GylUpFyvv3Lbpnw7V+PvWisxM462jupvEfsdcK8mp4kdNUgNZtSjjbavwmI0ELhE+AQ5
         ObtYhcreX8zaSzKBbRgLddllM56JRXG6JVYAMjiXXicUaS+bmlkHrDOAL633z/qk4NQg
         snEU2jor5NGsJY+O/GnWwYiddNsAy946NC/2I1XIzmzH5mmA94nGmMwGs3rfWedmf9KQ
         fiuGuASoGQYz5MzF11r4+128xP6w3CJgGN5cyJPidclDShumGgHqqIuRW/MfZzXo6cPQ
         lnIQ==
X-Forwarded-Encrypted: i=1; AL+hErFFGGv79MWrSeAAdDhxUAG0vyNq1HnBO0bdtAVHzjNyzgqUbv5hKASQAF8WG9FuGtgCjgEKkjTnh2YFI10=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wlosieXDVho2YAyxZR6C21IUxp4uNT6ckHNRBvomTVFEQeCrc
	AhNCvIVN2L2+IoxTTEPLuhsbNDHisXff484U8tsV8cQoY0pd0EsjPlBbJIpBJBFx/+A=
X-Gm-Gg: AZFdTZedKnOqIXrpPDW/BXeUevn+X+U7I3k5dCg6RBZY/AC49qIO9jD+Lft6ZvFSKAr
	8xiG17bfEHgO8r4c3AxPXuLtBfcgYVclJ3hU60NMB7ANvjU4VpTN83EbuWX+TWsv7+oLBI6PzMc
	SteO/W8MkcpZTIoMJYueaTPpnpf3ngrH2L+/J8okjRc1MnzVjIH4IPFvVBk7JqvlokFfYlIZ6+I
	ngF/t255dhIUpBlcvmO5WRAR9+YabNFt7Q4gHm/PmklVu9VpjIuQhudMq6DiHcEbEY2Q/5OgvAu
	w7zuaStM1i+SVbHAvQ9mIhsq1Sfjt1DTGFGvvhVThWRPPSeR/a77W6A3mbvh6b7kKqnoh5xCvrK
	vR7I8phmCUc5PbTgkWCXmGMAFXOIR1zJND0xIl1kX5nYFAk9h64XCvVb474IWqYXy6tYN5Z0R5q
	mt4YBRvxGkZ1vfbqhXH/V82MKLYWrYnvht3AIBQ9RiTxX2fvl5G5152CDHtIfQACheOLD6adXb9
	JF0U+Af5Uzjmcc8tuVCGJLs8mUEcB4BJrCQBQRaR+erJpwd719S3ureKWPOqDg+IHPyN+JmPaHb
	NAOzrjH09keu2+ghBWypUbY4qE686KMVM+LNXzid
X-Received: by 2002:a05:600c:3ba4:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc27a4ef4bmr17761225e9.32.1796949416022;
        Thu, 10 Dec 2026 16:36:56 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm1712011f8f.9.2026.12.10.16.36.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:36:55 -0800 (PST)
Message-ID: <9e14dab0-cb4e-45c4-a763-6a7652c8e62f@linaro.org>
Date: Fri, 11 Dec 2026 00:36:54 +0000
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
Subject: Re: [PATCH 4/4] media: iris: Drop duplicate defines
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
 linux-kernel@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-4-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-4-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> Several defines are defined twice with the same value, either within
> iris_vpu_buffer.h or again in iris_buffer.c, which already includes that
> header.
> 
> Remove the second definitions. No functional change.
> 
> Signed-off-by: Gourav Kumar<gourav.kumar@oss.qualcomm.com>

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
