Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812442;
	b=4C2bCB0XpbHcKkWBwy2Fa/+rHVoKnZmjrpP5GFWkyv/Jdch1FmZNZoMTB0TDXGSalS8Y
	 CPLRqTEiPQYFtW5pmdc79iHKaOx82HDX3gXX78Iy631wqFWiB7MIFsgiflBVHuBg29B5V
	 bd5Le4NJgwOg+Uf7x6N1/wOqryGQbPklhiN3z505HRhpxkInb1gZxo5inAlcdnQeHRbMX
	 RxVRPjY+Q2GDYeLSxgzIL1YTnN158OmPn2svxFO18Y4GBrjEzyvPn1Uqp8nTCKzUXHXWl
	 rY2l0to8+7BTcSrNVozw7CwE9bSDRiRYxmy3rY02gdvjXSKgHiTZSXK+Qj916MAomaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
	b=2WWuM7qf37kRS0wiLx5iaaCIIeFgGWhvXhU3/JP33IfAXtcOVGRqmPD6xFf0m+anaU1j
	 Pela4IxoGR2rt504brhP7ZBcYVujmHBvi2xkNPW6343G6L2AssKAqpXb19PBuVhfg0zre
	 VjGpfngGcAJMbccdqVj94qLUvyIN72wzJFHtkmPlgFz3WMVCdqZlMaE88ldC6CYGhMgGZ
	 pWwiaPykoQydV5i75Lrh6kaC7qjgglgAEZ+z/IuUkMWyarfnOt9mwt+pfoHQBm1rZ8DHG
	 WM0sRtFVZZ8zn2WrBwmvVjcRRMznMJOBUVmC0nYv1xyPnorIy0Fjb9dboH1bInkZZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a/rBIFJB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C825g3Ag;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D551A606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D551A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a/rBIFJB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C825g3Ag
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASksh2234379
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:34:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=; b=a/rBIFJBKMqG2EDL
	4M+uuBHq4tu3RZb8DeDqHR38lSqjG56J/WnN809dJyupTOFJKxhwEemHk3WvjvZY
	Y4HHkMF6clzMCStsEpVJMdV+32X4j7sLiV2izaaSubDIljEHb42wf7nCn84uujJx
	5sv28VxkRCAv5ScYPV2udRQ+4BXlt++tqxAPWXwDhU4QQf/9g1yKXgLUAXoJRgL0
	f4O2JWGlY+h2/W5FaeWElAwNNBFTO+eJsuuWWuxsp9Ia/p3WO89fUOBKQOF6OAkD
	jGaE+V105hCH8F1BEbZDCeRpqM0utwh2N/M8Fbbj5/pOyLQ2A0ZcDE8h0Ix2vtyK
	SX+D8g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtchruv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:34:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso1526581cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812440; x=1797417240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
        b=C825g3Agsx3ISnNVA9GqHHolA65LIsG9HXXVF/Tnc3w9iANwHI664Uw7/qK8Xpz6lD
         BjSYgyU4lbLpP/Gpu/+/zF8E0+9I7+0RXL4fc3DEUHFrsqRzpvkP46ykIb4tzVR7NzeQ
         HM+AcWvDuLD9MnO6wzdIlwc/ShXTNcDOyrxLsbCQpFAehBt98KVLNI2G7w2rkJTGjPAm
         4kU2DeRkyRmcHU0KZOnEtdKfberm5ARELXSqQbZ6dmB6zWH4I7Azpb0udhKURgsm9Miw
         FoYYQgEd/8IGq/smM+YWxs55kkFIIb18i9eo6PyAF4Cr+p2q2wh9b91aEsk+28fAGBRU
         39UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812440; x=1797417240;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
        b=d84BffTlsmstrOcaYW/etc8iqoZTFxN4xslu4xOzMP00YMqsJc9sa9VjtM50sGnv6P
         JUdSbY0++m+qoUl3//ORQkfzNG6r9Aiorlh0Ypm4TFuLqkhyIFniqk5kf3RNHJvoMdQX
         +EBuHP/Z5R/yZIceJTGq1RgO5LMqy7Wz6OJhfiiZUK+4/TUofIVRWaVwUNBsILkdFr+X
         DYocKtT/3Wd7bnKFs97ZlUzs61MnZBNJLyvzRzaV6N9B+BPZaslXFSs4HP2hecNL/tRA
         mna8QT2TPjFc/7LvwnhytSg2eKuj6mCYXKYNrI55AYyo92KIO9KG8uzV2OjxeMdt2269
         Lb8A==
X-Forwarded-Encrypted: i=1; AL+hErEbb5j9G1cNNKRZ0KhSjrL2AzOdj9KZ7tZZhvI0zLBocKq7sM/uk3WFvUvnH3hI6lEQa2MTt0zKNdIOvaU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DXeygq5PPQdGTuezlXL7pimGETmTd3fZfLtYzNcDQ+ebnSbRM
	YuyZS7D+b5gVDKGSDmYc/sS7Wgczeb7Fc6t6SFpAZ5+sdTCLnYgaD8Z/CIst5e9e5PTeqhqAd5N
	EOGleo+hHjBf8hwghtQVfuDCiiBmfrfzlOSr1a+CT07ALvFTqBYscZN8RcnL8ZOPIi7g=
