Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302589;
	b=xYRPxcyX7wfNUZvLt8zr/dPnoYrrm9tzHkPDRSHNN0Eo9RGv/wYaCNfLBS53Z7LyPJjI
	 u3LwN8G/uSbQFf87aJzH+xc+umS8mkFZieyKhf3NMNfG0RaVf2uWodCGjUNn4ffZnKifT
	 G3eB8WdAHYudlyxIEH/9GapVLUa3hv+EduVbbgmZ9hQaKSo2EC/Lz5XJyt8Em5Khl3L2v
	 8C0nZQREN2h0ehWdvv0E+DHd6Ostc9WBWZknXxH6DlpVcYt2VURF+easkGkBp/Wz/P5O9
	 /ygjp7d8Z8D7Jd4xveSnAQx8RuBrR36gXk7HlxF+Hc+7p2cXh7QFs6SYN00cG+NVrFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=;
	b=smc5OzwkqCVZ6Q/IKBmeYKjAC4mha8UheTjEzaT3vNhtYbFWSE8zDWuSrRDQdOnjKBaX
	 V7/UN37bUXizkhWC4w6eiRBaARJ3DoOATqN/pA1BLKyWFGxFVYFwMBBFyS+BjO523Om3H
	 7frwP7KBCzoS2n5c2WKyGMs1QlJSj3l5W+4ya3fGVWfZFSZGNZeO5+v0i3M219Yxy1GhF
	 f5lNjwbygHQUEiXM9rNNJrTW5Fk6rQc7PXAC7/o5FG2/IrGQHorYgZqxypnm1EYpMOrsY
	 ggC9BMepMJkqsiRDA/iuhn6oTj1Ppazs93qpAkOwyeJS1DUYPIvk/Uc335aqNfPZtYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkyHF8vm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j93atkQx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38B3606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D38B3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkyHF8vm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j93atkQx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGFqe3707394
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:56:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=; b=XkyHF8vmWaXa4JHI
	X5qevXWDkOsZmKMoD2MB1/1nLCNX3KyxeIy+4d7hiR9aPQC0z3WmegIPvKo1m0fX
	Flkjyy/VZ3fpCRZuCdNUrKXVeS5RI1NjuTpgVr4hv3qx+wVlTrqBjPCi+RE95eGs
	2geY2Vl6iE2hbuQza2Dsuh2lMlzMURDuKTAdEUx6wd4QQafU1gG3+t0OMQlfYAcx
	4NWHkh7muK7oxNq9ncIuYQ+fB17wd/ePsORDeoz9B+/xFTVqC47gdZiORp9V1QuF
	ReAgsnGxNz/wkdtxI46jp0NHf7LLfO8JR933Modx14XRkODnI9QYH+WLGW0PCte8
	MvPi2Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rw5f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:56:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496156f74fso187323685a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302587; x=1796907387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=;
        b=j93atkQx6PE473/qdWVKubx+6LovEHh9Vo2+Y6phSL2JmKPsK5n/vXkzu03bVgIg4R
         4nTWfr8ibfs6uBk6Gq572hW4175+pFr6amGL+chVxkPcrqHmMwWrkdmY13LfYmH9AOvG
         axhFeTMsr8sfDRxOdlu2w3ZuzERsRILshQbKuQB14+tINon/N19EAyAT/lFlwnf5kwyv
         Q0P1ZIOLfzA2PmZAZUPXjYMVMJhlNTwWG6OppPrs9qjaqdPhgZyjbUvwszK+j0XT7qMy
         bcRJWlcD/2yqj5NlfJEJpQTx/ymf1HdqOD9BHmLQK5HeY3NFpF1dp57R0qPZRiGF7TW0
         oP8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302587; x=1796907387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=;
        b=1ivN+uIcxKo9O0SVKlz+da57RCJYoRrvUYgBlrucxjS9RelBDb4edRo2YJIu60uypo
         RLBM6cWFBGFyVPps56UCmP4IA6gjKEBUeZszAdXStIH1Mx8yyF4rV0IRlEAMlWiJUs7e
         dXAnHqw9vxB6EhXwOadTU7VrAkF3x3sg4fxl91eDa89prlGcXUcVjQ46KvQxP8KZ5f03
         64XpGtGVkfgm9G2K3NOskykY/Kwd9FC7pmJeIleJwUzP6IJSl+UAO2z+Q2VvhKdr6dtk
         CWelYV8TSgiHJno/Bikz9niVhOd/f+TKhaLZauVAN5VzxkJuZ0KHvwEi5dVKzWuaB/Ft
         mJ9w==
X-Forwarded-Encrypted: i=1; AL+hErFoXWt5ur0LAoNxJizPXitV7X1ev5VJsZvV7RCdd5L41phCEkw71lKsfIG2CkWBy2IG7pQD6G4BDOmKgiw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SHg/ulxp9Hx+PFDbLj+athVi4jajoVheY1E2JKSFOwgdlk9rM
	TMavEGc2NYtmzA4g/JPrVpayNYilhBfTmhT44DKU3Gsjhbl4fFt0x0dgxuhoCrmGmZBW1ylcNNk
	NrKNZJQ1rCsPxE9RCp9MvLRX1qHj0ielFsvPjzNKPXFZj8an+8KTfrDho91uuhdE+CAg=
