Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851345;
	b=akLKrHJc6+mgAjf6x1wRy0BqvDg2IPFyKdNMR8vodsGVGS77sj/LDCME19iTTaN4A4pt
	 3SUl+sH5WTKjo+KjTPDIV9We41mGx51ia07LcgWI5tnDFYKIEXEHNtYv2BVSAV39uwmov
	 UH21HqHD1SDLPbovF+cBwgV0lhDZ/p1HRzmI/MdwRuMZyjOKpC0DQAxLL4YLIuwedrRmi
	 AjAki/q0FiUegAfHZug20k3IJ7ulUbHI3RKxsihjCU2S4rdU/iWciEPT3qFFHV/6G86j7
	 mqVusp2yiPWXUSj/G3s41NAGtTkMs5aLWRP+do0eO7qiYFupKZ3iLZ9/xi4kdQPbWOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=;
	b=RJq3I6snfA9u5SjiAW3hcduKecb4QenQ/uRMoLaNyPj1sWwBJfOm7OhFzmYb99p2zu6C
	 T/VwYOBmOMH5EAc1EG+uYwqlZmkDrhHEfscR4Jr4ZYP+uoAzm8EndsG91xGLGlKUjZLqI
	 nkfULCg5FunRe2B57ZRSto0jhFiEYfhiZicK3zne3M3lRG6iXQNJl9PEIvKs2QRU0E8WU
	 2D23lijerhTrvypfV/m8tlVKuzcb72i4wjwUZy8sccU3cqATuck3XKPXNRw9IDfTIlNLa
	 ucLxDMr9UYIGJ+rRdktVC161nB9tbTg13uEpN/QRRWvdxEtsfeOPJOJDIStCnRpobuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHo+AEjK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gmFcNmeT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC34606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC34606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHo+AEjK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gmFcNmeT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nbCM3015877
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=; b=dHo+AEjKYst8pc+P
	w55P0niDBQHHxfFBOHV0GwLJ69lfzHTGXgkeC3yvwuHcbHrz1tjey9ltbgJdLC4t
	5d+kLGNQ7PA8I6f6RBnSqLK2aqA2a5qdLEMc43rHbirVmKJfc5RkEMJY6MA6lYVf
	y7B0oP0NwJb1Pc8SJsCGu82uv8Bi6CV3ZKrnTpLK8RmX6BgozGFApsZm7JwIrvxs
	AvjRC30kPczp7P3apWivcg2b2TyDMBJwVpkcze8OR3tZpt3jotWjPZ5pid2p2FAu
	KHeXGjgmRLblHcAtbqlLG1PXPh1bPS5G5JOFhEQeqLNpbPZ8oVYjE3XkS48hvmuT
	Yt1jdA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188xx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:09:03 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9537116a6dfso40383685a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851343; x=1798456143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=;
        b=gmFcNmeTE/42Ov0Mc7tV7pfGIp13huGq4bbu0Bpg42wtxtQ4Y7vMJs4uI1pnDg6hGw
         EFv0O4I7EDjdZlprFJ60Witk98omk3R0ktJbDyDvGM+d2y8IWRVwAztL6AhwFex7ii0h
         gUo1X78SSzLn0a50ib8YVlgNZyMgTyMVvLPn9jhMhq0xYbeqLX+XzexFsK88OuVIcoHS
         BpgTXs6K+2Uy/uFjHvjhsILgAjF2KYb/c5ugJrk5wF2iKbE1/ISa3o5XHq6PLVuA1tZW
         EEOUxdvFSI9UNC3pbvJx88v3dY9QT0Yge63qGhijvAatcb6xNbI3ThCxa6YQVsjZF2rO
         fLLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851343; x=1798456143;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=;
        b=AULxxWl+vngkulWB6ixO1eQYB7Ke+eWGRXHStu3+RVCHToHAPPr7of9bg7AX63e7tv
         nYxAMadD5Pe+dml1VPF1nlaJHeOZKnK+GMEtp3aeRi0cNWKiwMSZN/lq7/nglWJyYL81
         Odr0S88bPzZ8VP+VrzxvXXErj3zcalAGohuxit1W1OVeCFwArA0u+bbYqXg+LOs5xlw+
         7PoQl0rkZy6jFLang57ktxuGfYvGDJjUncu01E65KDRHArzq7VQnxo/7pjkwT0x35o7W
         plC1wxq5nGOIXN3Z5VN5775LRXKcBo9XsvjSobKiBOAX9W5q7zlnTeTcHUoLvfBU51zZ
         2SPg==
X-Forwarded-Encrypted: i=1; AL+hErG6RicGk6ocyra+ciuJut3kX4qDH29JcN6QAWGxQpFYcj6C1/DgQukDacVXqN39CAE1JvwG4ECCB2j3gJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWkfNmO06yUtxJggjmm5C99wbcsokMz5ofbpGOkgLD+JyYEcVc
	I1BT9Mb7GTujbt2xR5hlp5fmVbOyPhfqhUhoDrO8Ud0D/hHJjbESW74Z0n6TmOc82aTN3yFKkBE
	qqEIc/1ySfRJmcSom1k3IWLMJjYiFzASKF24Q+6SNWUhgJycfCLGSl77yDR0eKNpl8SM=
