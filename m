Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901812;
	b=ezT8rXSZf6CYk2ru8s3EpS/k79IwXvNlZDTYsNUkC8SBmsixWJYaC5KNYJyDYTCK9/DZ
	 LpHlFX0J6P6J8wtqRysjppi/Mf6agHvlXOheUfWR02XnNkL9i9okkRalHM329kyXOH54Y
	 FE9MvTrX0LSbAoBm0KMn6ZESXv2O5bwMekaNoe3B4ywOgBXF8GRo+F4RsBO3HjQAgoRwo
	 gUXJ1PbZXv8HMXOn5g8se5PWWEt83gEHL4DMXZhBIt/HLwuLTWH7Rho6aC4ED1LrfD//e
	 JZBnhma9kQmt//t040a8wUrta/fBi5nd+t080JRs1jtkCarba8ZoEj6YKn04w7DXxTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=;
	b=lndlPvppp8KI8xcu+lAB5/qI/IhxkCNZ0bozuBgJ+gKeWsVhpagl6W4mQz2pAiNMlTMt
	 3Cci0tSMiW1ZYzvL6Ut+rCvdZck4iykuFL2ODQcHW3exSdFjr0IXrR1dbZL3G4eU9bXZ4
	 qCVEZT1HgjyD4wI/3vCBSjILNSdgrRD1XpdPGaSv6ckppot1EEbRDdQP+kZSRt/q4AQse
	 ziry7DLkMuZlOal08g2eYw65WZWQqvapd5b+dzWQXyZU0OF4bs3MfaKKgMjPDt2M0WyHv
	 uKXo594yIdy3aNVupHres4DF7zGrhWIDNoVQ9vuUd0rFGJK5Q9D4pCjSO6o46vo03vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4zUoJlc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PcNugilc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5921606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5921606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4zUoJlc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PcNugilc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6idGj3135545
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=; b=k4zUoJlc0bGXGOKP
	AIgbQrfO0DO7gCKkXQLoyQbXbJFpWX5QVeWGj8+nbVgfKhv+hJ4auqC1qDvWgLG+
	4eyVs+Jo86KtKdO80Y3S7iDwx/xlyzLSQAvPthAq0fX71FjSx0iDohJis3IT/f2f
	J9+M2sjYTpd9FIL/c62+zXHBFqaY8qqnlIFXZqUkY8nDy/JlX8CSDrc0eVET/nh1
	XDaBPHgTWEuRJj8GrYoJ4EEGhNL3F3lwFVRXYrZEennieo9ut3fAfIZ/1D5haiNY
	ZjuryfwkR1NW3pYrtSIi1q3RmlDuwCImvOhZHmU7sEzo0T5IuAzvrexjiQwDxjbT
	/4qkiA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523vwm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55cbd8c22b1so3792371cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901810; x=1797506610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=;
        b=PcNugilcqA0LaWFghfIDwyZDNUEO5aT2GBnz3qJGmUIVLkqgLDFhsAQgunI403XKW+
         AcBh1TSkpnkv6aQfjHvm2hR7M720c4PFLaszfvFUtVASX28eBQp4Hedhk/ZmFyWtdV5K
         mFkQQQh0UgxJuIlrhRnIZIBgQfzSscC+chEvkPCI+yucUEVZHrT0pbvu1oud9Z7kQHde
         1AAmtm6K+CbsIT+NWn/xLMzg5vRQDDvG4QsIDEUAH3Jh77Tm3XzPShym2CMi9v/+7lXZ
         C+ov4EoC7sm7I5ywiLHOsL6PWVJz1zgkN5qf/ZuDqmWutr56OydBwRAGh5xvp5/Fr8Wp
         cU5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901810; x=1797506610;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=;
        b=CqjrGHuY6itaqZ9KO1VNKR+D2rQKQt0KJ/hoe+SF5XzpNdCND3N/tbuCz3Mzwgrj2A
         RDeRjHLxsWDxlEEqEjiHE2UjZPRwXGF8Z2BX5qy5SydF5hFXirMeGasVY10q9L31iBae
         JDkuccvx9iW28rm6cZbPdy6EBORdlXq6xtax+NUgT1DGcodWe4bzo5lsDkxqnwVOYRvi
         LFY+CWA6vK9OJcAXisBuTVzVdONXOCgSQ22xteljmukciViZJoQFUQB6S3UEGZz9Iw2k
         fC7mMxIuZQj9J7QFq26CMV3CWwvRGLlphQrRO4e2r6B2E4DCc5Te52d8d4+Uq+6bLlRh
         LY4g==
