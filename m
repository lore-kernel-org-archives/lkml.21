Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900090;
	b=TOQ/6l5U8AHRuOiUKY69Xl2e4IYpwZYW1cH7Crohd0+41+g/cZ4S5OYmjzsO6e3UKZoV
	 zfK+dpNqZIbtdOoLkDNVWf+X+sK0DMs+sGsOX/KpO+0PE4HArCU9Nt5CEThLUVhzTBEmJ
	 msglYiyQg2gdH84jq3C3pXeeN8W9S+R8nYhk6QZxwtcwR29XZ6+/q6bi3eGNnU7eAmGDd
	 tOjryRr8zlP3gp/gJkehzS66NIp7RHJKaOIG0fEgJSGCl7+Yn8ez+KNxzmpC6CditJ2us
	 NbVLKia/NV+p7LDs9NNAJrCaFrfuLJDct+UGJ7WuPKcX4r/pGOYBVEfa9nDL2S4Acdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YH118EteJWOvsOuCecCNBDUBqor9eo4kZaz+RaRwPqE=;
	b=LBv20Dzo7PorXFIEla7o97I4xOR08sWwrj6WMo2nAePnwRj2mCjj+7nx/Ir93U26FCLo
	 TRN242I0sfMvyvIko1xKBlEWqj+Hb6Y7Wsk8j4nsPWye8DCQovdHImlv2JrcNy+G5LEP+
	 6+LogZs/SzJXbFFvFfiW8qyGk0Zhfqd7TX9qJKdrFNpawGk0EAR4dpE5i+CCyvruKRw98
	 gRLmEjHGcFgYHPk9LEsoSY0dLEdZ+aT91sAqlrpLfBvAEf/TSn/KBxBjLJ1Ll0E4NUjP9
	 R2uFZRZCFvH2aLzOCBvZc80eC5E+bCTUGvk/ERQF6eDEF50ask/tNtL/sFIqA48pJvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+qTyH7w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0higBSN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0104606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0104606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+qTyH7w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0higBSN
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NsCf098037
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YH118EteJWOvsOuCecCNBDUB
	qor9eo4kZaz+RaRwPqE=; b=Y+qTyH7w3ZOq2et3dZIA26aFzOj6VB0iv7cVTXOZ
	a/tcBSmMpAu7cDK3/RzOOeveYh0kMh8lReAcHw9odTPdRa/ja7F05qEsCIxMN1zq
	d0t+y1oKJ3fPRCCteFb5dBdNRoCqxGBx3+YTMDQhfkFbE9zf/rmZm8b2Rq0aCd1Q
	bJoVlciW+B/xNOghvRZIGCLTy+UDYvDcOfP6sV/BvsqrOsdrwO74MgEPCs3AZS74
	ZU4oTr20asjsf8bY1y4EiF07tcGoAmJA4dEWKd3orWvvA4undK6dTYD4/E5kmff4
	SAbR1M0/IFLh6dCe7jok02kuEqYxOaFafM8XZgHCZ9hmHw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggtun-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:48 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-998a2b06e4eso86667241.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900088; x=1797504888; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YH118EteJWOvsOuCecCNBDUBqor9eo4kZaz+RaRwPqE=;
        b=I0higBSNsLRg8/bQgSYCv+zPYsF7PdMe8FF2dAnGEdNFTvvEZQ0LV20pzCOdh6DPbn
         kcfpK4CpAwdJ8owbc9jySq0zFQfgiTyJiuPuI7k6NQ7OAVvEtKqtMdi7szSlQH9u7hSF
         MjOeUSdhqxwxKpnd1jRJU3xN+mFtymnMxH2Qk8ti16/P/mGQ/ixkf8AcH3FcWTITt1az
         ILYXyMrh0HsCBxU8BuaV+t7YvXRlbX9UZhbuZuIUHDdGrBLVfm1ki0nuG4zSUJHP0UrH
         qSadv5GUbz/wYn0X57rW9gWZjFLHAJO+L7nfSXFQHFhSBiTs7rZ02FfRWAsK0CZgWf9x
         1cDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900088; x=1797504888;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YH118EteJWOvsOuCecCNBDUBqor9eo4kZaz+RaRwPqE=;
        b=nnuagurl5sd7xvXu6fWQAyqYO+f4IKU1yaFFcRJf/GI+5bbH1uIqzNs7qydCzLG+Am
         BqNErfs7p7HSlcP60JV0qjY8sTrZcuqhtRgrAHglQQCk3DFvS4YxCZjlzYBXRiRX3sSs
         Tfb+y8ommd/W/vVnzvej6TYOxsvdLOpN5+4HoRzTbR6NJWVEf417idS6HFhn+FLOsLJo
         P5LF9cggEcz+2EU4Wv6T4cUgUKW1iIo4ocCen9YTacBGOEmYEhAHva7oH1YgztfXE/HZ
         ryCg/n6h06qpUId9M2FtzGbhbN4pbgoWYu5Kba0u5uS0QewrFoPBCtw4ibFIKTKyfGes
         Jkfw==
