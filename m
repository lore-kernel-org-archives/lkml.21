Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303773;
	b=Ky7ohYoiXf064gKEZhkKg7yAxzaz/xK+iCpUqrzS+WYVy4SyWfui5srShdPyy1qJxPdS
	 yURb68RygtJBDSOSufPpRL8CHN3U3IbwqA1cPCJ5A+tN2Xodcul2DKLHx++c6wKuCzwEZ
	 ROT7iZGAMYQX8rR04a3bAw8dogbiKlyObPgf98jUA9jS0mTrUCt3oGmYhCkz4IY9VG7n8
	 XcyJp4Wdd/pEe/SVWhxtz/oKcSfCycw8i6HVovLY1Xlw6TzsgSkYgOUFRP15sXzD4C9Iw
	 DHWtHtxeUhZJdBBwHzPMQZMK9K9tcTW5gMzpf21fKu56dZEsJtohfKNwRdUXOJCwCHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
	b=fUVj5GQc798fGYBEZ7MrkMG55MvBQB50kldcHszy4yiCZRVQswU6vJA4HWXw30NnHuZn
	 JIekgApWIihxW7FRIF5cutmtektpGLFTg8IKtoff2OpO9B/mQnxJRQsbBDedJIdq5Rt9o
	 TOYrJKWWr1lBl1Dhxk2ju11Hh7TaeFvpAgl0Mm6fkV6QOhoL5w9v3Gi6kPI18PJSRDFDT
	 mG0QG3+0Bn+CdjHGRA36hW2g/jLG+P2He3xCF6ZQcwTQXnPns7zI2cAeblGNlHWB6rDep
	 7djbiGOOQk9BX00Ox/eCYDl9LQU15TTUo12mRz46X8WvaMnHDGZYEQMwnFw6DcP/ScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jh2NNrxP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW1s6dIF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DCC606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DCC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jh2NNrxP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW1s6dIF
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGC924115711
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:16:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=; b=Jh2NNrxP0pEhHcK0
	JYyJ9Huwt0cXtBTB7B0ef4vrm3YIz2rnDBNDYTmzX24vO0pv9SAVjzUKKxgf2c6q
	jPtuzxwRTv7xFLEnyFwkbFxSvC8hmYpwjuqQBskLIwgq1lnGGG1T8HCYNlbtA8Xb
	11BjDDTPrOuj7n1nIaPPYWkfBPeUBQgv4Zx3r4+e/h5fuj68Aj4gZe9ek3R0L6nW
	XMvPSS0ZN9ZVbURoRCFYjqMdIAA6sQ8uqQEDsy07tG+F9+qkPY3dKNbKxaMMoSPb
	ULGLnB/27ZrI2K3Jxds73i0+vKStnTOeqQ6qAu5cb/qUsJIwTmd5mWy05Bs5TfN2
	dO1Tiw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5ryp1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:16:12 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d659d9d106so593713137.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796303771; x=1796908571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
        b=WW1s6dIFI9iJkgCo6D/XNTYvogwZEO9S4R/Dl/sWWJiop7dAdrEF/BVxNFi/MElE5N
         BLhz+QnKX0r83bituSDH2s8ZgccCsgKsAY3t0BQXDFRzGZ/vUoYppAJFnHqeRo6DZ4Tu
         c4YdpVAE1tVY9qhBD6bD5uaftVpfRDQKLrQO+v0qqSsEHb8VDqqTt9I1140kwBvEbweB
         xKB5FBxbn90kA3Glwo1Wev9naiGQbAqKsWlEcaoZpIXYtRiM0mWgRFUYXRQuAKIIcy13
         6G/mp59j4eq81eM7Qh6c2EjE/oVMZZI0fwy5XCy9xcno+9jiHsJZVgV6fSq2b1vFK9zN
         sdqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303771; x=1796908571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
        b=F/Gq27OaYGTHKLe+U/Na+izGNynL/7KgbjnVlKQ6q/TRsswDADS2kYatPxZviLiTZn
         cWPhWq757YobeGpSsynx7S4gkZGZ6p76lF4Qh4Fq3oRrAiNm4Lec4oq9jf5KwFZpxQg5
         XivsbOEn/mS9VuXmfS5fn3WU12Qw1QDVAkBcznLK2Ts+QtTx1mY/rhliIquQ51qzYD+o
         KRzEgrNmmuur1Y5Biqhphzbuxw63ZQAgRbDLIkFZOawAbYbof2ndJTJL/AksDMp9CoBp
         EJURa4mjRm2jBGbX2cO3gcyUrhypL6/XAmDWWnnnR2DVrlfmHoqIc42HzVFx2vsaOE73
         3kLw==
X-Forwarded-Encrypted: i=1; AL+hErGRyHuYU63SrUToKXmlEHmpEpMPaewotioXTthsswEIPOF3XNhdnyPd37rzWgvLnJAIHXSldYUEe5a8wWg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bb4W9SG8uU/Zv0gR0cK/X59PhyqUcc//dlnZJEgbqNFQRoAoD
	GSS4RWK/66yf3w3pYtgVAaLcX5MQPwAQt5T/209OV5EPOeQpOApinnbFDnYcByqkOUAMV24XP6U
	8KMSVfgmisCi1L/ayi7gIyziZXnqurBUf/V0C9yISN50BF8tABq8v1ZB0/8DT9Ma4uC0=
