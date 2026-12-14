Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250628;
	b=NidLXvtwPXq86kbI/Q3ObbFOQs+Wz9+reHO9mw0bKmiII8T96IPn5L6FxYkf0rf13Ase
	 Kgl3AXxf2i6w7dqWURyWKYbT84qB7OS+i0SNJlS/zZfU5NSziexEDa58ieDaw2W9ZpMK3
	 MDLucFtvceyOhLAWmLzifb3MsVL+irf0C4LwYOG0KmW5iP9xIAPYWqIJqXCY61DENA/kT
	 do7Go57JgmgRE+rfaMo7myf4kf4O/c/rU+7bpf7+N8xKM7tmcqqRhASikFpWpDq7BxB+9
	 oP9KR6XziCDQ2bVBPco8EMy0mVfNlyq/Lb8JdB+ZPFuwOufAq2eAT82PlRAvBLXBJmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=;
	b=z3K+yheIlSGRIpNikvgTl68xtXdtPtLAqo8N3KHQ8++Teh2RpLi1CX4AhQU240wbaWKU
	 jBLoopgXrD+HKgmt7++4pvpZ2UDmswy3GBAnOQqsDGd2wiTi1TW0AGgvT5BCQd+vAGTUD
	 2hhbxJU6BKbP6LvRRibkZEyIuBTpgTZFdn1boMurzFh9mhN9PMhdC3walR9478pZPMjFm
	 oO5EJJ4AhsLuTN4w7ricRROM56aUp3BGMZ8ClzSdTxOptl3dn44eBarPfqH//jPgsZd+l
	 A4OsGvJEurivxugImDTPQDVAG/2+celEFyzP6/THM/gvUTjtvjSmIKd3oVGn3HWMnDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiADF0Ls;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CknlKlV+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6850606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6850606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiADF0Ls;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CknlKlV+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHHej039039
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:17:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=; b=ZiADF0LsI5pzFqQF
	iv/lx5xhNwdZlfkhuNhDT2mGJVfThZunWFO7zuw8V8h52NbtgECubKPbMqAawqhJ
	OoKQziJlVelGAJju1pDVAzoPwmyFAzgzeKRSN7Vx49Iqd1AKwL8jSPWjgg3+K3Cs
	sdteWfVtQva0xwo8ChVeEjNAT8LThhkrUOKii30aFt5WOY+B6zKOeOmfSRAWdSIy
	uD1uxMknP6TjSo4Cngm/gH/r2gtiHEm7YJl78ICGjLzJ8ieSJQNjBdjSP1Uqlf3a
	N6ez8EhhYI88oXjRV4CWSmVn1Yjap5tGJpp1qB2Q4P4+oU2Qw8MwAcV8sj1es0jL
	uGRVYg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2grqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:17:07 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc0ae52207so108126137.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797250626; x=1797855426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=;
        b=CknlKlV+0E+WP3gRijJ65V6a2cue32xpvSdzNJuSha0f6i7HCoIaxg+KugQIr1E6j0
         lTXhlMc2E/p+QxaPjV7hWWw7Ps7nDEjYAxNtYu+CI9NjdarBTZdgdmaFnss8m2pL/WIr
         FYg/cltD6DdfUOlL3HMWikQq8NKVQgPfl6QWVPLEHUn2KaCXbcJnC1A1kRQRRosvZge+
         EuHA3hAge9GkuHOgsGnKtGem7sJLrwpp0sRL57jR2AgtO5G7N8IlVDYBSN/+VLipBkJn
         KGianAptbVcloi3m1kKVySuSUka0wBGwlrZ182MYLlyEoKFuaWMd/+Xzj2+U7X3/MJ8R
         Xvow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250626; x=1797855426;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6tVcMylcum5FeUhlbFqDML8qTOrxTM4QtNWEd629rms=;
        b=kQdJruHrgR3lNGRXCinukLADB83eo7TOSgObWXKXnecxPsCWpBtchAfSvtb2fgvb/P
         oFUlS8Wqj4cp+uJ0QAKtZ9CGtWUQywbaMaw6eNACW0D3A8dPBJH0djVUIYpis/bFoG2r
         lY3b5jSmTCaqwL2zwc1ajG3vzbqvLnvl4iz9+0dyA2F5LUpbl30s+GJMn3IJOvnjfmld
         /5K9oH6SMya74xfQz9azEjLnTIM+J9UiSVTSC/It5TtH82c8x2mtrDrOasclYgnU2RRr
         aZ6sXf+6dR8/WusIJC2zfO3t4Sfkyo/FsGNIkzrZy99xY2Kj4AIJ3n+m0v3de+LBFLYH
         ItYQ==
