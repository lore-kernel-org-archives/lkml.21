Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771884;
	b=gayUjiyHhZQD25MrSkiA6QYE2sJdOEUiWSJ1TWYbobaxhFKGi3KN6e5CJvBU910TAt5x
	 YhNHYcG8FX7o5eGwmemYURCDsoKt6xyHuRBkgYaKC/r3xTdHX1yvAeRiNCGtPoSJjTJ7s
	 oU0Buq1786DitKw9rqTZWZxHC9tGafzg4ekomGlBKhURwhZ+ilT0yo7vHo0pcJ8E+yVh5
	 hbv5WxGnkciSypRATXz31WHVKTzeSYRh2sESpkS0y6moj6fy4p/cHouUjhhgLAiQ0Cnpa
	 ZFMWehtoWCOFSxlpzyvKOpmgdy/icgZzDnzU5t06UbGhso7Ey4FI/4YFsta7gLLceSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=44t6MmKmzHh871bZqVn5KQgtXDcevzJ4BQ5YLxt8aW8=;
	b=rNwl0Oj+t2XhneAZ+vgYHNS/iZTxQA4C25dzoj86W/4xtA+jcn76x1BjQZnErCR/zWjf
	 tMlAZ+GgxmT/FZLi7f2omlZk2667cJHodfYSrwKEswUAnr9NR1RjNcLpg01t0i+4bmUt6
	 53rkTcdzIHcN75HJDf+rLzLSXpvaeIcQFLhxnj5/nWC27Y6rK1dTcS2GtQY10hQbJz4LY
	 bFE8ZzQVhKTEd13aplPvEN6KKPV/LxU02wH1vpLUCx1JNAc3Ibiordbjf8tS2Gd4hzzxX
	 h0Gi3kF3Hv0sx8oVlk2dWydudUqbh0V2tgZy1yyRfdyJnoyexO4M2Mw/XG3VfDNvcFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XAFy1Oxp;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011CE606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 011CE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XAFy1Oxp
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b022afe9ecso378911fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796771882; x=1797376682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=44t6MmKmzHh871bZqVn5KQgtXDcevzJ4BQ5YLxt8aW8=;
        b=XAFy1OxpDJIPEsqPjsmOX017eaF/X6Sxomdp/B0r70XLYqBBoZ3EAchG4ZY5TYk88h
         5FX0xRWqWxW6XAboDWEEoDqf7dG6arLVjipVFMvkmxTqRkcPfXaOaD324CkDGSUOyS/S
         grTUf5Vr8uoqXMTwk/FcwgVQlubHU4OgyClS4q5An8afQ2fsXXwzxIFBaiKjmEV/vJmF
         Vd/shaOj8WjBFZk8vNLV1REsh3rmCdcB2AUps94mz4To1KYpZEU9p+oEb7ntMXZxEqOw
         Wo6KEAmRFKXqUDG8m1o6q9fXndRUbK/aK03SxZvdrVZ6B0ArFn7ajJBfU3Aodt+D10X9
         aFEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771882; x=1797376682;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44t6MmKmzHh871bZqVn5KQgtXDcevzJ4BQ5YLxt8aW8=;
        b=DqNhxvdlxOz5XKdu6V6egOb8kKyiIsemuz5trtQlGkgy+magkLaVJ0qoWi0eiztYhL
         vME3pzIZCjFwbNvzJcepXTCekTDcD8NFm+6h1V2f2vmSi0ZIermWhmx7DJsRzYVvWpSI
         i9gAolUhit8x2QVtIyXbMdLjLml/RQ1TVVlnsQTpVUDqXFfnLS30tMaTUbLsx5wv/4vt
         V0Pk9qyzTAkgiASF9fOrcs0FBvkyuoQSRehpb8haWfJ7dVk53XXsp93ah6SckJfacJh7
         5n6VKmdZJ6GcfN94wcf9R7o9EmKiBlUS7J4hLoaZmNqvO+APEvcP2O06cEs+VLNKqfRZ
         Sj4A==
X-Forwarded-Encrypted: i=1; AL+hErEk23bHTK7HMMWr3P5ruX60m5KYNgDlYVEPmctmynagB6n8gbbXkf0t4fuq9XM0KA8dL/z826+Saa3qyoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHAzlgfIencw3DlVHWoveVkzQuFRof1wG8XND/0QV01HxVbQh1
	2/8nX8ICYIB/p2/sEGFdseEHqPJfzFVI1/pLvBGTxfmWFQ/aa3BnAN9CPIe+8sgmKnw=
X-Gm-Gg: AZFdTZcMLTV1ICbdR4wqpMvgib2MCKwtjlRfWKRM2rNvexwzHFlnahg3L7tG232aru7
	pWh6WGOOY6P58WmvRLvSfZNeLgHCbuYH5mqjyhZuR/DQcElUDv25lfHSiTc23xS0XAGX17eQG4H
	0JLbdOs1JE3xWyykT4ztiW/NVwQLOzykIDjvdwrwsAaNiqpF7ZSbZgdOXcwMl3d8JOzZSyuzO2a
	yJzTMUtfgboEwJ9U7z8jKSNuwlhMxrkVm82RcfxQIuDqI/LCZUX8peMoGrfA0GcvgTed0qdNgC3
	itUBWp7N/3bj/xzMxq01mF5L/5VjncNYUavF47kKVWDN6qsCSzF8lNSzUFgHjPUzT/8eOFA4esZ
	2kQcKTF0GYIpYMrlCsu3u2TUBDoMtKp0bA5eRmHybvlOx/4cOC8KTfB/gh2RS3+0vvIActltxdw
	nFJh+Q7FBuvxu+Z3o40qZmaBvBOWJwNrwfG5hO7vToAwbHRw+YrHBshbsUCoCWolftess0DuZZ1
	uz1GS5n08HFmcmr5B4jtBBzCVomL+QpI6L3g9w+z/2zfqrxVczYPvqlvtdN0B0zBq8lE2URfHqX
	kOHO7LsvCqh3EpgWbuTEtqdPh1I7Vi5T4BhR68KSl+r9a3SC+H6DFu7tykOjgeOCcVx8FP7oVGA
	svUU0iWxwkQayund3jslPqX0CyUA=
X-Received: by 2002:a05:651c:e0cd:10b0:3ac:ddd5:55ee with SMTP id 38308e7fff4ca-3b0446b3a3dmr1414071fa.2.1796771882150;
        Tue, 08 Dec 2026 15:18:02 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045850edcsm977541fa.15.2026.12.08.15.18.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:18:01 -0800 (PST)
Message-ID: <6d351d63-f2f5-4b11-9c11-d995bdaf93a8@linaro.org>
Date: Wed, 9 Dec 2026 01:18:00 +0200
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
Subject: Re: [PATCH v4 09/10] arm64: dts: qcom: purwa-iot-evk-camera-og0va1b:
 Add DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Enable the OmniVision OG0VA1B monochrome sensor via CCI on the
> Purwa IoT EVK.
> 
> The sensor is connected to CCI0 bus 0 at I2C address 0x60, and
> streams over a single D-PHY data lane on CSIPHY0. MCLK0 (GPIO96)
> provides the 19.2MHz clock and GPIO109 drives the reset line.
> AVDD and DOVDD are supplied from PM8010 L7M and L4M.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
