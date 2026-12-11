Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980859;
	b=U1KouuFSyZUZsBFhC/04yUJYAi9Q0kP9J38q2tgBhK0lU0JbUZ+jIUr/GA+JF5FaVebQ
	 ry1bye447aSMsqwVnEw3tz8/5ljufx/rUDOGE7MWD7d0QUJl4pEE8RbWbF726KtzPCQ+g
	 WvQv78dFiXQkZc+5ISHaXLAzVvqOQ1EaRn2TKq4sVXZn+Nq2njLKgiCR6Wn9hzKmHnntL
	 iTNDLYUUxn6gtM2ajuNb88pY2DZPDYIhKVP/CwOXPa6+Nge5KxXrB3zPC6IIowOWW9B/c
	 8Cic5Rp90B7ZfyH4/zcFysZMYdv9pTkkQSnpvhbsH4kYZLPkOhdt9DFSnSW0/HPeSig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DrJLZo/uuoBo2DSOxJ/x3nofE9+SV9T8fpPs7t0kqPc=;
	b=OrqNTgLks716hDApdsCHw8wLZX/gBaSNdpdCNEHD23WOdrH1kDvCDAhFlFrTFwYcVw8a
	 4ZptVMJN32qmn36J3099Z8hU9AegojromW4WQebXdq1xt2HyPGuq3dWtVgT8nr2hg8sXa
	 PyTfrW4PQN4djrSKDik+47o4YGpfjWYbh7pmhiUABBYhlb7ir0MVZmhjWVieia37J6i4B
	 S2ukcw3x/j5JAS0MU3Zj2bhJUSaLCl3Qwx5CIAbayYtLz3PadPB3PxDiWBj8g3MseYD+4
	 5xxftut8Sk6UNU70h/NGTUKlXOb3J3bat+KxOSp80X5i5sUHBXPYxl0ISJUa3BBsfTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEqHgWgj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZfd9YbO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CA0606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70CA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEqHgWgj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZfd9YbO
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSvL2956579
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:20:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DrJLZo/uuoBo2DSOxJ/x3nofE9+SV9T8fpPs7t0kqPc=; b=dEqHgWgjqTZGYtGo
	3esomi+73Q+ZaAJmm0fKJsyumEhTxl66AJ5EimN05CtMttllozRU+/CkDNBnl/K+
	YCjWG82csg4maMsrN2BAzs/jvLYohoIxmy0aiUl/p0oyPkm3hMcCQbegQ46E5DJZ
	IYS3Y6+/9ows9VewqLHIb44QYeHBTtTJOPuDp2mBK3/RcNF+a77Y6XkE0W5IcWQL
	PONrb3Fo1h+s1WG1lD8g6C8PPytMNzR8NNXejKAhJv4wb0hmgwPQXuj1RVIQzKXA
	Lt6M4MnFyNXZr+my5zDWnlJUP5HMEYvJydBouOl0eZwu7JkXOHMra1FCTOLwVAoK
	3g33NA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2b4t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:20:57 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so2346171cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980856; x=1797585656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrJLZo/uuoBo2DSOxJ/x3nofE9+SV9T8fpPs7t0kqPc=;
        b=SZfd9YbOZNtlIo40oHb+Hy48Q4OFkfIFtenXLG+3En5CjLJz2T6tQGOa275bWsFP/A
         V2FLF+fYYJwbmV3flLHKIOBiYzwEDRv+TvhpkoSIQFyvEiP/UrXguAE4MVQgSPI7Qr0h
         a9CxxU5Ofo1wV46WxJhd/aaz6dE+iRUupuh+xiYEbYVx6JwcrB8YtmiGk/rLsy9eVgvr
         8pUUodlHmcNll04xgIFUBSC+KCnaBClWlarZ0ID1HzOYMO5ul9EP8PFPY3e3txihWuqA
         cIqODsIE+2hiBDY5ym90j+wNS+HsSaXNX0Wf2mlWzNM6eJGhJTIBZ7crxmezAjrQgk+M
         noeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980856; x=1797585656;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrJLZo/uuoBo2DSOxJ/x3nofE9+SV9T8fpPs7t0kqPc=;
        b=H2PI7HfR52E5Guq10JAKuRL9IskY7T85djAwbFGYofVx+iCVIOo2bGi3pfGfYVkb39
         fnsfPznb1b+ILWp1TMZqY8lgHbAmCgwI9RBbnwNL59VhXV5+e008orIWm/RYpORgRyq5
         T3x6kCtaEo45lhnfT7yS+r7PQCk/8x5mLXuqM+mguJHW8gp/ZGYHmVrCSnPsxjHvvp8d
         8CE0aekmTIZEju53akPqwl/1JP4hMT140yNFuLDQ2pkS/zR4yEZi4wwa43zXyRyFwS6y
         kjOshkQ1NZIgqw6IxAZieODmcPgkXbDL0p0P1UOBS7rRYll+ecE4NXkU9JXOD/vuBv4y
         5EKw==