X-Forwarded-Encrypted: i=1; AL+hErEheA052+W8WAvpQjoKcJdOy+EtiuPZQdXe2AQpYsQyQcjwkQtyEaLNxF+9d/5aOo2jmnMOGTcanck5tLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV40/HhKRXgj9ybENdrr/9xekPODhApQjbppQC6Sd3BB6H9wY7
	X/AEj0y9yyWpne6Vf3sFSDpnMQ4fEPUOrb1LpqZIbAOO4P98QQUQHkYyKUG8BXj1oUwFpeMtExV
	AZp/HsA2S3YEK6MnCze23+CcnWD3jHDPImUdToROfWqMw6/LqdXH8TpKn51Vq8SgNWAE=
X-Gm-Gg: AZFdTZdZmQqdJYdX59aDq+0mqL3Ddl/LrCu8SMcOCHaHLl1ak6a8nOfjs0/INaIqyhi
	ipsHjmpWKhZOV1IyvCk8Br89xXaz5mUQSLJmI2//SJ4cqVcgOapsDr+zRzjfXjGQg2aQkEo3pgE
	JJ5Z2H3hxzRlQ3sfoxsK1OSurIJTzm22XflnjDvDZYdcftgAXrxLpmHV0xKw5jZ/ej8T2qCvmZg
	Y8EVlkhZKxji5xLyyDVC44ubiqq2NDAvyTMA9psK/63VwUvHaPWwNj8eUwLX2mpC1ZQjwUU86rI
	YhiF5zV0sJ7Yd6QOGXwdSuKxtUscG5Q2nrHcUb21vnjgQw7P+woLdYRz78tdPUvZMuUdZNWaFUq
	VAY0VkD9uNHHJwlnwnSTbip7qRu127H69xeCerSsBp//21bxO/DhYZtfq2LfTLu4ptWYbv44=
X-Received: by 2002:a05:6122:811a:10b0:5f0:390e:6a50 with SMTP id 71dfb90a1353d-5f17c866f92mr2824291e0c.2.1797250626125;
        Mon, 14 Dec 2026 04:17:06 -0800 (PST)
X-Received: by 2002:a05:6122:811a:10b0:5f0:390e:6a50 with SMTP id 71dfb90a1353d-5f17c866f92mr2824279e0c.2.1797250625719;
        Mon, 14 Dec 2026 04:17:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560178938dsm168906466b.15.2026.12.14.04.17.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:17:04 -0800 (PST)
Message-ID: <03d21142-4ea3-466f-9e58-f1b802da25b4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:17:02 +0100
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
Subject: Re: [PATCH] soc: qcom: wcnss: Validate message header size
To: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261208-harish-wcnss-fix-v1-1-16ad36317f48@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-harish-wcnss-fix-v1-1-16ad36317f48@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fde43 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=w93Mik5ssRCYYmtL2oIA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: hvfHO3gzm5wPNsDuh5Otc9BQ83VMgzL0
X-Proofpoint-GUID: hvfHO3gzm5wPNsDuh5Otc9BQ83VMgzL0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfXwoeRFuaEryyv
 WxV33Nmh48eAhKGfBuGEZR02wlZSUDi12KIR2yiHwKdUbzB6VXa2k9EiHaYqXyLY4BKpl0bZCbi
 rt34K7YxJ0Y+GhyQIJVum7n+6OMOCRN3rRmNxDQoHEI53Fqx8ns7BrS3gjNHNIU/itHAJaVU00O
 NcQvUwGSK8GOdJnRQZ58/lGO1PQUJ4FH3XjEVPXhRuHDlOlTUCin2tR5yfgYPQQuu9eBZeyfHZ+
 2Fe5XuDh6ValezhNb78Q/7dgLDn8eoAKv2oBhh30j3D80vmtcydMh/BmMSKB1gtYVj+hW/rV/CG
 oPDYE5skHB39aGPL8jzR4lNX0emKFVqjGi/Uk/a9Iv0JiKA5uHwK9Obc6O7drmsIGXteq8b58sE
 U707GOy0I/NoW/9b9lWTd4E1CRr4jF+rAOA/OVrveiYYVjQkrBuyPo35FbtfcWmRpSZm5ki2BPZ
 5nch933awIs+MMIiE7g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfX0sO5Fi1qrtOs
 xAjMv8yZSh4MRpKL7VM6oh54hTKOr3QD0VZKXJh1KI1WtL1Q9gmPTVbDgEEtwIyjjChZU9WGMj9
 GPkULZHqlUtzfYldrGWTn9tEcchES3I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140048

On 12/8/26 11:03 AM, Kusuma Harish Etamsetti wrote:
> wcnss_ctrl_smd_callback() reads the message type before verifying that
> the RPMSG payload contains a complete WCNSS header.  Qualcomm SMD can
> deliver nonzero payloads shorter than the header, so a malformed message
> causes an out-of-bounds read.
> 
> Validate the minimum message size before accessing the header.  Return
> success after rejecting it so that the SMD transport consumes the malformed
> packet instead of leaving the channel wedged.
> 
> Fixes: ea7a1f275cf0 ("soc: qcom: Introduce WCNSS_CTRL SMD client")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
