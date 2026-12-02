Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202620;
	b=ZW8AUZKDOB9gyBpa4Y5MFRKDhHGZprY+hI//544TRIz3W6oZtQKEwoBnhC/ZM+8gO0n6
	 BcSPyZHhfY7wT1/ND5vbbmyzmnKuro3rpbQ9KU2BIafpyy5OPx1t0F7qajARVwYGb8/+s
	 9xyPcIBqJh3pKl608WZ0nUdH1kxdN9IcdCaspDBSRKh8x0rHQNdRqSWpf3C+AtFMtjQ6Q
	 tHIKt8qTykNF9E2gASN6W8+FVlDD+ENi8ELxgW2Uj51vTpwIxz/9Ccf9Tj/XptYK6Aj1w
	 jbn9XR8cFp/XQoV0weQIr/OFYkown2nYtCN5xMJHHlSzm7MAiu5Jj7NU3s3huwPhrTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pIbZTtOIc+zS5wwgB0Z5oOREy/O/hZNgGZjcd4Id6TI=;
	b=hbwvf1qx1k1fNnZ0YvvegF5r+dBWI2w8F1QQOc5rf0FYtuHqs0lM4nfEBsTOAPcXVqEV
	 UdRWKJ5eX8m7dcahB63KLsi1Fppln1WJAw++4xnpCYhQZmRBJoAMGMR2wBLZlrodmM9cF
	 d8VnW5/xTOwtlrrys2fnxYAWmR2QAUIy3bo+DDNmIay6vuAy9MjepX37mpjpERdSK1CPK
	 nbKgRBhjXyoYKxtNNnXA34rr7LABClGFxsFK8nPMuCqlNg5qyNLvvdMg6M3T3oPLsAIJK
	 T7Vp0qihg1U0v6g+9JkLyuAr6q52OLuLWqhLbGgiDiXdY1JX0mSEUhsMFFaiNsRhp6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXo4GjPr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="b/5+uD5b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C60606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C60606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXo4GjPr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b/5+uD5b
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qFI71566908
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 09:10:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pIbZTtOIc+zS5wwgB0Z5oOREy/O/hZNgGZjcd4Id6TI=; b=UXo4GjPrOjtk7Z0h
	upswrJNjY+pPhffek0RzRHBpPrg/gs50pdX3DN5SoyNdvx2cicHo9+p/dsAFgHs/
	VcOVcF11J28ybZRucpkMqZ3J8W9e2Ta2G+hzCHUb5zMt0H0L9Ki7SDmgmGDhxgDs
	Rczh00N3hCXVj45T1TCPpyMZi70YdPaUgAoOB85U/EjMs2XEPS/dZRj3jJsQm0is
	PBnS37uIgeyIe/PTf2o5DkNA4lIK6+BRZCFKmhJ1/idtMta8QNrrXqks2oAvxJPd
	UJSGEgTjf9MMbnCZViteatedcMHraPjuvc6jzXKc19Hg7Cda0LfD0CPWC4ASKnnz
	nDC+BQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8appq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:10:18 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so19010931cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202618; x=1796807418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIbZTtOIc+zS5wwgB0Z5oOREy/O/hZNgGZjcd4Id6TI=;
        b=b/5+uD5bD2wjopt85gjW+uIx+QWN51x8FvrwhPQYhlEZ6PqSSX0/xDG8a9qp5hjTgs
         R38UtnF2hUZajdmtDcTN0vaGS7B+L8kDwz7A6wykSriumwgBCYDPrUWFNbXnfl1lCjnM
         fkzub91tshAxUCAUL/ucCPaPAclj1nXzC+emNX5rFHoep0lsxtJfM/F0dEdcxnx134fF
         1dCFnPCGUZ1Uk/TcvxPSsOd8Zj/NOXrplrwKFOABPp9RT6xzTfmdRwG3nWLC+Du1F/xT
         Mg8ndWDySXi3DARdluMr32odfBPwDTmw2Wc3kWbaw8Ty5olzySNK5MP382ojqjBP5HQG
         MWbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202618; x=1796807418;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIbZTtOIc+zS5wwgB0Z5oOREy/O/hZNgGZjcd4Id6TI=;
        b=2SBYW7QuIDABr49dERtZacOJgTADVYl8hFcJzEP4uqbEyf/nCXDCBSda1+Wxnv2fkF
         O+BMlNM3WWKE1TUQaIUrT63jWBlkZugjhZax3NThovfVByvzHrCT5WQoTN3NZKGteF3x
         tEOPSbI6jIC9bCnOA4ESoFBpsQa01K4PIaNuUy4MTs3wNXWphtPA1jrbQ0OaasVdZHTI
         1ZVEknZ8G7xt6cZZcv2j6/u6BVv7q3s8YGIhyl48u1s5vS7hiuWq+8Hj1rp3r/9V06jk
         At6oJJEBuHMqTjhcfImVyS1ptOIQ8Ls+sDJNK8wYAebvXtVv/pV+Yhhi1EvljuoPupEY
         VI4Q==
