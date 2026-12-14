Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253512;
	b=1OaH5XfWWacFGXQXfHtabqUXZHFWnEemJLK75QVY0UHQF5NieVPRE0OC0jlViCp/EYCf
	 HTfQJj0hILR5EtMcPxCMFa4BfoXPqPpnIJlQxPbWXt7Qt4Y0bvlOiUYkkdnoKXipIdsKQ
	 cFh4OTQsbBH0+rDmI52c9i4kJnwC1xdQIKKi8uvX3uTQXT/0YZSkQuV35eH5qi+3EqYdU
	 +rrzXNgL97AK5YaMn/UBniPp2exsXRTEO0MWpJruzk7j2VF3iEJO0Oi/fy6E6sF4HNgfC
	 GhDZ3zyLYSEIJmZl/Dt0DBXrD0oY/fkUSz+aoMmtRLQ6U75n6/N6t+aRt+CbvGNF4Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
	b=JXjli5ntMC6rFoyj2oPxQboB8Hn9otglzMugO2lifk4xLY6G5yYa4Yq4eg+kUMNgGxLS
	 24s8XdxN4fp7oxAHUUKoJWX4SpGeEcpi0teFItijp9iBFCQUyuqtfPdtaD9iLS3UEHVrz
	 ZT1wt0+sDW22QRRJ+/TcEdHAWCdGVgJkaetCqQLiS4Yyl+HeP2dCEur3f0T1PdGiJs0AG
	 po4OFKNsX91OHiWvXmsbkW+ufEttzaf3ThJyF6c5kUNKYXPHFm4CHlgFuMUS1hWQzGtg0
	 erA4CNiIz55X500Xz7Acogu9n3bRSzK63UZl5mr6SN2FUi6gGsUW4NNHrG++ssNhM9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pn/PSErv";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHlhNHPg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7D4606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7D4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pn/PSErv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHlhNHPg
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKox1995025
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=; b=pn/PSErvMIQbcRxh
	QyF/7HyiVQqHTjhBpK1YWj+BIt5OMhMfONqnddPOKRHrSJEmJGHB3AIK5LqH5h17
	hIjiKa6JXZ3hxlZrDPARDJ/zhX39IhEKaT6eSX+bSSuVsiGsYX8R+PM9E4X3mIFq
	bWDLkwb2qIrx0bPzHnzHDAKDnqtCRUztXNhHKNpKFI8531Q/XH5De2SsJPRiY3lG
	gwIFmOjuyB+hgYzWSDZm231kF0Z85N2L8SFBZOdtn93/Dtg9TkpCbOORI+vvmLw6
	gaRu2P4mXNaiaI3dBW3qYS2Bogv+y660RLesGJ5vg2+NqHNV6TGitCLg0emqlD8n
	n12E1A==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw13df-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:05:11 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e12db7450so43279241.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253510; x=1797858310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
        b=IHlhNHPgekxVprwNCZJ+FZPwLoDGN3L0r0gAijQbnoNA+dhgHyZLPY99gjnJBkSLPl
         Zk3twuL5fu88wnb14dyzIxAqj8PkvVM1eRWL0W5RmIVd8r2BGWMBTCW0WBp/bCFkB3Bd
         ihT/OVeZU9TE28x5XJGYuEGYeKErr+WEz/108ENhSjb6FJBXF0ggV6iMqI2RbnNrZvO7
         sS0ojMflXzMcpqBUp5O6sbtH2Fa0RzvXgGt1DE9tWoXbfdAMuQnaCvYJfFsIwLGDsqIl
         r+YSlGmquFXEBRfYA4ASKpnAR94TcSha1G0zbLO75XjIHGYgWdCVrnm674vuMUgj4Rb9
         ZCpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253510; x=1797858310;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
        b=dXh+8dsU1UOlMZxHPSRynGKxF6tQDIA8ObhxQECfGqS/Pp5d8H/g/UgDaAZ6JHz+V4
         ew2C0KVDYcqLbDZVR173BnLdWZBxEGlNjfKw9zHgW2fQHDHldylWc64skp3j4ykuLHAq
         plrYxYUCQWHIRZrnWXxEtKOJ0gH8tcRh0sypnqNbpV04oJ1HEp5MRqrsHOAJFicFjCtN
         ciQ1FF3pLOixM4sfHUPuf+we6cg6MYEJzk8T2egeXF0vdkB9NIuzrsRTTu07I3IvJk3m
         edfDFdVFvRcjNUp4iQdOfFG2QZKuaUHDW1Hqjr98UqbTrMCm4YZNHd0HkI6+v54dbKyE
         h0eQ==
X-Forwarded-Encrypted: i=1; AL+hErEyvzVAjyAt0vnEqWO1zmEs81Yy+LKlMoPKVlVTtPf7PjztuJQYZ9+xmrSW0A0FMQvvvK14gsaMM8FFKJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8ObxyXru6YonRyl8ikz/y3hA6GHgXLWtaJ8uTrW5FGIqGRgd6
	+CziweEMMNDj6cGKAtF9PEqSwedV4tddD2jwF53KW2UWb7IIlj1uUQH2rZpy9Y+lEYhtEDkdVkp
	w8SSosXT/nnUPbSpdJ7LunyAsl3r2Z+vVHxAEQkSP7edMSfbnej0AAqIOLEf7kOtP5sY=
