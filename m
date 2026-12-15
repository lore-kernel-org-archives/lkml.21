Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331615;
	b=UbqDGeE7MrcUF5TYPkFZBBR9wL+aksvZ/YvZFDMXAy6IBOGjDUwls4xU/masHOwC2FQ5
	 Mvr0ICseEmcOW/n3LmO4la2SQvtoGii47FjPS7FzTUzm52X6qZWWmnyyMV39ZERtFRivB
	 Y6CoZ2uBvOTjna3baOOFmL5YoT8k0GTup7djw7F2A4Kf+v78rWkcZWdKisECun/HdyAD7
	 NbXgHuqbMCAcDWWoFntRXQBbuM8F4567KDhiefdkTFeS8f0r0XHnXFsTB5b2avLpdKacm
	 slQhylBoaVAnj6zOVTHU6kMYtfwUDKeYOUk6l3qGVGZuI9MN/pq24n88ezR1qcVgdrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bBKG6qEUjnX4IS215UMAx3sP86bEZd2cA4GtDh8k01M=;
	b=OoxPS7KF4rkEfi6CMu+brhNTGViLSmYw/ufdkjUq51jc32m4oz8FPJXxOp1h1aHI/Ag0
	 PFuALyK/vULXCG9frQbFNpqW/H4stC29Yn0W6h+cILODay8s/HW9uvipsXK2HLuzBUO36
	 AjZNbqahR87KDatBbZDpZyiWNmrSp11jZkjElsGK94iBMfRRs6fBl/mtLaLJb6uQFHrsF
	 zR3sTjfqzvMQfBPeQ5CUChXInK8vaP9/qZWBotQaVDwwRO47hC7NVllCACfROGYS8nf24
	 42YCXLNuf24FYPegc2ii0DIOCPh2+G6Lmvwn+dXZUBsvNNziNSkeL0bhwH60aBLrjsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VqBf3gub;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E85F606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E85F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VqBf3gub
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a42b34e930so450480f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797331614; x=1797936414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBKG6qEUjnX4IS215UMAx3sP86bEZd2cA4GtDh8k01M=;
        b=VqBf3gub0QEVsbVf8ciT4l028EeASnMuiygjvdEaBo0ffvON6SLk3sKzippBWOQXyT
         uaeaOnuDxZmpRyZIgxm5hjMDMbRruRQkLAW1PpYExL2ssdRdUMyhh9ArLNwjukiDw5Gs
         x92YUkrxSidpYELfRRQpe5zPv88gEqjPC53I5p9Xuo7XstL7VQpQjen3vT76gLuFL9Dk
         RCI21XLu/MxejVShF1h2v5g0BetXdpiLU2fBAZPjuwe+gtjMtUXH+gwNkABRXcRLTAMs
         93vKwnFEYzLdopO3sO1ik0iIt3dJuyW97tTjK9CPnLnZLDmlahIaPeOnPSZRdo/50DoP
         /cuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331614; x=1797936414;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBKG6qEUjnX4IS215UMAx3sP86bEZd2cA4GtDh8k01M=;
        b=GV5alQF8oOx9TY9r9fs0iA3CEfeX8URWLdD3cRkS1jKod0JzVg0UWpv5NKVp0UEk8m
         AdiQQXOrlpqZqPCFcr/0dP8KpdjYvWNT9iWGHHkvvHR9w3s8O7Q3yEiKEzHm47puhJvw
         3l9jq26cHqY0JTmQjLvZjNykh5dP+jsw8J7ZN0jAy9fdFSBmLEFpycDV1Jhnhqj/mTgh
         QZdKSLIFfzFpdazqUhhBPxF6g64JVJDc69daxwBxXrKdCgvKSo7WXVZxjfo4hNKNvXOi
         c5XiQNXcN52DJ3Cffy55Rmk8WOkoz87TOVGb4rhQKqm1yqHb454LbHXxbKGRSwzpKv/X
         szAQ==
X-Forwarded-Encrypted: i=1; AL+hErEopRmEKT4xK6rb75+cLop8FJur760pqDA9hun1Ma6+P/LQlFnANUapa3I0IF/zTmZ/B8MuQi1MrqfI990=@vger.kernel.org
X-Gm-Message-State: AB4q+uFopQdXjasC7J9g47piFcltyiA3jXTZXtfj3r8nspRRVxal1S+3
	kDm3Hk5UbRsAFNPpvlgp+dTPXKKxfk9wHv5bQP26G2RFPBmSCrkIt26ffGF2nBAmdAo=