X-Forwarded-Encrypted: i=1; AL+hErHyUnpAlW/DdAuykfXXtwlChMkTsUxTdTM/kk/5pKaZbAARG6crYdiyJ6iTQI7mc40qKT+7n1R9Ioh2ckA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGZmOXznCasypzn6PEcFdYMPmW3FjKbNMfy2EgyCt2RDN8pAa1
	Uj9H2GdZduksVC9qUsco6VeJUT0iseEj5iuCQdRNdTAFp6VwJWLHO8ObkcpOOitzGswg6/HqAkb
	TV1Yblo1hkQEAkBc+M4D4PHfec6guhTZl/G+OKdhKlnYvQF5TZUmP6JXAWh/Xi7NoA1o=
X-Gm-Gg: AZFdTZe0RHAGiMOge5mxsEvcraYI4QQj2H0JRgAByIvjzVD4dbml6Ym4mkbnNwIfT26
	ed/n7eFV7fgw983TfnojcJ8cE+MYVRbDdfRjptFol+pTrh6vWtkH+Ol43I7cQAhH4QpN6ItqpLN
	Yr/EkpBi63CkGhID/CBMjBG8utqd3MlOcvIStOx9ZJ4LinJghFnHIo1JCwslvPOPhxvWxjGwDdT
	pVrOo9MJ25GE5Kie2I+FIMSIhUDPuOrK+A2U7VtDwkpfVr3OjLEi5/gz6FzntYxBRSPY2+EeLGR
	SCfY38ezZSd2KSaOZ3mwGbXnuVXSbVTmcWwLOw49tXtgEymP3GsQU8EUVfSRxKdTt+5EyHDKv0L
	amBRTXrQV2FcsE26r9ErLEzyjk76DBwv3Jt7Skl42p0i4CMcpJE+ZXIBlLodB+Q==
X-Received: by 2002:a05:6102:2d0e:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7db48f95ba9mr2448839137.30.1796900087724;
        Thu, 10 Dec 2026 02:54:47 -0800 (PST)
X-Received: by 2002:a05:6102:2d0e:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7db48f95ba9mr2448820137.30.1796900087070;
        Thu, 10 Dec 2026 02:54:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm11638490f8f.25.2026.12.10.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:46 -0800 (PST)
Date: Thu, 10 Dec 2026 12:54:44 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] arm64: dts: qcom: Rename HP EliteBook X G2q Glymur
 variant to -oled
Message-ID: <p5hdkp75ldhw5useapko54bztonehatfe2j3yxccszjh34timi@kurtbrjizsgi>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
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
In-Reply-To: <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
X-Proofpoint-ORIG-GUID: ykSGaKc-Qb5w_H8uXKF5fkXBFzeIgJCH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXxQ4U2H6qIyMo
 sMruBQSmqihek1iJ2Tht83J81tsDd89RHtI0wb0gt5ubpAHKT6Wm4O/8uYmMA+ASs6KqDmAvBnL
 iXIWdDLUFobvSS5fYnBxZzQwwt/kvr6tdY7N0G7pW5nkYvia1NR/V1+yiXUCUNwQxPQyxAFAxjx
 I6gkgsAcopWq/72nldI1tBUc8G2Sces05P2O9IjHYWIUMlHIGW74A932H7sQkcZH/jMusSW1K/w
 Qdw0SOFxf8IoItE0v2y/fG9Dv2+5w2Gy+3A5NBghY0WE2E7S/wqEq47Frf2CQvV1NGt1nOCcIYH
 b0NoNSRoKxmMp4FyZljZcwt6z/LesRM/zVMgnNJ+iJmGy/lqGxYfNG1EhKzyPLjU/mZQlgwTu2x
 SP59drzDEu43CiaCXYpbCdUQPQpPUr2zuGdWZ0lRlnuSjnhVXrzUT9VwGktkoVf/ieX412D0Pgz
 DfZH1jE5XpdnTXGtKKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX3tP8Pio4kmqy
 6nW4KQ/7Un5VvSvzIjivklmiLwb4NVRd5ItPDW0DnEmAbcKFJvsXes85eaTp7A49Bvq0dtjCg6D
 2GTB9n85ED+Blx97GrOWQS4HLKlKRUs=
X-Proofpoint-GUID: ykSGaKc-Qb5w_H8uXKF5fkXBFzeIgJCH
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a84f8 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=zsR1UtM36LJEPeloPK8A:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 26-11-30 19:19:12, Tobias Heider wrote:
> Update the compatible and model to include panel type and rename the device
> tree to glymur-hp-elitebook-x-g2q-oled.dts to match the panel-specific
> compatible.
> 
> No other functional change.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