X-Gm-Gg: AZFdTZe1H3VU8jveiE4QEYTiR879bNivfU2R1dB2S+EYj8g72lumnN6WXp4SlFRemPL
	qRgKEsYgOBv/4kaA80PpwQOP4NAHv12sPjT1mkjMNW7OkheCFX+ER4kUGbaA2kkmJNs/HmRT0x3
	epThEPPHUdvF2iQKb1tXo/AmN7o/5+lGfINkZRJwGyp1uyzsJx7dddPfNZVrfv5jGAPFanzJMlq
	m6KCpY51Tzx52xA0H8YiHVsePoQCn7YT6yHS/f4EO28psadVgTI+0b5PZXNOPGN2O156C9F+WIk
	Tw9rMI9JBi76ODcHJh3Rko57ddBXDmpK0X7PwwWwmtUQ3GVrqDqqdKn7XOEjxLY0VgbHL6t7/2w
	HCIBYQBs5PMhz8Yy7LrSLvy1PjIFwpAmAc9NOQ221NriS5UbCYk8ibabqASdOt4prdvVFfWM=
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr4770504137.2.1797253510122;
        Mon, 14 Dec 2026 05:05:10 -0800 (PST)
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr4770412137.2.1797253509535;
        Mon, 14 Dec 2026 05:05:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd13e1sm1316190e87.58.2026.12.14.05.05.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:05:08 -0800 (PST)
Message-ID: <247dce5d-45f0-4854-98c1-d3feebedc735@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:05:04 +0100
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
Subject: Re: [PATCH v3 09/11] phy: qcom: edp: Generalize power-on path for
 per-SoC overrides
To: Victor Mora <vjmoralesmora@protonmail.com>, nabige.aala@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev, airlied@gmail.com, andersson@kernel.org,
        conor+dt@kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        jesszhan0024@gmail.com, krzk+dt@kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, lumag@kernel.org,
        maarten.lankhorst@linux.intel.com, mahadevan.p@oss.qualcomm.com,
        mani@kernel.org, marijn.suijten@somainline.org, mripard@kernel.org,
        neil.armstrong@linaro.org, quic_khsieh@quicinc.com,
        ritesh.kumar@oss.qualcomm.com, robh@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        shengchao.guo@oss.qualcomm.com, simona@ffwll.ch, tzimmermann@suse.de,
        vkoul@kernel.org
References: <20261125202615.74643-1-vjmoralesmora@protonmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125202615.74643-1-vjmoralesmora@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: s1wfCyvy20DMM5-083kNH8kGudrYiBF4
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fe987 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=yyOWszR8abhIm5sU2DEA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: s1wfCyvy20DMM5-083kNH8kGudrYiBF4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2fzAbiRtcWSK
 2urWMDRlLj04ekBn4z1uSrmeY8hFwtse/gH39pWvpInACEMVybvEB7OfAkO7eh7xzXBgD+YJz1Q
 q4lnukk0+g5xYxlAo5hVu7jMzCw+5vp4TJrbuZb/GUCS9Y15Nf3YSJ7BxLiK+8GZC0/tDOAvLAg
 OtWLmdv79iGcoVPAwjD6IddYaeuaPGhXtk+9r8boT+fqhGZRy+E8bWOgXb6ORBxo2GCvibhynS9
 CZsHsLQVywSBNSm+UVFZxypkEksAdNWGU+AGcDn14Lq4fhztLqvVZ54BJhVih10rVO1OgEi4Nqw
 M2heLZebibnI1eydT9ROBTrY7soSIR4JpAXiuS+RR7eFuR6s8u3NBhgMcfeK+C3ZmybdlmwCqg+
 Q31xIo/0MKPkbPdVQB7fPeigjxNiF+T+S8nJJc7Ge4vD0464psdCxc1i2YrZ5dDpxfgmihB/Js+
 xHLjKRGP77wa72FtdIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX+IBpEDGBd7C3
 AoGVmde4mZZ9yiB16qJaHXHlTg3Pabf4LUy2s/AgtE/9QF7LkXMIp0t4HielsVf5ZRKJeq2SWv/
 xg8aRsLo1wzzNR7uUmnzPBPLqd8bFMA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 11/25/26 9:26 PM, Victor Mora wrote:
> Hi Nabige, Ritesh,
> 
> On Mon, Nov 16, 2026 at 06:46:48PM +0530, Nabige Aala wrote:
>>  static struct qcom_edp_phy_cfg glymur_phy_cfg = {
>> @@ -1087,6 +1124,8 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
>>       .dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v8,
>>       .edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
>>       .ver_ops = &qcom_edp_phy_ops_v8,
>> +     .phy_status_reg = DP_PHY_STATUS,
> 
> On my Glymur-based laptop (Lenovo IdeaPad Slim 5 13Q8Y11, X2P-42-100),
> the eDP panel only works when the PHY status is read from 0x114
> (QSERDES_V8_DP_PHY_STATUS in phy-qcom-qmp-dp-phy-v8.h) instead of
> 0x0e0. With 0x0e0 the panel stays black.
> 
> Could Glymur use 0x114 here? I'm happy to send a follow-up patch on top
> of this series if you'd prefer.

That's funny because the right offset for Glymur here seems to be
+0x110 (DP_PHY_STATUS)

+0x114 is AUX_BIST_STATUS0 and that register doesn't even have
anything at bit 1, so it should always read zero there..

0xe0 is definitely wrong

Konrad
