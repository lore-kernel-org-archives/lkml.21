Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565766;
	b=KWx9rz8iN5TbXEMSqUGWB8FGpq/WT4XxQd68AfdaRanD862FIBRlXZkL1JiMTnPI3dL5
	 y29VDz5bADRnZlo0jeJiKqXqXkWrBFN1qRhtmsLx7+Jy3m8JlnAOPGzcwbOcMF3uaMoE1
	 SqsH792cSF1oUmYcKW8GdjfcXjMtjkuuORqkf6S1/5jhlMuNkvKEF8g7+FXslBatlRwm5
	 2JbrpXXDQmiCfLJDUQStgbpftQTdnH1rQix+M0imq+fYWwHl1J1+8OMmRLA31pPx+VR1p
	 99Hirb7y3KuV6kn8Y0fSoO3SU3Y0VCBFy/5zwwGFnTAb/OrT51yYb/lZcdrcNZ+Hitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
	b=017DSVyyhKvvlx0ta8jYq5uLEeWQnZBit40o/NVMfo8yaEn+b9dY19aZYjib52q159D6
	 kZMv7lJRkgbIg/6tZFmBy/HfZXoF74rNWiic5XPPXJO3rpN8AhuwpVRdcga0uF3tOWmyD
	 6fG+YWVF+pnRRoq/D79feaaYsx9rCWuk6UswhEF4pBeFyXL7ZmBZjjjDaRuMB/Yre/SJJ
	 rLB62wx/nU08tt4Nwm4ELJlj+W5iYsuWDt2CH3zMWdNpILn40ISgkpm/K0X/wnqwzdgXr
	 B9fzr6S/RJH+TxIYnUEJkET75f5E7DOQcxXIbBLKtAD3ZFy2bw1cljogxJPysL7zEjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DuzrmLS7;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D454606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D454606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DuzrmLS7
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b931543721so934526a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565766; x=1798170566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
        b=DuzrmLS7C3BoJjvIvDE0zHKdCZ42oEIqnsUVnlPbzVeiFQvE3MUYIiBicGfqAsw4yI
         jBkxaIX/rjnFlF9sqteaJocWELG6XqE671vCXP9qgafu8Ht47fvAoeMSJ4DOPU4lcnrX
         dm6WSEjnfp6uErJ1A/ySGY0ftj6utRSVk2TX+vU61hCgjqDDRbS8I8fbzySm0Cxs0OZy
         goP2MkzjDikxnyd4IIxWN/fPiGgX416ooKRXH7wvKKKvHoL832ANVWkYuVs+KyxMC7gm
         PxNvefPW4l+3EFEpRd2WIdWBAk1A1Wb8zl38dTpObqH75BXq/sYAqQSrGRvaYbdl52mZ
         LZiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565766; x=1798170566;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
        b=Cc9tiMD0SMvDZmsFy5P3239VcbdoJdawl+cgwyf+976IlazYBdtQErQoMF/ZESjNZh
         ZFEe/IU084EvIAwbVFsvvdya5KuE3T4zpqkECQWjcWHg6clbX50+orbRs0PM6hbvDGFw
         lvUJ+fN/qTDm5MlOuUFxixCRN0XVMcuuJSo45W7lSmqwrD9/Ev+BKev7k6jYUKnkK/im
         TBj4Zs31DePhEAS9LR8i8/EpBxbAcAX7nX6cklhpoCZOkoK2ymoZXi9ivj9t/crEqr9N
         4FnsEBF4pEtT7nlmXsVtoAxGK2M6Er9jZBgdmXBBsoymXM8mqL/pBFJ3tY2H/Y2p+j1A
         EhFQ==
X-Forwarded-Encrypted: i=1; AL+hErGoWc7x2328CSJto7kugjyn0Z6SxSvZstBQO46rvTI84xe3UmaCG0MxKh9p1ysEkwOl0piMukmgNmN7ALY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHosiCFW0oXMht8+mXD3V4kZXmJn77cHfhGNYdfm+8dLoX1xOCW
	pIsl/SQrSgXSNLH4cbmkuEXQCZlZT+SYwOqgjG330h5DFDXnIbB3Aq2A
