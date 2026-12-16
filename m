Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420710;
	b=uuAOMF2y6AALyDbozkxNrGrBp2dvuyZqFLDVgBG/2ARxJy+g/79N9EkRwo3fCyaMlyAq
	 UutApZ4WGqRTq/O6aK/y9b9MniULAmhLD/jgsn0pkW6nVZGclLtCT0JyS3Ucev9KtizVd
	 G8mCrHO1NhQKltl1vAJrrlR74qVzYNgPHxxVDlFN/ujwFbi0LwCt0mQGMNxKHumWB7ZUJ
	 oKuINZJo+NfxTRHsRi8ISUQHqr4s/xXorus/iBKOsnv3VolhXXReWXHlKvGfU8ppKvlGy
	 5yEQ2Gj2cxzYcKQOSOrNNmksj3ABBG7bT9EB9OyAqhN8L1PMG6wpqXIpAZIpwxvPSDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=;
	b=CFSkZTggDDyVbXpHzssXjYuQXrCuiGxuFSzFJObsdn6sSuRW2QBvOnBkTQv03Qzoxvd7
	 VZH4KE91jgdapP9eiq/8UNsc0hqM5EIK7ubHKf2Loi2RfBnAqftNl419Rc2LEW2q4fXm5
	 HDDy35YrIE/WimUyF7/5zZ50AmHylSNrXDFPe9buzr4tTC7QgUZupsLV/2Au0H757hIkH
	 q3ma1C6bzRst+DKVWNzNp14G9nKNYqFngjgmuSRrwCB/UbRdMStfJPYMxIWSqQrAeJkke
	 2lij4fr5Fr2v8S50Zsq3JxqKVNqFZN8J60DDo0OXgN9BnWtK8h7uZu+hF61aDQ57pbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MS9Q/F5N";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ey0XwMC2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21EA606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MS9Q/F5N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ey0XwMC2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qBFi009105
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:31:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=; b=MS9Q/F5NizpA1k1e
	/JpEjU1vYTe0BVjmq2U+WDupcKgFZEKm1wh2jle07QntrAWcVntyU0mqfRwrP2yq
	W+LFAoQkZzOp2VLTx84CMH/NO5BKX/HO8ucEoKRuoS+Gz630aXa9DHQAIR7AIMQs
	YBLj3E6o4qBYGOHWQU+AuC1sA2GqaNdT1uoV8jXxL/fLXzIa4sqavot76ChCOBZT
	8axL4ucw/rYYPvmyRIyf5cqi30W4ollWYVIJhuRY1p+SnRenccmqD8N3QTX1smX+
	9qxmGDMn+OnGS9gksyo07Ne+pYMzmlOys8SrFTdA45DFOSXfu9t1EJ9iGr/03HQH
	Xpn7Qw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gghs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:31:48 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc2c798d76so72069137.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420708; x=1798025508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=;
        b=Ey0XwMC2uj6C4gnQjSn1NY6NDUAZhavPY8ee81GrkN96mVIFeJwvnQhuqDO/Sey8Ye
         m6gM+6vLP95F9KOlqrfQrXuQKYMyMom7/dnfhXyL6rSf0MZm+PoQrhotwq4OuZwqADef
         v6zF1m8rPk6hBpKqqBofVw72P9jv/Y3vjqUdvoRsqbeXwIcKyqZo3SzptQvjunufQ9eE
         cnMzbKh6nk+YCele93fDj0gnZ6m5s5huXIWeQUMB1Efz3T+p82QXOGUl0fttt8lzKX9W
         rE3Rh6dmRPcDXAxo9TM2bLrx5wQiLougd5NnrCNUPYPbTOZ1CtSA/kekT14qIEVVEFk/
         d8Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420708; x=1798025508;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=;
        b=p7vowu7gD6DVeFygi2mQv1WjRQpVCx0gSIrac7Ytn+wIQ0jZIal/ZZciCuth6EZ2+F
         jNFtVqT+a+EOtB73Q/n9bFs+E3y9xohLVvWzD1HzqqUzE5juGfD1cx2nO4KUoBv5mtVG
         617KrdEfYRcWgakSt1VHdMVkFnBiiBIVQgrVHIlfwBjypYKSmCvWHS6bQJmqUzJePoiY
         I3TQv+PCB+9sM80NUj987biNIBOqAajaHS5UbjJvcGfhXoETVKLDWHsmXvslMVxgdQBc
         dk9U9hN+RAKWjTEJ3G8+1t9KRV3lQa4UiZNK5x/GRShx1hFbAOMIkQrmhkAvUzt9OcRF
         Y6vA==
