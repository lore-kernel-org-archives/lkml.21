Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981984;
	b=kXUGdZFy36Dm1qW5xcI/27lCrj70pDKx6lyJCnN+/1L8oYYY+lK/5gxoJnu/fU3Bqe/E
	 L0PRwp8vP2OFB9qPv7IVeJj+OUyBrJpIYMEbClkGJgATIjkuS3ESYolzIrS2E/WHYyfNF
	 EKWmGjj3GOOV+VGyC7iKfSVAyZLqXfOmZS81FZRaxP8BfIJPMy6qReoeLlNS9HmzSzrK0
	 R/gBPZMuVN6/uFyU/7Y90PKK97cZpBYPxCdX8RH2m9PBVh4oUGU0+6vMBFLjTJzJyxzPu
	 5wfaQ3s0ekKj2rBQxfMS2e3gIK+nIHGIqd0P0/yzJuICJaizjqsH1bNHjJitblRV5OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=;
	b=3fIPn4hjWWXRTzhQPcQqXPp0poOHhxAWsCIXZUF6aIt3nJg9bD3rf+zy5O1yczsVRrnJ
	 GXrw3wAvEDYbWJ7QAVcw8WcL4Joo0IwY371zFm0KtnY3pU4FfuKBDksf24kNvrT0n0302
	 7P1MQD4d/yfdUq4uDUkrqUpZXdKf3vakiWTav3ObPNPgEpOrzZArCxLBXs47cu0AsEdOL
	 nYpXtbDN/2x2nrf+id43GRW0vZuXGPb4ZJF2uRRN0sjoyyUFvQPsSzE7cov7LW9bp/3jZ
	 lJdEORaAQt349qW0vAdYXTqEo5i78ZNTgZ+xvGESKW4MNUFNufl3XG9OYqoB1Qvvblw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUb7oxn8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kU2T7FOO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0994E606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0994E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUb7oxn8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kU2T7FOO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pBGS2380279
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:39:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=; b=DUb7oxn8V9OSxrBl
	vEXmDhtoXNzASFb9YmhjFXgjalckIjGexDGp50nfvPFQDmlTb+2Nee85DvA2K3sx
	YFrQg2ORsajTOfFWTrpPJ8HvvOMpFymTPpyCC7BIaLaaRxy22xVjMAqOlCmL8yPQ
	7m3VAru8bDkjwRJebeVv2BDDSbG3XxqIzdGug/4L368RU9F6faHWhFB6MZ4vahvc
	pcK4hGjJmzAcZ4Z42OIr9pTdqCKL9svasfLCrf4qWJlFu4NIEsv5yxshu0+KfmQ5
	qmI12G9z65s64UMhKsHZYdHRELQsHT+piwCZ6K9DB6qIMPs1DzVD2MsbezCyUkfp
	dVohNQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb9t88-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:39:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94965dfec53so16441085a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981982; x=1797586782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=;
        b=kU2T7FOOFiX3trD4dLv9YhQ4WDo9efplol2gi0BDeIQbcMOQHiC0zqyS6+z83WirgC
         rlVs1A/Ilbi2VQ6b752P9Wz30q0My+BzHIcg4DiJ99HJbEa182JVXXK33DhB+/z7ttgr
         vqnnKsufiGeAR7a2keV5kTIXg2bVjgvtxXIZS2XXSY7r2/qrB+G74QW1PGCxbyTOLuSn
         NtHXkjHXjxCo9TqY6K/K2UsMsUDBo++O5dbpGZm44z3CshzXWWS3Z6EJusOVrqMDseBx
         a7O8BzmkNAEjPAWz8R4RFFcMrRldzHZuMf2kD0dXH75qQei9NiOHG4wIhpKvIeSHQNyU
         InEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981982; x=1797586782;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=;
        b=GkPFD5JLYE/fCYRsxpJW2jccTcKM3KBnKmVjoPSOc3su+4LZeZX/DzKL0VRRJm+8bs
         SdGeZ4PTtDgjDDNoVqZTKBF/JKmEayM9aptD+DKyOI9VSv3kcdUwS3X02LeLs/pmKz3k
         0+vaWgmvI+RgueWiVzPGMMf4l4DVsahYNbBjz6/pQShIPO+ODoWxKcOXvxIdHogW4SI3
         +AF42zolxjW7RjdVZcc1SekwlOSM9/L1JmB1duY3VsQDJl+pwfa9gga16VVU0pmgGJa6
         k5sX7Xd/m2S4W83RUAKH2dcTkQB/IE4dw+hT61t21DGXRjbyIasNt6CVF7jHfrIbB5AL
         j5eQ==
