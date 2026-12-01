Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140006;
	b=Xcqrz7IPx2cbFkGWkI9OQbkXaKeLuEDD0Wubo7yoEZDfVTTSEmtHmwxUqCF2EKRNPxU9
	 Q1t6A0nTdV0P1X/l6ShbxAZWq9cYmFQJMFaw+X36V2g4UgR7ekf+1uUL0T1C6kSt6XFsq
	 Qy4v4B9TC3qh6TS6i69Z4pU1lp1ZxKBkogBpMv+5dC5/O+Zd3QM7cbWAw0pUUjURYHEnE
	 vHSH6/6sh1tTTs5pYcIHWLHPxFbCHsvm2ZGf4yM2QMbe/HBi6j+8rwrLml5fR/wbOoC9Z
	 fxkC0XLo9GjPtBHqnIHIxfkKD9rezwTqwA0z0ysEAsR8UyskaPCDhgRIl/m6KejLaYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
	b=VctfhDg0t5VMACtdL7a4ZU+4FAd6rvUoYqYBfdBsUMAErz6EgFjiL0Z2KzN4IoUDWQvy
	 gnj/XrlHyhzhCj2HWd9Vd2vhuvkWYNYK6k+D56M41qxukFhKRKX4iCE+zHkXJNptJUPRB
	 QIzVZoPWQR1aCvnJTVMR35fib1TiLByV7Ltmudj1c8MTPQP6c9TPE2lITu2p9df/yeNfv
	 Qeb/3cnE1Qe3O19wIwYP2jSCUkKWxmFcdo8S5YbA3lB5rcFhr/YMITL7RhFpNB5MrXrCb
	 BWT6wKWdjBOoi+rFeipWuab+0fh9/P+no4WGQBLqDsGVGNnwnPwEZmfJkWe6U368RWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnqKvYWY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6N3b9Ur;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1DB606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnqKvYWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6N3b9Ur
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6uVG2101050
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:46:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=hnqKvYWYrCG+TYS9
	wzhaTAP6Z5tvlBFw3v95vUyHo3p0HE/JewtPGBW5t949+35qDCdKmenCJJQiI+M4
	bOxnzGMev/5XEPsk47MGBruiZGkLOP9DjDTZEaYs/bmxFfgHVubwkJr7Nvd5CVCC
	oxmubjsKg0+lVhpbHk2s/eXy/PKx57V84kIcWGsJ+vZsrU8s5jSrN0scFOG4ZS8v
	97yZqKUTa0cVbVvO/eg/V04KoXKDavdwhiDeUSTcy2iYFonJ4eO57U7C5RlHfCyu
	PbV+zAlZVmzryBssC8YXdhoZ4ehwNRedjcfFWKr7/q22QRi1mA8PNjEZVK75/gE1
	Sv3Xuw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tm19-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:46:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f3960dca5so102088785a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140004; x=1796744804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=e6N3b9UrS2x7sEOaTAtIJ3bvaiSEYvf9dxGbmsK7irvuh0epg/EY8Zx7ttL4ioSWq+
         1MaZ+K1pJFzIamVsrziLqMboXwf/hT3h/ebvjiBLlBuyMO09pp2NujEHgGH6IdsH8y25
         UhyvMKyx1TEbEll3KEcB37ZIKQyXA1sv2lXWhApU6ZaVau7/Isz72eGHPuWtz9ACrirc
         zfyxfuL8UZ48wpb6lQkaQs88IGQkNSdr4N5qnxB73+bEAolOyih35op8s0OPqUliYQyQ
         X5GrT8KhY+EaX2CAaD0516AfIyprnXzEMvUnIFEkyC5RYMdACuFuTEZTPlQ22ZXESQFV
         Ox1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140004; x=1796744804;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=Vx+Fog7+mSgx7XMeXhUVzbTbO1i8kizdmRg3qlB88wM3aZQ3Wh7R2qMSImqo1+xcXK
         sGYinQgPYhcYmk/MCf8oz/0bggAzeTrADjOl1uj7pZnEqfikkt8XiUwnITlcY7/nIIi6
         hMeWM7xCnBfmvdI4iWKXQrXzufv5ppWw/k2KYNxGHundJNUeBjbXldm57h8mo4S2K/TG
         0j7OiXeaZOeUHF1uMiRedDdww+7HW5MAKn9nLTtNZ0zciUyE1ffpmzzgRKViugBBPJMx
         v1jizzWoxY8/1Fx64ZLU5MW48i1V4bVfOo5rORXwkLub8P3lMrNWjNo5eLEpkmpG/PLf
         BmhQ==
