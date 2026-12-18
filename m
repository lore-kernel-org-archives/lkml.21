Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565665;
	b=4i4Z1FBDoNsLHHrw5ruJJLSKgDmtNa+fYZQ5fofNznhicyIofyfq2mhMZJbrGIVJBw36
	 XSL9ydu7ZyRD4W5Xb1AXuHdgo1vZrNC2dpd7wrDAll5Vj68rn3Rl1ddf9ZOikf8WExV72
	 9EQ96fqxnFIclDSV3Zx96cHv93lqNHLm1ko5eAK1AYe2Xw4YPTvwsUzgYuMsc55LlliGj
	 SQtKKNfQfVmbn/zqcvJSFbcd0HebOJD1vp2d/T6PUPz29SA0xBzzfCIwLq+j8QwCtRAa/
	 Fmbaf/Wtpsqfiugf8VOgJ9GYC8dRyv4Y4CpI0h0k8QfFEGiHN5rr3onrB/15wNBiIww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
	b=rNdtkb/eYf5YT0X3i9avq7MQnN4440EBcpzRbQbVuCSufhq8tntLBEsllZcaF4uFqd3E
	 gvjYcxAJ/MaLkVrbdPaWHqj8agjlS6YonfXECfnyKSbX4T5v0OiqCWLpqOIYHMbIhEgXe
	 H+pzVpaWmncZoKZ6D1IiZXqu6EYPY8GdX2qtfWX1KCPL/rF4tonhhVe2J+YO8GRHAyox8
	 MDmJRhQcDD2+lODPOidCD+Z+E+fN9MT4OD3ynvhkLlMeh3LwVO8m5CTqAYvVnFUe6yZY7
	 CMGmgokHZeg8uPZwSQmbq/yk25D/hWffuHa37Cni7mnav6HsGwyfHpgSYffeTNrGEKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV99GlzM;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31FD606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV99GlzM
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so746153a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565664; x=1798170464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
        b=mV99GlzMW1C7lzvGWOp9NNj81CiW3Zy3zQly44A6UMmolkWsMcDaxjfB6n+W/OMaaP
         XUfo7hOOyDOBgHbeBlIyU6ysD92pChTeUR/ReJsL/N6r/8dS4uh5CZ9hV8nr4TsbgOQz
         l9bXVh0GCLRvGCHOjS1r2vRQ2CDi0LulGu3/x2+N8msS5S2o56XuoAF3XNYi1fiNZr8q
         /yFC2h3w2N9BSk2XvpW8XBZ+4xPsb5PNUg6yfPEAmNWVGn7GN7O14hBDeVVib/vVDb12
         ZiQjb/L02o4Baz/6a4yzblDro7xvbtIH44gPqHVPfVfYezzJfnC1ThMFzwocEyRgU6sf
         9bxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565664; x=1798170464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
        b=QBGpgsmw11Nn/YBaEJCJeRaPIebO6m+34MpeQeMGgfmZYRF5F654kn6CuI3RSUYZS2
         bDuPOwA6By8i4RIC8G13j9bjkX1NHvPaO/MoKSgwmvJ1DQwkbXd7WQuOa9eVLee0Bnw4
         oXcE8u+qoGsM5WamsY9oitaPKrjZ4L3dGHKmDMkebDAtxLHhDNiNmoT1ZeIqLDUaKwHj
         ov8bEukUKsd8srZqEJk/sE1c0yr5YTliLG1B42XJ9KEiP/QvMyiuQ1Vn9sWkRo4E6TyT
         M/19l4czxFfS3sykdgVNQdymQp4nHZXMF0cu/mJfJd2xwi61J+3ewYyqUm8FBKdtcX7j
         rhxw==
X-Forwarded-Encrypted: i=1; AL+hErGlV1Ce78J/9iVocNFehr3HRejc/zPCGooPaMxmV14zK3kv5f2VnAYinQmrym+I5JdrtnxukD/V5Qz3oLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4TH0YmQo07F90jxJ8hquiC2XVZQVum2Ctu9TPD/QcOaQNWLKQ
	b/JCzAKw6Wz6wkGOk6/l422UCN9C2s2AOsTXgQfHpbuQSDBvGe59lXAb
