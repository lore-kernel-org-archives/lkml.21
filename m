Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307465;
	b=HaANDE6eG8OzzzA4HFRL7r4eT1tINPTl3OD08yKZRR68N/5cRMiNT/b8i4544kkrfxAo
	 aUmIjqeFetKTGRi8ebtjEH/Rl4d5yhWXVbYlxS3Qy+/MPGqKVFwFaslZLOikFX3TmbT/u
	 oSAomN4wjEQ3xLwo0Wffqf+2j4nYsIGZY7a2E1gafroRRE7lVNSvfHxQU9m4khe0oq/8q
	 aqTnJ1ziLn4uVodbD/NZEA0+h+5G9g3+DWhgquQAIh7/6sf7LNoLGrYKTvKbrMk7KJRcF
	 WQrmFJ+ql1UM+wcJqz740CZut0kVZevF8DPcKkxtz5LpdowKloM+nv5KhS/ez+YP4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
	b=B3CQ83Ss8Zvu1TpiteszYwdrI+K5hWEmr5qDD2oyyL2J0Y2iLInYLtIGJHPesYI/Lt9i
	 KCdLHRWkIb26eU6mAT7mnb2ksUHTih86n0i0UdDyKlhU+mgBb9pJSr6nPR9mfX94upici
	 JawxMVaBaV4XVyFu7eFlHwUI2VocpFN2OHkGJXO2dMBcoK6SiIY5CQdpjNGJXzgA9g+8D
	 hIjinTsT0/m95C0gPmGphBnA0hMajyRY4Sj5+JSIhSdcCoL/oCFESNL18zvpEhH+ZONHf
	 ERWdJvVRvbthhzHzxHcBuV5jhiefkDTTLDuDa06rSqtclMG8KF/5drwt50zQzZCHgPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwoPu6JT;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DA3606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DA3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwoPu6JT
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so2525052766b.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307463; x=1796912263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
        b=rwoPu6JTxuEFsIsefoQnLEf8ltkb3Z7eciPEidaEZ6UyRHTCxqXDvj2j4pvW9jJrm0
         9QYfV1Kh0HUZukZFDE+h9bFwPSS+gjtmjkIzGtuWALhP9hAoz3k8aS9pbws6xnKOu/8+
         RKfeX4yHD0AAzHt61wgE7wSoHLqS1l0IR9gbUMF8dJXhUZe9ncukkB1UPo5ih13MjXI2
         Kzk+LXEGOtVvll7ni39kaSWqgLki0VUI9W6ef77kJvusejXOmQ1nEUdq0FzH3ocjHzmP
         nR0oCKPwT99xF4RpNDWscR7WsiCVvduvHfFjZybFPuOR4vAQN/KqyNesOXAvOXS9zg7+
         wQ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307463; x=1796912263;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
        b=Krb95WOHXwbXqGBBp2Kkxpy3D/FP/gnVax3MZzk/8Byl8PEqbIKJxbwTfPl0vUCQEC
         1hzpnGQ70FdpZuqHOaRLsOdyFNEW2Mdlw+iLFrnToZMVoEkBNDriCf8yd9kkVuHR93Kv
         UEfAkAhizYt4mSbNkcsvbTnGAI3+SKw/I3XR+03MAcr+7Op8jaS27YTYuuuzXXnxf+Ea
         dQorMuCAY9tRrzCedgFXwM68IAa+SETkVC6IZjdyQBBQ8VCJi8Lb4SmR3H7cLVMDgJBh
         Wf00YaPuyEVTyhjRxy+MQJxLQtamakOkzamVnNV9JBKqQhA4+d6mBYNHWRMNgBk3V7Fn
         d9Vg==
X-Forwarded-Encrypted: i=1; AL+hErG2FCbqmXifZQgxCqsC3hh5Tjo/yqG4CKQUpVLeqS6xDHFc6I47VgN5Pac8QDbUi7hmKwqnSd9b2idPl9o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x0f3PczyBJ2IYLggtK1xQuHEZZBFqtcBUH4oCeNcbIMaU+gdb
	mZ+EKaFf0zy6jc7JoujW63q+zYSDZ13w1k1R2FQ2lf01ngN/fe/UY7Qt
