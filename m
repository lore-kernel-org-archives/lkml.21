Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414395;
	b=rjHT420A6aKoqwyrY73s84zRo1j0v+9sno0c/kRWcZ4ezjtMukashwy5iZUdC+wq63Mi
	 BscGWP9NRWCj/NfNC+Lrtsq//Sxt1SESxaijvbDDPG960Lwt7nJUo+5fMbWerFyTLoIDn
	 92XmKDe5aeiJOQeHHx4TbUGMQzIiKU72/K7+iPgp+5KIqpyW0L7K0UqxXm1fLKI7mAcoI
	 AFFQivKV3E19O303dJ6N6sr2OIBs5GIkfx/8nu4csMFXnHiHHmn5KrW6HhfWCYBFK4TzY
	 3o/TcnDkIRr/zGJmzjavyD4pgc2o/5M70uGMl7YvRyBiCU/yP4G4bHzaTJlEfQd7kaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kQEjM+UAWtpL3Bqmw7y8mgogKlGNKDGVkCGvCOW0LNk=;
	b=SBQt8x+g0SQKLX0Bdb/B36Gs8R9GQldW/5qFAXCiKRCaBqZ7C2N9G44Iktc1VUoICUp+
	 rrSPyu8XmaWvnbFdOlMvD4YM6awfsiGFS+3ARNjz1CkOwdBsgcvPzgPDO36CpjVgdhEO/
	 k/WioMZQATtZmebI37XBwbNQUo1KSxCnihMEEHfuJlhRS/eu83Eu2GSMA2cs4M0XOJunp
	 bV85TOnQuJlLSSoQnHD1ZhgLSWUeLaiJMw1i6cqL5viTN8OquvaZKri8IXJnWyvNK1B0D
	 xmhLI6OhhiteSB3tbV9u/jA98dnpcmhrl0CR55lyAfvf6HJkf43KzsWDRz5inaTO4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwuMyzT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn5nSxTb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC4B606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC4B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwuMyzT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn5nSxTb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B9Bm972800
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:46:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kQEjM+UAWtpL3Bqmw7y8mgog
	KlGNKDGVkCGvCOW0LNk=; b=BpwuMyzTogogfFR/BoORhUl9bcHphZPdZqjsRwRp
	67qJUl4pxZBRPWKb/1Zn2xXD4cZGZf8jnWZD7H1VgIOzGrVsVeykpEgY5FbyxnZ4
	ilyUHniFUivndhSMolI0xLwKHm9+0/1Loq67FHWCG3SoXJD2Ex+jApMMW+S4f2HV
	sf5smY0uLinE0deHeGWz2sTuB3lwGnjiy3J1Da8kvofIY3ezXjJfDO8z3qQvc903
	zGsbeZDwpazZrNbT2UvtWsVF+ZPtRKZYk/ltoKjNzUaaXsQNfbSmSqtVg1umVhgI
	cQ/4JHuhccZmkDfDKcuWQPqa8gGUTATRz/5xqtPyW3MYEg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvk3mw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:46:33 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so2957541eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414392; x=1798019192; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kQEjM+UAWtpL3Bqmw7y8mgogKlGNKDGVkCGvCOW0LNk=;
        b=Yn5nSxTbha5lZZQm04hTNdUxSlEtTE7AkHS34iJZ7qCQ+xSG+5ClHQJgIrJs6qkRfk
         1eHGwL8tZKTB4Rya7J/Pfdsnu8OMnt+dAMkUHF43cuDYeHS2QInkMVSev9P1WcLdo1dA
         UIVrYSntqV9XVYZmcQAABNIyM8w5NUNyvlSxw2oAbwP+a2M8BtVgZKKVcYXd4szjSVs4
         AqYaeaLfNeFUXY635qSIootnF64bxOl1PsH5bhf9rhly6MnmR34eMKzI8ktxNaqp1JPZ
         vD9FHJ7FVmJ5Hsr95xy+UUnWZWkNgYu6wh1Aed8H1aU4saGzzGtUvTVCGoR4pnVK2pXO
         xt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414392; x=1798019192;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kQEjM+UAWtpL3Bqmw7y8mgogKlGNKDGVkCGvCOW0LNk=;
        b=D9C5QwjuM/rQga60A06UsL7mOJFsrfydVnptO9+u9homFvyQA+5+M6bumbWayuERzc
         w5zDxry/1UhV3ZlA2/+VWQOS1r8ri8lwCJXJl7BZK2ugrb9fOSig6prgx0QEakOQPVuI
         m7Y57Ec3GLRcccXphhGCclC7DOlfhbAco8qzanFv/aQuyLzS+f7Ys4hM9Cf4CZ2lXISj
         p+NIvvBnyFQtoFBLu/Ia+WWdnMAgoysiYqpBS/Z5QmR6NgPYkfAWC/jN6rzlTpHPBFqx
         NRUBwTuFCYVC+d4VsA1ZT4h/5Izx3X7ZQ+yxGJ8gElnqU4WDracKiNV5/AJJtFOIgaE7
         OwQA==
