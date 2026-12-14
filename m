Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249608;
	b=3Eav/gkh86IiqNQIAHeVeddaIn+CPpsGt5/2PVmyn3Bn1y3/Z/VW+cesWGcMIUcG2OAa
	 UYEV0kEOpXDZ8Z4h2F8VRmgbWT34XrAvAXVggpFA34I4tD2qlPMip/Le5+WdudidoQ5nr
	 50YgX6YsIG38jO/Qg1BCR9O7+/kiPvzJyJM+KS0JznS8SKlxUWMNrgOEuNB9UW2pdMD9L
	 vEsWNE2c53ZH0iipFhmYUegPEVmVyxD6/J/EjMJpk/Fj4A9/MHCGCXeV30fc2wH+HvOh6
	 gL4hf3lktR4LC8bko/sFO7RU64DT0iRQLBYYBBicQpv08SuvllUuYn0Vv1Ze9h/GyuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2ggYnY3fI1xUn04dq+KPPkfBoAjKl2//b987DxxGJl8=;
	b=xpUZ2bssXMohn9W1Hs4kxGqv5soCKz8N4bdQM7s615PXGajrQWpdEqF8/OQJnk2I+PBN
	 KnhWf9jk9I+vqZ266fKw1XVIkbS5dpbcwDmc5AtfoJh8JKHq6ylp8PcIoOKuGdAoQDY2C
	 amBUaBxNvzVjoGxRVXIq7NujEFNW3DkpvT+s7nVp+3ZRhfIZbOOQ7kotGhlqUe115ZHcO
	 +KcrAN7J8tmXVPuKh0kwV2+4fz2FswgBea9NknJtqW1uRGEVN0tSJiaIhezMFRxJztDns
	 Vtn+Hv5NpsAGyNL7odvBMJkvWzDQ0yp5JptKz4+OdQ1Xp2ilL/j3A9ea5v9pCPyBXcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHS+1iFW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QC7ItcZv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58CA606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58CA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHS+1iFW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QC7ItcZv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHoHu2785435
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:59:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2ggYnY3fI1xUn04dq+KPPkfBoAjKl2//b987DxxGJl8=; b=aHS+1iFWQIeKG5vK
	3Gpa6rEcsbJzdGvEjJf8nOl9oLDlqhdwxDzdmpxaFmHT8xTJruId36yipkPbMo7j
	n2oltV+6Wn+Z9gAPiWimTauyEqY734WuqWwM35gD5JM8lRvnhtA8EXXFqrHvP8KF
	80QC/zqp58Uongdw+Ow4H6YEW9x41sex+Kn3dqG9oxDp3z4ZCNLGTggeE1CKFFAS
	2bPSnZYRPNGLYvNmvY085mgC4PZNaVEhRYeYORarWfN2PhKyTgUmexLXkQFuNC3u
	V4xtCTooZGBkIBIxjfgdM7NfAjraZr30T+WpsjJYXU3il05giotcgFz/W1x1VXey
	MWfVgw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gscpt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:59:55 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f5dd405cbso2106001cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797249594; x=1797854394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ggYnY3fI1xUn04dq+KPPkfBoAjKl2//b987DxxGJl8=;
        b=QC7ItcZvPoEdEE/GXIcTB0mMnz4uR+o7+dC56AsVUWuNB4zlV6/pNyMQ9g6Pn4p5Tu
         TwIIwfz144njuexUG1fFidcbP+MB+HGTmwJpgduZUwb6wjhJfTYSiEOlRtGM2MKqYlpT
         GSrlp7NmwHhJQAxTJvGnOfynb3Qt0/KkJ/7b1NA52ukeHwpN6yF0QCiPiknuGtFaIZBv
         HkDkeVrlP+f+VcH1rdNiENGeOotmaQibBM4X+xGgC7bX9LoMpmea/3SMhrz2E/X5xhAf
         P81+2yOBSrtRC4UmGHc1wo4SqZR6uMYVCwERdluZdnZRcb/9ezG3HqOowGGSZ9Dlobjn
         31LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249594; x=1797854394;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ggYnY3fI1xUn04dq+KPPkfBoAjKl2//b987DxxGJl8=;
        b=w0CiVcVHrOod25d4viJlTbz3B2XKQLey0XC814wfqj6sktnj+iOnGgQE4rYCwlzfME
         0kgCALfnFi/wMQ2i7kFZD6AeFQRNia9Z0cWrraYRypcqIdhRwznI176kHxZrMy1omqCw
         sASAWN/SXadS89ThktGfwqdLHqB8wSiVKbcFU4iEVeC0fw/nDELQJ6NxgXtzFtosMMv0
         ekWnWLG7PEd+iQP3La/HRE257gFD2jBiolflldFGuIbgjhUeP2wvOlGkAXcdIQWCzpF4
         FsCsXrh2C90ywNZIcrJoukopF9YdgdLPRdd4/V2eaNrayF9qeIQgIGDqStHI67CyrAMs
         nu2A==
