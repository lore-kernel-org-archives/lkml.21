Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333392;
	b=Agiya7Gwi4+Q0qGZVIw3pc5mStUfy8a1YgiuUwbKA9pUHCziWE/4tE6pUIqrb5FjhSO3
	 6oYoZyYnmYLEoVEO8Ltg02LN9nCeY7x4bsJS87oKVc7va81vgGi36ShaNbS930xrUncsR
	 q4LRy0yG1LTc/cze0zJ2VI/oQIWj8gombu9OBrxI2FPhn17ywlgdrgQnWnwnzSBNWif3K
	 vGX064yuFIu0nzEF+L5MZD96r/FqDGweYYvx7/BnF7Ixd1Fyw1W2YrYOWD995jvm+OTzM
	 a3ptN9O52WFvdjAvhE1lYFuk3oRPtDg47ebddDYdZRsrvbNyQkNif9XhTaxT0zeyaAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fa+Zbl6n0XGJwQK9SLas6ROovAoBBC2WNJ6wudsnhg0=;
	b=pkF/NOtEHZLoVnVw/d2Q2q6EdmGuhclddhtySBIU7O8TVg6vRHzv7q4z206++bKPAz7+
	 bhHU30f2k04ludcC+Dyggtd7lkO8MwGYZ06FzlWr9p4VhjfA+MjgBALzOAN2xpctyRwQA
	 bGC3D3jzlzw2quojZ83f7RhWTcWNld6Fsr2vnlpqZTQu2mE6cj8iQIZctONKVE0bZfq2p
	 XNn7cEN+Fv6HkygzyvNIrHorm1GpD07uOWhfrILJxELEY81DgTZgZ6aRS+IUtXb+IegFp
	 FWVAVrrxr6e3803aasnuexcnxg+qOrF7ZCfaAnHkYD3GQxLJMZ1EgmqADT+m63ENy8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKFEg+Hk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIHmy+9L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95644606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95644606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKFEg+Hk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIHmy+9L
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9889n2763030
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:16:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fa+Zbl6n0XGJwQK9SLas6ROovAoBBC2WNJ6wudsnhg0=; b=NKFEg+Hkq1fLIrVl
	HLDwgG8tI0Q7YD9R9GAKnz7LANP9kKVnDo5+uabYtnQu0gtyYAyqqxBa4o0jfwq+
	yLiDHb1sVr5YrEOJOAnS7ahvwhcqRrwAQ9t1kL8gN/bfiH+oxM/w+jcS0TvbN38T
	ZxPUjeqrpLD6ZjUxExMUQNhLSgw19FGgL0is7RSKdin1btFOcvYW9tT2a1BYjAbz
	5DWaGkKloh5IvwUDXPXMhiGW9UmT28kZck9zgew+FK+JpFv13TkLv9PvgCPbnRZ1
	Dg+skdSHmQhJFm4duJE0xpVDwf3jZ3dcBYR1qpFsTDpqUKbLwvEI1ticIq7M5ywI
	lGFkzw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sb14j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:16:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso5318385a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333390; x=1797938190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fa+Zbl6n0XGJwQK9SLas6ROovAoBBC2WNJ6wudsnhg0=;
        b=SIHmy+9LQuwBXA2wRTO5Jl52muaeJw4Dh1UC30jOwQuL/4RPqQDvPRn4kQdzqE8lXJ
         jWNtTKQgyXBy1VuvIS5FFrjkIrF21unWqc4bgcQbjihoz/p0e3yV0AyM5HLXwzG8jYr7
         gDBZAA+D4s8pd2LAM8KmlvqC6Q+zbh9H+72o/Dr/LCm3rlWl1zQh/qpMPM0DdTW3XCdc
         3UCsQCQUftQ291j5PskolKACKCORQXH+Xj1XWoMNcaQ/W6/RnXlzLBy7JO/NRJ6TUiId
         TwMJkro3DzPguXv9PTgRkQyLZq/bSAzkH7I5fh/V28jTMakJrJzya2yZHbgBG7bFQUo5
         yobw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333390; x=1797938190;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa+Zbl6n0XGJwQK9SLas6ROovAoBBC2WNJ6wudsnhg0=;
        b=ylZvVo7pD2mrNWfnF1np6w3/xucHGyDBZ3Oci8lkQQ/pIzQxXAbvqMoMW9/Uq8oRVB
         BOWa5eQHeN3rcR1fXviSWor8F3mrFNa+IeGB88xp+a8bx7d5Yz8jVu3IRyEG/9l9NgF+
         klXyx47O0UlgbwU7noUNuTEMdzEmTMkxZa/EPDJ2zYqyt02rCVGGTI3zYM0038zfpt4r
         s107X0u4spSIgK7rsY6+TqSxBFr1K+QFvCXXlD54zsmDlhK7zajdXCGAyQ64BWituInE
         oOLtcYGuJqB3uINEMcFASpIBlSqDS/vE2P1h/WMcAyJdR/40nKaNQX1odPiXoQ+jNn06
         9wiw==
