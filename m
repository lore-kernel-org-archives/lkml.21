Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251705;
	b=QZHXVymyaJOVXXJ1M8uYbFDXua6QgvWPFU/QzwRqo10dbT5y2DGYOnOt2rXfjvQRZj6A
	 giLIeXOafWS8/BSQZdwF5CbSVqKWKtWcKpO756UiNMa6sFmnbtVP90w0DLGFvF/JvR+No
	 rUIN2uGi85LWWgsEbCpyZxR/FDaMUf6/Zy1bCgtmIJmlr3jjBYwh9CrjXH2o2o7iHBzpl
	 eyZXHULSgIKctbEDxeZyAk7nriPIGvwIorhG6TSgkgCzfLMBKyx5KSLj6A/T8+KrKh7nd
	 NqISlBYIglgJu8ntD/3DGdRsplcKJok24+Rd9H77SK2S51+012ZvxUm0LO6+ZQq85jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mMu4bPBR/pmD5kyg4ZIct1uZjRN7oEB6ERCl0qZIcxs=;
	b=wQdPX5QMbRe8E1Wtb7Uub/NjtLHBquOeGQQDJ5CQQUHoHgbpCXfd4S0zKsqsE13psn4p
	 k+yYdv4M4AKQB7H6qxG0fYWYEyvsfAgehJvpYuNyIiucL42axW+wwTKczltVpNmhsEFkS
	 8ShZCSUb0kHdiazIZiqCvHLiub85YZ5Iga3vtHwsi7lMJbX87u2I5jScUZslTYpaUz1zY
	 o3U+A7T0lCUYaLcjmJ78/B52P4xQJAQ1DbDI5kwiItcBZPUsPoDjDZbgxJU9I6TZg84S7
	 2tVBAncLzoGY5e9cH7SMoLZeZ1XF/TSIYdcPLDMpLFS2nCQ9kww+/qSb+Teoc4o5CVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TfyRmfdP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jbkgxZqk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B1B606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B1B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TfyRmfdP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jbkgxZqk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKAf3345175
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=mMu4bPBR/pmD5kyg4ZIct1uZ
	jRN7oEB6ERCl0qZIcxs=; b=TfyRmfdPnU0IyAR+yieggUMqAnKa5B3Mb/LYU3y6
	uzWbyOloDJZ5nz0fLMrBWjOL/sgRlTBplxcIhlIEMiWMUd7d2l5ZImjh4az8Gc0L
	yi1F2Bzppz0AeaC10yacRe85lwySqXJYd1H2nT3s9bEbJYuQkJG8wZEFJgiWdoDx
	Di4JmXFho63oH8TQMItrsf/zHAD/vSdUeZelEEi6xNDtAGr48k+IKBaj7tFKiWh1
	gmHsflVtJIB+90sZWlcrt/u7NfDw+laC0RW56Wo6aiGlI9qsCwV3SspZvP8Npqm1
	ta2gUX7sRkEDCAAWRzIsb99ctXOxav3AqqLikaQa95l95A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krb3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536778a8137so58463151cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251702; x=1797856502; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mMu4bPBR/pmD5kyg4ZIct1uZjRN7oEB6ERCl0qZIcxs=;
        b=jbkgxZqksRxmCagUazx6xkztP5a9VlREiPxru2zeNo6Q8B04LhbNfnBgUYLsSfWaXz
         gtqWTwPBBZ/uwQg/muJBvrHe2kii4MOu3nHnPujxHf03d3/cg6ejJhcCB8i9uEuebb9X
         LJrVW13ZYBgoLtu8zTR1fFSSSA9FSH+eFrtwjnfvBLrW1lUpgj3sLmVG/6eyN7auC7QC
         EAmk5Z17joqrvYU0HFEqWS0ofho55953ovNcFhOvq888twLILlzK9iSUJgYfFtpfSx/Y
         NszCapajW/IT67cGQOFPDUO6y3hRUdtCXdnRy8LqM0YL5I7gEb/sXNTn5BXpC6yRAoTi
         M8lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251702; x=1797856502;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMu4bPBR/pmD5kyg4ZIct1uZjRN7oEB6ERCl0qZIcxs=;
        b=AxaGkE3CHmNG+sW9zhtssmnDXQeMxJ61QM8z/dnIEPu58R45C1KXucuR6Fs5/Ez8Hv
         aM/vCp29lkpRUJVfN7B4BMV5RA8sBtCsGAgPKBW1is8BvGq/26HLl5fPEirecvKwiXPi
         2svsH6IhVsberLRePkmgT84APLn9Q3RQtkOMlweTeIv4vmS0lUxIq1s5kvf/WSPMY6Nu
         q2wbhbGe79YG+y+ZVABk0w2PQoYuKG7tT/mttboAbL9iyeQrb5EG19zr7gp3QGbkcRAG
         PX2KvgfkiSUjBM3nnsNoWcEiFBSnw2YHqK0+5Fn881rmpfP1RoBf9tupOLzSWp3hXeyM
         3o8Q==
X-Forwarded-Encrypted: i=1; AL+hErGpow6OeBaESZ7MxN26XX/1oPFZB+rEo/FAkJiXpFyyjqYegeLvgqOsvQckOxGUU8gBBjcbZ89w4bILJG4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ElwtRvol/NkH2GUSs+T4xgYL13XrHHd4diS6rVpRKA4kvRVdt
	SmxB0PaCSUAg0S+87sviSMCiqoov9gVgziglI2JpapOmTOEWkzGgWWHHwPrnlLvbfVH/HUX+Zpo
	+yaJepZWdsbn8lgrsw3WjsS7Cm4etlf8/7Xi+9k12Ghb8e0fMY/0rJpgLZpWhlhZzb0Q=