X-Gm-Gg: AZFdTZddfWuICTIC9C7FEDHM3tPPKaKrN3GRxnfTfxP5SiKiOj3OMlU0O16VhPhC8PZ
	mfmURumqbQWlwmJQcxTxGeUBOGqvsyXUTaRyJEgDP98ZaZWww0qtlSxOZeiKXh5yrTgVdPQAnZL
	9Q9SQR+xHIVqs5NIxBpWMEBnz2FGgJToAA9xBodaiMGRTl2BCcFkLSdQXphciBcSZxM1jn2Pgek
	++2h+Ba9CwN4jnA6VgKsTzvBSA9a6pvKdZ1eYks7qCSt7jSzqKKdT2tVnoHCbeLI8envD2KP/+o
	W4dhTrc0ZXy1xj0Y3mY8WUzDuX8yErsTEdkZYbmuNyJndZ6TbIiLuCNWW5CoBEj+O7F6pJd1IsN
	XaqB32Hs2x2q0/qLwZi01DzNhBjjfTLTigt8ylRkfU4JW7AbAMJ+vFWeLt6CcjCnrHSQrIPBdV/
	X2ocSUvZZwxe75ow6G71x0Z04WpQLT8b6RHVGVO88HRHDk3MeVirmWxQt/OAVcaMn/lmMHAg8/9
	3SpdThCF+Htxr8nQvyu1lY5/TGoMyUvUfSPqFxEQN6GONqzZwRgm/v1e9BLlCHoOldUe4c9BWy5
	NtNNccpysDQ0DBXWaC4=
X-Received: by 2002:a05:6000:1a86:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4e92468c6d9mr2817494f8f.31.1797331612235;
        Tue, 15 Dec 2026 02:46:52 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b65sm2884349f8f.12.2026.12.15.02.46.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:46:51 -0800 (PST)
Message-ID: <41625f53-dc09-4eaa-9503-424e6fcf130a@linaro.org>
Date: Tue, 15 Dec 2026 10:46:50 +0000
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
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
To: Eric Chan <ericchancf@google.com>
Cc: sashiko-bot@kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Leo Yan <leo.yan@arm.com>,
 Mike Leach <mike.leach@arm.com>
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com>
 <sashiko-outbox-264408@kernel.org>
 <18f065ab8afd178a.3137322e31362e3134372e313234.1f41ed.0000sendgmr@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <18f065ab8afd178a.3137322e31362e3134372e313234.1f41ed.0000sendgmr@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 04:00, Eric Chan wrote:
> On Fri, Dec 11, 2026 at 07:28:49PM +0000, sashiko-bot@kernel.org wrote:
>> [Severity: Medium]
>> Can tmc_shutdown() and tmc_disable_ets_sink() disable and disclaim the
>> ETS device twice during kexec?
>>
>> tmc_shutdown() calls tmc_ets_disable_hw(), clearing the self-hosted
>> claim tag while leaving csdev->mode as CS_MODE_SYSFS.  During arm64
>> kexec, device_shutdown() runs before machine_shutdown() offlines
>> secondary CPUs via coresight_dying_cpu() -> tmc_disable_ets_sink().
>>
>> tmc_disable_ets_sink() then calls tmc_ets_disable_hw() again, even if
>> csdev->mode were already CS_MODE_DISABLED.  The second
>> coresight_disclaim_device() hits dev_WARN_ONCE("External agent took
>> claim tag") in coresight_disclaim_device_unlocked().
>>
>> Setting csdev->mode to CS_MODE_DISABLED in tmc_shutdown() and skipping
>> the hardware disable in tmc_disable_ets_sink() when already disabled
>> would avoid the double disclaim.
> 
> Hi Suzuki, Leo, James,
> 
> I verified this Sashiko report and it is a real issue during arm64
> kexec: device_shutdown() -> tmc_shutdown() runs before
> machine_shutdown() offlines secondary CPUs via coresight_dying_cpu().
> 
> Fixing this cleanly for ETS requires both setting CS_MODE_DISABLED in
> tmc_shutdown() (skipping the second hardware disable in
> tmc_disable_ets_sink()) and tracking a shutdown flag in tmc_drvdata so
> concurrent enables on still-online CPUs cannot re-enable the sink after
> tmc_shutdown().
> 
> While auditing this path, I noticed ETR appears to have the same
> pre-existing issue in tmc_shutdown(), where subsequent CPU offline can
> re-enter tmc_disable_etr_sink() (and tmc_update_etr_buffer() in perf
> mode) after tmc_etr_disable_hw() has already disclaimed the device and
> cleared drvdata->etr_buf.
> 
> Would you prefer that I:
> 1. Keep this series scoped to ETS only in v2 (fixing the shutdown path
>     for ETS) and send a separate fix patch for ETR, or
> 2. Include the ETR shutdown fix as a preceding patch in v2?
> 
> Thanks,
> Eric

I think because this is a pre-existing issue and it only happens when 
kexec is used while a session is also active, it's not necessary to fix now.

I wouldn't even fix the shutdown path for ETS, I'd just use the same 
pattern as ETR and then both can be fixed at the same time later.

