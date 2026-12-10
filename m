Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903276;
	b=JeZVPvjABXhQDwKZ2pvcYdMTn7se5p3uLw2KxRwOtcgWn47Fc8ljy7S0RP3UyAXP96cZ
	 +SdjU8KjXzLGn9g9Q2aSHGJWtE4arfL1u0gKyVM3+++OkCXeqwJehaS80R54ofZpB9/cz
	 YNXltmjID0+NHcSB4ECT6d1tY834WGgsrWTcZR63ZF453BsgxB4QjTHKUUP4hOhQtbwpX
	 tnRR7pQzQiuUJC5lnX4TDQoVVsr6riFb9VYa9bj59FUHHB5FRTztVXBSQh5tDhdN9OOPe
	 +tD1QId61P7Duv6i2MxjuTE2NioZJwX+TfdstT3RfVtNuaxUGKqzzPGKQUIX7KNxfNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=;
	b=yp9kEJX6wVCzgdOrulnMLMmmBw8hJf8/Lx3y+M84uwJXjC9/EQ/NIZfRkVUx2lzkUQDi
	 ql4RbBVnFXGu1LzA9DB6XvmK6xPOpgjn2mhdzRsgo/wUaDEr422ZPeaqu0cqZYDoJhxNM
	 PmPzY/fQP8lhAv4zV+xl9bs0uix9L5Hj+H2Vgr9nR46wOHnEMyrzXq5ucL/SsjoK7PNm/
	 EhYWkn3KE3MTJuXhjXxR+vO9PNLV+dCHseakwKU7nLaTdS6Zu9DGDkt0fyXra+3DilqdL
	 EmoV6uAb23MsQZkfKC+VUTI4Y2Z6ug3rDg7upJB3EYzIJjySuToLqQFRXLiYbfCaMnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IHcNU1hn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQK97xJa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78188606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78188606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IHcNU1hn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQK97xJa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9Rdkb3562454
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:47:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=; b=IHcNU1hnFcjWatGD
	ckFyFTIXizoUrKwnd/zk/09IeQNZY1yjb5vqrhi88zQl/k50QkWsHQJhAVh+JVEl
	ldWhTmyNVB3XKtip+VUSvH9lj4f1PX9lccGScfDBZSlNjnxXNo97Lw1ahjGa/s04
	A5N1iGBZ9iuHIVX7X0y/OAjcMeSAe6HR3nS1jBpX3J1WY1RqYNaJ/AAWiPcMoQqt
	K2/chi4Kk4Cp8ZmYMOLqB+iO3s4uupDQNN0fTi3Q3ne3wYlxLG1tecNX/Avby3/a
	ULuZM6eQNGfcQ/qMzIWs88IxqZ5pJ+J2PNn9JDFMPcsfyalHAKfHUoRdeEnLqqGH
	NGRmyw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpu634-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:47:54 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso4305051cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796903274; x=1797508074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=;
        b=ZQK97xJazsNvJB3OtsY3Kc1+KCQeVKCIZgW+4p2gvurOH2UveZGxfz4vEAB4Futvde
         3ZoSLGCtXhSMbny2mUtjqyrTp71jxpx/CV1ePT6SK5eZTp9UYNs2cGPQucnKqgqZGuM3
         hh5fKdMxGfTP1cuSoyrkA6DgMRIX6c3AORAoVThN8vQJ/ZiH1itNKyh1rPEj5EPvWvAH
         k/Wc6rCmvUFtdTxnT3ACRkijfjFWNFah9MzIhyBagslrziHT3gGpY6Qg65MOJ/RYjhI5
         r6uS+8Qwrm+xVlp7hbNtU4DsYKn68KE3SphE2xQ1gtcH1bHyCVC/p8maXZz3OmJ+Kyeq
         NClQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903274; x=1797508074;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=;
        b=BZsfpjKCrSOmsIWuBYxQhBWE9AfVGggrmRbS4OU4b2rrOR3tZKG/TIkr24mFMYWfzP
         dOg2OmvCkbmWyY5QhWpotCdLO9+VV8A1D4VtFYiQj0RlulI0npkGlsWeG6mM0V7b0oHH
         gaOaPy9Ib++NSimHwYIMkDZDBPoYaBTY2g+/jlqnEJaVFUHcPqGm2s0h1PaFptOYhpl/
         ODxphsbVTGCRoL8499WbNttOSZzI+y6eL4vl5LE0MdkVxJ0T/O2Tb5duFck8Wm19FZGv
         MPAdXBWd105KCwFmsoWVAP+ipTb7qAnizjRk3MjcY5cR4PZSOcWmF1L0YI4J5TMkTPwB
         0IVw==
