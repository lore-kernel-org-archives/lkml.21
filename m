Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918198;
	b=vPotftZ5YkbXU8AEyA70hxNHKUVk6TfkIA7PMxk2oIgb4Mrt5rNbrbA0FzIo6isCvsEc
	 XADrO860S2pFuOvJjrIysg+JCBrVocqFpwoXoHtArC/ByJiDvAm93tsr4pcSmF/UODu/J
	 pJB3EuqBnMlfskh9WfvfjN4vQJwqdJHqOn/Ap6/14qGu1F77guKi5BKx9QF/0T1eja01R
	 y280uXkci1KQ/HfrOi6ZmrHiLL2zdrhrjNUYq4aZh8pINDVvWN3CZRjykndmeUBbgXrvP
	 m8405Or9GYX0fFOL9P6MSovkNx7xS1IH9pW4hCeLmq/c3pkSI8F5RpqW4IQUv8wSvAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=;
	b=GF0uPHZ0s0GFNZgTW0RDKdeJQ0iUJn7RkXThnGDrnYKCF/lkyk1PbH+nL1CM5H/dU7Fl
	 W/R97rVjv1NXrfKd2mOc8Iorl6AxdchjzfjPR3TwJaMi9zW2jnI1miGcMpvZiWCYG2zXm
	 xKxX/Z/Mk5+0CYb+w33STbZthWRjAjJ468BB7Id/8YPdFB8TZhhoYlU78VN7oGoofxrMd
	 VtD/ipDmdAEFl5c9Xs8XwW5pExSYp81UbJVT9OOkZTEgz7r+u9y/JtLbMc+HYhwtWkm1F
	 Zp4RG8LhN9sYeWGO/WYbFlVRreuSkUiitg4ce6/FvRP6rdpjXYNrC3xLu5hlerTlhAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZRbrCTFD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2JSCRyy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B22606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B22606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZRbrCTFD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2JSCRyy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrxEt1715494
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:56:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=; b=ZRbrCTFD8dEdBKsT
	64ekDW8InGJDwhrpCFDkVM0YrCh5pm1lVSFfvbu6iwvzUu4G8Ch2l7hf1re/xSS6
	CSuGx/p9Srr5WU8ydACAAgrbiSveZ9qm8OoCGVcFzsexFUYPn0Vc2Bi+WpNV+z5b
	8g9nJq/GqbV4lTPeuQld/vsPY+tR91u4rK4ys7dwik++Uo+hiUzg3cQScHMSJmvF
	abJSuhcArZ2WST+fYw7BzkynYdYRnmHhLMskg87TGp9IVbLcVjUnQ0KmjIsX8e9x
	9MaY3qs4b9YF95fDLnIQbvd2UCbAhAlmKfa2ehoeFukPTXYCzqynOavn4wjye0NI
	pMClNw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd8k3m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:56:36 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d3747ef323so813137.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796918196; x=1797522996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=;
        b=R2JSCRyyxl4enbRuT6Qll77INfat7dvpw0FyM2iu9eOlfxAfhUliFblisiTQ7rLBjB
         R31mqZD8JW8Y5hOTbGYrpBQrIsYmMvtAPKPmZyTCR65PeZnCEShZt2kgW7X//EK4BrVZ
         Di/hiJhCZysIzTmunpSJWLKDjg2cce/CsrQAh1WmWSOGmIYjm8tVOiV1UHzjnlexCxvL
         CE6o3PRU2IP6hz7l/H2VXo7sNWpDbsaUcmZsF3VlHLTTUhCbqOUqqXhlapFWgW0QdgtY
         IXpjsSWsbOxIP6wxKUwYju9XRkQhNKDPNpGLFWWGzAQk/Eb6buTE97AbrzUSyKbKaUUw
         Ve7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918196; x=1797522996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=;
        b=TMpjj4PYiX5LLEWYkUEEYqvGRdt2GI7ZBkXDP7B5+KXTiro/QV8izHv8iR91Gy4eJ/
         ngUonVwlJrzNsIZYX9sIGvQkxLM08hY1N3nT6VbgGkvfwbseShs/pmU+Dt9UX2sQwXGU
         pBUjq/Bu/q4xch/ocyZ+gOyyR+BEK0FAl8csIYbmnmImb9pVkCCiPxH+cgq4Cm6wBhOq
         aq2h1vqDhm3+IN+5uGBP9WQyDqqBbIeoda64oRqgT0LFbs45O5sMcrujE0Ei4koM4pbo
         8h5rBwd8d/Xz9NIYNdk+xC33j6IssUcIZA5RG2FBLf1Vi0t5x2fXwvpCXi+ueoRCTnEz
         8row==