X-Gm-Gg: AZFdTZeQPEHWL7b7Da/taSc6elpX429lrXCYEGNQsSIh0QIJooiQKbZVGFxo5VQZp3f
	N7PXuWdfF6F8jAIEOGNq5gibRbSkdP/bOlLX1r1q2rOuYRCITcBcH+4ilLHcQQJk3Adqa2NYlps
	5BjpmcH6M8NX8xbFfPiyyEncu5iBE+IauiXLXNQBtDEJPyFcwDur+3ZdGucbnq/ds62ZslkJM3L
	8A24GOWT3I9o18X1zEOSkcsBofjIr5RLsWJXzANJWLSUS+4THZm2suWRlHx1MUZeJaGCOSue5rI
	wZY+XcorzFyyyLl1W3C6ClpKmIeMIJ1zFGUPYclzfRVVUuh8wpOQlsaSWC8TNF+FqgJ1xBj4YE9
	W8GRHkxRotVKT8Ja9BNf+5MAaOmvnWJ872c01qgp1RCIgWD8Qp/TKMTWkXIz5E2+TZmHx2jhlv6
	zlTaoCiRZ0jJuhfEB6mcYxbDRKxlrQeCRq5swu5+7TPskILtf+gdw/Nk5e8erzawqBxJ8TMOPjV
	KLDilN3Q4ujqoHYUXT6+jMBh6Fj6seUFklwyqu0WpagYReempFC1+AuIk5BzP8Xo6z6QY0x1+dJ
	smvf4HRY9Bei7yehWIbB2iTWlc5jjCDGPpG0A3hOwaji51Uv0o1a/3IHChjrmh8fIF6sH/PDzyK
	5KAyJ8gH8gXvQejyyA5clwuFi
X-Received: by 2002:a17:907:3e06:b0:c2e:2944:d6cb with SMTP id a640c23a62f3a-c513aace994mr3384393966b.13.1796307463192;
        Thu, 03 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.1.30] (23-239-166-62.ftth.glasoperator.nl. [62.166.239.23])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c524df5499fsm57666766b.24.2026.12.03.06.17.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <7ca4fea0-f4f0-4cc9-8fb2-bac4aeea3e37@gmail.com>
Date: Thu, 3 Dec 2026 15:17:41 +0100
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
Subject: Re: [PATCH v5 0/3] Add Xiaomi 12 Lite 5G (taoyao) battery support
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261005164303.1208127-1-zstaseg@gmail.com>
Content-Language: en-US
From: Stanislav Zaikin <zstaseg@gmail.com>
In-Reply-To: <20261005164303.1208127-1-zstaseg@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/5/26 6:43 PM, Stanislav Zaikin wrote:
> Xiaomi 12 Lite 5G (taoyao) has an additional property with ID 12 that
> breaks the parsing in qcom_battmgr. Fix that by introducing separate
> maps for lookups properties in both directions.
> 
> The other approach that I tried is manual shifting properties:
> 
> +	if (battmgr->variant == QCOM_BATTMGR_TAOYAO && prop > BATT_CHG_CTRL_LIM_MAX)
> +		prop++;
> ...
> +		if (battmgr->variant == QCOM_BATTMGR_TAOYAO && property > BATT_CHG_CTRL_LIM_MAX + 1)
> +			property--;
> 
> But I found that more obscure.
> 
> Will be happy to switch if the maintainers prefer this one.
> 
> Changed in v5:
> - Fixed the commit message (patch #1)
> 
> Changes in v4:
> - Added Konrad's r-b (patch #2)
> - Dropped RFC tag
> 
> Changes in v3:
> - Fix QCOM_BATTMGR_TAOYAO enum ordering (patch #2)
> - Order in qcom_battmgr_of_variants[] is already right (no change)
> - Revert the qcom,sm7325-pmic-glink SoC fallback (patch #1 and #3)
> - Rephrased commit message (patch #3)
> - Design question from v1/v2 still open: lookup tables vs. inline shift
> 
> Changes in v2:
> - Keep the qcom,sm7325-pmic-glink SoC fallback in the compatible chain
>    of the taoyao pmic-glink node (review feedback, patch #1 and #3)
> 
> Stanislav Zaikin (3):
>    dt-bindings: soc: qcom: qcom,pmic-glink: Document Xiaomi taoyao
>      compatible
>    power: supply: qcom_battmgr: add Xiaomi taoyao support
>    arm64: dts: qcom: sm7325-xiaomi-taoyao: switch to device-specific
>      pmic-glink compatible
> 
>   .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
>   .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    |  2 +-
>   drivers/power/supply/qcom_battmgr.c           | 86 ++++++++++++++++++-
>   3 files changed, 84 insertions(+), 5 deletions(-)
> 

Hello Bjorn, Konrad,

A friendly ping on the remaining patch. The binding and driver were
applied to the power-supply tree on Nov 9.

-- 
Best regards,
Stanislav

