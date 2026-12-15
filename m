Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344062;
	b=1U0ES7JAq9N93D/1QzfG72Y5HcLfrpUhaBUpOdTfkD4hw0G4hbjlTAr5ReP6zxXg0cC0
	 cc17mTSIwzUlUGhKaENMzXE44p0a8qIHVDgPLwjmwX3RmfBYIfXTIPqqRmn8cdPXcmICO
	 0832H4fEY352gtiv3T7ML88sKsKisPzs7WaKJAcLPt1L6Ip/F5wBeW1qk86SvA4tlty+1
	 /FTg1IrU3W5NBm1noHCc7GDBCS/N00KSxOTfC8Olap1MdtuFS+ukuAAtUSRlyw6X06lOp
	 GtNT4FICCaxEnHkmo/xxLYQurtDg46l6K8EVzwDvkweUva4jWq0sRVBMGGcSRFwgIRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lVfQC3rZYJ9ospTGb8jHo8URjUIutZAiNFk6y6212rQ=;
	b=zwOX5r+m/TknpyY/mx0JdFd4RTCDgKEFhmKzrrEdcAtbcmrkXYQl18qbDzpjU6RGQ+fg
	 1ir6iqVWF7yW/2VqfAU8pn6DI9WPcp6ZtaOhdnuTMTr90be9p/dU+cbw6+XF5STf9GU1X
	 aJM1/c5cS/bMFhVrvkEwXivmeAjtDtisFa33yZli5UDuZVP7h1GjeiNF480Skyjafsdkr
	 Fx4jlM2yDxYuULgS9wakGjj4qBbQKaejw6B88LpPPgN4CCtL+vzcQadZgYAzHp/g7yl8v
	 735uVZvMW0tTvEr8MTohjPTyEiw/4Hz97Hrbzu1AxOGrpB3DAnJX1bnzFyDgDCI+Ltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sio6BKQ2;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1627606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1627606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sio6BKQ2
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so691002f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344060; x=1797948860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lVfQC3rZYJ9ospTGb8jHo8URjUIutZAiNFk6y6212rQ=;
        b=Sio6BKQ2hP1W3kgnmOevaihbwdVtHN6x3NuLgcvkrL13Y842C/yGhZITIKxkO0wuWR
         qKc8xoudB2Ig587Ap3iqXK+cr5BmVRm/+D/nGK18IsmRnR06dVzM4Seuw4o3Y7Yre5rh
         k2vLkZb5xWnYJxkgnxgJVb7nqHHCQt3/RV8B6w8n48paR7ZIgif4Pmmk6lj/e28xzsjE
         jZg8oIW1Tf1sGxqqQMxNYnBdpp5JkcAAVpKeaL3SskG7/64F8wePJ+pl/fbpoBoeVl8X
         ffgMRpGAqYl7h+b/rqHZ1dK+uGB/nSWzp13CzlkZgJ0wMBBm6bjeghPhHwP5evZoAwhD
         k0Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344060; x=1797948860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVfQC3rZYJ9ospTGb8jHo8URjUIutZAiNFk6y6212rQ=;
        b=fTBLtRU9UaFJpD7OZaV8MK5e4O/LlpZxbNgjkpCp14xeDnPuWtBgGg+baRSSFRdxZQ
         9gqSQXrGjFQXDUI2goP9pW05HW9kIz5xZBH7BqVUv58wPFGuhI2M3w6AIe9nWjSDZap7
         AnJRaKORXih0RTx/ytSy166IxKtmZDh8XbTqBEVSyzZ5nT71btBnI8Alirf7Dxre3aEY
         AKIj9NWxb4ilSRejxEk1LJInxusEETLvBFEqErkDV02gAOhQFhMQQu7hcX4Sx1+yLxEk
         ZJwE9bT5AyeFvwNGdbFfYtyLB/feDM0rtxQd208rFSMwkmDoPaKSB7W/+JjcCJd4NpZe
         CM7A==
X-Forwarded-Encrypted: i=1; AL+hErE3fAXzAMu48grqn4SqanerICpt75Kh3QnDpXSge+kjVQu5bpELnOizVsfPg6Qc8QRfYTErenn46q8eCiQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhXfkvD0zBmgdNyYCkDDln9BjMjUu+KSDyQhahY0ww6vegBVmY
	Svx9hUz5QFeVjvsPZi1h7Jmj9jOC8MHNX5SCD21lx4NPHaBuCVD3lcIPBj1i/7pltnI=
