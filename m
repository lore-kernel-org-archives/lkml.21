Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321051;
	b=K2wFhHVUwRcV9B5cZ/11nJzthpcljbZ1RPfLICWXcoBG6HldgbzPJRL9wvJNnZPfcYRv
	 NsLAriLkfx3FyLgp+iJ/TgCiR3Mu9qhPq+WOKPKGMfCjYSlJNjONdG+HBr25/v4T21z83
	 cg5r2tScf0J5pJPtC1W3c1tLSthohugHh/Rx7t4ouAFmsd9TQd5E690iJ0MGJu5/ZAjc3
	 ws8Zbvs+g90KePU2wCdy5pu1oZDK/8aN20qduNEQwb0xNuCoVb/K3eVImJac+ZqQq+Yoj
	 0WYw8O3Ubyx/kaZui8CN4/KYI54Ma/XXwfCciVelhxmYuhbd71+oLWL2Jp2erKHpqRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=;
	b=lzbqjOtjPKOEB6c+gqrCRPR+SFnE6uRg+4najuLaADn33H4fq4b3JijDm1HYprKxseLA
	 /Qi8bcYxdfknF5lMHN4amNmuCKIvlDeQiUSrs1gYE73cXdSTriTCya3Yi3mgXEk1e2rU9
	 M8E/PZyWDdFNNPiFECtfsNc32thlHOVKUBZCQO3GCKwkizaRruqlzkgTX+we22IZqMKaK
	 KtawKDjJkqdIkWKGStBkR0xZ39No/SPMfmqTQnVBSUCDGECWYjuHbKq78m6KciLHPHaJL
	 8YJtCWOXuFB4cKxt0j7VcXmWIn/5P+9JfofZuqYQYzX35ReIc4cRxUEeOOWOwFJ2lbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSD1IAvA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ez86da4T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC7B606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC7B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSD1IAvA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ez86da4T
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4ts1L1465320
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=; b=cSD1IAvAQm2Le4QP
	86TrCDoqJ5kK2kpwVXEzXWR69xGgTNCFIn1PNbsZjJugF+ovPeZvxKB/Et3KOoRC
	lGfu1fBfeOp0p66GUHesXKFka3QjDaapmkyYQszKRm231Yg0c0OWvfwLeC/ZPMaM
	ehFOsrR2Vx7pKFgkQlACMJTgzAY5YQPZE7u1KPmAgKaOsVfG2s7ENzCfZhQ0c3di
	WkFgrIajyChEnfTspcrriItE+4UqOC+jL1WLjecZpIGqhGXA+Zx9qgl09MSKor9E
	hZYGf6eKgopeCdIpJPt9Jzgpac9kL56whT15miSE7otRt5ARHr+X1r6//AdXj0fQ
	gKKDwA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40kgq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:50 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso439292a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321050; x=1797925850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=;
        b=Ez86da4TkGCXWqpVU/CGjCqPxgifCsXH4A9iB48dHLIYVbIZZf8dZSV2ZXiqbUu4aK
         yi1U998f2ILG9weZSLXJuCHfYwFfUZ0TYI7rEUJvipNcze4VcginjgFtr5z5UCDlB0vN
         31ytk6EBaVPX8CnDqr1ioKyUaSTPS10/giQOQQmgfGkCVV29Dm3YfrK+YQgl1HAqbNu7
         U1kYeNEyCdTE/ig+mNL7S1XH7bOrrtGvWTxSatVpQ554JsSjQy3lsFc75UgYjoQnP70g
         X1R/mToS76RaR5LpdzdFt4mTWGeODSfLlmhTbMvk+qOBnpzilEDN9Llk7xwMWXtd/GHJ
         j5RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321050; x=1797925850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=;
        b=lnlcC76VriYdjawkPuKOAkgQwWNxM0BL3xgunILQqnrjKV72HRA4fQJox8Ngc/htkQ
         9I2d0M9/xyziCfjTNlLg01BXR6AjvXH3LW8PXa8qI/t3+XSqge4dVehj2Z9KQ5CelB8c
         p4Az8Psg4PJUbcCXdB0Nvg4GIVRZM16K4OMWNFt5ISg3xlHCtck+pmshpHrCZ4lBGo2n
         +7e5LRl37NXjPWbsYrY+DQZVy3byjFdagMVLCIaWUaFdDAQzDifjGM92GzjkZKDHG8yT
         EJUXC86PgpeSTYZF7IifRNqR+WicY38lkaMEOMQlCzmhlQsA+riN3JL0T62aOPbS+zXA
         2e+A==