X-Gm-Gg: AZFdTZfwzjRFPql3T3j/LeP3SGUdGi52qQB6hsgwxqumfX9YkPsK9zG/XIAuLW78TDG
	kqAgf7Gtlzx66G/CgWRyuGqkYo8wDGQO0JZ2Q87RtVx6/8GWxWKAsoC18DdsBiDrWxZlgIbLh4h
	I2BkldNxtv9tt/79DPWOA2pqVxUmZPyPBPou6WBe6Jg4ndt1aF8S8oVMtE018w2OC8cdNntmk22
	vyl7HnUnmQgHv2OihBzK82pGNGcx0QpO5LZkClwXGWK0cF/aP+/yv91C5fHL202NQH1REyq9nc8
	DzGMX1LhEuCpoO2RdjqUegQf8gXirGkaFImvN5p07mXUUS17yj3l5eCsAp+6sRF8MaA2jfS4wIL
	VL79e/VismPWgOK5PwX3Bshs+PRq2r14FGhTzGJ9/O6wRPvYDp5A8Fx8OZqVpz5fCpgRApg==
X-Received: by 2002:a05:620a:4728:b0:949:436e:45f1 with SMTP id af79cd13be357-94a74197409mr362855485a.0.1796302586931;
        Thu, 03 Dec 2026 04:56:26 -0800 (PST)
X-Received: by 2002:a05:620a:4728:b0:949:436e:45f1 with SMTP id af79cd13be357-94a74197409mr362849885a.0.1796302586429;
        Thu, 03 Dec 2026 04:56:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8d0dbsm1464941766b.31.2026.12.03.04.56.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:56:25 -0800 (PST)
Message-ID: <40596762-0304-488f-b7bd-8efccdab527d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:56:23 +0100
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
Subject: Re: [PATCH v3 1/3] soc: qcom: Add pmic-gio GIO framework driver
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MAF_kBW0QZXemMJSux6hptKgJIriyU6U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX8V5H1h/PoGIx
 +kI7HBRBljqHoRNagH5ItS4gSd2gWRNO3HQ+hgVcGflQ41R1RIMmRYti0VMDeLgEPqsQqygHT4i
 n7RGFGDjZudX16yxEDGa+Kd3u8guZSqN0UHy6mQQhVKsLX+4VjAjbwYnen6jvJw2mQPgSRx4gEk
 2/KtSgtDYlCGUaDTmN+LUAh74KkgXITj6bKxMjVV8OrvGRwi9OUnRwTLKu04FDS4TS0woLqiQK+
 FTBpO40UbqsdMaKnW94+HzsFJPT5jUXDPVs7wYgAycwKl59uY5j9cJT4unUrR4oThJCY8KA2UH/
 U0Vm/4fm7/fgtXQTSzoR2gCnjYCkytYt5tK1umuPr3KY9Py+RWXiMEqzo6mroNbqVSqt5Gjj8Ej
 fwqRtWE+03QWFnbih/9mtL6H6qxlG5mZt+lPVi5TWqLuw7oDBUMjtZC2ejMm4+xsOPRY2nyS4Ns
 4yZWRU6aDCknRqiHdaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX2l865S9MjWLF
 D1wgZXzho6Tyfygfb9Nf6DudZyVF0hyS/6gUFFLVoizezhJ/2DVaHCaUCQZX6LPIUbmtDsmbC/w
 +x6vfQz6NVFImpABDcDuAQhBk1Quv30=
X-Proofpoint-ORIG-GUID: MAF_kBW0QZXemMJSux6hptKgJIriyU6U
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b1166fb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=HUBsdQqwCrYbS5pXLCAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030051

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> Qualcomm SoCCP battery-management firmware on Glymur platform
> introduces a new interface which is called General I/O (GIO).
> It exposes functions through fixed-size register blocks grouped
> into virtual peripherals such as core, battery, USB-C, service,
> settings, debug, and OEM, etc. The data blocks must be accessed
> using block-aligned transactions. It also generates alert
> notifications which could be identified by a pair of peripheral
> and alert ID.
> 
> Add a transport-agnostic PMIC GIO framework that validates register
> accesses against the common GIO register definitions, and exposes the
> firmware register space through regmap using transport-provided read
> and write operations. The framework tracks transport availability
> and notify consumers when its state changes, and route alerts through
> a virtual IRQ domain while retaining their payload data. It also
> provides a group of managed helpers for registering GIO transports,
> state notifiers, IRQ mappings, and auxiliary consumer devices required
> by the transport and the consumer drivers.
> 
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---
[...]


> +struct pmic_gio_irq_chip_data {
> +	const struct pmic_gio_irq_chip	*chip;

Nit: odd tab


Konrad
