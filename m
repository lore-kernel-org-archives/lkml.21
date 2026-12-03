Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302878;
	b=biPzOh6u3DQa740aWSdN+5g3ou9golt6ao5wgnfKoRi8wcRLQYeXCo7vyZgQs+qMT3+a
	 ASLQLzkfotr8HcgGMWyT3gejaGF//XYpthgcQcqAhcs4G6UKpaGyEQvc7kg1m72CQQyZA
	 SM5Bb3pAd1XS1a/XPr7Rtf0noDpxrJroET1TQ6QtOL90AYQtVMxbdvDeoQLYXclcCQTb3
	 vuRYzaUCS+ci4lqfg6p/7403/wTtLXRXR49RG9UD+eFlOn9aEcUrcb4PRbi7zWopFHEiW
	 7iTUlGBAAnXo/IG1wQxIjaWrPkKHkEeWwTgV+eao35E1dLfsRYfx3IbqDkX4CDKnZ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=;
	b=f6NSzUp4Rp5/8JwDJJiRPZJV4yZH/7JkVo9++ltg+jdU19NHlpskK72uBphU36ddqR5t
	 o5J6I8H36JlutON+ZXxTSPF3Y3FFPyYHlJOx92jAUSXWHD0m9R7QaeLUl8C+TuVv39NnA
	 UxNYa6t97vJXE0oiRIwgHUbcFDh6/G8jNyCWJq/uMYzDObH6F28bNO5KxOHB3fLfb/i/+
	 5FfCQu4kxLxCmS3K8rALYwW/RluSzyJE7zK7Kl4qhoqyv4kOWbKNebRLYniSKhlfuUTu+
	 fo7mh5ILB3KcHlFpmWZ/QTSDmUOJw+JX/vB0bVXYETK5o1bV6+XvwWOtyTZL0w0MX1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioUmG1P4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ek4h/kUD";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE353606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE353606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioUmG1P4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ek4h/kUD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG8Q23965854
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:01:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=; b=ioUmG1P4NyUNr+yV
	ZeCRsQz3EHNazk7DwB8eQMTO9a04Okzu8p7RsrzV6OjJ2v7H9yhfufOHVWCbFPFi
	Yv+XNp4KX0yD4H15EQDlQl8rjjhLM5awam0WU2hpk0+kOgtzKIiZeb4/d7H3a+M/
	Cyul60/9EL4eW9q1h7BTNzT9KKvOc/DkOvzfo3uLarQxG0zveCDSLmx/EjHYViUT
	0wXdRNT9JH3+DvLr09JkUo+O3t4svMHUNYgPtnUZncAx/e48eDyGpdnHe9XPZMDT
	H5fK6maS+i1mYDjbGWEHn7z4Pcxi6R9kN/HODYVO3uRpLQTtwbEX0xLjepISEPW7
	KmcLGQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hkwe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:01:16 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so629252137.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302876; x=1796907676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=;
        b=Ek4h/kUDHFPZ0dFP4FOLlb3rnUpTzs598FQImRDmj5LjKaWWSlXhJPR1GZo2mjbysq
         fb7kTeTuFHfMKtwwm3dYdNn/PhWLWpmpC3aHM7q103emh4q2QN5cV7mv0HzZcDGI/V5m
         RFd/JtTokMXSicIPFhrheeXfSq6B9VnjmbTNcoB+oGC5ZmtE9qJZAbsMjf0VS9h7F9YJ
         68MKIxmCqX1GWPObMKhHPQwVlZPvWe/96deJV5zZg9WpuDGOX3JwWlYrOOOSrloktRhP
         9kSIhRqC2I0cSf0myePTX7kg0mNMpAJOYQZE8n5mVjH+aoYI2LhUOOFd6kuEhCPSKAaU
         lhsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302876; x=1796907676;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=;
        b=loS6Ou+WwFyRBDPAfNON5cVyLmyKfv+Pp44RDRp/7fEP/wsfn6AUlV2OMBAVvfRsO9
         1uuTKr94OBm858C5IrGV2cgIYiHJsAOR4U0rI7o/iKoqJLSv5h8i7YRLvL/J0Pt9eTja
         Y1Cw+TYUE3gkN64V4uUFRR87UTC0lA71jUfqkzJDI8cHXZcnqYXVQzbCbDiyx7KUMSRn
         czXLcEvuTchBXf5r4BqQA5fdU5D6YQaQWEiTaB4/BQUm3cM2uqghRympQlEQVseVkl4B
         cNA4VMpFwiCuQ6zcwrP0HJlrgjjo/81JZ8lINP2KrWq84XIDZj43X39vt8POc8TlRYWk
         IXqA==
X-Forwarded-Encrypted: i=1; AL+hErEV4qmE3sWwWYFmyVHIyBFo+s18+ZM+7HEe+z3HKXMpun46OK4phQRq15I/p+uZBqzzow1epujZCwQQabo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rq2SOJCC1Og6YGKpB3gmxFy/9mZC2e/8kvfwu6MblnUPezqHE
	9unolJqQ7jixXK4I0IDTVYw0VFwl7zQ2ZA+HgRVKjW94k6dmQAyzM+2cIafZdcJsmVmhRq/Ue1L
	NL5dEVz6T8e2kDaVw53XnIuhnA4aMZD5piBfNmscP/OqDqdTtyTDe6C2O/ZMxRqYGrhI=
