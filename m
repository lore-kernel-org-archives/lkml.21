Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810423;
	b=yURUn6IEvToV6v6l2vlBKqNKmB8cyo2n6coozbrmeP4DRxuQe+g7OFmoQvPz3Ps3KSoG
	 w2Xo4reHBB2z1Yf9ji+ooUDl2kl8jSLUswHlhx0YnbhAFOpUCTswan4Eg9xNlkL065f8H
	 ymJyp9p0svL69q9xC8CZHjLZf1ea4/ELUx1hIjUyP9qMQ5eLZdBVHCU4OhJVMkspC4wmm
	 jDYKebKSf4/Kf8mMXf2ktWQL+OlFIwH5b3iDvTGgn6+bD7LaYaxE4F8T9qANwsJMUVrO0
	 48Kt1eQ3j7oCrACn7wMtiNeH0tDEkRUa/ZY981oVYQMD5UmTwXxu8XrSNLjUdg3CPIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810423;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=;
	b=Ba1ePnwKUiuEK8iDrRPifM5T6g5UB//MQffpUJzc5LNnUMMs+baORc8x8E+PbA+y9mNH
	 cPbPtV6H1QAJVaX9SDTTSTtl2pOdoiYZHG4eNJJNye4V73wVyf5mWqIVobyydLeqVvzcq
	 iIIh9HEjXzSVohk6Ebcvj0W8+BTIYf8lmATdxyTMZ9zSz64BLgjS2Gheg8xfZflLDwZy2
	 J/R6Sp1r3Hap2RCa3NEf3gtbAelj4zNVADLBPqg7NdkxaEYaiDx3e28QnVAfvqvI0gY32
	 xETyBJcO0y5Q9TkI/dPW4o6yMfW0pJcz7sQE4Y1xsL/eo92zck25HJOlEIYPaxFpQ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mrnFtlId;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqsAJ9vI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF42606A690
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF42606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mrnFtlId;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqsAJ9vI
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aKZb568928
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=; b=mrnFtlIdm7piCIKt
	JldaheQNXHWpoY5EEeoW52CgxM+EGhNJzJpoKvSlq7Jb9wMOuNJ5YVjQ4sG1Likt
	BAXRLvPJbJXxTmm0CGgwCZkJg8Ocoeax3wCTW3DWiMcN8Ky5kvtbnZj9yJPJeAcD
	kH9UlIZTdEz/YQmSaYZj6nBxN743cw+tN1V0oaLSHkiWryICB0wT8vXfz2/oDbEC
	CvyqfZn9lhPQTi8HMRZnhkUnsZ4V8Pf3bcCShJhv03/JqcuLU5xJQuhtUw2xaCcc
	LVMu1fgpX4ef2R4+axcvpIG8kEeQCIFGS05DqWaLK823sm0nDDKY9BEQ+mCFKHmv
	4MYVmQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2stf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:00:22 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so1438681cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810421; x=1797415221; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=;
        b=aqsAJ9vISBVERXgQpHTKpw7nLbhJpwLk4+iHM7PYY0ioj7AucsmoVZIiDpvjsM60RZ
         kYqS6Lv3m+fB26JTBgq1/DcfxmQ1l5crVhO/ROKEob5gubiMT+aAjx/45qv+Gcs2h5e2
         j7ieNX3P94eYnjKI5N6rruawYnHt6+sQ5UAwowFaaXmunNmqwstbjU24caofjTXEWQqe
         Fz6agiehrmPLCDozkyEBWcvbUVv6SX9mvAibNkVZ7ehjk6GMwswH2XW3Ffvwnl2iR9jd
         X/gw/Sa/oLB1UAIkKQB+PqLhSNfVFNsHrFtAsOAsYrWgHBvQ+vf80a4Q0/3l+1DCMzfY
         Hc7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810421; x=1797415221;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=;
        b=SG/SPb8uaBlkda+SOTqOuHXgxSw/REJU+CbBfxlmXfpy/o8IInhe1fb/LSEdz0VLHJ
         XKeQi4itUo9YL2GkRRgDRe+TyKDfZ1JyVfw5WMxdvH2cXMn+lwoTRZx0KxhxLGj1dCqw
         c2J4lIb+wMTxeINn21rbrrfVvM1LgDMngD7uBIgMBl0VUz8jxto9OoEYQTG58KqF2pv9
         DkmEk/ZhPnTQn0/5bqzIuVVtLC7bkrRPcE5Ss74xOIGKINLIfCqmuWVNjtozgRZjHVPw
         P/FqedcFIFP2SuAWUcp/DH+iex/4np+jSaPAHCWUF0smJyHBLu0Q0OVUHbnRMOIrTlto
         c4Tg==