X-Gm-Gg: AZFdTZcJkhaRAE/2bxDnI63a97HrOi0dohYlTkrlrLAooSYq5dPZySwCDXtUaiy3P5o
	SKz3pzOW90evQZ+J0mTAQrMm3JzA4f7N8HQNDGY7T8tNUlnCrU4JcppDqrKXkC/sHfHEasujCno
	rnOjOIxObXnO3Zke8t6kP73YeWsCJlcg09Y/l5lHBrWjkJpz1zbq453WjE/A4xFBA/CX+pbbPnt
	L7cR8hFemso/Z029Y+3Naudq9N9H36GSBxZAs8v36DKV8xIRLg7XN0T/otjQ9L37KiiffJIQZdK
	XgsJGMwgQXvml6s9ZrPrsRvZI7hBiEF22k2ehiiMS/6yG2q4fstfxb+XR6gQdXffkZngfhGGU5n
	gvlo78P5Wg7yKonZO4ID0E6wI1iKfpuHPCZYivCVN6z6UZN8jusO/epYZPSZdjweqrXTZoAGYXM
	2rl5HJOIAHYuKBvxunKGKzDLQ7bfa1uU4LoD0lzYbPydlNn7to3Bz6uR2driqsd2RkyCwThmwQJ
	LiKXlqqaZuCwFkdimZKQfPUAS9xSI1Rp2u4Q1fPI2TTEGFqnjlQJaWGkaMAYFncowCcX/fPQV3p
	zTaUzQYpVWdz66DaDBakOKhvBNeWloMYdA2P2smUkcNqk8NKnjFMwxqenTllWVvLvyucf6Ykdeg
	x+jghiKBY5nSfE8OagMmfs2+7hDVvVQ==
X-Received: by 2002:a17:90b:4a49:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b98f6bbf05mr777317a91.51.1797565765689;
        Thu, 17 Dec 2026 19:49:25 -0800 (PST)
Received: from ?IPV6:2405:201:d028:10ff:4562:5d08:cd88:4829? ([2405:201:d028:10ff:4562:5d08:cd88:4829])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm19330236a91.14.2026.12.17.19.49.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 19:49:24 -0800 (PST)
Message-ID: <def78d80-be28-496c-85df-ec9c25c99b42@gmail.com>
Date: Fri, 18 Dec 2026 09:19:20 +0530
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
Subject: Re: [PATCH 2/4] remoteproc: qcom: Fix bounds check in
 qcom_pas_da_to_va()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
 mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
 quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-3-atul.akella@gmail.com>
 <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Content-Language: en-US
From: Atul Akella <atul.akella@gmail.com>
In-Reply-To: <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09-12-2026 21:44, Konrad Dybcio wrote:
> On 11/6/26 7:43 PM, Atul Akella wrote:
>> offset is calculated as da - pas->mem_reloc and stored in a
>> 32 bit signed int, while da and pas->mem_reloc are both u64.
>> For a sufficiently small da, the 64bit difference is truncated
>> into the 32 bit int, bypassing the offset < 0 underflow check
>> with a small positive value. Additionally, offset + len >
>> pas->mem_size can itself overflow when offset and len are both
>> large, providing a second bypass.
>>
>> da and len come from firmware's ELF program headers via
>> rproc_da_to_va(), and the result is used by the ELF loader
>> to write firmware segments, so a malformed firmware image can
>> cause writes outside the carveout.
>>
>> Rewrite the bounds check entirely in u64 arithmetic. Reject
>> underflow before computing offset (da < pas->mem_reloc).
>> Replace the addition based overflow check with a
>> subtraction based one (len > pas->mem_size - offset) so no
>> intermediate sum can wrap.
>>
>> Fixes: b9e718e950c3 ("remoteproc: Introduce Qualcomm ADSP PIL")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Atul Akella <atul.akella@gmail.com>
>> ---
> 
> https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-1-f19b4b947bba@oss.qualcomm.com/
> 
> Konrad

Looks like I missed that. I'll withdraw this patch.