X-Forwarded-Encrypted: i=1; AL+hErHfrRzsCVtdKQ9J1L1BM6FYRuMVBm9zEXyQaGt1onvgtEViamMobURx1NIRsP4TuZqtw1W/JqsdxYqVjz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ygLv1uZa91Tm6gQnNoO3/KRcAa1zIxfnsdAHnpmmVuHc7VfQb
	9xoFwUD+46l1kkvpzlfJBSk0KwT7/UwbTEbAYC/DD93lETGP3bhcmqL1dEKPfIHeG+uP2H15ezt
	S9LLJqQWdSgXJAX7N175Agz/xeJwyt8SwcQ8VT7epw4MXMoTuMLuSYGetYyt/r2qQ/AU=
X-Gm-Gg: AZFdTZdenx1xciKM5ZqZUuy7GPVsGF9FhogJf9AHkKwA30DtPHAmK/0wUdMg6Kfoake
	VCm8AwZiLqD039+wyW26b0gp9cFB9r9rDM6q2Ti/bWl3ndNcy7SqfG4EfhK6ctkGS4rQ9zk80U6
	Fqa6pzOM936oqFCPzRU4TFSAjvpKDOuPd1F2wMjDMUAjmtvbXKlcit9hpaqoHLECjrzQRgo2/Fu
	vLzxjUc3I0nbQY0Gv3w5jLcU9YSdP+0NX3POCDUWbb0rp2hXgop7uzOZSsL0ayethaoPhDyeS4r
	AFwyQjeRnZYyv4UCPZNsR+w5toXvmtGoS+j/2Ejm2SnJlCn+MCE4p1WolIYhyENWyfjKiSYpkzJ
	ftbB7BORDVon6qUcQt7KZ1uM7olvzQrdndKsEpJd3Iki1XaRJAny0Bda0lur003/dJb0sj+8=
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr163575781cf.1.1797249594324;
        Mon, 14 Dec 2026 03:59:54 -0800 (PST)
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr163575341cf.1.1797249593744;
        Mon, 14 Dec 2026 03:59:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3d46sm166108466b.38.2026.12.14.03.59.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:59:53 -0800 (PST)
Message-ID: <7237fbff-3972-4ad4-974e-2ec4352c0d92@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:59:51 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sm7225: Add Samsung Galaxy Tab
 S7 FE LTE
To: vishal.bala.nps@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261111-master-v2-0-5eb864e9f38d@gmail.com>
 <20261111-master-v2-2-5eb864e9f38d@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-master-v2-2-5eb864e9f38d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX2vzl3TVPbvoG
 2HsAp5B5W+SC3u/tiHJxrEcQkEFpsWQZIG8HE3VtLBSBIbAR7KT1tDFgAmR9RFNlDDPWk5aJH8T
 BoaL2mtj9eVFqwEHq0rSZXscoSBiwzaJMDPugX4+x5S0cRtzUjeiC0GCN4lY3vYvghISKCOx2SP
 GA9VBwjAcSYmANElILOA3vQDO/Ydx4jqwwpe1GMTJ4r77vi+T1+IIAvUaxnzWyqB/4HfPaT1lrA
 ABngqWPc9dyeY07yk+AlfkNRX5rSCHvH7CEY3UQ90msrGMeW6FMVHgvrSN7HZkR4+gQhyVqglbq
 hT3peOpDs/O2GVR8KLnKvYHg5gJiSKI3/sWOEcIFtKHtfgoKuTTrh17w5rjuFNa+uusU6M8hOpr
 OYZCCXLF71jrNGu9X0SE4E0zr965ih56HMYEVTJU+FqyDuR/tAR/aIMQXxEmw+tGmMFVeI5O1M1
 sKHxPaN5Yv5FcwxFZEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXwUTgDaj526x9
 LhYoh/nrLnXpwEYo50xOxRmiinGG2JVimos7yNeHSs+73Y+uR1IpLVit5+rlpMXRQZNJaBhwWJD
 anAakUn25c1XT8qZLKSbL7PBUmZQ2eI=
X-Proofpoint-ORIG-GUID: kvawCoc-F42b6Uob1YGa-I04javxe7jC
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fda3b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=olj97xSJsK5LR0VvwXwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: kvawCoc-F42b6Uob1YGa-I04javxe7jC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140047

On 11/11/26 1:24 PM, Vishal Balasubramanian via B4 Relay wrote:
> From: Vishal Balasubramanian <vishal.bala.nps@gmail.com>
> 
> Adds initial support for the Samsung Galaxy Tab S7 FE LTE (SM-T735),
> a tablet based on the Qualcomm Snapdragon 750G (SM7225) SoC.

[...]


> +&usb_1_dwc3 {
> +	maximum-speed = "super-speed";
> +	dr_mode = "otg";
> +};

You shouldn't need either of these properties, please try
removing them and see if there's any regressions

Konrad
