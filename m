Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502598;
	b=oWw+hIi340Acs0wJD1lkGQ7adqP4HkJ1LOKH9uwWAn531JFs6DH8y0c3WhSBbEfpU130
	 kTd1mE3VtWcEvL0ETXMiODe8rDXiBRzDKjFiy4SRzYrH6z9HkYdIyQ9WvrC5gP7ZF7ggm
	 WgeCWmpoVfghg0dQ8XrkixFzeSmr5mxCY8YUpgzz6MqDgcBVv6nT6hArqg7bsiKwRX8i6
	 KMc92W+ve0EOfXb+yUTFHqJZpRe9mOhwtKQn9Z7bFZqPBo4TSmYRt9aLvBqCxzbESdEKk
	 oXSX/Y5gMui9lXYJUGi7j/GwRaIa8smQ0eETu0ENp3paiMg84MRGMnoA5p/d835paKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502598;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
	b=ORZD7LU1if8z6KQCaBhCHAytJEb+yEHnPUkBRSR4rzsGXJuik0zWNH9uDQTe3k9omzE+
	 yIRAtXFUg1uVaWdyiC3ac6CyX4QUcHU4D3+aPCVc6btlUm5PQXb1d/WAdYRdDsxQIrKcZ
	 0NN7uKlvE86+zw+kydFi6AxfjGR+6Xf5nuAQrQipul8/TB7BojKT0hsYg6JuXEj/rK5Im
	 LhD18yaZnyjkX8fODax50icXR9z5DMjicvw0hYlOis+tFFTuaAdQr10IXP7Uwp9KDApEW
	 2KLva/RyQ8tr04GDgNcMvvue3KeqphRXGLvzg5Q/SZqJKpIutVPb9lm6zis9quzjvYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnHgEQxl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7uuoZVw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CBE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnHgEQxl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7uuoZVw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bo1Z1859840
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:16:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=; b=bnHgEQxl7Vk2DiUz
	TO1Fo3FIjTCUAtTBS9BfeVcGR3mIWjXmvw5ranaViePXTrBtkh8fhfABMgyFrLU9
	dvulnOrOGXZKtMmbCyyJH2ZYMKgpsa44S6J8Oy4PdDRcZSOZykSEI2w+Ve9H9dm8
	nH/hNEQWaWWXcggMxcqWkA4NiTWSpR9sQZuqbyUWGvu/EpGDc+TfymQ7+foXqOYW
	EnXNaeC0C651GRO+rBNDeUj/jcQ1R47d0guWr9LYZO8ct9nRoZ61b/OuBHtcvPA8
	2Q6gaDTn95AaTvVnKO6O8fw+d9PAh1yruQoKw1f6ikHfY7LzEPJlrB1nJd1zqYeO
	4qPVmw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj4py-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:16:37 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso1684221cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502597; x=1798107397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
        b=U7uuoZVwWnJHEkMElJO6lqW6UjMR6igFzJkA9JfOJjvbtsu0PNuqeMrVvxSgSPGwZ2
         uotJ0CMqI00qzpUz7IfpT1nPpHDQEGi1pvJS1rxjWfCfuYRd+mbF70M5QC8aLnmPP0/c
         pX7XNzqX5tCMZmYtuTpDNwXLiXxE/Ewh+Mjiq/NF8SsXtz0aXG5CGnW2ZUmqLo8NjD1l
         2/+SFRR0LDjrUBYHA+B2s3cjUqOpcSBHdks0lsWAX+DrfOva3Icl2Z00qrirky1qCdZB
         AbtuLoiTjY9IuXvmuuB+8B3s5pMc8uaMoYWLFtZ7aW5oMEkCG44RDcgKSnfHlAKRGbWg
         xEog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502597; x=1798107397;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
        b=PGjUZn9Wdv52LUoL6YBRoLMXxfZHZzXFfjMH+OP/LdS+TgZe4ueB47NBg1izuIwwPy
         /yHfMZHW4d4ln0t5ro22TK9ZZ8XboePXSHbhVGBg1RrFVothdoq9foszmhG41GZIK2J/
         2E+NtfEv5x8X8NO5EcYh8W8hgTLzP0D++R5TDNTyM2+/fj3gez3DDdiAgfQDm7P8sJeJ
         jWyNMczPj72s0Tl8vyMklAQSjsJqEbfHCK5U3CQE8cidxXs9xga11XL7VomhSYDLDQuU
         Su1KxwfkCO4saumkzcGflo0ChXQzeGfX0t9zQ+w88n3LS2PuLpbU4lAYszXy8Bp+NQWo
         omOw==
