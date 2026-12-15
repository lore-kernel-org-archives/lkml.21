Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332171;
	b=N5Vq/SMrXiN4himnreYjV9cJ42D32LVoO76Mosg81Ep/xj5NB7H4wh9oluwwOsk71FbT
	 NfRZnx3ewS0UdQITCgrvDAhSrdlnRSZo79ZaOv49jmJAS0YVT91cuXMMFVEqf9WvBRyZQ
	 3CRW8wm9+UuBSZlcYkOpSA9eR96eaYj6WEqzuhXrwdoqNNWyrF8Xgub+abqpCD5MsmXhs
	 11vfiRrw7gZrdueRQDX7pH63Ogb5bgePFFSlTks1vnemXYjDOA2fLN9QARbvWmuS4Q0DT
	 2QWqDuwga345inD5mRdXZlzNZzXX7EXo8hSHbHMjT6+AxU0Er6VH+kRbaWcim2+1QqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332171;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
	b=nxQiTh8YiOngOEIqH7krgdxCvnaPyzrf45nYs2qehN3Mtqhjga6L7Mn8M4ksBYwqh+PG
	 pB6HdJHNIWBqYK4yfNqsz/IwfCpd62boxYYPP3v05czsjQdtH+RkmEa6W5H0K/ZhqaaiB
	 UruNALhxbNtUjtGMg9JcD9xW2MhuTq9he+fTesGaftQQsm22CaRBFaKeNrMd5fzB/NtBN
	 A6Se14J6/QPFDY6yE3l3HxwthB9TO1FM4tlT4dDSynAfQkIfNSPP2YNNFaASDlbN05sIh
	 Iyw/fNHgY2LtsmGGXJjSIoMaMrnkCfPLyQ3EjUl8JTNkXy1U3U12kFZ8R+h3/zSp5cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pqX+odEM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7VgWnJU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F83606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F83606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pqX+odEM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7VgWnJU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAIKm14029583
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=; b=pqX+odEMewbFhP4o
	uD7NXmEt/5SBgDR/JkJOa2Jl709JPhS8FRLNX18/JreQU3cF4fd25v/pp7yoqN5y
	2dYPN9ZTxJnJPOzaEFdCBoyPd2trtHxEelDyDOa+9xGXwfh5sdqJ+o9ia78lrTcB
	5mTOhhY/QNInMuHMmK8/HV+UfDCjiCVrnLIZWmaTK9wgNobpJEfMbyugnIgUJC3n
	0c7WE+BF3RCl0vfl1NMpwBzzaGtJzZsCcIqsI81H11NvnZT2R1oG7QuMAWBjK3fD
	e7WiPPE9ZXQ0aqcU4Xqgem06Q8UKuz9H80D/T4e3HJbjgaf0TeAJkI2prFOtOK7v
	skxtlQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09cu7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c4b74fe36so10146285a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332169; x=1797936969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
        b=C7VgWnJUhjcY/FyGWk3yvDh3/c6Ktv83KvQf8SJx1I1TVMAs4wj3qJYOUEY0qxosuF
         bFbS+86uIIE/p+Cjfndmssnh7DBUFglIM7xOiRObS+X9PT6Lf8ZnwtGxhyLD1SII/aM2
         A2SEV3mcWzyIbctrFZxoh/Soo84IIegkmuzbfLaQNdJNogp/jkxeAfJCkY2cj36BUS1b
         q9SUxs+O2MLO3WKs9LG22MN/iulO9MpoJ9lltDtYK9hxFRpLB/nw/x6Gkni1LKTDoXep
         z+CzRLgL6TqvuFPPAJyasmd7PE+z5q+naZTugPKS8Rs5xZPvGmNvJC6dnHRoa7zrH1U8
         KLjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332169; x=1797936969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
        b=LuBTd8FBG+yn36Qw8KSgeaL2RB43ySZxAXamCbhxtJEL/D/eTun5XHA4GNJMNL4EPP
         PYVn3lQdg9xWX7KnojRIt8ufIYqg/vMm6bxVTglw+kNBIdNuzqGy66JAp7smf43Gd5zd
         /7Wfg9F+bc6HziFaOQol9QPl030fyesJydV9CVeNb69Xb5E3RHNJUKxhcIh+1AXL+VrY
         35NyhdT2zXmr8HlJPQnIpgCIkeQi4ajfNh1yf1yxzrxemWRSKooi9+SVapyfvKRboXGN
         SQMvOG2zUKb7cY7T1FK/MaDSBE94KR885X6os1gB/knYjN85xGb0dZH7cc1iAK8yzB25
         3mMg==