X-Gm-Gg: AZFdTZdEDz0YjHVmeMhrzZ/Xzi6icm2xn2nyEUgGK9G/AiaBC1P6SZQ5fERzemra/wF
	QwORyzo0JsmQGUCmtZhJ0Xh4dP9M3S7wWnKoAPyYLJUDMil+/db47ipJowIcZt428zGer6lFXwB
	UCaRKg+2TDseUBIdJ+JmV5RdALD7uT9Znh3u8JNLfO85EOa0d8WoQAq9q2vlOr5vHYaBiqKUyHg
	/Aa6w6yYsxWpmu7nZipBAdIlVXygyIUyPYNFVZ7qyUaWOGUClh3bpIUAqXKH+HeUfddG4htEmzB
	MFJmRYP7BAV0gC8B5OOmWPcNNKGRrES2JDa7+bABt22x+St/RJFAHXa0MJ8cROUFJ0X9b9BX82L
	XadSFD8LINmyy5/LjQ6klIbXRhl4OxidsUtpWl52TPoKijHxXR0qnS5t87dGaa0LrZhB4Wrhfy+
	D5oQYszwsce5FCT+myBS1u2oRND+DTQ8EwucFvucbFbp3UBB5fzFrM4++gnILW8DrIVopk0sWHM
	S31m0lkA3CLgv4SYFLmJInP9+VQ2Eer+CmERbnT8RciokyRSFxYrOKhTxR3cCNg3koyP2xkAAZG
	r6QN1FVWCodhcKaqJl973TX+/R/kotfgCb+Yzt/hS3rd66hAb3U8kS6u5XuCA+LOVQEiuIynbhE
	iyfgoknR1+ksltJhqr9uT3b4PYuc2vA==
X-Received: by 2002:a05:6a21:e113:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-429e97a9c16mr4334241637.53.1797565663883;
        Thu, 17 Dec 2026 19:47:43 -0800 (PST)
Received: from ?IPV6:2405:201:d028:10ff:4562:5d08:cd88:4829? ([2405:201:d028:10ff:4562:5d08:cd88:4829])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm7719898a12.1.2026.12.17.19.47.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 19:47:43 -0800 (PST)
Message-ID: <fa611159-c848-4185-a729-47b57ef9eef9@gmail.com>
Date: Fri, 18 Dec 2026 09:17:38 +0530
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
Subject: Re: [PATCH 1/4] remoteproc: qcom: Fix bounds check in adsp_da_to_va()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
 mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
 quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-2-atul.akella@gmail.com>
 <b5def3bd-4028-4758-bce1-f619ff8fe922@oss.qualcomm.com>
Content-Language: en-US
From: Atul Akella <atul.akella@gmail.com>
In-Reply-To: <b5def3bd-4028-4758-bce1-f619ff8fe922@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09-12-2026 21:43, Konrad Dybcio wrote:
> On 11/6/26 7:43 PM, Atul Akella wrote:
>> offset is calculated as da - adsp->mem_reloc and stored in a
>> 32 bit signed int, while da and adsp->mem_reloc are both u64.
>> For a sufficiently small da, the 64bit difference is truncated
>> into the 32 bit int, bypassing the offset < 0 underflow check
>> with a small positive value. Additionally, offset + len >
>> adsp->mem_size can itself overflow when offset and len are both
>> large, providing a second bypass.
>>
>> da and len come from firmware's ELF program headers via
>> rproc_da_to_va(), and the result is used by the ELF loader
>> to write firmware segments, so a malformed firmware image can
>> cause writes outside the carveout.
>>
>> Rewrite the bounds check entirely in u64 arithmetic. Reject
>> underflow before computing offset (da < adsp->mem_reloc).
>> Replace the addition based overflow check with a
>> subtraction based one (len > adsp->mem_size - offset) so no
>> intermediate sum can wrap.
>>
>> Fixes: dc160e449122 ("remoteproc: qcom: Introduce Non-PAS ADSP PIL driver")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Atul Akella <atul.akella@gmail.com>
>> ---
> 
> https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-2-f19b4b947bba@oss.qualcomm.com/

Looks like I missed that. I'll withdraw this patch to avoid duplication.
