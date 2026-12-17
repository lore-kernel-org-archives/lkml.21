Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500097;
	b=nRyUlJXFux8WnR6PbTiaVy1J3CJX74JuR2bTVlu472rAE0AEcjwaZLDAKHbyM62X5JH+
	 qjkU6X3m8m+4WYTTiHWxU+x85GjTaBRDFRM9rrimjZ01qUITpxR+Rl7X77gcNMl4fcedT
	 Kh/7Bhr0m/l6x5FwbVLMkF2QrqmNZqU1M7sgym1up3EJHlg+HKZ6Ruz32+iVru8kzGjE2
	 IJ3JtB1ADBZNdf8/lT9RbffG01ambVgFv37U1ezByBUzGNB0APXfSe/eAs4eJ833NvS5i
	 i2pCfUb1n7cW86whCCqwORlCjF3ShjTAVicBaDWi6QruaA+P9I2Kj0Yn1g0rjDipebw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
	b=y/OyHfO6ijHfV+/lTYEvZN1DoeE4iFS0FU5HAXGjm4YF4jhBFiTYvaMvcVXtbcFrIlL4
	 nzJZEHsoOSfe+36j6ETuNbmNJyCjVKyrwnCCG5OyjyuHJimJ0iwuVNrtVbThK5lqf94jS
	 ELSHZjBonyGVnA3AnlDlYF7vARKeFrs9UcmtDM2uKgpQkxX7+ehHd9BsJzIj1qUwsMT8b
	 lFUZwzeEW0Ob3kij90bgguekxjLVrA/vZT1C9q+CEQ4RN2tGfaiWqjrhTCoYkjwqZf6OD
	 1zmJgChsepBIW8P1DkByBGGV2JmwMuW2febWnyzQT6rcbF9yuJNwEWLNJTmf112C2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXOrbKmu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3tEH3Gk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C0A606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C0A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXOrbKmu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3tEH3Gk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cUpk508770
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:34:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=; b=FXOrbKmuWK/pYFUm
	Pv+AdIhpEkLlDOlZFNetLT/3OEo6RQwTuI+yhC/tSQgoxNRSgEx/I7zSh+MSARnG
	/NgFAchdjcrNE1NTn3X4vGnKhvQd5DF9eOjTK2pz9RRNVLiV8fssH36/SabTBmpK
	+adUeiMvWcAAiGEr18osWSEZpWuJIfwbsokc8M20rlFYlSSr7AxMza2pUPd4Y9e2
	hIeKscrsR0V5eSscTidiHqr5eQkC9c42rclkma3RDUQSSACxheH+VBQGW8r3/hOi
	5m/JJt5/fnxlsoVqjvXxh1bcoVgoZ6d7+ZnuE0F1jDpI9+WX3XgvnXFQg19QUi7f
	cI3zzA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2y13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:34:55 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56033a7dc23so874741cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500095; x=1798104895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
        b=M3tEH3Gk528Pjx4F3HrjlttYgqsEuNPgoR8dd3vg43MjBLt6yYpzQHg67J3WPeeUjH
         gWcprFgnM2Bnpy5aXEkRaSNrDNj3O9/uuiiILmR6S0Ru4TBLtMWWFUDel4RW+Gre6qYm
         YQoc7cF3Arj7YfoD0uA+MnhL12kOgylKvwM88Ag+FJNIhh6glj8Vf++b20lm5ntAEWP7
         VrhvFTh1uq33QPanFNrlUfKkuF7Bnnc8UpAxPZcBKB0FeMUBSWWn8+MW3Ha75aw9X8d2
         HDFtO/SBptRdIMkIR1YGm+Az7X5CZ5N/AsHvK3Z5Al/riy16kBnuBM6xJ9ui48UD+aHE
         3WlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500095; x=1798104895;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
        b=Qt/13h6KTpLpmKEkBrJjnW+08eDLkmTA+P+0h6y2AhIt/mUzab3iT55hmt2+JmZiKD
         aQv5UulqzLUPnfNTT6n3Ob/MhepU593Vf+L7GQoebx9LSGtiHxU6IJmFtNpJz7Eti52/
         MV2Gtn3RbnXJjqbr2ZtVWxRhvaX+oMUbp99qT5jWvzKKvzKqk9w5AbKFvqB4W1oofmYY
         D+AcBJwh6reaFfBNY7jdv7qbRcOsQCdUbNt4pX9iRMOqV7uW237m5aPiv/mEfNAANM7A
         NYI6cBcYsOKDOxGeBbVc4qsrD+xgQN6hJ7ZBDil1Q475KvV1WJdkak2wSndMZVwdV8KZ
         NAuQ==