X-Forwarded-Encrypted: i=1; AL+hErG4puw9af0JXXDeqtxdwHgLO7JYiedw7bYiNMF61S1Dcx6b1O4U6bcjfyLiu+ofdBnFafHhFEWt/raa91Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+34BXaBWdeC/Lhk/Cr9M/InmoRO8/bhqY8Qwsp7S05J06aAAHI
	yevuoDbxFP/zCKhoHzbwO39FyiSpQnutUmhE9khAayDerBBOW9fxaJLaGCFW357UBzlzg7JhsBX
	A5iNSnKDfdrYsdNzWna0UKVYxLWsH6oIjm7Mnjhxmu9XWv9IBSlLyaz8sSDKGPvLCv8I=
X-Gm-Gg: AZFdTZfR86jTcbFTMqKueQPAmkgtlFYs0zo6Mk2Cbxnyp4sytdff8svUzk35q7DzDVw
	uRySUYVVjXFrbehFoxc9I63JR8w4acl0jONefjWwaZipXi2Mp5RksnKINvhNsmQXiVN54nIofEY
	U/agdYBsbeQWSywXS1iW9ZPtXvBwVqF6eAk6j75f+44wqeqcH0+V0kdSVV7R8bz4rTLNkJWotj9
	rxKMtCBnzgSgNjk++XdbfX9sZHc+sJgIwOOAsZLsOVr31NPULOV0uo1fJcO0K9cW7ozSKtTNBTg
	MvzCjQMigIBQfnsO66qurDRIOHZqZgiXYtdkGOWZghuedMiqCfvS8rvgGZEHOEE5uuy2KVaP74/
	StRhFUeNhL+slO+H+HNMhyGMumkgpXVr5bm43t7PiRDjKlHJh4kmyiTGcfCPRpBTpis07ndY=
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62286831cf.5.1796901809750;
        Thu, 10 Dec 2026 03:23:29 -0800 (PST)
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62286611cf.5.1796901809355;
        Thu, 10 Dec 2026 03:23:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d98csm182147466b.72.2026.12.10.03.23.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:23:28 -0800 (PST)
Message-ID: <7978bd88-9288-41d4-b2b0-583f87b1b80e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:26 +0100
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
Subject: Re: [PATCH 3/5] arm64: dts: qcom: Rename HP EliteBook X G2q Glymur
 variant to -oled
To: Tobias Heider <tobias.heider@canonical.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: arW9N_lKwov5uNxI9pEfc4vzfzcJDr5Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX0P3myqM1gBK5
 YaGvYZ3IdPwyChbL1g5VicixrHt8NbNqpVl9iTpk28PnI+uEuBUTbzFCdXJvpxr0z0rcs0J49ZC
 UuTfhzAosC0WApFkBTH6voHhqg6bnviPqVJyK0CZDeFfeCxQyzgfth1eyK8Z8Aw/hJV4mGyl/+3
 YZHLfHpnMmxh7/Uu7SgUM0PQXsKBWL6Ttj33m33w3ETH01eJfl8BM1gGeyOvopm2HCJWwO0fdmz
 ngItEoaEp8qBDO7zpBi7cMXEi4ooyY4iju8ji/rqxgKu325eV29YYqmAfJwaySmUSPRrluX54GW
 i4tYnkB1thu20TduSE/79CCs9IBv+LKKGoIjUyfXLagUelk06oZFBKDVcAPiw0UXpXUthv9coE9
 GeL1Vd/MjHWRTRpmYbjsZzDd1c/gEMCfMuu9jtjFv/fDGVyQidZ4FoPvJgsg8Fon4ANGb4A1qoC
 QiJWm2E5QgndgGl2/9Q==
X-Proofpoint-ORIG-GUID: arW9N_lKwov5uNxI9pEfc4vzfzcJDr5Z
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a8bb2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=2H3wbWDeH7hFNdF8U0cA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX8F2kNh/gkViE
 e2DBRv+xXQhIcLQMd8mgmxeSDtoftvGVy9fsLcfUS03lU7wrm03Dyp5sWQJIjr1+e7M0Z10j0qw
 7/JdC/+xfL+XyH53Eg0f91bjVt+6ZLc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100045

On 11/30/26 7:19 PM, Tobias Heider wrote:
> Update the compatible and model to include panel type and rename the device
> tree to glymur-hp-elitebook-x-g2q-oled.dts to match the panel-specific
> compatible.
> 
> No other functional change.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