X-Gm-Gg: AZFdTZex2HUBjn7YI087Zup+VOyYQ1FHYhXIX3kmaDOCp9rfhKdrLigm7VeOTF0Pznq
	vtPAatBKvti97SnGhtYXqrvFgp2bSsWcbFgvfFKa1HK4KFf0XzJuDjO0ieB/G/jB27eWhjxCmfl
	Q0PYRDLCmGIHHYwBfaAlIcp9HTkjX0VPksivTbEgGgaMN8rBDxrTRJy5S2hbBCHJ6pyslL9nXiV
	E18uVQeYD5+xfrl52xMLqBXO+31berouF2IrBse5QdkBtJQoDr82IMMflCWkrqiwAA6p/8du+eU
	YaWgs9dcqocFwuOLqutN2b/Vua9abmwgcbqOrFatd7HGqml2rNI6edUA5cE6G3QF0taiSMLBIiJ
	aYBQ6azQCVtqHSq4sqd5e2JPWh8NdBhyQi2Emzb1o13GHCuVd9pRoeSaeX5UYA0JU7iMx/se6Hw
	==
X-Received: by 2002:a05:622a:34e:b0:55b:fb2e:a754 with SMTP id d75a77b69052e-55eab4ce328mr121372201cf.8.1797251701744;
        Mon, 14 Dec 2026 04:35:01 -0800 (PST)
X-Received: by 2002:a05:622a:34e:b0:55b:fb2e:a754 with SMTP id d75a77b69052e-55eab4ce328mr121371611cf.8.1797251701115;
        Mon, 14 Dec 2026 04:35:01 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae66fcsm170193025e9.3.2026.12.14.04.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:00 -0800 (PST)
Date: Mon, 14 Dec 2026 14:34:58 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 01/14] arm64: dts: qcom: sc8280xp: Fix fastrpc compute-cb
 nodes for cdsp
Message-ID: <osczh57rcew63micc6yyrt3qt753bjv4efr62sf3xxcdn2v6vy@wf5jwnlepuce>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-2-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-2-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfX8zebAyukXahf
 yILspzKjvDCKRjnRsZ9+vTDzzRKsQ2Vi4cqEv2XBthaOcv9ucfaZlUPc6gaNXE3QFxRXvLx1XuZ
 v/kYp3UsMxoDr2HImmpRrbzga9+2xr7I4SscC9cR8wKA0uMLp9v/v6cInTtHGLI0WnUqNcdAPux
 7ymLcoN1F4F6qyTpB6ev/n5jCTXEnSEkuqYYRVJTxDXldDmH/YbgnhxHEMkSmGYLzQtrBquepEe
 D+yvTKjPV4ov6rveniZ4mD0RlYNLI1lgzbRx7innmvSIOJQisk+KspcFSkdghFFT2+QpMYyYQ+Y
 ZhqweS2B5qau4DHrvb8hZTSgP3D0NRlAgxRdRnZp7eH4xMlc6E0ubHrpuQZUDBhqkfKTp6zjqkW
 opEo4KPWguZ1voduRc9PAsRAgWfSDy+c+Tj/GrYNA0yQuCH7pak+faZan8Ik/LVor1fovgu4Her
 vJaHwJxKv+50xTfh81Q==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fe277 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ElUkNBwdA5l1zHgjEKAA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: Wny2F-BUnTXxoEhILAGt-I3R9B87x_Rj
X-Proofpoint-ORIG-GUID: Wny2F-BUnTXxoEhILAGt-I3R9B87x_Rj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfXwnrYuCqMZUcf
 0y1qGgEdpuQ2JWDoijHd3du7r3/HstA/pLVfzyaHedwz2cI6iM1dGo8q+4rEreRrg9nF0hkJHfQ
 HWaDOt+sOZE+7yx5wrzB4qjvOh6dYHM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140049

On 26-12-13 15:54:28, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. On SC8280XP, CDSP context banks
> 1 to 8 are application streams, 9 is content protection, 0xa does not
> exist, and 0xb to 0xf are protected application streams owned by HLOS.
> 
> The cdsp fastrpc node instead describes compute-cb@9 with stream ID
> 0x318b, a duplicate of the next node's, and compute-cb@10 to
> compute-cb@14 with reg values of 10 to 14 for stream IDs 0x318b to
> 0x318f, so each session SID is off by one from its context bank.
> 
> On a Windows Dev Kit 2023, running fastrpc_test on the CDSP with other
> sessions held open, to move it up through the context banks, shows the
> breakage. Invokes fail on compute-cb@9 and compute-cb@10, which share an
> IOMMU group, and sessions on compute-cb@11 and compute-cb@14 fault on
> stream IDs 0x31ab and 0x31ae, following their reg values rather than
> their iommus, and crash the CDSP:
> 
>   arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402, iova=0xfffff000, fsynr=0x30003, cbfrsynra=0x31ab, cb=18
>   qcom_q6v5_pas 1b300000.remoteproc: fatal error received: EX:kernel:0x1:frpck_0_0:0x199:PC=0xf021de40:LR=0xf021ddbc
>   remoteproc remoteproc1: crash detected in cdsp: type fatal error
> 
> Remove compute-cb@9, as the content protection context bank is not for
> HLOS use, and fix the reg values of the remaining nodes to match their
> context banks 0xb to 0xf, renaming the nodes accordingly. With this
> change, the same test passes on context banks 4 to 8 and 0xb to 0xf
> without SMMU faults or CDSP crashes.
> 
> Fixes: 152d1faf1e2f ("arm64: dts: qcom: add SC8280XP platform")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