X-Gm-Gg: AZFdTZcQ5FKqnxVil9WOvmnWkTDj4was7Ik+BBZw2equmIwu39jw59SFdepatMdCuk4
	/MWuVB8yAykaXtPXykwrS6ey3/cQyGb/P0iQpzCWDL4a7WGOiPGoBmkiYOKDe5mQi4PYCvXFcK1
	aQ60UF0ZmzKj9YIDVsrIYAAq0JjogtZ4Ja2V9ADrqM+bx35ZwuJbjJOqc07KhXNG2wfK2KMd+0O
	KkQfzw40VEm+NfWKbhBk9xhECq3aeYat2Nkt3H5NNgva4z3DWPtheZfhNl/VNQNNcz65Pmjtklf
	qw1NyCQWOX1DbitIUmxnQqNKjKCteeHhvBFPQPyr+BXYwfgL26mm9azkJCrehIJ54mVH6Y1B74k
	WOaHzkHGrgYVAIBWW98sFAbisMe9nRTUP4/q2FlgFjPFI8/I5DjMmmG9l6XHc3gT0a3m6xw2H/J
	FipY7xHg==
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id d75a77b69052e-5607707e8c9mr96140911cf.1.1797851342737;
        Mon, 21 Dec 2026 03:09:02 -0800 (PST)
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id d75a77b69052e-5607707e8c9mr96140421cf.1.1797851342238;
        Mon, 21 Dec 2026 03:09:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm164818066b.46.2026.12.21.03.08.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:09:01 -0800 (PST)
Message-ID: <5e7407ee-c6ae-455e-8d11-507c29b7b31d@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:08:56 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm6125: Add cluster idle states
To: Majid Hajiheidari <majidhhdri@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?=
 <barnabas.czeman@mainlining.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261217161628.18833-1-majidhhdri@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217161628.18833-1-majidhhdri@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pwn6bFGsILknMvP5lafaWPU0CwYJI4fw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX1DGtPVUl12Nr
 S/rMrupRNock3BnyYXyn5t5yA1PtmsS/hIRHPVwKze4YqHMI7Xi80HiMe2VYda+qw1i+GfahU+x
 DSXgRJ1QzyFWU0rdVIPxaoCbKxq/Aas=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2908cf cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=R9IUsA5V4peNe__WlN8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: pwn6bFGsILknMvP5lafaWPU0CwYJI4fw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXzej0rYJzSjWl
 6N+0sdMuc3jrE2WZ+dWE4hxeb7PW7j4pnidcoPVv6boV1JfeviFX5FnUJaDoYtDQL8nqc0rbo9H
 yF3DEj/+d5pVLgHg6S8tKFV8LSIKIJexrLY9LuY8xIBNxkdSQvP64BDq0SBQRlgqrTv3+nxQss2
 cCL54KmsGnySOI64SvYaeC4pLuiRLgnakO+gcOhVLsEDDguc+vdpjFVqrCSwMnpXCrzzZaHqJpy
 6bXhnXqzVpqyhYZ0ZA7XKvGf70FG691NuR77iqZxtKIuXvIv8ZW9eLSZniWCXcjdRU8Hyy5UUhK
 xT7vS4/HZz3nKJprRQUlDPLkii2Be3RDLA2kT50nyc5nho3l8FDMNhJuWpZ5FBxjs78vF/anc/5
 nLBxshjdUXTKvXGNJL6vqnkg1ISNXh1vhq9HH5axk/sfvNVGJwigjsoYgvfyfV7QdTBFp9njdbM
 5odzMfNMkt9r/X/Ttdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210029

On 12/17/26 5:16 PM, Majid Hajiheidari wrote:
> Switch SM6125 CPUs to hierarchical PSCI power domains so the last active
> CPU in each cluster can request L2 GDHS or L2 power collapse in OSI mode.
> 
> Downstream trinket-pm.dtsi specifies CPU mode 3, cluster mode 2 for L2
> GDHS, and cluster mode 4 for L2 power collapse. With the cluster mode
> shifted by four bits and affinity level 1, these give PSCI suspend
> parameters 0x41000023 and 0x41000043 (matching agatti.dtsi for L2 power
> collapse). Latency and min-residency values come from trinket-pm.dtsi
> (matching sm6115.dtsi).

SM6115 and agatti are an unrelated and misguiding mention,
they're different SoCs.

> System power collapse (0x42000343) is left out for now, as it requires
> RPM notification through MPM, which is not yet described for SM6125.
> 
> Tested on a Xiaomi Mi A3 (laurel-sprout) running a 7.3.3-based kernel:
> PSCI initializes the CPU PM domains in OSI mode, and pm_genpd idle_states
> confirms usage and residency counters incrementing for both states on
> both clusters.

This is theoretically good, but it's implicit that you tested this
unless you said otherwise and it doesn't help that you tested on a
kernel that's much older than linux-next (which is now tracking
what will be v7.5)

Konrad