X-Forwarded-Encrypted: i=1; AL+hErEswVlm7VKW8OEsJAZ0c3I7DmV28J0jtHCtL6qWSq1GJ5J+aX6zaV3OuLxxdK7lrW8lACyWyB9vdCSvCho=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx/L3XwPnU4dQm8vpcWyjmp6BzAYd04lhsZ0Idwsm4o9FkbwH3
	WZnMyFSv1FwGw9TP3SDi29rnjN8m5DQOTaU7p4h27Sdpa0kriSgW5MV79oX7QUmkz2l851gjosd
	063iFMBVW9UE/EVpJ0FiPCcSVuNwPOlfowc3mVL0cr+Jrh56/hTp/szsPOcfydEWAAd8=
X-Gm-Gg: AZFdTZcE6SB17NCWQte9cBMJmY6QfdFFPiOIiZyoeeLUMq1oBvUpjzCAXHWvwyEOoTR
	WV2EYalqJ4DA4l4vJYBWFYvAECuI4dCyvS08dwza4sZa9awHxov1cjblSUthSz1y50Ifpjh8LE2
	4Iqzlf+r84SaJ8ABIf1DuDmAsqd+tr9fnNmOQXF9/YG7HkD7a7O8JiZ/XEAizMZXIygkr3EVmA2
	DkCXr9KKsSJjVjcmkHVHfrBY0yvW7UHt00hDJOx1rLbhw5WhszTz3mxxa+EtSeqrKEoEMpPW0r1
	+XUebZzEDIKkWoCpBgknzvap4lCs5+yfWSRFAcZSKhjo9d8+CsbbOj/GALC8USL44LJk8YGeyEt
	8PcQX9fl6qQo6SEcOqTjCqvRyzBgzMrIlsQu1puh/MmOvAH92DWfaPUYSc4V5XUFX/bqZ940Pbc
	s8xuDG8g==
X-Received: by 2002:a05:622a:8595:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-56050a87729mr19587651cf.5.1797500094839;
        Thu, 17 Dec 2026 01:34:54 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-56050a87729mr19587431cf.5.1797500094396;
        Thu, 17 Dec 2026 01:34:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f17920sm154081966b.84.2026.12.17.01.34.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:34:53 -0800 (PST)
Message-ID: <93b2dded-7ca9-4b38-a242-97dbe1d26e8a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:34:50 +0100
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
Subject: Re: [PATCH v5 0/3] media: iris: Add support for mahua platform
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Dc7Na_5VaEidntdDRVB09PhqTP68woZb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX4DAjMrF5mDaJ
 Mh6PrnBWPuEED/4aCh4ZcXc0TlD3j+pHW8psa30RRDExfZpMIpvgcuFqZprZuey7nr7liZoKL3z
 6MmyAaZ0mBu8vCSAaZ48r1gWW2Oebdv1xva3fo2d9EAhEqbxFlfl/bPWiOZLjxwjbFGhYlTJ3jm
 f1FLC64I/K+jBgwS0TlpOcyLsWnmLR2/Cft5nhnZ5kc9hM4d2T/kOXKiClNX/UsqCgmKaRDikzs
 pK580HLL4QkSSDw9Cud26O2d1BPRTWXWzVcHI1S3xlachCJETFESlLgNvYyONKW2u2e7a3n3Kg2
 fTRNfZIprs4ZsvkDFPBgQbdZWTS/Xp6RC4cpQV7sORr744F9l5ML+9a+1Pv5jipcWN2efn+iP8o
 16CTy5GZeRTPS2w3xonY6+5tIaJWIG9Unws6XxRviuOurZBMYbfJwV56tD2fssrRLAhySoDcAF/
 GqnAzsHQPeYj23jBr/Q==
X-Proofpoint-GUID: Dc7Na_5VaEidntdDRVB09PhqTP68woZb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX18hv7hr7uBHS
 tV8Q/NaRhbTMKjhzFHiyrrkFPuxXFKALY78Zrn5uXOK624tgw4zGFAobX9iuf1Bch/Ebi9GGNZk
 vH4KZDW2Y8A/BEncpSshg01SDHd+fl8=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23acc0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zsi_aElMClTMOsyu0mcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037

On 12/16/26 8:15 PM, Deepa Guthyappa Madivalara wrote:
> Mahua is a derivative of glymur video accelerator with single core.
> This series introduces qcom,mahua-iris video driver support.
> 
> This series depends on the Glymur Iris enablement series:
> https://lore.kernel.org/linux-media/20260917-glymur-v11-0-e0c8bc914742@oss.qualcomm.com/
> 
> In particular, the qcom,glymur-iris compatible and the corresponding
> Iris driver is introduced by the prerequisite Glymur series. Therefore,
> this Mahua series must be applied on top of the Glymur series.

As I told you the last time you sent this, we can't do anything
with this submission for the forseeable future.

Please resend once that is cleared.

Konrad