X-Forwarded-Encrypted: i=1; AL+hErFuNMiICsZydhzXuaSWRByEmkpFxOkvuUX/xHEbip5PSRonjPPlpqvzXaSnVvpqasoNaClKtXKxPNLJMJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxitSybHdOUjTZ6rwMq8TzAP52YJ9OGYHAqt5b/s7DPnM1zdLX
	Wenhu9E8aH8BPRoTBQ8YHqnSxTBDLjNPer0puxoYdv+3RH8qT09vVt0HTLFjYzAcxkbfi2T4DCe
	VeboHiosb7R/+xa8JXCAYX6qQtEZapGQYdzmF84OUx6cMcLWkZ/cyDJCtkFvYRRswJfM=
X-Gm-Gg: AZFdTZf/5wNQNBQvDqIw3MXUFWkxwV2uKj+OWE4eTMZdoDXJ4sCkBsbXLSZoVCuP+m4
	iriI0EEsO9REv76C4u4n/Z3OPNstoG7NOcEvYZOezKFMorEeBg69i4DNa3zi5S36wbImpVcnfMJ
	MJzzWMTetn0uZT4exy/I6SEV2K+TACEPrO8gq+V4+lBDjvmcLWfoWcwQq8qiFI+FswfKmEt98jR
	gNeVeHYmSzoXsGeQySaijm0XyhmqSUf0DNzFWnSEDK0IdDC4lWRthLbYtWhjW61Kx3oNXDVfIsD
	Smmws7XM9CA9VXlZddpeqlquEqLD8Izd+14iQVcUfhXmkgNlhTSmi/S1FXVqqEWc8JwTME1UX/l
	Ix1YLV7hqAK1RMQ+a5ZEjC7sVyiflLSRck4kGkDlravPBmKo2hU8nvU/tIqklSwgEvlfL61w=
X-Received: by 2002:a05:620a:a8d6:20b0:949:6e6a:e85c with SMTP id af79cd13be357-94caea3b95bmr287756285a.4.1797333389984;
        Tue, 15 Dec 2026 03:16:29 -0800 (PST)
X-Received: by 2002:a05:620a:a8d6:20b0:949:6e6a:e85c with SMTP id af79cd13be357-94caea3b95bmr287752085a.4.1797333389390;
        Tue, 15 Dec 2026 03:16:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f4ddsm558521a12.24.2026.12.15.03.16.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:16:27 -0800 (PST)
Message-ID: <dc58e2bc-e870-47d6-9602-2180ae4f4dd8@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:16:25 +0100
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
Subject: Re: [PATCH] mailbox: qcom-ipcc: free IRQ before removing its domain
To: Lingfei Cheng <chenglingfei@foxmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
References: <tencent_93A64591B06178F8E2B27F582059C0187409@qq.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <tencent_93A64591B06178F8E2B27F582059C0187409@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX5P2T4zQr5Itd
 OtElu31TBQ5jgJF61bTQ9NHdBmPNHnwTq7hYsAnK4seerPmpiVbDJW3V8eE/A3xMOew0jQhymfD
 OXcFd7ic+uDRpFVcxDngFR3KrS6AAnA=
X-Proofpoint-GUID: ov8L9Rat8vGTeMdzalB_pRkt4ujTdxqb
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21218e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=u2q5DmLJ93ARAzlZc10A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: ov8L9Rat8vGTeMdzalB_pRkt4ujTdxqb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfXxLk6bxYlvGzD
 VyOeWAtF309fafJpWsW4+mgcG6HV6XKGgns+Fl8UgEC4jCOWUTYF/ztHQUUulQUYNN+yaTeFecL
 Ve07UgBkVNMc2GgHVWJtoVbgvtkDNFRaijkXSrjC9seY2MnoRq5aa29DVgNHabtnTbdbV/MdyCw
 cX53YjHBxTTignrLonxJnTGzDks2Uh6VIAhC0DTIsin0oPjq9g3B/dAXIODEXJWDcJP/GMI6W13
 9BiHsovZv5BSMbl6YxG43OiPYyX1apZUVxDPram0wDpFh+QUit0HEq0YexbTQM8h3Ke0IxnX35T
 DrKGwaIKrZqDJvtCucvjZkF0iys26+uY+IMRgQhVPqK/6Rt2BAzhzpRVYcL/thqFb9lizuG3cnv
 DQcWY1iKC/wawsw9QGx6WxAt3XRQbrMsjvG8eCoU2WO3WXXWYeZVBFi3ES1zVszUD0ugVROM/1o
 FTbFd52fK5HfNegUXzg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044

On 12/12/26 5:06 AM, Lingfei Cheng wrote:
> qcom_ipcc_remove() removes the IRQ domain while the summary IRQ is still
> registered. Since the driver uses devm_request_irq(), devres releases
> the IRQ only after the driver's remove callback returns.
> 
> In the meantime, qcom_ipcc_irq_fn() can pass the stale ipcc->irq_domain
> pointer to irq_find_mapping(). This leads to a use-after-free when
> __irq_resolve_mapping() reads domain->revmap_size. The device lock held
> during removal does not protect this access because the IRQ handler does
> not take it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
