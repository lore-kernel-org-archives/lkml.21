Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241834;
	b=IMfla3YsBtY2BF9tPSkp+O1ZkaRfSsARE7S979ZBKTtFrH1jfQWhxgmoJMkUpS6S3Ipj
	 dRNGQgdHIxN+Ut2xIUJYn/eJpJBbmjHanlRJKs2reasvazSr85rMSJSsKOvsTubry6Cyr
	 5NF0MsxzBxKe96QBmIef2ly08Z+T/snXjioKDdOfGcluWvuBKsW0wHV0+OvUT3Uqv1tS2
	 QlR/poEa5KDqoz68ZyEbnUN0d3e+p4xKaF7pYSw9joOgVXxrIifEs4SldiLlFiLOeMoqp
	 abeL4N3zq1EK2kRB240mFU9CmGiqV3R4r66KompMH3sSWtiAqRua2kHpriiXediNBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
	b=EKADvnTuw7m0pI+Th4cTDsFMnio/N2jCUdphSmBwL0+te9cFFEIt79BrZfPqFCVTTJjb
	 vznu4pH4dLdUCT4odTa7W6YAHPKAdl/rLdwL7qEB3cTtpzGs9OCUSDKA603OtPEiUnLQ3
	 DwK0VV4moLnapDhDy5UbLO7GfA0EbZSdejRK+qjD755p5tnjJY3jcTCjAqJmG25k0YNwl
	 PeVbMx0RdMd2C4JRj60URY6Ayba8i/rZITvSXE5Zk677ziRGQJ1ghi/O5HxH2+3VHadLw
	 4OBXAUlHoPRSpkAABFn5ox0U4ESGERI1GHLDWQO9lYEbq69qiB4WGGsflrUilDUCHlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YymV3Zwt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNDSLfli;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75978606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75978606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YymV3Zwt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNDSLfli
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V7eW2831899
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:50:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=; b=YymV3ZwtiW3RvETw
	n+sfjAoPrzgc3pdfp6fmVICZBi+IR9cI8rLS/UcDe0Ftl+zJSiVIERDgZgfHm2TB
	ChH1nKJlk+wltRNtRB6jk867zWdpNJO6ZOG0fBG6ENJ7U/kPCnl2QsnYValz9NGi
	NUSaQjXqL/I07B5oRw6UJyV4zeTBRG2qBW/5LRGDgxeXHYrQJHrGMX47rQfmSGwU
	5Du5F23sxqrvRTebRq+xl3TAeDRL7Hh6+XPPkzT9E8u2+v6Ib5vMD0RbpEHTxbCt
	NW3SpEu9SALzjO0vmXYzOihluqWGWfqIYJ9Dw2NqROuNdunfemG2zHhs5E/jQ37l
	GO0xpw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrncrv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:50:32 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so10625511cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241832; x=1797846632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
        b=cNDSLflih2kp2p1A3nKNqTnRA8mD8TrB2BvEKimly5OfUp3Jt5zIgheouzlj7W/04S
         SfBuxPXbXp/tAH5OhRKgcK6zY1BmeGw+BbrtlZfpuYcYamjDXr1cntzO2Y+u+RxM73Lv
         jY+nvNarg2LG5mVf1ucJYioL41lqB58SvQNA5d8yYZT3kXYwB2V2BZe35xkDI++Thcfy
         xu16aLpyK7gus/rIdnb6jvOm/B6CPDSx+GASbk/KJavw+/FdoIShTzQ+fh8mkTTBXMuy
         GsuXiv+V4jWMzHBBBdEVzox6uvNt1Uodh5SYfqU5ChE156c/zoZ2nBEkdPFkBOIkoxhT
         3Ccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241832; x=1797846632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
        b=WaTNscgI7zvJ06SoNLtYNp2kxoVGL8R9abxKUDA8B7F1+rPS0AXF29C3zVBoOhkChU
         YrTo9GQJO1kmrGM6WMj6pT0yko13ROku/fxdGjV66E1r2c3YutMhxiDV48l4rHlpZ0Vy
         5mvefmN2Qckwa6TZqkOfwoqTlssNlZv4xHuFtTHld5UaWhFAQxLqYKEg8XYWRQgz9Hp9
         2BqHnOjB95SPsb1Z+CMpaLtqYliCQqvhCWMa4WHqOriqDPLT4G5e0Lw4fC+zodaoNng5
         ESbaurng1ir8ZhNjkN0Uwm4ecgzyor/THaWXI9HxzRUSSssThWEdWAMgX99vrK/I5gCr
         Vw1Q==