X-Forwarded-Encrypted: i=1; AL+hErGPVrKsQEHJoZCKTI5D+7du3t59nw6KBNrSc+ZS7KL+sFomcRoMehHs4t9ECzNB+l5QWkM90JNIYfv519E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiiuh3advdaPwNhIDfbHE56PqjFQ6NKNs6A8zc/hv7xFquCLSe
	Xjpy5mXDsmgLsg5I0ZPVNKvc7h7YaP6qCTT5CpCjDjirInK5M+0QMiJlg5JgCHGeUezP+eQT9V/
	y0tUJ5RSe2BfEyWJ5e2wxROGX2fuy6YX+A0MACbbGD1/TJIVKGkvVBUp7BaW83NKnCdI=
X-Gm-Gg: AZFdTZfkO2Fy57t43qqG6uddxe3F8MOlmA51ajKoTAg5bE0WLyXQKH1vsPzGyvpYvdt
	Xyq8C7ICFLkINyI3jgyCyeWAphRZgG2QeChnZGYu6RHUKpgM6NCnk3PIilCPeSxBNsSIPaNGkBz
	lV+9pTyDC78EdFg8XqimV9RB77Fbe5DimYqFEX11FdV+YD/k9h9rZc/MJiT+HKHFvoOCQ6GbqCH
	yYaryNxKpRVbwIF0mMSBGkSrgntCsRP1LgPqGOkpk7BpX1VjKAFCCvYHffoG7yKrMfqbEYfKX1F
	Elo9FA0op1hG21BYika+jrqchchkwrnMV5nz/haGaL/R9Eghl7vD16GFrgPg89O8kvyswOLHUOj
	BotyJisR8P3RTsYYdSd7kAf7ox20FiORt8+v3BduyLOQcVz46CC+6fKO3L4UUW7e6m+oRgK2bmn
	TakzJRBQ==
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id d75a77b69052e-56050a29c82mr17951341cf.5.1797502596725;
        Thu, 17 Dec 2026 02:16:36 -0800 (PST)
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id d75a77b69052e-56050a29c82mr17950861cf.5.1797502596124;
        Thu, 17 Dec 2026 02:16:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm162039566b.12.2026.12.17.02.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:16:35 -0800 (PST)
Message-ID: <d377711c-5e7d-4dd8-91c2-fc28e2cc68ce@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:16:31 +0100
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
Subject: Re: [PATCH v3 1/7] backlight: qcom-wled: fix string detection
 brightness on WLED5
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzzsbZHAkn3AH
 H++b4etgwiybBhJLOWPF6bs+//M8hW1QHJiY3PNXQ1S9rVKSUsSfLiBJ5ti94p5O/xcl9niOTpX
 r1Gv4cenHAMMqxd3UMfvQEZPeG7l0nk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX2okkTgih/k+z
 Ws0KNpzIvFkI8zJDNYrNvrKben06nmbEyNUf+pi+lU+eTaFW02VxwJvaDY4A2V25LZPX++qxJKG
 OAUViIvnbt7pE6MGtZCw75z2UXFiNhODfyREBvuOEy11PNEZPyJCs+jO6pf2m0pfXTkhRpgQ4fw
 ThHxQlTbAz/A52YLRjM2ngeyZK53i7tUzyCW8GF4MdQKm2e+EMGM1ANe6OeJns/cNFXvxD55oeC
 TYJ4/RTVlrk3QEMOkAtVpuM4MvIxfHTCSWSxfIoh4Es6Bof+RUy4VycvM4yxBfpCddFwO1sHYou
 nn5jXvzr2fATTf0E3Vx1FgXXU/xaxBIDvG97XGpQy1ZrcsmYSfFp+WOVq7CwK4NmthBntOrJ7r7
 o3VDPSpdKYsnfNXq6CP9FeXKKPQhKX3p40Yr1gZL6R/H5ciZ6kKciFkNnswQaEgaDR5XhnY5bmd
 ZzSg7V/Wl+aVqwZQ/pA==
X-Proofpoint-ORIG-GUID: ozmmC4ryCwGzAKJX2jp3W4awfi-FAtG5
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23b685 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pR8HlTViKUemitO5yZcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: ozmmC4ryCwGzAKJX2jp3W4awfi-FAtG5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

On 12/17/26 11:08 AM, Dmitry Baryshkov wrote:
> The string detection sets the test brightness through
> wled4_set_brightness(). On WLED5 that writes to unrelated registers and
> the detection runs with whatever brightness has been programmed before.
> 
> Use the per-version callback. A WLED5 brightness write also only takes
> effect once the module sync bit is toggled, which so far was done by
> wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
> so that every caller of the callback gets the new value.
> 
> The detection runs at probe, before the brightness is read back, and
> restores a brightness of 0. wled5_set_brightness() raised any value
> below 0.1% to that limit, so the module would be left lit and the
> backlight registered with that brightness instead of the default one.
> Clamp only non-zero values, as wled4_set_brightness() does.
> 
> Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