X-Gm-Message-State: APuU4Z+JG6ppumlPb+MWUvMOZhoPTUpEe9CdcTBn447ChSkufW+2aVOn
	vaEdC21xI5w5k0A8gTcV7bhuNRgFF8RbzD8qMy6ASjJj88Bq5YY4FZOnvWbWK631P/qBK1xy/4K
	25dm5UsN5X4BHG9/fZSzkLBhSYrjSOnjSo/zEUHm3w1PZKee3KYjZwEeNtKilAhtZiXY=
X-Gm-Gg: AZFdTZdakkRXpOQjZ2uOsKwiPltX5ZYnL41gRkFuTtDGk0cCI5XqsnzpLo0usKklAGs
	HNN+QHaYDhbvkQX7NB2Ab8sFBpipqGGvV2fpVuuThrFReKesGS3nLXDtKvDwuxzpJ7CQK5VKZR3
	lDGMG2nxTPItZaokI9NvJz7cacZSOE21w3T0u+BQxT/m0ILHrbxow+1JDj5mnNfcJWTfLAvdQYE
	oukI1tRLtcZ8dSjw2m9klQxehJarSfpZ2r44Fbl3oYJ34h2ClR16kTSksrhof34GGbQHoyhbGZx
	py9h9OCYEQae7WyggOS8RcNIE4RrvRXyI2SsC8fbMH/57U3On1h0Z7qZFCo2BFhi4MmM2cN0n3D
	N1kro7gSGfy8XoXXeqwoMwzzCDslf+F+FJRT1kAn+VXbyui0LsnFOcWy69l5TRzBuMaoPBg==
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr710643181cf.0.1796202618183;
        Wed, 02 Dec 2026 01:10:18 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr710642881cf.0.1796202617757;
        Wed, 02 Dec 2026 01:10:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1329673066b.73.2026.12.02.01.10.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:10:17 -0800 (PST)
Message-ID: <f961a479-0ea9-4224-b76f-32e3b5950457@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:10:14 +0100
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
Subject: Re: [PATCH RFC 1/2] firmware: qcom: Introduce qcom_secure_log
 interface to display QTEE logs
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
 <20261202-qcom_secure_log_rfc-v1-1-9eaf98f14605@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-qcom_secure_log_rfc-v1-1-9eaf98f14605@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX+q7/8rJ+S73V
 CjG+kMr8eQtNe8XsqYRrUSOBc8cedW6tOQ/woZHJqssNCjJOwC7vez/hwke7JkYktQSCbs+STLP
 HnxdslUAJPELlpUdiKkoQIaLvD65I24=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fe07a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=36rJUEYUbTc5H-qeevUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: gFtNpwa3BPDNMuH5glvrhFBVXcMCTb_J
X-Proofpoint-GUID: gFtNpwa3BPDNMuH5glvrhFBVXcMCTb_J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfXwb+CpEcZBERY
 Lvj1S4EsVkmnZRTs9hOgdUW6p4JFWThzp7wL5Bps7or2T7C+8+PstXxnnEtesk6a3XFHRC2m4F+
 XISf+hRWM+R5ub4vFrQ2QOYCrR2MKOPbNoD2TX7bcblrV2QEpQA1rON6HhsZtCdW9nFE68WYLna
 2HIjwqwLTrNG3yOCaAz4/4tYd5rl2o6JKx9c2ddXOSIckAKybETIHogNl9w5YPfcKUGD6Hz4PHx
 9wDalBDF6WMBLRv95Yonsfk1XR/Gr1yY5+/QGpvHJl+LreYUeOGwAOUgtKKnrkjM6bGX5PRS7Vz
 m6uWF135xJSV2o86uNTvck0k2rhPRLyTnIUORRmGvo0uu1KYTztVnSEpH5NAA98qxdaxfPQ0hw3
 K9bUxWKvFRkCTdRJOzgYZxdc8/OjwbYRl6AhHbpf4G7cX6rzqJfQP0ZFCajnD6Zql9iHMjrw+sd
 vOS3uL8lMNuoerIAIlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020036

On 12/1/26 11:33 PM, Kuldeep Singh wrote:
> Define an interface to basically map TZ diag ocimem physical address as
> per soc family and ioremap further to map region for userspace access.
> The ocimem address is roughly same over targets(few possible values
> only) and hence, maintaining machine compatible list and size for target
> family.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

[...]

> +static const struct qcom_secure_log_config qcom_secure_log_configs[] = {
> +	{
> +		.compatibles = qcom_secure_log_c125720,
> +		.imem_phys = 0x0c125720,

We already define IMEM in the dt - just grab a reference to a subnode
of it (or better, bind the driver to it)

Konrad
