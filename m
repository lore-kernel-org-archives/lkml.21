Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990425;
	b=k4/3Bl5BCVMIuy/n8dWCv/13PquqKnSowAhyBpoQ4yl6+0SCD5kIMbk+j2oGrOiNTQm9
	 QVE7/RMiskevfMHRIvZgqxo6y7TNRpeCR6gr18SJFaX2EvYeW/9+geUY2/ZSjPi2t6aS5
	 EfWUCuiIl+nEKJvd/OZbcLUL1YGzVQStmNOejv4Qq4NMoAo9ell3cNTOAf24cBeLsWBG5
	 nsOAXKve/Xai71kg2HMrpUX2MVz6WuH4gimXoVlP4DO0n9z1NOcWJ/qLGxpxATFyikxnf
	 nX57V8sXKFHzh7T52oGLeZ4mOAAkEgFSD7tib27bN2t5GzTCSa4Le+HbKzLWPJXIkkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=;
	b=pKTnBOD31bDTtXlVuYszQuKObWHJNl2ANKzH7a06efFMrzHQnVUUjLoe5f8zvuaL5n5G
	 NgBd0zRRL5Hfvr8yrhYRRKgupk3GW+xwXAsDpfwR0Ml8oynNrN38LGniuXSXFcYzCNdCD
	 y5VpM+tU2i456C2QtbNPdmR8rt8dp/9RWDK6e3jjRiPCFgPkm2LZ/OzZz4bRIFCJ5t+VH
	 AMOKBmflktNgvxcMx6EPrZr4TsaW/vu5oDlbNO53B2XV0KBbdbe/zqlBwDXcLDWMdlAIm
	 1OUvwRqJH5bo/NugO9JRYz/Da2Hx63HPFe51mLukOc3Y6LdlUmGrzg8Fk/uDlX1c0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wi8Gmmoy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bl+fM9cn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D166606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D166606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wi8Gmmoy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bl+fM9cn
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSdZ3405983
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:00:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=; b=Wi8Gmmoy8kVChgmV
	9s6e4D+jmkUh1kR6XLi6qEHFJd1CSjY3NewuP01/u4cq0gYYt3RKNmNXUSXNcL0S
	M+BQYMAtb9EqLjGYfsvKCAloIDG6bToE3U2+YEltdAbNm3qkTbE4uLF7eCWTOW4/
	Hg5FS/3uj+4qBTCW/b6ReHh44JTcJ+jxLaLARJRuDmSEK3/GKSREm97wqQLRdiml
	6logwlKPehP78wiiS+UISU4hWON/4SrVaCo6CEqvbHnP1Z4n6zzgODXZenl1bXLU
	qTwIIHUqXCk7Lqrt21TCKZUQ+ywlL0mnlUFHyUFpDU8KU9ryhj96DQTY2cGoFbu3
	LHq4kw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbacyv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:00:24 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495e11a684so12228185a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990424; x=1797595224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=;
        b=bl+fM9cn2jOXvRdDAweNnN6I29FaeoaD7lt8vmzWHPX2I/NE/R+sP3HySlCuo4dJFN
         EkY3Xrvgv/lL8ObamvLxO+tyw9crMRRFfuoHV9Nd2NkP3SeS3rXpnyMCQHczwRFMQ8Sd
         2xb3CPoE+VKfav9+M/tWlDEWtG6Gg3/K9F95H8gVsZX55pChmIU6w6D57YSV52WqKi4A
         8CKIJo9mOeV2ePOL+gKwhabx3Sx+1I0A6ccWoPnEtBHtpkXpIH07onXfk7rbyoUHdzLN
         SQs38hA8fD8wgsUkjam01pGoiFrVYfjlrH+/VJrleZ6mtp5ZkVpMGGRZZlAUkKyFf1wx
         dvpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990424; x=1797595224;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=;
        b=uZ9ADgrhJb59+jXum4m+dDMoS/q448jSCbCAiU6zTQq39v4hkbIcPv6K9sAdqV57K+
         sDLwc3Zn0IWzKc08B18Q2NSb9Z0z4+w/JaOPD+iyzWYAP6VmRkmuD3T+OF11iGLb/SG1
         ezVY6JXMJCCSJ+nBDaHPk4PQmdXvVCp5Ivj6KciUP7WhK3oXReRKcZ5YHGUWFo+azlNj
         pBMzGquLeHqVfTEAC8Z+ar6PB4w2ni7MkdEBlqZJPmzyB9rXP6hSo5UU76/7pOV2ZNoT
         JmF3VY7eXFQr/42YEoVwGO7qSk6s/JU0SisGtb4jTDagDImxz5647CWW0ddBRaiv1Oac
         2cJw==