X-Gm-Gg: AZFdTZeENsCA23m3OMd2frrXsR9tLzODJaGP0dlXVTPK7R/+Qc9NquTHWwGt6e8Wg1C
	qamPyBnA7aHfEI7yPpfPTdRNGJNWitAaC3zykjFT9xYmf9f6Ncv6hHjz1XJ8+NS3Wz39VsONEbs
	44r1maDSvpHIqhizUn2jl5GoDATM+3PXFr7hvt+mW0ouszLkl2GPjP/fTSxNbRzLSDgmjbtJoBo
	7k5tH6JNtj76vjfNuWif6xuyIIKkTvJvYcVABZOmlY+iu+7k3jNmQfapRF7jHOy1a0xJk+VygvE
	Vp8WIqwsMARS10GtxDHLorLUouIiFdrVnHHHI0wTsd/dLQGNtglPBgtkXHbHF4yuk1avONxWu9V
	vzZ+Z4pw31BcwQQWKEjAN66mk6wzVwMo9yw2IeP30sYYnFRWvva45qEsPsatShAEuGpWuLg==
X-Received: by 2002:a05:6122:5312:b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5f00faf29eamr1157836e0c.3.1796303771329;
        Thu, 03 Dec 2026 05:16:11 -0800 (PST)
X-Received: by 2002:a05:6122:5312:b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5f00faf29eamr1157775e0c.3.1796303770816;
        Thu, 03 Dec 2026 05:16:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfeda1sm1532982466b.6.2026.12.03.05.16.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:16:10 -0800 (PST)
Message-ID: <a25c4165-30a7-4d47-b366-de34515eacef@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:16:07 +0100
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
Subject: Re: [PATCH v3 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261116-modemsmem-v3-0-24ebc7ed6eb9@ixit.cz>
 <20261116-modemsmem-v3-2-24ebc7ed6eb9@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-modemsmem-v3-2-24ebc7ed6eb9@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: RfIoRw0eSxxx28C_nwVMa7piosD9p0nN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX3W1KlDgcyNhz
 3r8yuheqBXQfYGMKcyearvNBOqVOenH6g2KnqKC7skRe+/R5SHBnr2fgeGmhsNUC7/fh5+CJs+n
 a9dfWes+X4Ndm9XHCLRYZF1/3u6BzGxhK57B8s8K+DWjcvVewEdQ9xZ9YtKMryDn0gu4bbWaQ63
 a5N7POoFPnf0Ro116M4+0SDW/8gUOVnTrUrgD6sHewyPmhMKSDxEZZo2rQ/ISNpvdrsTWlIeqjA
 c8oBRk/FYDzciv5VkQO9RGq6FdTB1g9JA1HZdlAxOFnggOGgXcxYhzTFXeyxL0OTw3z+XOzbPZx
 2Qj93Vi17sGsjEYAVEBYJPTRLnMUt7ve89IwxkDbTL94D02JBvD8lkX/gUWUGwwQMqucqOlCAKo
 7DemfIvO/G0QclEzmZLRWxWA70hqCWWCfLu/JLA46i8NlN82k7CC63iojqA0O8VywySl+j5S2SC
 wIpYP1/u8VNbHV69yig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfXxOvNNm6ly94U
 sVg3XG9DNcsEU+AvCQkA+AMVW3uJ3ITX1VqCpagsrBD7vM2ck7V1R9pqsvs2xZP+3ImUHa5dyhG
 Zj0IUoNDLIYcqVxJactJ0DvoPlolVew=
X-Proofpoint-ORIG-GUID: RfIoRw0eSxxx28C_nwVMa7piosD9p0nN
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b116b9c cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=g9o63O9Tno6azJZ3u-EA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030052

On 11/16/26 4:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
> reads the SoC platform type, subtype and revision from the first
> vendor-reserved SMEM item (item 134) when it boots, and refuses to
> come up unless the application processor has filled it in.

[...]


> +static int q6v5_socinfo_publish(struct q6v5 *qproc)
> +{
> +	struct modem_smem_info *info;
> +	struct socinfo *socinfo;
> +	u32 plat_ver;
> +	int ret;
> +
> +	socinfo = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_HW_SW_BUILD_ID, NULL);
> +	if (IS_ERR(socinfo))
> +		return dev_err_probe(qproc->dev, PTR_ERR(socinfo),
> +				     "could not get socinfo\n");

Sashiko explains why dev_err_probe is a bad choice here

> +
> +	/* hw_plat_subtype was added in socinfo format 0.6 */
> +	if (le32_to_cpu(socinfo->fmt) < SOCINFO_VERSION(0, 6))
> +		return dev_err_probe(qproc->dev, -EOPNOTSUPP,
> +				     "socinfo format too old\n");
> +
> +	/* -EEXIST: the item survived an earlier boot */
> +	ret = qcom_smem_alloc(QCOM_SMEM_HOST_ANY, SMEM_ID_VENDOR0, sizeof(*info));
> +	if (ret && ret != -EEXIST)
> +		return dev_err_probe(qproc->dev, ret,
> +				     "could not allocate modem smem\n");
> +
> +	info = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_ID_VENDOR0, NULL);
> +	if (IS_ERR(info))
> +		return dev_err_probe(qproc->dev, PTR_ERR(info),
> +				     "could not get modem smem\n");

We really need a size-check here.

> +
> +	plat_ver = le32_to_cpu(socinfo->plat_ver);
> +
> +	/* modem_flag, efs_magic and ftm_magic are left zero */
> +	*info = (struct modem_smem_info) {
> +		.version   = cpu_to_le32(MODEM_SMEM_VERSION),
> +		.major_id  = cpu_to_le32(PLAT_VER_TO_MAJOR_ID(plat_ver)),
> +		.minor_id  = cpu_to_le32(PLAT_VER_TO_MINOR_ID(plat_ver)),
> +		.subtype   = socinfo->hw_plat_subtype,
> +		.platform  = socinfo->hw_plat,
> +	};

Aligning the assignment operators is 'eeh'

Konrad