X-Gm-Gg: AZFdTZdFznveYE8z0cLjPWQEgCsX7k8DkkbhKdGRai3+u2AJchnSY7dHSI2PAVKfFBy
	IZooQ3tEOixUryQXEJ+EnMNzXU2/XyUhiMiWT0O+mGXNxQqbaW/8VH1Vjvoqk+hzCgFImTVjWXj
	yMbW7mOgdgpSLQnieoYS/0Cp5bfAd4oqXV6LwwqMZyn6A7zbpotITXNFBRqK/sqXX6Wqi15Tn8Q
	PWwHTU0j37puX26K7N9C5YppmmD+94OUIaMOrJrmM5revOo81WFM/mtGSvMkfcrzATHQiwUpnwx
	uaqtm9OGBP4XEAfvh2sFDBV8f/s/lSwHP6556ypNeGByZ5lWqb0+2WXL0VMGlHW4irlSszyPGkW
	v5hTajnbKXdXkE4wD0TniQedrC+3veOI5n7XAhGCFxPBs2aG+ePErzM+HAAN8DerkJU8/Qg==
X-Received: by 2002:a05:622a:e48e:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e8505aa32mr9418721cf.3.1796812440201;
        Wed, 09 Dec 2026 02:34:00 -0800 (PST)
X-Received: by 2002:a05:622a:e48e:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e8505aa32mr9418311cf.3.1796812439617;
        Wed, 09 Dec 2026 02:33:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm67444566b.3.2026.12.09.02.33.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:33:58 -0800 (PST)
Message-ID: <90669b75-4c0c-4d00-9791-36ca8d21d798@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:33:56 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8250: make the ADSP remote heap
 no-map
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: hSQZII0meNBnnvlI957mQ26PijLOtYKi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfXyTsYlnCa6o1N
 fPZf01XXr+DsjGEzGK8Z93b/PKzUtjMdd5DL76powIfjwMhuF+00KvwEEymP2EmOWhlKKc1jhh0
 KQJr9bn5wandfM+5c+Dn2l0SRwoGiVM=
X-Proofpoint-GUID: hSQZII0meNBnnvlI957mQ26PijLOtYKi
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b192e98 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=WgsKx6pSzmChaL6fMIoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX0QeMwRKLJUGU
 KaZmdyTFcwOAMTeXGm44EB6Afl9OXffppNrbJc5LekjK8tSxf4G+kAz7civsQnFDQs/CMekk8Ju
 j32oyGPEt2UtydYjUYR7YX1msw9X3xQf7J4rUBOMScpGxbuRaa5BUfHmuPo4F+AR5nGc9+dS/VS
 KgvBhZovll76aKsupstjwD2Nka0rGHDloPizLAtsRFQYP4zp0y94kWLfJ0hVxkiMkN93mj2/A4C
 3uYe1OkfpAK4lthyvje/Jk6AjvLHfy8aGg6VXpVLq4QdG8bWphKS9CoOOTHKGciRD+08qD1UfeE
 T1w9pctGAxaS0seow055j1tTCKYU3+8MAfdwaLonj4q+LDgT81Sahv2FUbypiZk7ADZSLi8BBgH
 Y+YwnS7+OHHz2lpbQt/xUvfFtFmpnPlpnq5kXCsi1PPO1dJt/NR3I+PSCVIGgSdw1lji74ud+Ke
 bxCyYtHdeyBSQz6cyOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090038

On 12/8/26 3:30 PM, Vladislav Poplavskiy wrote:
> The ADSP FastRPC remote heap is described as a reusable shared-dma-pool,
> but fastrpc_rpmsg_probe() hands the whole region to the DSP VMs
> (qcom,vmids = LPASS, ADSP_HEAP) with qcom_scm_assign_mem() right at
> probe, without allocating it from the pool first. The CMA pages stay
> available to the page allocator for movable allocations after the
> hypervisor has already revoked HLOS access to them.
> 
> Once memory pressure makes the allocator dip into the pool, the first
> CPU access to such a page (e.g. folio_zero_user() on an anonymous
> fault) stalls the core for good: it stops taking interrupts, including
> pseudo-NMI, and the other cores pile up behind it (RCU stalls, "SMP:
> failed to stop secondary CPUs"). Nothing reaches pstore.
> 
> On a Xiaomi Pad 6 (sm8250) this reproduced in 1-3 minutes with a few
> browser windows open. Bisecting by disabling DT nodes: all DSPs off ->
> stable; ADSP only -> hangs; ADSP with its fastrpc node disabled ->
> stable. With this change the same load ran for 2+ hours, including a
> stress-ng vm/mmap/madvise/fault/futex run at load ~55 with CmaFree
> down to ~2 MiB, without a single hang.
> 
> Make the region no-map so it is carved out of the linear map and never
> reaches the page allocator.
> 
> Fixes: 531ce288b6dd ("arm64: dts: qcom: sm8250: Add memory-region for audio PD")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---

Already fixed by

c5e78d1c30a5 ("arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map")

Konrad

