Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338150;
	b=eSEreV3ErBr1L8aZYq+5sTi62vnFiionud3eAuUDv9JG9JokXHv222xEG6BhDHp36IN1
	 AHwC6u0LT6T2FqTFC/eXG9k14SsgvhoRkN7XfiM2DPwoPzp12xdON//7Us97KHj8CN03/
	 q0THpnEteYfDwSiffoE5YTHMdT4Hpp9A4GVOrJ4sJGQQaMPcvGwSOQGfpCkvwsOcUii6E
	 KpvtZt2x05g+7QyiwfGSiAwV++wMRLPjSvAkBPlgfb2zzkvENeEMy+hhfyImjIdnpNDdY
	 nBVBVQOqfBnwiHM0zjYxA10j+AcfVciws5U749Jmy8K6CMssiTMbf62CKzzbbtIPuzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
	b=UOprD3S4SV+rWFVqjRnbHYb645vbaGvqp3RB/J8aqRM91008ioZLyj0q4wROMBn80UsR
	 XBvr+AkmE0x15xTryCYYRcb/u2/SRAm5L31UtUyBQPNOb5HJT+tqNfiyyRQ+lMrlBfvz9
	 SqtGfCTCVy/SiJLzcc7dmxhWbb9YV+JgnBHGKVt5RqsGEMRedYGXPcp6XvlRI43zWTvSl
	 bPg64y26Ch7/mfMzRi9ajjdse8iVmjxQbpWTmFin+F9aBAI6kysU+ED2pasEhAr8EBXfW
	 XuwCcj/2Yz+iqPhueghCQ/9RF2y8v01t/RcHMj5ULR8pFOZv0HFYq5nJc3uXm1FzuGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEzDVorB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEA7606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEzDVorB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9KfoD2763084
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=69l6DqigmS05FxVgit+kjl4k
	Ze9qfeDJMhQ1Uj1GAKM=; b=Be5rt1CtA0GllWlsko9JePV8HkTrEJFutFRxb4Iv
	UUwxKC8K4eAtYL/9TkL7UzZUcngBdVQiodAg91AtnULqbVm6xRgJvX3+PTQGtNh8
	yg5xL5IoSF/9Mf5ZP5YbovRh00OZFhk4t1ql3Km2ISoxITLEl7Kka7jsfimtuI03
	teG+qcDMCeRrgiaTWrgSTLpcNthdIl260YLiAjjMVrOOFanzke8jfyVblwREo0S2
	kS6W5JkRTO7zZs7xrL63ZRHGdxD4xZ0Y93S+DmEVTMh8Qe1YKBdLUNlTdyQMRnof
	rSALzUr7118wUjsdLOHt/C7M33LVBDqK85EMk7l0AW/vlQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbd1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:35:48 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db153cacb6so296734137.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338148; x=1797942948; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=AEzDVorBMF61E/DJGXo2fDu6rBg/4NwGR72O43wYyI2/0fheRqOWW6h/w0oq6lfQyB
         hAb5A23habomfLGjspeq7Bvay6r36qnw6XNE1cLvpNPpNdZzqsPzyGEtsrl4ZOFTwmzy
         mWJ8nEo2fTL/vD19istU3W1wqGnR5A+0c4IdUdDmD41jdexu0kmejjohPCe4UGY4fgyj
         kqqfOdg6I8qsmELl72kAR4KS4+xhS2ll9Yqfw6zS7o9vulVQ+wm+YyMcJociY34nFm+P
         IifTy4TxApHdjA7J27jeM8MVIVwOGT+kTR+xKn6En+r0G4kx+otQhWHWVT2xEld8CgVW
         7JCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338148; x=1797942948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=Pf0Y2fZ8u5XbHV0eRwpNxPrdSydEzeYAvfdoFSMA1FUTsHBtHMT3az3oCRP9qvZMIC
         x5X1W01Ak32nA4f012h7KH61C+/evaLXkYRSDHCabmGRcPMvvzrsJmaKu6H5X47pkn3d
         qoYfLlAjgsJBntoKd2GDCVcaD+2//JN6EHP8gpFmRarK+VzDj7s3KoiqdS82C9WMB41Z
         ln4zheUW2MZ6SjWTW9bkSdTsaX5RVn9R9i+pXc/ovDlMTmZI5EPm4+QAfOOqb4XgTeX3
         tQA3HuGx6qRXGxBrS6RjkdsBFl5Vu6s2r0Br6JUEC6Qg/kkJFFL8F+GV38364OcRVmFC
         Owtg==