X-Forwarded-Encrypted: i=1; AL+hErEV3awPwVGua6dnkgNcrSLNlH0cZuaT/g7YIhKbLibId3LRXsjakPTYcvHmvsqx2V6n4GyXxThG9MZoGNg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EhFAqUBDIuBzkODkywvLxj+PLCo76konu96b3f1ku3LmfZwWA
	21bQbH9f1IpFuXE/8ZKn9Wj1yfEQ9XfN9C1Tl5xTJe/rIJz8VZjBCL1PnZdL1IneWKv4+XEbaOz
	v8ckv1PyVTz40TgAM1wNSwdULKBtsEZ6FqnbJamFI5zlKgxJpssks4F8xRtF18BUsPkA=
X-Gm-Gg: AZFdTZdO7SfaFbUv6Hh/BvSSFxgi+hAzvfQDEvpfhhD2n1gfIutM5zFttQJPyDtDMsT
	LNTaXiwobKGQB0f74pmXyo0cACQxPcCpb/8u1vf39TsGUWHs7wOjKzhnwXK3Zcl/RO641R9jI2G
	9WWcAkc0s9JmUqsedYx+UgIU6//GblhGb80Gwjai5X4wNnS7aYurkS0RYxD/ra+rQeSXCIdN/30
	NBIOBB0zhrGQuQ8eDx7vbrNoQBCRXR1rgySLh1LI7Kw/BNikbrcXGNFm8tDye9MAsKdSGpXhd5d
	5YgWziA2HTsE8yNATOwK3rNXjhJJbr+f6ZCV42Jjf2pDUtOTuk/+wzIFlICU7b3JuPT/coj6E60
	GhfExjwTGl8ZRbieC4jrMJc39WWxv6DQh7cJDi8WLpAfUGPp1peijybuFocIAErglVXdVf7c=
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr319910485a.4.1796990423250;
        Fri, 11 Dec 2026 04:00:23 -0800 (PST)
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr319903585a.4.1796990422695;
        Fri, 11 Dec 2026 04:00:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda1d33sm691388a12.6.2026.12.11.04.00.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:00:21 -0800 (PST)
Message-ID: <898dc823-0f52-4b1f-b1b0-2d8c94e59aa0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:00:17 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: msm8937: add MPSS remoteproc node
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-msm8937-mpss-v1-1-bbacd589f4d2@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-msm8937-mpss-v1-1-bbacd589f4d2@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: DPSCJ31jjlSg_oGk0Par4dBrN5rkwa_p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX+gC2DvZF3bgC
 bpQZe/r3Hkq+Y9LNdCw0Ro2xhoR+5SGPIbY1imnhXKO6ki03/QNmliyjaJ6KnKXQDXufktNdssw
 bbl3euZSCOuLotu4gkBcubiLZEND6zGnDMwVd58MdYT8VJdkWX5EXic6hXu/LPNsUe1WEBrarG7
 RGezRH7txUlepGFJONK2KStok9/utSbh4pxcKUW7laWEjPPTvwyV7hh/GCQATjYI6tUkrjjLZlQ
 A5t4EY72GogLc0QZfO26u0lrpiVewEDwGMhXPkVQAdbWDEgXqPit0qWprq2J4QMUasn9k2kRWZy
 Npj6I3IqXZU/ZPYjAMtXgmdi6D1iCKCdobl4ans8aqCKdTaEU1QUV+siISuMLURI8mYmbdxfatv
 n+8M/LE85EDWeE2GuD8rd9si263Yfz6p6/5dKr0DB7+h9Rn08IazA1xMr8jBlqhZc1MDOegnKMe
 6VzxlZqO+cfhfR4Mndw==
X-Proofpoint-GUID: DPSCJ31jjlSg_oGk0Par4dBrN5rkwa_p
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1be5d8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=sGU7hFmzXHnoqGQaYa4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX3yqw/Vrrd86K
 Dj07U/TpfD7kCjaOypNv6fBWLphhoDWg5V2yJrseTPzoGAAl0zf55OgTwZG1CQzl6A6IrtFZi6U
 BcWjiy61PMxgH6Oa8Nx5HaVrFj4WVt8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 5:23 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the Modem Peripheral Subsystem (MPSS) remoteproc node along with its
> BAM-DMUX child, SMD edge, and mpss_mem reserved-memory region to
> msm8937.dtsi.

[...]


> +		mpss: remoteproc@4080000 {
> +			compatible = "qcom,msm8937-mss-pil";
> +			reg = <0x04080000 0x100>,
> +			      <0x04020000 0x040>;
> +			reg-names = "qdsp6", "rmb";
> +
> +			interrupts-extended = <&intc GIC_SPI 24 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names = "wdog", "fatal", "ready",
> +					  "handover", "stop-ack";

One a line, please, likewise below

FWIW it seems like the binding allows a vdd-mss supply (pm8937_s1)
but the downstream dt also takes another one (vdd-pll/pm8937_l7)
so likely needs adjustment

Konrad