X-Forwarded-Encrypted: i=1; AL+hErEZAaKf2C7bENdNPDFSLVpYUNgwn+ydu9rumtVpaEPbdpJC7ZuVm3R9brt7sMf4zmagpNvLRW67/IV7lbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwyNMA+4yeeFfWOjvEZrS5NH1gBMPGtN9+USpx/WekduE3a5Qg
	+reCIw8dGhMXIUulVBEfuLYORDGyapf18KbICIRXIIitd4i+yDKYa8Ikg+1xj1hncFCl+kfIW67
	LRStgRG4/Zz+otptT22SRFMVc9C/GcDH7Bsgg1r7ezJF8w79G06Z98Q6zV/R94GffedM=
X-Gm-Gg: AZFdTZc/Y8nfMyR+PDFdbEtHWGzPWnILKv6n2zZm22GmvdBOtpBC/ceCejLFXyBnQzR
	N4V/DAHwFIsd+zuPNpC3SdEWiBQkuuNrRR/eJaglWl+gS4yq5UoH/7fKtcuswyZKIv9BmVfWZP/
	s3UpL2SAIBwK8zCrLQAZrplcwgUX9hJvEpKANI0qHELRRW7GboVnOzWg6S09QOIPtCRd9b+ANXQ
	n2wv54bWgSJSsH1OBV1RLSRgz5RVXEVvUVw5G2gsqz0ZYwu0jffwHbInH7C+uXIZ+MXZuPsdz9V
	etOCg/BBt5vTkJXznVEWp6758I5d4Kd3kn4I5QjWCQSSMg3x/jcy22KZbWlqodAlJIGSeY1aEVB
	/XpyD+Jxi1dc6hn3EDqxqGlKm4v7DSIhDRklNLq6wH6FbKBfCWfT6WV1b3Bn82e+ISS5c01ID6y
	IoAzuaKQ==
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1273571e0c.3.1797420708193;
        Wed, 16 Dec 2026 03:31:48 -0800 (PST)
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1273533e0c.3.1797420707723;
        Wed, 16 Dec 2026 03:31:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecef67sm70613366b.50.2026.12.16.03.31.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:31:46 -0800 (PST)
Message-ID: <77d689d5-6394-4491-b0c3-b4d382bf4087@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:31:45 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: ipq9650: add RDP488 common DT file
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <20261120-ipq9650_various_devices-v1-2-14f53b84c42c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-ipq9650_various_devices-v1-2-14f53b84c42c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: yXmb6BMxrzm3eBO3sx__z4Jj6GADjZMb
X-Proofpoint-GUID: yXmb6BMxrzm3eBO3sx__z4Jj6GADjZMb
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b2276a4 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=stPS8hCCoZOA5iUNYLAA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX3lggxam3pX/q
 pim+wUOVZn2rki++Sf6ZESKR0CyKpmDc0oKjAUEo+WQK2NT8kS63aQzKiBi0YpfbbmRXze727yE
 L23O+FtwNYfHZQycyTFOcR1LQQzf3aQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX327MUwcmWEvS
 vOvV12qdzKoDuO54+YI5Vu4f2E7RyHJU1qLyWYlUh2IykX0TjIQriIxyomJlmCAYLfaboTagvCi
 iEXQiAC3VIHqk7oANaMGb6HOpOzn2m5IuJAvhXnnVs2Rv7QvhQe3cDIS2Ohn+m7YUfMBlVbrwqY
 51WZZ7FjRID42EIXhElK2dzplpl6QC6tbJqEbp8JoAw7AoakgV9StbEA6C1lnx9vxNzYQ0IePDk
 CxAqYj4tkTk4mrwltL936jKbS09cpjHRUyh4GA5EuZgNDn6KeSK69JQ62gbvqUS+50TakEDblX2
 3tbpEYCGcYe5GKbq7bp4Wkz/E7Xa+wpDDtFBJqLsAZSEG+/r/90yzozLKfBXMfg8rKdNy0yLmv3
 6rpnnRiV8+JNo4GHZ0vR1Fgg+02PXhWrskXccWQHZPca0LuS1p4DzNFHpt98JBhl3gEAoAFcaFU
 U78wMMdkKzMyd/9A+Vg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
> Add a common DT file for RDP488 to share the common definitions
> between the eMMC and NAND boards.
> 
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