X-Forwarded-Encrypted: i=1; AL+hErFkP/1OqvHi1KuUlarqT+OFwO80zUSGKB8UQMOGsGvZubobQuiRwTdaNeDazfYDOYQsm5yN2sjlR1N2pM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEawIGFHKk0En66G0E5XIjPxhHw1WLTFSVYxKvLw1ucAyg6ZVI/
	3DJMXydTpj3Q26aw5k/XQ+7G6Iv88am5PzeZYwGNklxBl8ye7j4w/zvEkHujAWF9XHHy8DNCKtP
	b6lTNrit1HMdibTvYtzj6UAH4M+6l6SWl+cHTTZ+LhJb9wLE/CQ+EYovWMA+7vcIdLcA=
X-Gm-Gg: AZFdTZfBW4IJfhNMzjM/rQOt7ZDe38kb088jV3LsM7+Ef7aRhIvcCSdkAa4wox4ya2A
	BrSFu8WfCNilbB39w+BUZ108wNSRFhdc19HLP5rbscm/CfvJ4TAemy3oqKc1TXDSVIFb0gu3eRR
	azMidqq1KYCxPIJjQdtaHC2K+hKNGyXI86M8nF1/9y7pPviI5s/+ZZyT9xqBRUBFMnMB2Yv8hv0
	QEMWFZbRruVEhTPX6SEwvxlFFCh4diNsUmyi/tQ01dM+CO2dr+lVZ3lcszngjPLvEOuKbJGfhkT
	LyonRxRQrSDIQhbecKqlpLVgFEBSTk4F8Xalihraa9X1Cah5lSsED3uF08ImySIBZ/4Y1wRpGEi
	9ddSdrsOuXSrvwZPN/vz8WjkZaf6HZoeWGh/tkzM5FzvQKSXtyQUth4lVpRXZIJhSv5E3TTZAZQ
	==
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104039137.11.1797338148162;
        Tue, 15 Dec 2026 04:35:48 -0800 (PST)
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104019137.11.1797338147577;
        Tue, 15 Dec 2026 04:35:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66ccb7sm4189165f8f.58.2026.12.15.04.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:46 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:44 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
Message-ID: <msearr3ly5nobukljigwyhpfkl4umx5fwkusj3gcfd47l3skx4@kr24gczyivrc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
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
In-Reply-To: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX06ifxI8EQCQ/
 Qpljz8HPY030Y9mGS6bOXGZfSSSoys+kjepag3Zk7KJfjgoQ9fAgS+ixuIXHIOQL4i58TYHGlzo
 kFcYz6LaCKZ6yHTYeJwq6z9GO4jCfko=
X-Proofpoint-GUID: jPb84brlaMbcOJ6X3m-VIKvELysNenPa
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b213424 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: jPb84brlaMbcOJ6X3m-VIKvELysNenPa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX07IO8WnqnPtM
 9hVRPAX77SggdxAGhMySa3v0Cm5BgDtJH/Z5nxcmfzZyIS8d8ooxF6YaM0YW2/NtmAAAwn98S3E
 Q+vvolFmoXaPbBR+jKiXJOkGXTY3V3uRsUyk6a71ev8+7b/aplCBsIlYvQ0GrFr/7ziCvHbh+oy
 NxIZl4YEj2DKpyOMYL8C6uVh2wer1Jmn2x8Dk54Qv7ifSsHQNiziv9M1wfhiLIvxvKWf4eU8urC
 ENfdOjq5RwSEevPFHkTY9T1AOqO/EBVeeW/CByqgmvLawU01Yedmt/A9LnT8RrWotc8gFzY28Dr
 2077xG0+d/bmkSkI/YnUTVG3jK3P7l9N8Eh3hqSXeG4rCQQ1wgJ+9dQs2Uoz/xpC81w4qhh1iHI
 vjv2G+uEAlXKMYf6XANCQusWd10ot7Wqw/JFDve1S9eZFjzRjI2CrxIn7CgIKxTnxvisDmcA/ha
 6zc3KwrU+tetHjxv+wg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-10 14:20:48, Stanislav Aleksandrov wrote:
> Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
