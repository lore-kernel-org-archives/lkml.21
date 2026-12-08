Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728670;
	b=3pmjt9an78zbII3+53s1fW8iWOQkzRHRJQpCaJkhB7TkUeIX8QE8Ii3YSDfY7B57NW43
	 UVrFPPSHquClxslSWB6p59WUoOXY5meaKCWzh6ROHZjLpjVhnkEfxeqqA/TyZzxXD/sN9
	 WXSfEsGHHWJbnUO+rBC+GYFV7K5QrvRwT6o2yedw5bYlTkztwwaLdbsI3MA1cjhMKP4tS
	 NHVY1EDMY6g68WzTH7UH1XZK6WMIHA3Ob6DBCCLu4MVbnaC/hR2MNgrdWDP8TVGAfovrP
	 r2PlBQsKm2ZenXelnlNTOsgpJDz78dTHzGmhIUm0E5pTEoyxuaBYD6Pc38Wwzb2OrZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Edv/+5r9SeBqAR4Qcy79WJTM7Pd8aSPFN4QkbDf7rV8=;
	b=NNXDehjzFYshC6tP1NWco2VfToIn+9cgU2EQC+CRlqMDpo3cX4jVSsHlICBuE7xv2Nzr
	 p19ynR/IkgooAe1OfTEsGdrpDv5NG3uhZuwkCX5fNtX6MFTcwSmGftGOYuuc0sh7LmK2k
	 AkBGdib262TvRMr5EXSq2tW2nqXljstz2LpVwT0fNOxWdkwbkLf28DxNMbJnK/V/KD/cT
	 Lvz4hldzzQo2RCUb64ul1K3dcahDPW4hRmNor9yQDB4tTBC8DqJjx9thW6cQ76c7ROAiI
	 CTBQ631Z5z5YaAvF11mPKAgGgeVKjbckrPDDRm2dmZTZwth2mP6OkxLv620V31lYiQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMhdMM9l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFtBGhzG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58261606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58261606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMhdMM9l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFtBGhzG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887HMY2872460
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:17:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Edv/+5r9SeBqAR4Qcy79WJTM
	7Pd8aSPFN4QkbDf7rV8=; b=EMhdMM9lwXcGiP20YY9n68X23ykrhTCnwCgA2j0l
	VorfqhtLki/QOAE7ttdyYj/t3EqCOW0PRgtATs9BWDtVBsRcYYGrBLM3ehYvuyBo
	ZnFd8vf3ljC8GmjUuzOaou3hVzUxJqTic2nRgev7SH5Fuzq5xQ7kk7txoSWGo/+Z
	UxAj0WL7Rw9G6dgFDlLTiBwnLY5zdDEZOxhX2qfkOSeWH7HbO+LVGoU6QwLn2Qro
	MbnG6d3+QdDZ/m51nN2Oghcbp+ORZ4R6yszc6+FH55VmdjQ2bOfFtp+VPkn6ofan
	NzlQhHgg9XUpmL4Yg4sYolZ+qcUpveJ5WE/gGUdnvK9/9w==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8nkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:17:49 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc4149b885so3363839137.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728669; x=1797333469; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Edv/+5r9SeBqAR4Qcy79WJTM7Pd8aSPFN4QkbDf7rV8=;
        b=SFtBGhzG+mZcq4poEEW2CM85HZpBhAf6guPi8mIp5dZ2anAhre8HkO4qyePXsctePL
         3wnbETMZ6xZ4eIOdyC8hMSTDxFJBICfvzp/L1FpRnXvq4J0MsAV9gsXAH4fV/WswB01k
         d/Fht9v7S+Yjv2nh2zVpUTKPLa+rYmmK9eNy/VXTUzOn8PyLVeP46y8YAx48tzrDROoo
         gRQIXT/e4a3QmX2/nrHHBtFEMlplPQ48sFOHN2W+ZDGcEFnyrN9UcwHw65u94J02Duv4
         Wnki7iDquxiG/Qojzo+T6V15pHfGdgxOxRHRYE/keDY/V6LV47ArIRvFMMjQ8fxdf2Kc
         ucCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728669; x=1797333469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Edv/+5r9SeBqAR4Qcy79WJTM7Pd8aSPFN4QkbDf7rV8=;
        b=guiNamGnXuRdJabloElb1ZV2q5FFvsrFWo8TUZjnjOQsu+GReHqWOBWtcVtbAa+Zrf
         /E7p5RzBxZBkFE3D9OG1TC+trAblJRrGV6qdN14HQbGFC1c2zT8c1e2PkJDVfnEEaqL6
         LgcDD9/w0ragcEHRaGbYqaLmGkmX31V99G4qNs1BCJhYAYv4J3OmVmouGWRLSc7HGMk2
         4yotef9SyJ1qYUMke3p0qCz8fMuW+6geiAmHv+MNISIgm+B3/fdJSXSRQWjlO7hlu7t6
         SUYaFYE0Rn2oGwAj3dMof1tvmZswtcdXwqhaS4HH+qkiL8YEat598xWrXjQHkPeSj5M4
         LbVA==
