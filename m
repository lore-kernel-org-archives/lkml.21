Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506040;
	b=wWalRYdmzWvBX9cvHiJJgHJtm6qxN2XA5LrJfMzQi1OB6LdbphOMQwtr1tB1FRi1rCoE
	 LtCbt2mPxkUS822ZfthhGO2fbSXyutmEgp+bsgZDsW7/aIssT0PcV1ml+q87QkCLL2ctA
	 oOUrSBx9I5DAvhh4/hS73vjLtrxjqQF5tOm/oG54GUiwRD3uNPsA/SSprLoY4iPYOTFZk
	 hqOEjbk349MTcEcvHk+ukREKLyC4la/IVmsrKf1jc/G1GqFraccx0bJu3THFV1hw92+fT
	 lqq+MtARlDgdXDpNb208fn6nmJ5zvqVM16ZjyHm+nlhcL+vN4xIReTOyI7eFPDxetaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=;
	b=D/8+q4f6lkLAUssv2k26Rz5gSx84hZefp/SNaFBb+61cAvOb4sA2ykbEEFFHo4ERXhnO
	 aLSkDMtUwwBk1/PBxL6sGqrZehoIH3Tl5zTVc8dbzgUQzzByScv6Pvn7jsmuYbHb8OQlU
	 5H+WLUW4rz3uagr+ev32IIQze0DBprEYfCTi/ka2ptvRQU/aovNweSnCo44YPRiWZwTc/
	 pQen7VWSVPSN72dib/7iBTQjW8xQKNgvlGrKGy531ghGkY3tdyYgLper1pFfvsjglZAuN
	 MNoDUopbjjnGc4+ZHKLXGo2Jqpjld0DGO1axpiJmLHNr3y2RCUd22/qZhK27xFPGDgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=djk3nqOZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCLQrDo8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0790F606A686
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0790F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=djk3nqOZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCLQrDo8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBArqB2339351
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:13:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=; b=djk3nqOZ18KC6c/S
	v2s4chlUS5x/QfpgKujeGhou3HypqlJVhhaqYZDWjmr8XRe2MvValO6ahxBNFFMx
	afDoNge5Jr82C2vD9IynFYZPyHFb7vw7M0XPlDZSYJ+XGhwkVPU/snY0A3eLRX56
	a6kirK/hE7Gs1D+nch2jlSNvto3XYa7Qet2P020VlI8KqgREnG/a8bA+4BwSgBWP
	qTvHU6eax37LHUJ3XdWQLcnUwNyIOWKM2uGSCFMpvyGDsASmaKnnQe8MJvFgOA2c
	C4+Vf+S9YWGLnLhF6rQcpVt+G5fknsm2DlyrtaN08LUUlexXC0hbPJAsGuiG6HKC
	6NSaDw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjawr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:13:59 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e38b1d393so17396385a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506037; x=1798110837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=;
        b=CCLQrDo8DUUjS1LnDtAKfrqOYL/bDE6DPUm2F7ieeRyWTBD34rRbEmHwTRyT0Ezlhw
         VG86IW9LYaxH80ZfjND1xDtMKKBFGee4f+Zx8ba9m9RnVu8ttT7KRBqu2VLFheaRurPV
         74OMqF7UTPTJsU19F9od5AjIQ0ZWvvvtbZjUB0Y8613cyr2Cjigz+m4DUHKr3qhJ4pIQ
         yk+MUrDQ0LVl+mx7aQVTMaqBfiU2TAVzU53yYDShCYxx3a3ZpQd0zV3w/hVxyUws90AS
         5aIR6UxqYmg2qWjQQ8jBKFqflcxBLGaJ2O+Ut+1qFt5PgkOyU2zvkfKAqffkWBnv3+hM
         qQTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506037; x=1798110837;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=;
        b=AnieFzPtlEAIcGhkRiYJ9rTGF10GqrIdPBaZ6PcE6+JKZS2rL9k99/akzgxJD1KQwq
         pcg1xhKzY09HVS0kSyJyzKTaG2Hur7swoX6H7hOgnNFvrCL4wcbThll5xXOCA/9lap2q
         t48/mNuksgBsvh4zfvBHevWglfqdHBmzvimu7iwOU/Mruz/nL/vdjecnJVxNQxNdeuVI
         cqdV6UwQe0VX179m/VRSFSPvo885gjIBwxt032kz4dHlzUBrBYFiPtsaptazSn6Iv4sb
         WWTR11IZPySPculOVOqq31JCWASutCJI+ajvknVTyF2n+NtLvCXzR4uEW7NmlZstW29B
         xmQw==
X-Forwarded-Encrypted: i=1; AL+hErGUSMLuaAYv+SKAvO/pI+he9d03mp2DA2eJoBWNOVhBxZipc2DLG2/GCPrFA7nMzdgbVhVeU8tnlqYKxYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAZm/YpNdCVqUD9sfmCdjekb90oZRmdTxycptOPRc2N7TPmkYe
	Rub0K0Ii0dRsAjGK+ZXJJ0Cf7HTgSSoc3p4YrhBXsySpAxwWRM4ao4iOgudByvJId4MPdSQaua3
	Oo/5/7HlVpDU6AI5DtgPIBeoAEGafjDa/NztFUU3CKJxffOTBJvGQqIMlE07MIUiUXzY=