X-Forwarded-Encrypted: i=1; AL+hErG3I3TGQNy6g+lwf296OpQck/JcYScNlmlNG+WpLS98WRsf/o5lfxdC+jYyKtEP9ugVVMxT+Sbc3ZDgcVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN8rZGl/0SDdeIRftqtI3EooOjvokqOH/d5g5Agri8fiTDv3wG
	Ahp3EeyYT3Af4aywb8HS4TLY/5dK4SrkXlQE736PtG7Sbk6ruUnChslfT5D10vdkxkML4oGDNRF
	Gmk1OySDkgpzo8tRt72WTcWYBbpWJiNSQjPoxfLpMhUpj0yvUPlFby5JvM7y3e+CQfCM=
X-Gm-Gg: AZFdTZdil3MgcPyBMSXnmBDKlJ+wHu6jSxdyiBV5xaqyMb6VRyQNzghoP5k/T6lhpKW
	3NcV2qQeEYAntTcjhh4bq+J1Paqfv0GtP751PnTPIA4u354GDIOCtNnt5WPLRcSiIWgYBBCH/Uc
	OR9ypMoqXzkspXSHpP+t+WadV31X4nMq9WF0faW1Vm8/U8w706LsDwzMVF81W+iWrV/A8Cs5cjV
	mqGF9JOi+643Bu9rUmPKsz7Z2CUbivyiCUpgdM0jOfki/GQCcWQj3iDHdnGMV8AX9GrsEr3keik
	Cq13FdzRlWY5Hf8axZUpP0g7+X5nk59b8vlzDP9ranOgmFaPzqGQQEV+CRxy0Sn6ORTph7jTXNY
	fkUwSmqK0kbjz44AojEdvOGgB4wgSXRpyZvsAq42F220j1jyBTrtzASmPT/14PiBqlOHhk3lWMf
	lpI61Rse6y/+V+
X-Received: by 2002:a17:90b:5110:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b93137e73cmr1465683a91.26.1797321049990;
        Mon, 14 Dec 2026 23:50:49 -0800 (PST)
X-Received: by 2002:a17:90b:5110:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b93137e73cmr1465662a91.26.1797321049499;
        Mon, 14 Dec 2026 23:50:49 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm13532789a91.3.2026.12.14.23.50.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:49 -0800 (PST)
Message-ID: <d2cd24b7-46da-4233-8a22-b5c836c88c4d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:44 +0530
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
Subject: Re: [PATCH 12/14] arm64: dts: qcom: sm8650: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20f15a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=S5PiqWD8mzybs5rDPlMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 22lHrsJTW_X_RlPo-yVrDP9AuZ-MI4ma
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXyjUrE3CBZB1F
 HMA27DZPWcwO+YhjA5ke/4eg2SnXCVzFS2OHhSwTeXm0ywDvFHsTlo4INkXHBrGOVmOIOUDw6sZ
 P0+jhIHov7IgB4Kk1MEiVIbKPksWurlFAvJetzjZQgXZLmhMpXEheQr6fhwvjGDIOusBNBljgTb
 2d72bm4hArhBMSaMLG9SQ+ZBYiEV4BnWB1WYeWhh5/c58V2Vna7dmktv901phID4THijbQoaX7z
 cRjY1O5uIk9byZet6uWN+fya6o9H369Wlygp7AZVg27/giRlYD9Eh6r4yzgb9RLc8EyKsLHNkkg
 Sw1RLisfSxj1ecXXwhWr68Ux6zduc1/YnmQxVpZrEyIIW5ic61ykHGjZaaf189lKViyy1l7iasv
 sSnyfgV7Dp4twR5EemEtNHYZqlxQMvXLslXq/MDpTTE6m11l4DXE6JnnFOeqzaCkkXcaZRa0Xqu
 pUCdCsmP+Iy2aVIaBmw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX/wyCx/+/cnIE
 FczsyRPgsNoncPSPfYtlK2QLF4WrZ+D98/ZEPS13IJIKtnTDJ7a1Fv7zVidxLMwJeuzj6Bef24W
 RNN731TP6OY0mqwUXYTr4usR+0FHJSo=
X-Proofpoint-GUID: 22lHrsJTW_X_RlPo-yVrDP9AuZ-MI4ma
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ff2b76ae689b ("arm64: dts: qcom: sm8650: Fix CDSP context banks unit addresses")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
