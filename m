Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251739;
	b=N22cY1j27tH5HrR+/WnOu7NNLmQFP7dmfLmmBujxdHYkzctDeKZ1a7Zs/+smWF3PVD8/
	 rkOqUT5TPtWO7xuabR7YiFdZIq0mkmU2B2I/R4nPZJ74VnSM2eF85bEDKTuygGh68HDEn
	 02BZrzHBDwS9wxmiF9DD6pqiTPJBkXDbnejsew/vTfsENBf6XOf6RMiiC+VRjyGeKFOQS
	 WbYeQAGYCAhh4msjaEkt5289s39EeWog8ZhBQ18SbGvg27mHVPBNb8G3z6Whhq9Al5bmM
	 3613Dn93Fz8nzOw4YzX54SVARYffQoFW1idbSUR53Uz2FeU7E+By6J+0L4dNJPHCtPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
	b=iS4PlAFQa1uK7mEtMnZZO07Rw92d1HjPZJeP1qP2VJuu7NnCEnU1OMJBtRezd9VhvRxX
	 AgIX148FT4Wye1FPPbp7Z5WKDaTxE9EYw6c/KSJTSgKT1cUdHaocaoPudX1aQKFB71aIj
	 ghneWqdVnoCTTGrLzJgmw1Rzj+DHyYRO7z6TdovFKB9O9P8WhyODGJXd7BwLZD665+1f1
	 eldKaew0Mwrjr4KU38soqPG7lMzKOK2BGllRPHBspQqkMwDhzPeiKf5VYIWnARvG3LBIv
	 bcDefh63OUdbNFFBS0cAB2cHuMDoVVn3lRZ9g1HaWwpHncDmUyfLW/Y0zD1rKpNeH7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WO3iqkRC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LyZtaOFp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EA6606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EA6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WO3iqkRC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LyZtaOFp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHIDg1197320
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5EAgtGFVRR11Mmtp3lfAOFaU
	5Krdfldq4vd5dAPIFYQ=; b=WO3iqkRCc6aK4hSRze9aGQCwZk/EaIBqwVg2x3d1
	tqpzcakFP8Da2ZLzSvTJ+AOaV4BCbMAz6xinX5WZDC317w6eZMx/XWLezVjqtbZr
	G2FGxOpkTlmbrfFbs8ac1lc7Pqas26RsdlKJpuowy5jm5JaeLCvn5texuTh2yp0s
	TFeRUgwn5EoBKnMXipbbhuG/xWVjgMb0NAB2mTehX4+fMCUkPSrlvMAGooXQJb2z
	fCGVfnnLh+Sa8ZN3QcsJnpcflFW4vncbPaXlDRBqKIASFIPOFmMO2c1ge6l8InsY
	BsD8V6teOl4mCLqsn1IB4vCOJq1HNxeW4tQJls/R0NhLRA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8a32-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:37 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-91c6c1e082bso44301456d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251737; x=1797856537; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
        b=LyZtaOFpyUmsIZRB1p/FPGnyT3T/FxvoV3TollGAOEHzev03pyn9fP6oy7xDroQKIZ
         lyk1sVHEQO/t+MLhFHpRnuiOV97at6Mfu03pByyFyxnIfPXvx5fBzwouFSlcSQQ1pCZE
         w2ZbRLuADXoAa8wnRezrwVBnCeAlTuqj2QUNK+BdgV9zc08bzTRtG4/MBapwdjoyJJQm
         eLqYydMZkZywm9+hjSZN1ZpmYFREj8HTyYAvRtZ9xVKwsTinZk2x6cKd5636eikSGKUg
         toy6kVVdxp/Kqq7Cnp03gtRs/b9UpEjEdi+ROLmU6UQC8BqRKxAZ+woGOew2zpqom7Gc
         qPMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251737; x=1797856537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
        b=OnYpwr40fbf9h83EXgEyqqost3MZWNIFZ1o7ow+qlFkwVJcEFFS4F6C6GGrGoGLOiZ
         tXzBqFu6WOI/aoZZ/haOTpIUOOTjXGRXiuBPnFFY/nkNLgnQMNtbUK1CFbsUyT3bMVk4
         VA+z1vBZ1jLBj5j4q4R0tQnTzIYP+fQu4llOSLKdjxUrkBekxrRXtz8SDeGVZmKAjNHb
         2+uP4eX/gkjqnxKzSpljqWf1WeFOEjQFi8YyVu2hu9+jJ4KeINanv8A4tunav0TgagTJ
         LW+w7pAhJ5MgY7F59R/tRsobRPZinfxYsljS17Qaqb1biGHVwl/hJ7yvRf9daO8fImsT
         ffLA==