X-Forwarded-Encrypted: i=1; AL+hErEIPm+Gflff+DIUOz98BBU8Cw+Qah2/440YZTneeJ6EqaZKgUKrh8qUdGGUsJuMCKnnoUTzuAxJDUMJrOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy5ilLieOQ7s3wSWn3qIsP2Tqt3zquFWS7eTgO7rp+NI0oqsJM
	zk52fDWTKEgi0FaFpBePzfYYvClrtZcYtDZ8POeb7DpF+LmX9djWms2DGOQ8RIdjrU3FNkJEvBK
	3e9+vbEegyUOCm8ySgmSj17sJJrclP5yV+gRL36rjeZQ7Vlwfmnzhxn4onc++4fU6gtk=
X-Gm-Gg: AZFdTZeo0uOUbZgBJ+/KIRwBYi43k+/HKJ0Sw7NlDB13cPdeTdNoZXZcX0mKLPRSS2t
	Q9Csu74aM5ey4tz3QTJLEIQ1wYyFuH4e1NYXHEnQ2vAdUdd0Ddz7cQzvl9mc3Vl070TojKkPjYG
	VLUKFIwATFesra6/OxxHNP3xTxpK+O8p9UHpzm18BrxJRBPw8xXP0sueAc7TEC5G29Ref8ZzLgg
	zBHCJ3KaLv0ATka2okY+bGgW3nmfRo1dCrT9U4OchR3nJR0M6VB0BswP04xPx6miK56RRr0Xvkr
	K/EdRqw5mz2/1qrThSG3IZShwe51Ox0TQxrD0mYlml0eS24nvCRtyS2lEOXlwy9PYIYS58mVTuj
	1BW7D3nlWj4dlD1e0WQc2hBlAk5eE4iRP9CdJUiXjogQLGK2VgBAWgtM+sh2SgA==
X-Received: by 2002:a05:6102:4186:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db12b328bbmr6664286137.16.1796728668644;
        Tue, 08 Dec 2026 03:17:48 -0800 (PST)
X-Received: by 2002:a05:6102:4186:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db12b328bbmr6664257137.16.1796728667932;
        Tue, 08 Dec 2026 03:17:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dbf82ff3adsm9990508f8f.19.2026.12.08.03.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:47 -0800 (PST)
Date: Tue, 8 Dec 2026 13:17:46 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
Message-ID: <soybdx5x56p254ncegkhzun65k3ydgq4q5uipid4jm7joogzhu@fpbpxk3tfz25>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 0u5AYNVg9skmN-9abe1yPTFk3WOSyjw8
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e75d cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=vtOBsfQC3umbcw4rDaQA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXyvpYSGK9rtKx
 1XLhDDwq0e//k6J6AVFHYWL1wEaq9YIzlJW/UA9wl6Nc4EPYpJPMbI78Imf5IdFIcjx7P3pV+Mu
 ijc/JptEgdWyDsStLIUM3HQEpAJ3+J8=
X-Proofpoint-GUID: 0u5AYNVg9skmN-9abe1yPTFk3WOSyjw8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX6i5gtUD5G1pP
 7oZAT9Uj702y/EW61PXOvBxq7evdG6eUESdJbHtLRY36EQ7BLGNrS3Y1dqykgnQt8sk1EDDwgdR
 oyCMHPAveE8Wc/aWAhRTVksEtz59qBdO0sKE1JtfMkAxGrfZk1qjgEFd6/ihHRneriIuRdCHDk4
 xb8s8ykXQ/li0CbZfIGupWUdDKNqBBYkIhxQKl+C3gONWd8KRAFV67+ai3SCUcHkxj5TM77QKpW
 AZFImMGm8gR5pjpiI9e9pYgX3G97GL5IftZ3u431paRjWoJYwS1rmrSwsyDEEC/y5L315SeNZoR
 Ig09IkWMszPJSF9XGGA4cwJVSahT7oY/Rd2Zr3FX993ZPNOv3x32CMZzpLxjRCX2yjXess2D7CD
 VNTlC2Z16k+KemOxaVAgpGWmqQB5A5YxvJfXERFHiXt/LUf2wk3Bhbzs2ybWBmRCFzvmlKxCsMw
 iFTljRLdsBgmelNQsfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 18:23:53, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clock GPIOs so camera
> sensor nodes can select the proper MCLK pin functions.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