X-Forwarded-Encrypted: i=1; AL+hErFN8aVLezpsNUet4EVl7kzyqNbD23V2i8huyjthNycVTqxVMszKS6q+2SKtISrjAkRilos7b3rrF1bJ+EM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Dmn2dNeHSMeHFk5MiPGqXjzv5RtaeaVRsNAM5lZ+Upgqu4D24
	kFvekHRLznKnfnjnnAcf9H/L3/ZxQQcEXN3e+fSSFlwXChjAvj5IpCB4YpuejSCD1JcMcFIjQSa
	u6wX0RNAx15jgoYHvc1LFSay5jyT5AgsI+vDU5/5Zn+DdsdnsbqBQXWvkEA5k78p1JXY=
X-Gm-Gg: AZFdTZcmFWycwGOQhwJSe9k2kQN7UwOHKqnxN+SY4q/p6RQJiX5nIuyyezfW+AIQRTm
	Gp41jzWgpm9M3QJxrfynyNcaCdYDhKuutSBvBlTOjBWSY/ykdVT3XeW77YVHloKuPT1Bi4lI7aN
	iiwrtPxyRZmzG4FQqgX6sBmLPWvaa4SMFHHeZ7qk4dtVcmyzK5q/uJReJ+RZIpJDdiHZWumqpUK
	OEzeB0P5KYKQObdpLUAlHWL4pdFUArM9GWwkS4OI/iyEp50K8MuANejOXLf4nXEG1C8SeRdzDMD
	m+GvONcdJf3B5rek59mfo/VT6Ki7QN6Mc3RvG0ZUTQxECctdeo+niD48QUJL4UtEwVx0mtt2eDq
	r4fdbGxHkjkkiLSmwIVQP/LRMV23SRe6oak+DaOu0MXJ68ZNFkv0A2989iqcLyvVPWAvIgh4=
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr5481491cf.5.1796980856332;
        Fri, 11 Dec 2026 01:20:56 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr5481281cf.5.1796980855837;
        Fri, 11 Dec 2026 01:20:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a3c888sm504231a12.27.2026.12.11.01.20.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:20:54 -0800 (PST)
Message-ID: <7b05db1b-6b40-46ac-b92e-267730c75479@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:20:51 +0100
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
Subject: Re: [PATCH RFC 1/2] usb: dwc3: qcom: Refactor DDR ICC bandwidth
 setting into helper
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
 <20261130-dynamic-icc-voting-v1-1-1a05a5320adc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dynamic-icc-voting-v1-1-1a05a5320adc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX3OPdQr27Xym2
 /lWdVplhlRd2ETDEr8hwvnRTy5wVHhpaA1JgxEWLxNGBKbR+yNs0Gywb3OT0vq35zXyisaTsBeB
 keayW6MUTG657Cnw/vP6XOP3P4YDCIBnLETyhAKBp+5k3fXizPtt47F54L5H7hhRJDLrwm6cHwj
 cqxMGG4G+a9qTkmqkrN4VHhtlXoABiMhF+f1x+ihqh6IClOtEoOb0bJK97xMGGs57aWKMv8OOSj
 O+dMRc51zkSdWWceFNzWbAhEvKgC4p89X0bWxmGdvcUcW+dEAi9Ix8BF/xNjuOLYyilH244S7Mu
 cyHCfMM3O5Wtmept8JqGcsuFzA/yRAEoKztBwGBgU/Ogclns7ginnzvcbm5Ip12eepz/n0SsVXy
 n3uCGhq74Qq8tuVt8EEauIRjkgODp/OJLbaQmXFqEeSJyBM33qTO0lnQx/auCTDD0nI2pfc91p+
 wvmh4esfPfgqswSy2vg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bc079 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=v_dgZNlPhVlCAG-SulsA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: W7H4ReZPvfS2YutXCHH1oH8lAPJVci9-
X-Proofpoint-GUID: W7H4ReZPvfS2YutXCHH1oH8lAPJVci9-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX1ru1VNXkKiUo
 iwctFFlK8gV9HyCVZMk/LvpGQ8yZIEOK0WAzIf5anTZjBAvvX/TmMfqHK37zLnWY5+5GhgGp05+
 SmUdog5vSvtx7ghISXS74qVmnob8r04=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037

On 11/30/26 6:41 PM, Krishna Kurapati wrote:
> Extract the icc_set_bw() calls for the DDR path from interconnect_init()
> into a new helper function. This avoids code duplication and prepares a
> reusable interface for future callers that need to update the DDR
> interconnect vote at runtime based on the connected USB device speed.
> 
> No functional change intended.
> 
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