X-Gm-Gg: AZFdTZckGnfak1q93AXHDXGwaAmjPGNCak3T9YCvj5mj8FNvrVOsDmsT0Bpzujfv2o2
	bz9I6xyr9u59SDgdS+LEKItONFkhwRXVDAnbBsLHoWr1VDWUHlbYySv1XnSTpyHLtU+aovyqFpf
	JrIFtDrkPWW/PV+o+fsHLNHOdLzom5xrnURpeUHyyuMmtD1fIR/BmVym+b7u0Ez7dXSOjjt/SUZ
	hD2Kxe4cO+DWujPFdzIOe12z1nLIVayX6IbImannhZrOdA6hPoMYTolj1AiG2xKuTzSEMZalnlw
	UakoYlUXMBRhvHrJwUbTqx+7kUeGTVV67hFUpIWCEXmSIkm7cYM8uuPHkIRE3e9QqJIsf8+I/9a
	2ZJsBlFNH3DCBIv4sylbGSio29jDCdRFfErMphNG4Sagy+LqI/s78ihrekYcsr+PULAAEQgSKYl
	ZZTNHO/w==
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id af79cd13be357-94f0f9eb959mr260513985a.2.1797506037278;
        Thu, 17 Dec 2026 03:13:57 -0800 (PST)
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id af79cd13be357-94f0f9eb959mr260506185a.2.1797506036767;
        Thu, 17 Dec 2026 03:13:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm2757644a12.33.2026.12.17.03.13.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:13:55 -0800 (PST)
Message-ID: <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:13:53 +0100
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
Subject: Re: [PATCH v2 3/5] arm64: dts: qcom: nord: Add GPU and GMU nodes
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Shivam Rawat <shivrawa@qti.qualcomm.com>
References: <20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com>
 <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX1+TCF0ycTlch
 A/C9CsuJG+WGeokTT4QDmTocOuE7kJcn/f1Q3osPVtMbL7sXhjPha2RPL6RkPQ51Sczm0hozGZ4
 RCukFJGz1KMYgUlVg1cmTNvC9LxIEdg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX8OWNOegT+wSj
 a4unvujHvOiGv7p1BytDOK/x6X0QVk2UwQ6bwhXjZIm/IDZUbt2MKn3lZoabpeoAoJQexDJtd0A
 Qv9p1ARSj9lEzyEWzYv2TPKe2kRYLEydFRD7wTuL1Jh/rRpUdGeQikBLH07iVcC3csBE4aEcWx3
 5t8aD081ZPAOJnXqzDwcyEjaE5vj07JQnX9M9L6pc25XcXX1zZyEeIqyQ9uwuI8EB/iuZwTBBuu
 Ry+sJ68kJEGV92oL5FiPlHmOJZfRSAd0dLNT/uzYmCgOCmVejJhbVUcgkNtwGTCun16sB+0ugTX
 DI77ROLlggCtrljKVFU+RyxhPZNvsWOv6QaBxCa9IeaO6DUpG2NWYtcOcxphpHzF5QOXU8mStmN
 cwe4gmbOBxQYZGqBWY4FPYCAcSHyWXCGSS8kMJdem5eGjban6QLQe6YQxOYBsiyChjxric/4cyE
 OTJ3/hP2xrQtJVmZtwQ==
X-Proofpoint-ORIG-GUID: bWWi1XsXcFNYhr_Ukk1_O6hCh0GIcf0V
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23c3f7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=GS9hGxBgXBVpQNT4ZgUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: bWWi1XsXcFNYhr_Ukk1_O6hCh0GIcf0V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170044

On 11/18/26 12:00 AM, Akhil P Oommen wrote:
> From: Shivam Rawat <shivrawa@qti.qualcomm.com>
> 
> Nord SoC integrates an Adreno 753 GPU as its primary GPU, belonging to
> the A7xx Gen3 family, along with its Graphics Management Unit (GMU).
> 
> Add the GPU and GMU nodes together with their OPP tables. The GPU sits
> behind adreno_smmu_0 and uses the gen71300 zap shader, while the GMU is
> clocked and powered from GPUCC.

[...]


> +&gpu_0 {
> +	operating-points-v2 = <&gpu_opp_table_0>;
> +
> +	interconnects = <&hscnoc MASTER_GFX3D QCOM_ICC_TAG_ALWAYS
> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names = "gfx-mem";
> +
> +	gpu_opp_table_0: opp-table {
> +		compatible = "operating-points-v2-adreno",
> +			     "operating-points-v2";
> +
> +		opp-468000000 {
> +			opp-hz = /bits/ 64 <468000000>;
> +			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
> +			opp-peak-kBps = <781250>;
> +		};

No speedbins?

Konrad