X-Forwarded-Encrypted: i=1; AL+hErFunhmp/j7Vwe2/zG6Nfye2ed5HUTpqYxcoJRa00UMVdWG982kyPQGnhq6S6tMIa82wme+ASZ4O36YhPpU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WNamg8fLuuNurH7QEYVlg7YCvIjS9tJMDY2HBPWF2pRHQF45U
	rOgmM3i9PL+9ktCXRK460r5VEsrCaCp0nJpRFsXayIWkRkUU9b2bs54uHO7ymDK3Ok9DSF+mNFU
	FNYh1ODFuKFmqV1weinzFj9IgR7i8s4vFfSl/H9IEHyZ7qWe60IZLG6dbJPkIdy51nnA=
X-Gm-Gg: AZFdTZc8uMGdhvhw/AZTHj2oXEwirz2DVHmq8H95Rio1yZ5+D6fOtdq9W2MYWPM2PJ8
	kIOX7wm+dPcXikzpwnMcOb6NPwVgCEHFy2K4tz7y4kEBRekciNKuBOAN7QZrbcqQPH9PJVHhIsX
	rpqPimKUXFl/u0iU1hzzr+29Ax5Xx0yBqhs4dMX07KDiNZ69p7Pod6T08D4TSrof2DmgrrwOoqN
	w4EGZiCE3+q1f0cb5FD4Ne+8rt7yCHmeDG2cUqbhjnt+FlcbOof+nj24ULYKTGxJbX3Ud3yq2ob
	4qrtvxYQACxjUelKZkzTBenkudwitC0B6DTd+8s3yK8iRjAdOgrRV6ccBxFZNF5ZbYhdr5lhRNc
	O4djX7bSb/JlO8eQ7pdBt7oq+BlkXkEbHTteaP4uRhgafCYLl1srylv/UdACnmDkG3+EMiZY=
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr275552685a.4.1796981982262;
        Fri, 11 Dec 2026 01:39:42 -0800 (PST)
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr275549985a.4.1796981981767;
        Fri, 11 Dec 2026 01:39:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm61336766b.13.2026.12.11.01.39.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:39:41 -0800 (PST)
Message-ID: <c12afc63-f3ca-49d5-af9a-1002904512f9@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:39:38 +0100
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
Subject: Re: [PATCH 2/2] phy: qcom: qusb2: Add charger detection support
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261111-shikra-qusb2-charger-det-v1-0-5a9d919c66b5@oss.qualcomm.com>
 <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX/aAbzZ2/rmA6
 KJodY1w3wP+MdDqLiN6P698goSqUBnj/p7abZtCvDi842/iDC82MJY1vbYGLFMEywLklh3K89at
 Jqlf+0NVrJxWU8rQVOW+LEvXOuRh8Ig=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX+UQ4h3LnC84t
 Say7no13iXSN+/6r9IgZbpyWhTFU1Dcjc9yxpO53VGESDgyFmSdxRu/wJMXoqJARhpkfBy0bUBr
 kGMCJ7ox3ZgmBM4nWuZMb5SP2zQB5i2mCNOsps7qkiDIlMXRHLiQkmZOBRNUQ87l3JpJAj/dny8
 /h2QQYZuuPAsG0J8/yof2yg/2oEfUlgOHF8+WFzcEMcEDynYzl0qkq8HJTNk+pkNEh/HKDn2J5f
 USYkBU0a0nLeDhP+5FW5zbIKIBKZrBzhe81Mw/K0zdm/cHYuWqtcxmMk7bTVOvsOs4ePz5WlW7Q
 Fa8xAoVp6bs1vpi5s+kvtjm4oAijBP6adjOVEbLTZPET9303FIbrytQoBMka1bKnZpqP/jRl7eD
 Ptx7DhWF0TVQhZYDm76d6zt4YNBwDNddVe0rTOnm+97E7Msd3/usRcb6PNFbMDrxzra8R3ud+V4
 NsjyKkGO5AVRJAQ9Wxw==
X-Proofpoint-ORIG-GUID: NMQNOUmCgLeSTjVs4sx1SZ60QzrBEHsF
X-Proofpoint-GUID: NMQNOUmCgLeSTjVs4sx1SZ60QzrBEHsF
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bc4df cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=YkjW1BJgwhKH7OCeRfUA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110038

On 11/11/26 6:31 PM, Krishna Kurapati wrote:
> QUSB2 Phy is capable of performing BC.1.2 Charger detection by controlling
> the dp/dm lines. On platforms where the PMIC isn't capable of performing
> charger detection, the responsibility is delegated to the phy.
> 
> On Shikra CQM/CQS platforms, the PM4125 relies on QUSB2 Phy to perform
> charger detection. As part of this, the following changes are being done:

[...]

> +static int qusb_phy_notify_charger(struct qusb2_phy *qphy,
> +					enum power_supply_usb_type charger_type)
> +{
> +	union power_supply_propval pval = {0};
> +
> +	if (!qphy->usb_psy) {
> +		qphy->usb_psy = power_supply_get_by_name("pm4125-charger");

Huge "no", this must be conveyed through DT by a phandle reference

Konrad
