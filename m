Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120921;
	b=OMpYJ1hxoRdLpLDbUo/x5snnzg1gk0qKA7lUiOtr13B6u4XVHIGakJaB5vQWZsgl6n/X
	 HI8KjETCAJS8Wk//Eb+ky2d+9FBN3RBy7KIpXORXHegFto7e9Kq+NGP+keuCoNMoGvn+J
	 E1jlzGKovfn4uqSuwzpuAKuEPw6FYZkLyq1HmEIFxdz4rngTdPsj82LtJ2/zXDsxBUh9f
	 4fqqVeD8kLJsw6tHSO3zPXNz4ts+w1FUWq0OLQ5tMGNVs+u8xSGqlulyCwN4rf27tgvV6
	 s2iKPWFIYrf+M9usmwrL5h0zIs3245FXGz7AwZy6WfQReRDHZGSZzvzbzj/PMTz2Msg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=;
	b=uUnbbcii4RorVcTYl0JU0kABPoVOTjUHuyiMTaTWPrVI+s9K8+nAM1J2x7nd5WP05rqk
	 dd6RE+WmZRN24A/o3WX9b8hDI0RgKfaMGKG8eO+8QV1uajmiuLtt1AXXkV+2/kFKsCK2c
	 oEKYVxMk6I/4Ams4TGSOy+0qptGbgShMqgllK9S6ZodL4dqkZr1wLxOeh6npv7JbpPHRw
	 38odfJyUiEhINTO4yT5w739Vb2umTRekeJqJPfSsRbf+qo6Z2E5kA95ZrFEVpjLVyiApA
	 ad/3f0mbwZ1mRk9FD0zdwNSSFpdVwMwO8bTZwy8tFOoY/6E7r3rH7VjqmlzyqFpuwQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldpFm3bP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cX1DRifR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA500606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA500606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldpFm3bP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cX1DRifR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQcT63654896
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 10:28:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=; b=ldpFm3bPdjHcPFHF
	UN5hRAs+10dE1LSIONKokoMM2EpkMpW15BCtcOhrHfTTMGKectOXJci6XDgeXP4j
	YhNVL2AsK6+8/tjr+d7FPfCTc9PlIamxmZ7lqbWodWr7KnlF8UODKlf2Ys3bUiA7
	UFQDrd77OWOw+qQEHGHH2Pi3sSAHM1tL6D5xl+PBEB1FcQp5Gt5AfP+hux6xvl3Q
	0nelV1Zs1j9UkpzkWKq2sDDrX0GQs4UmIPJVPrd3IDub9ZI0KZJFqYJgPZxTn/nD
	+TYeyfTrvU+wU+YT6BscR1IAa8vsierdGTzxA7zAK8+wZ51o3PoKxjTUBtD9MrEZ
	jp9elw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3ky7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:28:39 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9212747f4a4so13633926d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796120918; x=1796725718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=;
        b=cX1DRifRQjR6rY/YX6j2rRkJad9ZKzLMXbbSZeErVaLzHHa07s8uY1zNhlJUHffobP
         mO0KHqpjdkPzOP3YWpcSmEowy5jIVywoKbkNFsLwNf7cN7oH8rysDRtmgIKQJ/M4l+mw
         aW+XFrQiuZjsx6NcYGOPghTI9ZXmdw/SGwmmAx3ztsPQ+WmJ539knT4Efi3VVEEtGdSI
         dWUUvrJApWBQRg2hktkaaKGVFZUQ2i879X5n8FDT4IJ/KCC0HoLKvAy76F0Rxk2yBRUi
         qKEFUyv6INy1peFN/7Ghz+yT5vXVQ6U3PKRoyZgg9y5SZoB0rSHXqWuCu2n3KMagyDhU
         LqDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120918; x=1796725718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=;
        b=KvFWqEu+HYMf1nmAOLusKDEJWrCFPan6V761V6LIHyjCrXca+be140NVHwluhb/8YM
         gCt8e8c5I5oUt/LMaTv3YhFm5l3QtyL7r5M8Z1zI+EkF32GVe9ZF6keSZKFaoY8E5obB
         hr8INMpFzgsVaCm68+QsqxeYHJ758+ZOx9UmfGvaFCwMqJ4zH6UgAsyQLHvhreOiSYHI
         jTjatwhs6xyozUkFe4+XLAi8tjRh8RlzPCIiTV/HHQfNCgCcznp62TgYUXDmn1wJksLx
         rcGZnDUqrWlnxrJ4UFUFRiGioU+CDCsiUBzMHjuvOIzF9Eo0+B/Z2WlZu3tLBWYUZi68
         gdvA==