X-Forwarded-Encrypted: i=1; AL+hErF3bEYMiIn6r5PyuXI7PLoK+pC5ozMPMrZzD5HOVXX8wvHW9AjttJBp+2nrL7YVQUzzyBlKPNEZTnbeEeo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Tw6yFdvL5fNYun+5c4Nlwc5Dk/3glTAuDEzNsoJ7ZL68jYEp/
	zVAAZIX5XFRPRtKdHsj5sJJLaAa614XTl1C0MSs8M0Zzr+H1BrjMDd4j8gYie/A56m8AIU+sWHb
	fh3Z2oIIZCqG9tkjymx2L55eEt/8qsg2rbp0CzvBQqklZnL3yxGGbLOOU2Sk8Ber/p8s=
X-Gm-Gg: AZFdTZdh2HHYD1zOwVlcE0SXTaM2lnufzllGRftOPuNXLtdgk5wBJoXUdwlj3dSikSC
	eb7fHvPfOv90gQXa/ZzA2YhMogy/gCNilKbuBoVEOZbzk/jUaEUMDM6rQ4spq6aYmr1PT80RscW
	PDcOZym4mfaxSqFxmGDucLNpwWsu8PqtGCCPpBqqSZkMsJQtFMH7SKz0AI5tYULScgXFAF/X640
	LyFGGmJb1cKlc/45FArbZPfMW/Edbvdtbcu9eLRpuyoARrktVVZnb6/8MwVid3DBTbiJG7iT7C1
	nT6YQpCE4AkMoEGKN1Z8Hu5UhgahCoj5E56QAvngv4x6SdGzkoNxlh38DtjjOKT/R6N1TLbu7UG
	h95dakzpdB+nhGzscECxvsfxO09FJDMszlN1cR+4k5wTwS0+J8YdyGpaDF1FYhmaP1U/Ovg==
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr6238164985a.3.1796140004100;
        Tue, 01 Dec 2026 07:46:44 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr6238160085a.3.1796140003467;
        Tue, 01 Dec 2026 07:46:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb34386705sm7735535a12.35.2026.12.01.07.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:46:42 -0800 (PST)
Message-ID: <68645a6b-c394-4f0a-abb1-b130ba858fe3@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:46:38 +0100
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
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX9OVEWybsISDE
 eZTPOXrUK53MAMxhvCbqJvwCNyfCjg5HFkp7qT2pNmaxGOJvybwDqNMtS5cD78+CGVlxkSq/Cnz
 rE6nfY7EgBiyefLxZXnUeiyMHEcrXuZhCe75OsO+dGinrHMiL9qzsuNjRS3/tHvM54jqV/Kof9/
 6XEP8FCjG8Vd7AC6EfTDgku+KDwDZT4XOb5D2+yh0IPRA3U1b8AM4C11trKjvhm4DnHs8IPwiHS
 NCAuDRiC1/vEppEm3sWb+siyKxTr7zb/3dxXG3MbRb4BZYJit+Irnjw1hD46v+280g+VN+3tklD
 uPtYDrwuJoLafL5l/C3BklSC0PoQ4aUSI1N0vfj3S6HIbhZyUJPrfOCaHw2Xuci3PiTlz24Ig0p
 K53a4ZJ1SrKtpygQBo+WLCwBCbEHaz4LcA0GON91aob8l6BMTJQB/q3D3ZVQ4KRm63wvnDt3PZ+
 aZ31E4wVpiHTrnscPyQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0eebe4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX1UrLYIt85Bgc
 rG0k3zwwfchk7w2qx5fknOfhuo7Z3nWtS7gBzwAPDDaHiOJYvCtjKealDy1XxWJB/LR5KVusBGR
 7b7XqdVo8O+NBKkDk+cu4BC5OjOe4QA=
X-Proofpoint-GUID: _PG7HJ6qLDnm6ARGx3-wOl754EHTie8W
X-Proofpoint-ORIG-GUID: _PG7HJ6qLDnm6ARGx3-wOl754EHTie8W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010062

On 12/1/26 4:31 PM, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