X-Forwarded-Encrypted: i=1; AL+hErFuZXd5Dtt3z0WIvRQFNtfagD+hFlduAOnkB9Mmef9IKBdk/cVfQRaC2EnVB1arzQk+MDP+491SjjCb46g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEE3DLART8vBVdzm1ozCxk1WgJdgd5b/eHRaC2uNzat/KjJH+A
	nSeG1XKZhi7l+g+p0F51J4RDAZVfi+c6hovx7OXPPHbvGs4nC8RIcpAJRqmqna5rncA3TX36eHH
	sthDcSfsay3KQbRtZ8Uk3QN/OSRsjAmvETEt+RUYC1QVbb0TyJ8NrjuCok1BNyTxXr2Zt7sFMPh
	8=
X-Gm-Gg: AZFdTZfuoy2KtGSmJVHi2plTGf8em2OWjtj52LSyHDM+1N5dSjzZ2emr7UPdvHyEzJQ
	SIXIiKByXy/pnyKd/6vGm+/J9nQAJJiGNy9OhheIrkB0FKk/A613xtBG/XovMva1dFnbQJ7DDOi
	YHfoj43HcADpzXyrStxpDNeE9WphiQca0bhQ6RtrxWklDmCf8CL2ffsQmfjX5e3aexLr0mOLO7h
	yKBUEc0iMHiq7coqK4GkXHvczId86iPBphzt0ebWfSVSm3B0FsFmmHO9OeMMm0RKqwTlDyBeQ5F
	0Nwf+roKAajCvsXNlU/6Mr3oyWYdBbb/HSs+SLtVxqOgJb9WNlH4TNFxw3Kk9RB8Cd0kvpN3m+b
	6p+0iNVmEHDZiNkm5Kf8srgusVOpnJwAw3hUnEGNdrVnTdsJBLhIEUncsfKj+CINuozYd73I=
X-Received: by 2002:a05:6214:48d:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923ca4c993emr89047396d6.5.1796903273810;
        Thu, 10 Dec 2026 03:47:53 -0800 (PST)
X-Received: by 2002:a05:6214:48d:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923ca4c993emr89047146d6.5.1796903273395;
        Thu, 10 Dec 2026 03:47:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm184243766b.34.2026.12.10.03.47.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:47:52 -0800 (PST)
Message-ID: <edc4cb63-976d-4f2e-9473-26ad4d71e892@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:47:50 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to
 pcie-m2-e-connector
To: Zijun Hu <zijun.hu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NiBTYWx0ZWRfX/PQ3PJ/AoKi5
 uHG12kPlB/0lRw4mLT6NcWpU1ATgi8R5jMHkkjsLaWHjsn5/hbWTPLqqeeyzfWgmPkufKWVdtOC
 FgzSigZQrb6a20f7II5E08H0gz4HlMY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NiBTYWx0ZWRfX7pa4jKApjSzL
 mq9RwIEDrMjAHXHe7NMjs3L215zu5jh/IC2mjNncdpIANIDI9LabcEy2IqOnkuzgBDQZMVHo7Ur
 KGKfQcLitddhW1T9ejJdThuMZBSvtdEKgGDRbIqChL/PzDoGm0Zvhu6heDOkybyJ5a/m5ikwKA4
 xH0KK6UtnCrT8CoB5icwZUKCP856IFn9XM/Bax++GP0zpsFRZn/pqPTwarx94cYuA8EMkZOp2rD
 vdm4SnSt3WDhNezTsJqcufRhXyxSfqIlP4vmZ0hkbZO238O3DiDJ1sAgTfIBKI8SlvuY9wPDF5W
 JVhwhAf8fSMXWtVIpOa+buISXxaxnSJtpYP0+pEQHknpfqKSxFZIQC8zSNGo/4pbpaKJJgHeNyZ
 IYxm2454/CDOVxjGA8NPVPVEuY4mhaeaOwlz+OxuTS9bV/UcGZHPqWFDKeinMi7k5cFmlObfNtt
 HXgY645jjHKHnbZpqRQ==
X-Proofpoint-ORIG-GUID: K6w9oFr6-meoIPmfs4lOuA3KvkION6SK
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a916a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=OGPjrO4cEc9nJecxL8YA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: K6w9oFr6-meoIPmfs4lOuA3KvkION6SK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100046

On 12/10/26 6:14 AM, Zijun Hu wrote:
> Glymur CRD and all its derived variants attach WiFi/BT via an M.2 Key E
> slot. Switch from the fixed "qcom,wcn7850-pmu" to the dedicated
> "pcie-m2-e-connector" to support more types of WiFi/BT cards.
> 
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