X-Forwarded-Encrypted: i=1; AL+hErGNKVFE/F/sPEy/qUaeLU+3BRqkCncPqICpTE84sSansOwqN3SXhAOCylXtYDU9vHlhyRHCnXHl7uXEsTI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/StJh+q04gMBqeVXVqi0NQDxizLHStYkZbEj3QfEpH9s5ZYVSE
	40DbrXFpWzKORzv4jUeQxqfRs5AGE520VnAA/uP6ZFEYRhJN8/j3No3xKxAD8eTrEmoTQei8JBS
	oMJt0hyi/kVhKtFwgBncTRJxbg6RgCWdkdiTgCIj88N6rqdTHbAFGvPVt0rMd+3KcjXI=
X-Gm-Gg: AZFdTZdnht44eT8QjwoukAOIl3D5mhLN1s/HW2YyLLjHmi32Y8maq+2R/YI1VzAX4sN
	peHlM4XLrTGuIkFg1OFEmL5+2WrKhML3La2QWrxdXmaeGup8LL3679S+6xNmq+5KkJbFqlyAmX4
	9+P5DSEv9zsZx8JB1I9yKoJvOuf0dB20cor7vvj9GUeBMU4/KZF/xDzVlHB9+0eo7ynwiMFxtMA
	KSzMPkLMd6LUvctZ07kKajiCNzQO7xYi4fkja9WMMYnZuDiKxK0EQaT/Xh1MxbhokMMbIesONeM
	Syuq0FjhxFJKge7VjWyZGui/mQqLStKMet73fAzFIP0/oZSpC6Csln1wTX3d7BAO86xXmtWfjGj
	EZvmQreJC3pXmZRhJwHi+8I9aQMvRAcTU6rXS/RP7oKbTPLzfExOSXOabXxtbzdcpiIy/UNY=
X-Received: by 2002:a05:622a:e14a:20b0:55c:395c:610 with SMTP id d75a77b69052e-55ea6b931d9mr123512461cf.4.1797241831609;
        Mon, 14 Dec 2026 01:50:31 -0800 (PST)
X-Received: by 2002:a05:622a:e14a:20b0:55c:395c:610 with SMTP id d75a77b69052e-55ea6b931d9mr123512051cf.4.1797241831160;
        Mon, 14 Dec 2026 01:50:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a44f3sm155103266b.45.2026.12.14.01.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:50:30 -0800 (PST)
Message-ID: <428ae413-0021-4d95-8000-786b1bf63e90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:50:27 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes the
 pin
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
 <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX+hIUSUoFGdwj
 ajILOH4+iHXwXODLMS7JwvF7Wq1dimEt0SweBLyGzTbBOw6ZJtAl9zpZNx86OHIvsf2xsT/FqHW
 w73Tppwqh7CoUig6s6CtPnOafyYcvkRt9ZIHUbG9aZANj6QbnBCWsl7jggR+4TTX5IpA6SlywTU
 ZqljSjnaBHeEOmEaRAwFKK+jdMMOF6AMvcYXFQrwSHhWvS1v/Jv2HZ/W2nNMKrAud3shzuKCCBv
 v8iizgaziyUtWq4/Oj4/KQdz/51/L5+UutXI7FDPcnf4Tgd6ly5pB8nSIUEtfnsedOqcQjM9hfh
 UpVc2yJswq0nnh0pkJowXBzjQabZ1WMxmGM1seGTjvELLaJZdx16+zmUbau6si5fRVZA36ZPzJc
 kEaFUq3n4Dkqk4xRIiqmDAoLoGrCrANY8TzFUOLFKtSbiN+Gy/LxzDppFm2aT78qZxLDf/oNzGL
 2Si3O4HG+RsL/0zVhuQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1fbbe8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VL22DS-8x3szLwj7B3oA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: b-MQH9JwfOI2cmHFe83DLk1s9fHwA66g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXx6e9+4+DdKbS
 jH5HvpCENfKlwaqGrP8TstHxDEBQpb3+Rj2RDpMPUA1cCn5MT1XuA3J88zbtp3mh61zUCUno4qa
 d7rtaq+56MEMaFWhE4qplD5dm5z/aDE=
X-Proofpoint-ORIG-GUID: b-MQH9JwfOI2cmHFe83DLk1s9fHwA66g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

On 12/13/26 2:51 AM, Dmitry Baryshkov wrote:
> Requesting a GPIO IRQ muxes the pin to GPIO, even if pinctrl has assigned
> it to another function. The pinctrl core isn't aware of that, so the owner
> of the pin silently loses it and can't get it back by selecting the same
> state again. This broke Bluetooth on the Qualcomm RB2 platform twice, as
> the wakeup IRQ was stealing the UART RX pin.
> 
> Warn if this happens, so that the remaining users get fixed. Once that is
> done, such requests can be rejected.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko is unhappy with this one

Konrad