X-Gm-Gg: AZFdTZf6tlN42Ddl1hYapileDIhV7OqdPfKIujfa6GD7vxdYFwPz4J3DSwPkfeFQIfU
	LXaiHJxGvbxStAanNkKOoQNP+hHq/x63ZoCyGFrBtz5xooIRn1Y/XH02ASFw78NYn6FU//GMQLB
	i2ZiH9uSt4J7m/eNZFnKgIph9PdMoHct3m98nHld2SpbNniUgBemmsX5rC1udUlFr5VwJ/sWyH6
	wze7VbWeB9WjXe2LTlBMFJseDw3z1f+nBkDXWRutMCBR95w7fBuH0xJtCqvLndEs07MiP5mjOrl
	G6B3OBdzXTHqmIH+viRZIgF4hQYc7S24IFBVchVil+MRB8Y5GcHuij84fYpvKjEM3M3XiGSuABL
	1vnbxDbiar4Fa5j0tBmeEtfUfoIqi4CgvDcQh92GCYYCAsLm7PRVW93WQ40B/Cc9n9oynOQ==
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1173003e0c.4.1796302875787;
        Thu, 03 Dec 2026 05:01:15 -0800 (PST)
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1172884e0c.4.1796302874964;
        Thu, 03 Dec 2026 05:01:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c52518a3c2bsm23809766b.1.2026.12.03.05.01.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:01:14 -0800 (PST)
Message-ID: <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:01:11 +0100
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
Subject: Re: [PATCH v3 2/3] soc: qcom: pmic_glink: Add GIO pmic_glink instance
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b11681c cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=1n0vUEUMjG7EWCIgnYoA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX2UXOPQacTasD
 TMg8BhqKobjNCwRoYXZGzTnIXShERp6qce0IJyFPNKix8xWx5aOzwjGX3RnVblAOMrh2ziW2SPW
 o7+0BKs1I+luIJBnw1xEA+Gk7dnVQ9hh1rIdQ3MMCDO3d3T9HK9wv9d7Vh+Exs/Yf0Hhpz8osgL
 oJMjSf9qdfY+sykwsA9/wRFpK0SzenpJMBsdlHXgWzw1eJY42Z9e1+TPFxkvmR8hXRR0BQg2Bpn
 qDIcnhEdbeTGD8PSr5ullWuKi8fDA5bzLOzWo0MzzxjYv+i/7WqPW8XOXPrBpmtvtIWCFwMnXa4
 zMeMFQUZiC6jvhOe6Y9eG/N0BitFGildTnjV8su2uSAPA4JEaWc2+F854AefPMBTrQYDgjel39a
 enmPbUTTjn/Oeg/m5eTF7KqQ3UpU0guGHanLIQGwbUyhjjGprUJix6sNnkX+9kymwu0gEXSsgnQ
 O/jko3tc0kFCxDBtHpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX8EbI1HkKkoUA
 lFzkgAKj9BegEm6XFCkhSaPNuI00/1lFIA4JfdKjXZX6HNH0alSWzahsQlY1+MYbG+YIiRiZSfQ
 5kX2zq3Xx85Kz+4VaAMq+H7wQsMWKlQ=
X-Proofpoint-ORIG-GUID: MIhHgnfl_F5Ewpc0K1iao33wDwRVfsKJ
X-Proofpoint-GUID: MIhHgnfl_F5Ewpc0K1iao33wDwRVfsKJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030051

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> Add a PMIC GLINK transport instance for GIO (General I/O) which is a
> new communication model used by the SoCCP battery-management firmware
> on some of the Qualcomm platforms (e.g. Glymur): it turns the
> GIO_OPCODE_BLOCK_READ/_WRITE requests and the GIO_OPCODE_ALERT_IND
> notification exchanged over the pmic-glink rpmsg channel into a regmap
> and per-alert IRQ delivery. It registers as a "pmic_glink.gio"
> auxiliary driver and bound to a new "gio" auxiliary device that's created
> on GIO-capable platforms.
> 
> Also, update the client_mask to additionally request the GIO client on
> Glymur, which is the 1st platform to support GIO. Even through the legacy
> clients (battmgr, ucsi, altmode) can also be supported using the new GIO
> interface, their per-client bits are still kept with the functionalities
> continue to be provided by the existing pmic_glink.* auxiliary devices
> using the pmic_glink interfaces, to minimize the risks associated with
> transitioning all of them to use the new GIO interface.
> 
> Co-developed-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> Signed-off-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---
[...]


> +static int pmic_glink_gio_write_sync(struct pmic_glink_gio *pgio, u32 addr,
> +				     const u8 *data, size_t length)
> +{
> +	struct gio_write_req *req = &pgio->write_req;
> +	int ret;
> +
> +	if (!data || !length)
> +		return -EFAULT;

EINVAL

[...]
> +static int pmic_glink_gio_read(struct pmic_gio_device *gio, unsigned int reg,
> +			       void *val, size_t val_size)
> +{
> +	struct pmic_glink_gio *pgio = gio->drvdata;
> +	struct gio_read_req req = {};
> +	int ret;
> +
> +	if (!val || !val_size)
> +		return -EFAULT;

EINVAL


[...]

> +static bool pmic_glink_gio_handle_alert(struct pmic_gio_device *gio,
> +					u8 peripheral_id, u8 alert_id,
> +					const void *payload)
> +{
> +	dev_dbg(gio->dev,
> +		"GIO alert: peripheral_id=0x%02x alert_id=0x%02x payload=%*ph\n",
> +		peripheral_id, alert_id, PMIC_GIO_ALERT_PAYLOAD_SIZE, payload);
> +
> +	return false;
> +}

If this isn't going to be more useful, we can just move this print to
the caller of >handle_alert()

Konrad