X-Forwarded-Encrypted: i=1; AL+hErH8YNayZZ8ZCA2zOpyi29Ixo8RzyUf91X3AJNV0zKD4Sy/kDUJMHQaJZjaVfnLbV7xxqZkcMsCLHvWiuNo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8D5vgGdjRQHDgpluLJUcnCZPC/hIRLHGnvG+QUHjTXWO/ClVgG
	b4pifYnePT4mLkj9pltK7W16nWVJA9emg528CG1wmDvViOIfC6+BmtBFfOswy8yukOXsMOp9A+W
	fEHbmv9lluYY5cKRpTTQgMgm79aaWzMpt7q/oESTi9xWlmGscCIwr16YzW+oVE7ENelo=
X-Gm-Gg: AZFdTZexoMI4ylF6n+edxjqpK3LH00O+vXjVEnrTxqckL/9nxh+/8BlBwyBrnKjmAhT
	GbgQQosWhQe+5TtY1otNMY1xIlPFXpmp3rwIayM/1TMHDvkf1eOCyFz8mCmbtEhwJL6svmQwDVN
	AJMmWTY0nA4xSnYsTdvjZ8yF0WH5REkVAwx+7Abba/tVAWHTRrs27wi5z/JI2XzbXhRLDt1KbTA
	0EXQgdIPgW85qNRdVZtShuvnzwA8mkffFA3olwN/bwKVTQ1oH/7GRilfavckNHV3DjSC+Bf+sLN
	EiFepcDQOrohpBMGIurKBcZV+NjJv/znbpyukPfJceUHwqAA5zs+hIsKkyPHnUZcVWWN3/UgFgG
	CYFc+ztU1CBybseFCh5tFrAy1MlfH7K+GLTyJakHBR06kF8qj865kLSZz6lPsk4QnNE4fAg==
X-Received: by 2002:a05:6214:5294:b0:921:eee:a7d1 with SMTP id 6a1803df08f44-9213498a735mr879174736d6.1.1796120918535;
        Tue, 01 Dec 2026 02:28:38 -0800 (PST)
X-Received: by 2002:a05:6214:5294:b0:921:eee:a7d1 with SMTP id 6a1803df08f44-9213498a735mr879174136d6.1.1796120918103;
        Tue, 01 Dec 2026 02:28:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b00117dsm1239579966b.80.2026.12.01.02.28.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:28:37 -0800 (PST)
Message-ID: <e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:28:34 +0100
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
Subject: Re: [PATCH v3 4/6] arm64: dts: qcom: Add device tree for Lemans
 GearVM variant
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261031131042.1200862-1-shengchao.guo@oss.qualcomm.com>
 <20261031131042.1200862-5-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261031131042.1200862-5-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: BHsYXvN6wX78NdFKYoV44L-_hg9dJHJf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfX/QppjZJeA5vY
 1IYOGeesoHENFHG+5vkUSBEIQqrypKb0dsggpsYbPMeNmipDWcgq8sOpyJD16n6MpQTFME7fzbp
 xwEKpt+l+oEgDdctW3340id30xmIFlRv5R+k92tk87SE+vVV3BKpCnY3vr9ucPSQb8LLBJ4Qp8g
 IMmhsGNnNaeh4glzDaVKRf1j0PGFmqoPJcDcHK9kciN4pGpx9gVxZmVLPUIPV8V8sQ9KMNf4mCw
 5RASf0LsyvIZ4M9bwE3TTpaCNxMziQ+zt0lCZ1I5ZlNpt3TJJR8DIfjF/yX/tXRlmjSD9PbLO9d
 H678OGGAZ+zwPgod6AIAwltKkBAtQZjVYVQ3xFYXDEHiEWUI0FJaHvb+aRDV8LJrHSlOHZ8qY2p
 uzw6a6EMct/8A3uPiiimuApemVxISFlsTcoLaQyhzD7q6pTxpp0S2udNhY5BC8rCETSlTc0wl8J
 FmVPMIoaGibwpAleAcQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfXxln/KbGmJV+K
 J8MrAleswaesq/RWLvaxpHDTbBvUcvnkZTZo4YYJS92KkZOrtXWFaGTbSMyy2C1ntw/aoBRyhUr
 VK5/Y4maWwY/Ai+LXc+jxZeYdUmv4kc=
X-Proofpoint-GUID: BHsYXvN6wX78NdFKYoV44L-_hg9dJHJf
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0ea157 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=w0vDVdmFN-lDPksOSRMA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010041

On 10/31/26 2:10 PM, Shawn Guo wrote:
> Add lemans-gearvm.dtsi for Lemans GearVM variant (SA8255P) that utilizes
> firmware to configure platform resources such as clocks, interconnects
> and TLMM.  The exception is the TLMM GPIOs that are directly controlled
> by the kernel, e.g. PCIe EP PERST# and WAKE#.

Sashiko has some valid comments 

Konrad