X-Gm-Gg: AZFdTZe+JFGzz8OUK1lm3dffj+7jEPYGT2vY0z4SB6jqt/mUa05coEnqlRO5XDpVDoP
	rAaMhcYfJ68Fp7mtnPk+C7mlG6hpvz15Qf6+JTDIRAcR9ALHvhIeM7ZiAUcgCoprVYp4Cq2a12F
	r/WTVze3Cv7drg5d6k0X/SnBjwPbxLS/YRk7wezTrqc4UAiqbSgJWOf+CPfaV4s8UiJbAyxm89c
	JRN/OS9+pzi4kecz8ARmypYJ2m8s064mrt5mvV1Hp/4HzqCbjnMvJJk9q8pWqyNg4peVZxG1Cst
	2LQeRPoFr1oxt2rr6NpwMGEMDA1vC3sbOqDbWSVQcE2AybknBRwW/scjeh9Ft/S9nrdUh776w7M
	MSf+5oIM/RSHFY3989kChmX3MhGRHY+7sn9mvyMKl00K6rs7riPgX084Vf3jABdWgjF7H6kZ07Y
	by3jhN8ptGomZ4HdorOH45jBDlIVP/QugAoun2Cd7e6Yg63P4EO6t5aFc1QvlvUUp0rMCz6qbDw
	9etWMTjTIsobg8mX3RvOTqhHGN1oVB+Zm3rqXnCkNm0drwNGWRNgyPofGNWTP8N8dkZy6aeOl5E
	c7v0PZqkk/d/HUsoXFQB2va3Usiqe7JyeA==
X-Received: by 2002:a05:6000:2c02:b0:48e:3767:d885 with SMTP id ffacd0b85a97d-4e925403574mr3817195f8f.53.1797344059929;
        Tue, 15 Dec 2026 06:14:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b07sm3906702f8f.19.2026.12.15.06.14.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:14:19 -0800 (PST)
Message-ID: <de990a59-1e0d-4540-926a-4b96b87fcb05@linaro.org>
Date: Tue, 15 Dec 2026 14:14:18 +0000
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
Subject: Re: [PATCH v2 0/3] coresight: tmc: Add Embedded Trace Streamer (ETS)
 support
To: Eric Chan <ericchancf@google.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
References: <20261215132233.3017967-1-ericchancf@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261215132233.3017967-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 15/12/2026 13:22, Eric Chan wrote:
> This series adds support for the Embedded Trace Streamer (ETS)
> configuration of the Arm CoreSight Trace Memory Controller (TMC,
> DEVID[7:6] = 0b11).
> 
> Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
> buffer; it formats incoming ATB trace data and streams it directly to an
> external output port (such as a USB trace bridge).
> 
> - Patch 1 documents the ETS configuration in the existing
>    arm,coresight-tmc DT binding (no schema change).
> - Patch 2 extracts the common TMC sink enable sequence (TMC_FFCR,
>    TMC_TRG, tmc_enable_hw()) into tmc_enable_hw_sink() in
>    coresight-tmc-core.c.
> - Patch 3 adds ETS sink support in coresight-tmc (sysfs mode, no
>    miscdev, omitting buffer_size) using tmc_enable_hw_sink().
> 
> Changes in v2 (thanks to James Clark for the review):
> - Extract the common TMC_FFCR / TMC_TRG / tmc_enable_hw() sequence from
>    ETB, ETR, and ETS into tmc_enable_hw_sink() in coresight-tmc-core.c
>    (new Patch 2/3).
> - Use guard()/scoped_guard(raw_spinlock_irqsave) in
>    tmc_enable_ets_sink_sysfs() and tmc_disable_ets_sink() to avoid goto
>    and manual unlocks.
> - Fold buffer size and max_burst_size initialization into the existing
>    switch (drvdata->config_type) in __tmc_probe(), and generalize the
>    buffer_size ABI doc description from TMC-ETR to TMC.
> - Keep tmc_shutdown() matching the existing ETR pattern as discussed on v1.
> 
> v1: https://lore.kernel.org/all/20261211191316.1122535-1-ericchancf@google.com/
> 
> Eric Chan (3):
>    dt-bindings: arm: coresight-tmc: Document ETS configuration
>    coresight: tmc: Extract common sink enable helper
>    coresight: tmc: Add support for Embedded Trace Streamer (ETS)
> 
>   .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
>   .../bindings/arm/arm,coresight-tmc.yaml       |   5 +-
>   drivers/hwtracing/coresight/Makefile          |   2 +-
>   .../hwtracing/coresight/coresight-tmc-core.c  |  55 ++++++-
>   .../hwtracing/coresight/coresight-tmc-etf.c   |  10 +-
>   .../hwtracing/coresight/coresight-tmc-etr.c   |  11 +-
>   .../hwtracing/coresight/coresight-tmc-ets.c   | 141 ++++++++++++++++++
>   drivers/hwtracing/coresight/coresight-tmc.h   |   6 +
>   8 files changed, 205 insertions(+), 28 deletions(-)
>   create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c
> 

Reviewed-by: James Clark <james.clark@linaro.org>