X-Forwarded-Encrypted: i=1; AL+hErFtNFDsJ9rjBekLO9RQj2iOr+Hnc1F52eKDaTiIKHTimGABS2WQUb0zFGuoWpF59OMncZxxAwEWirt08Fk=@vger.kernel.org
X-Gm-Message-State: APuU4Z97DIpvk+F84g7HwJQSyIPC5hOhgnCP9796tqDa8ijGgIpu4FXH
	tjodXOXgaYXaqS75QlH5ImO/3cVCLfJgts7fKhuc+l3xOLOtXA0kla6Ow5EXfTkQQvmAYx2E2zm
	kXK+AlrYbtg7SybC+xQPJR4gRn3KIg416Nh+mqRGtyNJJm2OokVH7Td56BmcDI3+52VM=
X-Gm-Gg: AZFdTZdw4BgNPturZ2lFsgnhFTiWBFuSP6l5afHrBE9IOfIcyaov+4AcQwTDzGvGaP8
	Z7felxpAewQ3qu1MKEFEFSQJ7ZyPg5FlCGYaMyaCXMC7lV2IbERwF+z291JuoRY144g7YpitSPH
	yutZWwTsRz+lu8k5USxbNYIQ621tXylEy0Aaj+nCpnHiM+3WMT9/YtVCdgxhc97jwPVxsXwXoSW
	+r4hCiBf0tcXEC2hUg/xx4kSMBGZhZ4OKlYIfdbtlY7cqDnN0XNNbAD08cGsO/eMO64/7as+Mxx
	9mb8+/uFl1MqsSM1spgUlhVwYPv7dDvrjUnBD2L1kohV053XmX0mQtwaxw8v7Jk6W0REZ3Sc+d2
	aON4AcLxJ5YmoyKgVps0i1ynFU5Ha8bDv3Qwv93GlQf3Whj5HIvBjWa8S5rJhEYZqUcy7/tG7
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61543921cf.32.1797251736888;
        Mon, 14 Dec 2026 04:35:36 -0800 (PST)
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61543301cf.32.1797251736242;
        Mon, 14 Dec 2026 04:35:36 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm9833311f8f.37.2026.12.14.04.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:35 -0800 (PST)
Date: Mon, 14 Dec 2026 14:35:33 +0200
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
Subject: Re: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb
 reg values for cdsp
Message-ID: <q3zxjxsgys2hfhtjg6dwjioobko76gmphkfk5mzw4eg7li3l2i@2qnso42aqod7>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXzSWIbYc/S6Id
 e9AixQktzoO0gpMQh4s6f/hmD1U65HLAeH0yTeS+IeiMmlV3xb6fpqnt/AJb/Pt06RNKsjGnefz
 3z9AGowVALf/pMSkzWHA/3oK1tAjNCc+Ls2RwqWwyJwT0tCuwT5L0Hq9+HyZC4ddqnwBVrpHQNz
 fvpkrpgTgaXN650zOK7x+TYEkyVSQLaLFEhvJM9T2BqsEXFz8inozOy9dnz1HgZhAYjys47c1iM
 f2yDGZJsAVPid8bn/s27Z6KaeeHZ/ANaSY982gHqPjmoT/2UFx9gAduoM5THvnhkCD99VDGpwNa
 dTjc7mJI3SqjPHywG0tlXjxd8q39QMQl5fC7w4WOltjcJXnQ2/n2Pr+EZJN7KFJW51eUss0yhWl
 o02mUhAfgpDlnz3Ma9xGgjWjna7uwyiBuwXgh8ooR7ITw64+LmnTV50mxOUN0WE9UAxmQB2QX5u
 b/XYtHn03xH5N3922cQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX2JIBJ4XLj4Uv
 T+reaJCgdhLGhwmt8j326TgyOTfXrLXS8T1DsMx5eo7iWX6ucxnhEIflLrs3Vi402YlF5T+5MVn
 DuRUjrrSmluv9wuBJjVtphdVxg7yUII=
X-Proofpoint-ORIG-GUID: Z_pJYp0Gv0-uiBR5kXqrOI0yoc5MjCO3
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fe299 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r8lwFQxRa0kJsQyWaBYA:9 a=CjuIK1q_8ugA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: Z_pJYp0Gv0-uiBR5kXqrOI0yoc5MjCO3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:29, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
> compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
> their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.
> 
> Fix the reg values to match the context banks and rename the nodes
> accordingly.
> 
> Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
