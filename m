Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728431;
	b=scRTk/rLeTE682MeqcegQom4V6IEvIrxcU+em9jRkiw3Qa4VJx7FNHswQGj3VfuENUS1
	 EtsgcKjHpVEdSly7zoZKheIZMfuYHP1T5R7TV2Sj2uPSYjQ+zdUm/bKthB1sqTGYUICph
	 /U7BeisYabwLmxIpbFQSkKzY8Fr9eodleOpGCAfGlGRTGlCqlYR7gMtkLJG6ufBxkOjE7
	 jKUYRUwyuBbMXBj1KyXviDmhIJ6OqiBgYQdCMj9Um6jxNRdyzJRKFG+zatI2BPdlIZkZe
	 URKTc86oFEvYQefQfinwab5E0Y3mUALDJLFYkYlekr7MF1vU+elB74q5mufO187pfqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QdB9QpRgEe/gbHCAxx7rpg6vfoZqzmiMFcxfvoZ1Has=;
	b=Z/3QL0NpD4JOD+LjGfoay7k4tjRNPCCizmnMypwAECW4L65RAd0TYlWEhi9efjxUY9U7
	 o2mhw1LSRa8HV+2my3W700XUWCOn/+R6+uPWihnNgdJo24chkrW2j+a8rf+oi7uYQwg3X
	 uTwdoBNLDsf7RS7fpVrcByEHdrKFmm+KgidDfbUQaC7AgFAOxf/N1VJqZhKdKDXBflRUH
	 4t1BGkIemqU93Of0qC7+2QSc/GyRfEnsyJC+vqWxBPR5fnL1Fn+0CU2x2NhygUViQHtdj
	 62zLuXDIbzLcmpNyVxHvVEVoKqGiwNy2OGikk3CHRUtNGWBDK9bgzkwJLlvgQCMWTew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwQrNkzE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T363P75B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCE1606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCE1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwQrNkzE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T363P75B
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86B8cx2547959
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:13:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=QdB9QpRgEe/gbHCAxx7rpg6v
	foZqzmiMFcxfvoZ1Has=; b=AwQrNkzEthrbAuQeOPBni5wM9Ytc0OoZDUbMLj5t
	rkUdmJRdW56ZJg10JCd/VreX8GSUNzwUtGYFzPZbUOWm73nLSvORR+enZmxGL08S
	4jSiVf3xZWIrMBH2v6P7P4yRRP40eeR74WMJWGkd97ZZbRoBLb44CaHMTnVSzuyQ
	YlUGLKxOAUNFbduhEumlQ+j7buehQLj/x+lKGuu71w3CbcieeOpkQH8j1cVJMA8J
	D5YCpPK0Yj7n9trvvFF0Ky8S0cTu80DIbsyWBKN1Yp3N/2FFUZ1hsplyKCOlLOMW
	VAYiBjSnqdiPorwXynPZ0H/PAFzfXgFwQ8SkBrtN/31xHQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3bbhs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:13:49 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9997828d6c2so732046241.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728429; x=1797333229; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QdB9QpRgEe/gbHCAxx7rpg6vfoZqzmiMFcxfvoZ1Has=;
        b=T363P75BsYyPxt8Q41/4+kShab3iHmu7r9vrmc5rQAnt9YRN0kxp+7rsHPw3jpbvtS
         +ISv8EDC+d9bQxbOKtWlmPt92yqiqJI1WGulTugp4lab2kmXFtmkZS3+nSiqfyocLnL9
         qtMC3tZK8/0fs0yvP9rcP4Jb6Ny/NDNQKmkYXpbMVrjgmXO4MZSFRpuGr/XVzcWKQ3aA
         pOpYOvHDtWH9+1GZsyTVSAufMGfKdoTo/xGKRD0DAZ0BHkqaP7n6gVfx1mAdnU1XXjmT
         Ew5v57DTxUlcDYlvVclxYesI7X8Fc+8nowJGuAW3fJl3pzl9ryOlCeHtQq3+YTpoisx+
         uahA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728429; x=1797333229;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QdB9QpRgEe/gbHCAxx7rpg6vfoZqzmiMFcxfvoZ1Has=;
        b=VukxMnBGcPbL60yRPksog0mLhtxlr2jXhc9NQUXSO+SFT5XK8ThBhXf5zeS/A54j4n
         q8Y++XkSvGJOb3/prVJVsgHCBuid88rLA0ZcCwxJf+zsWGLRQhVIGU0OMQWgWGwJemRb
         Xzth0s/iVyrxWbzJtxcRczZU38B1r+CywLewXEb5Z83/GCPX5UWiOU2qybLpKcp4Pqxd
         l0uvyMAkqvkdcwXHsWl9lj1W8p7Ugq3xFlHcFsYyX458ZL8dyJZ/ANq0jaZXW2ObvH1i
         tMzPNEz/zd+bS9cl6jUuIXO+fPW/OfnK1ZKxHHY+B5NNZt1Le0K0CtQbnVYarxv4nNJ7
         iDdA==