X-Forwarded-Encrypted: i=1; AL+hErH6ild2XEO+8RoMNUXwFj2E2ISZ4ZPfGFJLKLWsiuMbyumse+S4fDqCmg9a2wSPHPQujW/t1XB7f8u1SqA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OWANqF5Lw2mNR0XQZ6NdIzHdnAHGCqzdNR8FfPigCJ8zxQamW
	bovOwH3aBX4eWgsxTH3lJd1rU4lonLfQzKZRojQeg6Se/XT9Ur4yidxG5uE/l85lnK9j6AVmBPj
	LCjYlbsAxsIp1zYnYNsgJKrwvTB1GERgr1N+9+gCwBnEIiqjn52CVgxTN2nANhE7TBK8=
X-Gm-Gg: AZFdTZfHfWGnaNdp+uaoDiky5E2Bylalg82Hy/zk8H2gfkTW5+IGAuxhgFcuyPePyUe
	LHGeiNMtJwMiqa69W6YJxy4AhvvVn95w1x3+vCqIuNHBc8rYeZGlk1+wleXmuOYVWNdk1rSjWIU
	KD2IXT07XPNBR5cTcLQ5wvszNeSMasmTcu3mZikmqGEmKEb5HZv4Li0GotJmBwUFmQIaFFvev6K
	oslNOpQnqzMZlsq5aeuFwLu4T9UNAzymL+ZVeNPuNYy9SYYLMDiG8CjqU3ZXCIZPbajaw+tR9e0
	KDXXMw1FCzoXlLJOqqPo8ro/UnVPmVpDBAmc9LC81WLOfmfsQe6JMHVLwm3EE83WroPtSxpz8s0
	Q0adYanME/0mRqgpfKGSB+8w5OecedifRFhY9ujC0MnKI/w6SCXao+C6wgUFsCpLVPm4yQQ==
X-Received: by 2002:a05:622a:a8c8:20b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e852c52e0mr7770451cf.4.1796810421145;
        Wed, 09 Dec 2026 02:00:21 -0800 (PST)
X-Received: by 2002:a05:622a:a8c8:20b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e852c52e0mr7769681cf.4.1796810420494;
        Wed, 09 Dec 2026 02:00:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51eb9sm63569266b.62.2026.12.09.02.00.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:00:19 -0800 (PST)
Message-ID: <0e5ef301-7c29-410f-a95d-aeb6c03f6ea4@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:00:17 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
To: Zijun Hu <zijun.hu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX/nMyIqKAaC7E
 SHT8YbVpe62GpkmwNMkAR6Cp1bNAHmsiJZtNkXtGh2mXSq/eBjJIAd9ugRWrbTjIe359CdahxBs
 MgBOikUkAiC1txaci4w7XqJsDUTOMtVgp8+SgaMK2l1FauN3/Llb8h6dLmBiUgNcWsMqhsbenVP
 B+BIKHj/TPbWNR/r+7I/KTZGl2oFAq7JqwZvbMoAKAr2d43UxYGJvv7qRnboSSLVnJfoBfXgnn1
 qzs3YXrVvQGpolfh0mEfAXUX9nI3XW+vBPeX/++VfrGS8MXh0Y2WDJh6jiD8lpDZIqp6FYdLMzb
 mfqsBT/8WzYtJlSy0hu+ezfAtqPTvJsvyFwtvkRKJ9mk+iPjSsdXostIeI0BfkWKDkj19pEPNgW
 pq9Eh3psBwt+J8jxcz8fOvos1rsUi4j16fXdkKGizwGUY+K/uh8VwrvGBUHXHMzVJXy97o3i5DZ
 5nTIC60KIXxQYNArFow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfXwsI64Ute/cZ3
 Bm67Dz3IX5rODS2AlIPk6IwyqW9DjhqDTbmIp+Kxm/YXZz+HCRUG9ckNWktEyG1eWapiSibxwbg
 2XmTsIMSYttxIkqQ8rHFtsO9ruiB+ng=
X-Proofpoint-GUID: lKDcl0czMQfuILLIh6MsjKZrP98iyDzW
X-Proofpoint-ORIG-GUID: lKDcl0czMQfuILLIh6MsjKZrP98iyDzW
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b1926b6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=wQ3EpnGsijWOTtBlUYIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090036

On 12/8/26 11:01 AM, Zijun Hu wrote:
> Glymur CRD attaches Wi-Fi/BT via an M.2 Key E slot. Change the DT from
> the fixed "qcom,wcn7850-pmu" to "pcie-m2-e-connector" to match the board
> topology.
> 
> Assisted-by: Claude:claude-sonnet-5-5

This tag is deprecated, checkpatch should have pointed that out

Konrad