X-Forwarded-Encrypted: i=1; AL+hErHwEERfLQd/7M8b5bf5Z67RsdxtiLxLMcPrUDK2w48i0ketu3cyxBwkLf9Jvp/ldtnrbwQuzKpnhLMjWA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFlDLxEuhnI8FpmnKcdiRv3xNpF7GDR9cCTW7mvNVIlUigKrex
	0IIFl6HDCGrZYhWSVtp3pclI5a66L9G/DKZsTEFJRDt2PKa/Q/tOjvbdrV92/1aTkgdcd+PZ+aQ
	aKGaRByKAT7xud1h9NvedbZfIpTG4fQNTOB0/FqqS5QxwwLP/kG4E4zcf6jcETbA3nds=
X-Gm-Gg: AZFdTZcKlWpr31BXSkOAPawFXtVa2Trds1iJ5IkJta/w5P7nU0XvweT111/fDcDSbLv
	GXd3gigtn4vlLS4jPmwsbUOPu9mTk2N7LIlEbvwBavtsW+zWnbBtBdur2EgrCeL/Gho83wb2EI5
	6zUi8e4XcohjsHD2vFhUA1DYKxFVl/FMTQDBQDNNZ9W//vUy0BcWyGKgx3ZvYZ/zn3VVRy7bKaj
	gqSjy/78syuXnEM6549UfbOtNtr69dGbOyxVVRH7MbHR2/PMH3acn5Wlp2OeO/Qvo2dAyqMxuSb
	TWaoD6j3g/aM6IQB3jnhy028b8ucfQ2knGHArE8W1egRM9bGC200p5renzWpX99jHJF9rWx2ujo
	J/720c5xja22Ap9op5oP+PNeAexh4yJbME+SYSXamUGl3ZO4Bw/lcK085msRwhkERKOPcZ4Y=
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr3203244e0c.2.1796918195755;
        Thu, 10 Dec 2026 07:56:35 -0800 (PST)
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr3203224e0c.2.1796918195237;
        Thu, 10 Dec 2026 07:56:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7dc6sm203604166b.36.2026.12.10.07.56.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:56:34 -0800 (PST)
Message-ID: <9b172276-d2a6-45a8-b187-95fc7ef2d6f5@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:56:32 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
 <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 80wVOwZRq7Y3fobhrCVMPl4eud6x1_wc
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1acbb4 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=aiNqNpjCaIT1_hdVEdQA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX/7300BgrF1r7
 6liL6+n3+YvRwlAgd3/qut95yxgCECjwJUAWGRqaNRSF6oryGgGz9UN4rhm5ix3ouZU77Wj64tO
 /f8JkB052+11ah898yO/0kv0F6wlfrk=
X-Proofpoint-ORIG-GUID: 80wVOwZRq7Y3fobhrCVMPl4eud6x1_wc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX9AE9Q81hNouu
 bdGyHZtdxEwbj63iOML5zJPijhUeN72dqDUXWiLaZi+3Kfp94Zrg6hEmwYuiOqQ49H8+A8mVg2s
 hXOUi5KDr6YxXJEJUtEIciIt7dtJ7n4EmJI+yaZs7azKBCOyg9QOktkksvRNpqvBDjDCZTL1cNo
 2NDUNK6G6qAm623yNW2wKY1Nh/LmNHSCP1JzXbXBLw74uM2/R93MF8xDPepcBzIB8HP+9VeD4TM
 zqcCVYZpthievLRZVR3lEot1RCwNRw7eUcGAHVdh4IItNsJlFB5l2iWV6KaySJqQZPjNVU5VoOs
 gZeMS/i5/Qfy4p6kwWM+aOcjotKhA2vhhEodx3SM9XD8ZNneKxCrMzazU3xH8lYUn9bIuvWF5L1
 k05rt8D2LM8602RODbbX9LED7OoY9sG0FSAEBFWVjTHp9h8XDzyz8kJnvdXXduP+aBDM4J5sbe+
 h5SvYX2Wz3J5rV1GB8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

On 12/10/26 3:56 PM, Neil Armstrong wrote:
> Add the 3 MAX34417 Power Accumulator used to monitor the major
> power lanes of the Deckard headset.

Are they present on all hw revisions? Usually vendors shed them
in MP

[...]

> +	sensor@10 {
> +		compatible = "adi,max34417";
> +		reg = <0x10>;
> +
> +		#address-cells = <1>;
> +		#size-cells = <0>;
> +
> +		vdd-supply = <&vreg_l2b_3p0>;
> +		vio-supply = <&vreg_l15b_1p8>;

nit: please put the cells propertes after the supplies

and please order the sensor nodes by i2c address (so above the
eeprom) lgtm otherwise

Konrad