X-Forwarded-Encrypted: i=1; AL+hErFyu6dFHwyDpI8YHd5DC6kxGsxiudL3C8aG35petcHl2rA1nxEWfAirbJHRlegKb7ktxePdbeA3n6yAJqE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9j9+Yc6tkfh/GesMVPtytjZaPiI0PWKRQW60G59MkEjtOdP1ui
	FPhUFHPQZFZHf1axsdmmH+Yx6VjkSCtyDQl7Qwn60suDfxFjeg13QLVGKoWX2rQYOvWD+jumG7S
	iO+qVtdak7pu97vh0Jts1J5KjGb01RQ5s/b6yu19mNuptF1jJtBoldb/dI8AhEl5s69M=
X-Gm-Gg: AZFdTZd92i+U2EmFJdusVm5jf57EQiwFjKfXNr5fXvHXaLkbrHvjPZ87pzm9LaKq3BC
	ukvjTnxI+DnuMxfcSVmiqWx9Sdh4d1wlk7JoFVOxuAcjB+jPtZ4ry20sODsBoiU3hvqtmo4CFnZ
	QGcyHbayDJXF1N0A8llCIknr29l+fNbqltXaZ3hL9hPA9LKqgxnQarw3gAPVG0QTPclTwTGuOuE
	hhR3QUvKQyADQV0LW6Hq3kpbQ/7iSiRNhpL4Vz39eoSLzLvktAf3lz2Q7vOqDKogyzXh2uAJWSA
	ZvtrkPZ5EliZJtfl9nDwIQFLErt4hFs5fHhnSFQ+mT7Epocg6lWvbW026V09jyFtT8Jeb+ydpIx
	EIanJYm/uJchbnKg/X3lb3D5XFxXggGK62IPQ1jbVu7MkMtxFHfTxvK7Xap6X5psWJXhr/qo=
X-Received: by 2002:a05:620a:2e3:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94aef1bfbd3mr2249344285a.1.1797332169083;
        Tue, 15 Dec 2026 02:56:09 -0800 (PST)
X-Received: by 2002:a05:620a:2e3:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94aef1bfbd3mr2249342485a.1.1797332168692;
        Tue, 15 Dec 2026 02:56:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28470sm557320a12.19.2026.12.15.02.56.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:56:07 -0800 (PST)
Message-ID: <a2a1279e-9ee3-439c-860d-8d46d3596342@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:56:05 +0100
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
Subject: Re: [PATCH v5 1/3] arm64: dts: qcom: talos: add ethernet controller
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX2T4MLubELAii
 JurcE0XYrOuHpW6BlDZuYlKQtIpnyQJmXj6EiNclTpKHznrnQ8VWC22fBDkQGhdh/gR+f2Ni8Jx
 0BtMNCLT1FNpJfh2OPwDe99txrdzIpgihHMPCDxUA4OW9GsCZE9RYPxbe/y8YXbjJeDWlKGlJ6a
 eQTGnV1/dgAxesLp1RD6lIUIkcV+qjTh3cz77Ede6NnSByJwWM6rPQVwtIpHKc5GXHAdRIB907t
 kVx1Uh66uHx0FCwlB/729YJ57F/OK55ajAOCY8z0/YwvqYUVqzQy1N1QO64OneLUf+CHwQ70YCS
 c4JRSx2Tplg+sUt5R9HfUX3L9+4ba6N+pUSCk0hiFo66yIRBoC0+wOc7aiKOQU951E9fJvXrXEG
 e4UKIncm4L3xGuyV9TpuVYXbXmsgZ4mC3Y6EGnjDaTldeT9VBt/LnJoExzdbTTT5zF0eqTrHme0
 I90Qh9/7zB+JrHaIFbQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b211cca cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=EuTBLmSbXJQZNHQ0zrEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfXwb7pjRYLvLlZ
 NBy41utGdNC9+n5M+7fzApfCkpMRmaj2kRFUr1JY0CUsQXFIALQgBjFWsrHqqnBwssfpUaGZoYs
 zB0YaiF29zWY1aZqxNxVek7npQieFZ4=
X-Proofpoint-ORIG-GUID: GolCmzIYBGv3TeAHVcY47HbpTEYH-bvV
X-Proofpoint-GUID: GolCmzIYBGv3TeAHVcY47HbpTEYH-bvV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150043

On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Add the Ethernet controller node for the Talos SoC, along with its RGMII
> pin configuration.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v4:
>  - Rebased onto talos.dtsi.
>  - Moved over the common pinctrl and MTL queue setup to talos.dtsi.
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