X-Forwarded-Encrypted: i=1; AL+hErFo2uTF5DtJNPgnG7qXiIadk+qhztwGFUcoP5JmrZATlIUOoGC8O8NDrTfC6M4JDFo3AjdcCGR2eWG/66o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6zkcP2dLjVBQ0vXOMzIAe/g01y2py5pXMEKM+BwFtpKaU9BIj
	E9/CZLCwUfB6rdqKtXIIplTnVgOtums4I7zvXFqQD46UE6Bbj9UMeQhp+1ana0Q9B22gxxqqpfD
	/CbWcModrtYPvIhP/nGAuhwYnS/FKwdE++YHcr/SKszR0ov/uS0J7m930WkfScNCElcckxXYZpr
	U=
X-Gm-Gg: AZFdTZdXNeeT8ja2CFWqwlMt/aaHqK1RC5oKMwU8NWa9qQxKHpMVMmCbYQ7qWc2fOCi
	9b2BW6sHYq4+4d7FyALT9PJFYwIEcv7MyTX/R2u1tuvJOGpIwlhNSilxgDySgCBDFZyOdJqc+sQ
	Gz+kbCZ1crNL8HdxB54yTSe7mppM2KLLZNkW/KhHuq5q0FPanvDx13XJ3KtxYUs4bocdRJFp7Ws
	DiBNS/es6l5Sj/SJ9HYKGCZCE+QoiurUDn4tTj6IZPE8XPcKsplxypmpH1cy4BcIxzml2upORVw
	/j4RP5VwLs8svVLKrzUbZ/mz/5xAmHz5+b1aMhIaf7M/M2j0zH4ewZzmWbJcWt1ExrDSdVYyCjO
	DI2mKCvk/xIAb48N6MtMpsg+kyU3ZsjeGNZIKFYTTzp/4Xdb8V49thZJ6mmSMM227re0JVl15kd
	DzeZoz3g9McT1h5NK80LbFUBhpEQ==
X-Received: by 2002:a05:693c:3946:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a575faf7amr2175278eec.5.1797414392305;
        Wed, 16 Dec 2026 01:46:32 -0800 (PST)
X-Received: by 2002:a05:693c:3946:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a575faf7amr2175239eec.5.1797414391589;
        Wed, 16 Dec 2026 01:46:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm12612452eec.8.2026.12.16.01.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:46:31 -0800 (PST)
Date: Wed, 16 Dec 2026 17:46:25 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayJd8SiM5PAphygc@QCOM-aGQu4IUr3Y>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX5fud7eBRnR/z
 MN2pLTCaz0y0/9/hjKdY78z1FYoGQMPW8NlZQvL71Gs7Uxqb4q4ZmIblZIyENtIq22FHlidj1Di
 r4eJASQN5SVJjciDycMQZIwKkFFEAAk=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b225df9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=rKi9Iee3dQRUCa_ArbUA:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: Re3FAS61mgJJHRFVoJdYTd95wkQmz1ih
X-Proofpoint-GUID: Re3FAS61mgJJHRFVoJdYTd95wkQmz1ih
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXxfCOr1AQ86vJ
 N7kEYmYo4/psQEetfZnPDhbvrK3zTuPgzXWUGql732kx3RYW1BaXImo/pjUZwAJan98n+DjJQxo
 S8g4zQF7yA8flrvrVQ2hoGhyUKCPM5IZqkeTA/aFmq46TsGrU8WkwefnOxskTySXFAYW5avBz/4
 GYy0hjnX0XZGCHKES2kQcYD+jsXDbJkqdprYPO2wR+EdupiiIyN5eXGKA8/k0AbOBSDTbYCWNLj
 EF8cGXd+BMDVAMZRdu4BYn/a+KfMNv2YIlXMpzQe+E3q+XPitVLIjl8L/Ul1Uk8RXeJgzF6B4VT
 1PjwdeuipkOTrKsnyp1IbDJsSNDA3+bcgI1hyCfeOlYKXuS7wyxl95JAh/qRxEDm4eQ0Q+crBn7
 RTjylhkpnIEJzyOOl67kQPRoYIsQzyFF/c+5ZfZY3yNJ23AgMO8nGaEqGXh062mlSf3UnOLY6kr
 Q0luEy4m/4ttMc48Lxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160038

On Fri, Dec 11, 2026 at 12:48:18PM +0100, Konrad Dybcio wrote:
> On 12/11/26 8:43 AM, Shawn Guo wrote:
> > Nord lite SKUs, with code "AD" such as QAM8797P-AD and IQ10800MD-AD,
> > have NSP2/3 fused off. Booting them with the full feature DTB results
> > in crashes when the kernel tries to bring up the fused-off remoteprocs
> > and the NSP2/3 CoreSight nodes.
> 
> Is there a QFPROM fuse we can read and deduce the state?

We do not want to deduce the state in kernel, do we?  Kernel should boot
with a DTB that describes the SoC correctly.

Shawn