X-Forwarded-Encrypted: i=1; AL+hErE+c2gGjFDawKgXPWcf83B1Cyi4J8Lm9LfEoNMKmT6bF9MHd11X+zSrLV725h+g5A8fMaP7LlNIIvruNiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEctKWtG23/kIoAE9D0cIdo2pcdbFIHeP9kJMZz4V1Vn+R4n4cy
	nthT0OlA2MZxC0QP0bwpWWvFqvR0nz3uQU35cM2DdAVultx3gEL0DZef6NNpgrKg0SMLzYVr5Cf
	IU7DVQmePT+vbB8Twao/5ulIchT8Xwkj2DYcR5wRZyM+wLVTdJOkUAl/wTftbo2LSSr8=
X-Gm-Gg: AZFdTZfCIxbMNjpiH96VUuKEB97XNGbq6TLHzl1Cdp5XaKcZx5dXRXSwEp7LQaXk415
	A/w0eqMgJx7OmvcoxlwRpDq+1oG0GxrYODMtc6ZId9kqQ+jLfzcyZlQ0THg6kY3ln+iSzjbNpVF
	CO4AY17Ne0OEKtBa3av262Qycy5bPSSoZs/pFFg2Fgf0LN5uRAKXWiwPpYsk/1fznQFcsLQwd4W
	HEfoF9w+gZfAft/vY2aeZkc6+feWeAq5yDkVFqsnVHRWbcTRfuzuce2nrqCiZ1ErAFlpWPwt4ee
	HIlTotHwsGeUyNyjRop7FEOuEgNovHg+I1pBCElv/M6iQ8P4vNe27+byohDHGYEkxX7l8WgD2o9
	DXCOLNQAGTDY1TacLQaLJPTKkFBw8Q2Pwnb4Au2lZJnMIboNQ6O+nRai50dTYAA==
X-Received: by 2002:a05:6102:26d1:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7daec8043aemr10844499137.16.1796728428487;
        Tue, 08 Dec 2026 03:13:48 -0800 (PST)
X-Received: by 2002:a05:6102:26d1:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7daec8043aemr10844474137.16.1796728427850;
        Tue, 08 Dec 2026 03:13:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e27sm29537560f8f.21.2026.12.08.03.13.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:47 -0800 (PST)
Date: Tue, 8 Dec 2026 13:13:45 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] arm64: dts: qcom: glymur: Add CoreSight nodes for
 APSS debug block
Message-ID: <sjcxygmg6sejidin252s63pmxts6ncup2t2vk6vjj3acizzix2@ctxawxk2o7ss>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-4-4e3f42b072e4@oss.qualcomm.com>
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
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-4-4e3f42b072e4@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1EfEfDjkdasZ
 6/olU3uM/CTk1Kdn2Vk60PRfPtzYtVbMEnOKNMAggUSBZV7OnikRe4+JEJtIno9HzdOs9Ly1651
 8R39Ascgpd2yfpy4MOa8SQLJ+IrrlakeJEh9FqYU0UUWGfIMaVbQlG1kTADdDWRWeRJhz151LQz
 sc/BJtxwCcWGRDef0VxecRceVjk6Y9Cvlm5QoPGH3tMCYwySgdw2AheYE24JwvaDAWek+DpeNQ9
 EVSacBNEOJWjyOq67ONc2N2RltgsV28+N/D1K3kq2VJPbB4ssjlDBt1gQC2MPKUf4wAGmqiE/s/
 YZ0ut0ANoyXcIDDzbBrKv649k+p5Yuze5lGF/sfXgPDFGZtoa9Pz7k1LdB+irREnh6V8v8hXz3l
 UDzHPNeVvWhMl4rw9o+89zNKkiMW0SkJdJRptXhSAMrmcSqu8piIOIrIdmUCnwg/z4qN9vcHcHn
 caD8aSfiR9z7bWwvrsg==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17e66d cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=atQwI5qWBgkD19Wpt5IA:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: PuRkvAQglPzp7yMmrEjZqvnnKhr60H6J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+E5MqIWp7Cqk
 pss2xIlzpDimuP2T4//Ed3ct77Axee3bcd/XuCNnSybSKc9BmM1glTxM+0hpyonXKJmv40lt8Ue
 E3GACtM8B2edRYXpS8fV18O1r9FF+f8=
X-Proofpoint-GUID: PuRkvAQglPzp7yMmrEjZqvnnKhr60H6J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 17:57:06, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to
> enable ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated
> always-on rail. Add a power-domains property referencing the
> corresponding cluster_pdN domain to each of these nodes, so their
> power state is tied to the CPU cluster domain and the runtime PM core
> can power the domain on before the devices are accessed and let it be
> powered off otherwise.
> 
> Mahua is based on glymur but only has 12 CPUs across two clusters
> instead of 18 across three, so delete the ETM and cluster2 CoreSight
> nodes that have no corresponding CPUs on that platform.
> 
> Kalambo is based on Mahua with the first CPU cluster removed, so also
> delete the ETM and cluster0 CoreSight nodes there.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
