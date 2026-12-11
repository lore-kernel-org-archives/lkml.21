Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989704;
	b=ptK89p+yqNjwDH2NI2weZ5jQQvniViMdtZQbdE+yq1D6HZUq7G/LMIjgfKpYm44K1j1s
	 TIpjrGFNvQ3oY3KXLNjHr3gO38G509FwhYX3oEIDuzK7me1NKfn1e0dGGNMzfbSz/eiRH
	 en4urt3XUIYPtH4CYHNGaRqccVVK5eQ/D0gS4aH0MrIljY5jFTzwjyjeCTke9XaLJnj9i
	 YagK+Pf0JTWaEypiMcpYc3y53LoZX6IMFoMfHZUhHhTA8IPFoKTFfgxUpz8uXc2gHF7EQ
	 dOgmwMs8KHjsqzoP+OEJvMhmLw+w6a/vhh1YJ6K1Gw8too7Yis4dnQosqNdWesn/qng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=;
	b=vM3bJjctD/mAncDp7Xj1Myw+YlaY+CUwVzDDyYJ3sYflI//rahXACL42GKwLeY/VfxSD
	 cHrvDzr8eigNbbhTCH6TVXY2Ihpf+TzqgquvpH23L4PIawB8PHF8gaRVPKNaTFttZZyrG
	 +y5aHi0Ol99RR8toW2qikzhSSgOBKTL4tqcFbjpXB9q0j2PxKwCIrKs2fEMPHMnB+Wtkg
	 KmHtwwf7BFduo2nxvvc5TTkuPicgNX+WItUurtH74RR+sF1ytqxLx2dKCHQa4ZziTVdKc
	 rADnMA/aB+UPrW3K0B1ApStoz1y2G68uz0fn3PUCx6R9ub8Zu9nWjNRHrkr6s47ugQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTJqurHL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GW1/JfEh";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A6D606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8A6D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTJqurHL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GW1/JfEh
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8po0w904609
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:48:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=; b=nTJqurHLhjCXfSPT
	kHDobHkQuuLsMM1IwMr8apiCJ+2Wi0+6ydWFkSMvYLL9Z7ILRTZ5gUx60P4r0fFX
	73ubb4a+iVDGP1LOHE4PgtYyDo72td2WDvtQbKyQ7eSqbxQgV/mD3OEXrYrwwFzb
	ly69D4+HGuWCGUFm9n/TYF1OAkJMpib7ie5EaiyTmpTT3XLc1Z3wXAt0DpwsbUAA
	r2tSD3a0uMiQ+TRMTk3TBt6FaIsbG19NhnaMGk+7I6sNYja679suELPvLZoQxkvm
	LsN5pEbfn9jUvkqPoBl1a1lWGlup10t6aaJ9FHaLdaFH3n89PuCm9SqGTQMDyAfP
	HE/hcg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa959-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:48:22 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921db6a09fdso1070236d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989702; x=1797594502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=;
        b=GW1/JfEhW1y1yjdr350WAo4JIhmgl0hTd9NG78U789b2c6yed3Iu5LlwGhqhAL0qwX
         EXE6IDaF6rSd/SEv53w1eiRR/aHAzBTGJkPspLDdrVAcIgDxxOV0WvI0glbgaLi07Q+z
         cZfu0CeEWkOvUuFGdjBQorGq3IMFepWF7mnhoJjLS1LckoGSM6iFso9xSUlyIkZdBmW6
         0s2n21ShLvRt1Xvr/3mqOdFR9XBjpLWiUFHjXddS/0UqCmYy1nZCfxzpEiQXvawXr3fj
         qrLOfzj4wE4qhmwjhhha+/P0ybvykYAl+YbKMf4u1iarSg5/U0eO6v9yiR9ZychuqNWp
         konQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989702; x=1797594502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=;
        b=0fH/+SE26uOE7epcfsaCwJe/5ueuC00pJ/IY0G0j2oiVKWjMFLGcSkbiVyKB+DqLrM
         qNBLegZhLBvar0fr2I4wqEkMGxTfrFKINJ4XUgKCb62HXksh3jELYW5lAv68aqmvVdqo
         kC1CUuinaTc2nj1uySaePFnybenyERs3e0dY7pFg8Ioab+Vom2i9Kj/N8vNsqxIK8UHx
         hqXhWc++dIjaKzsSymZD8xgu1NSp7V9QZAhsWtthDVcVuOgWAGpP4AtdQ9i3HlAif/EZ
         dQ5htTIxk1ZVyEE6ZajoycCxLF/zNkDsKTOFiblA7rzY1FZJyht+5+J/gcA/AP8CsjwJ
         2q7w==
X-Forwarded-Encrypted: i=1; AL+hErFWotghELxRRub6/qHiSoWY5rXwthgJgPmCx5N+etJ2T66Msv9D+S7JlVEnkXby1Gs5qs2qAdk/R15o0uA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmGgy6Qb9Q2oS+X/IvyJFf4k/3FXAgib4c1EnelJWZOANUqq2q
	1GhCns5q33x98nguMRMY8RyD1frGg3zz0QhfwD9x+tSJyquNszTqR7MMMqgGZRYjVIrsBWeEs6E
	oodqCy6eloZ/oewYuIsKeTjmji6D4YeHZdAZiVwCsuQR7ZGE668OGAgkBKK7DsW0uWyY=
X-Gm-Gg: AZFdTZcA97WmxiPUafFemglRuOC20eSw+THYLzUhK/Dp3Oj+8vf8wqPjEHHxbvSWIJK
	qAvRtOP7OfJnRKirfq1As2I//XytQOPv1YX3WuhLoYOhzeX7MCbg9PLmdQXdVJ0Z9aAuJL2GNUA
	RN+8r6NMYhzx6MOer08d2BdEYC3ZHHH0e7zeLBAzM23hUnVc4tjYP/gFZD/YjzXEdJTcp114J+Q
	1xl4aSAZdHRHuGJ5r1kpxIHLh8qDpySIoM5lsr5XEirnoEkcUVlTmro0iy1Nl73A2BZvCq95Qb9
	3Y5UyfYbe68bR1gdmPhBzm22oS2hwbh74XquXZ1gx4aNda+o7KALye6lGlIonutowLqOz14z3n+
	1f/RYu3UxTjo20Fv/SmctStwc3RPyoBf5hHoIS6D3x8KDmOzQ1rSRny08sI/HidKb1P5+OsU=
X-Received: by 2002:a05:6214:238a:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923e49adeeemr44374136d6.2.1796989701969;
        Fri, 11 Dec 2026 03:48:21 -0800 (PST)
X-Received: by 2002:a05:6214:238a:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923e49adeeemr44373706d6.2.1796989701336;
        Fri, 11 Dec 2026 03:48:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0994fd1sm70618266b.35.2026.12.11.03.48.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:48:20 -0800 (PST)
Message-ID: <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:48:18 +0100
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
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for "AD"
 SKUs
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX2NskwjElFQTF
 4vy06S+iNAdofejWf0cfQMHztC/i9G9dGp0IE9dUI4/8v3aRtk0MWYOxS1dXfvUzjRbEagfrDRg
 iegOML4X1M5YQdjWzxJUSpr5+E+uN/Q=
X-Proofpoint-GUID: kHfw15TV1CwiVRgFkTFbg4RqlPWO9y-3
X-Proofpoint-ORIG-GUID: kHfw15TV1CwiVRgFkTFbg4RqlPWO9y-3
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1be306 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=RMLNrgB0GX1jaEXqgPUA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX0NhQ+dPJphVv
 GZCNmad8mf7D4WlIp43K2taSlZOfWQx2Ml1qYNaq59JlGZtGXyEt30+x2L04z6OgkuRc8W1kKMf
 I+Jn2tYz41QSA4zvinUx69twibI3JgD/mJ1Gg5KaFpj4XazZIdVfC3ztER2P6HKhKG6yehQ6pz5
 A+w0pS2KQ5nS/WpCH9QJ3inPJ1ZeXmxPYIIKFvvI7mV/iZgSI1ZyIpZN3uFSNT7F6ICG67NJbod
 o8SKwuQY82j6jjAZdx0oeuPlBgHcmNKIzE6GdDgYiM9egJBPx7qQ0s/yL7anDvNKOu54/1eORcC
 TdOgviiXYp+Ks4Zaz4TG4pMV50E6+eJozn0Oh3xI2ZwYdyzVsmI21Pj7noV1Duc56FRZjc0sjOb
 FcKcMFRRZOHszJuM+tg4/nktqdhDQ5ehzNYzk0ZVFgiamdVtMFfznHOYqFkvypsoBJk2vt55Qp7
 1dmlZB3Igw8iKCCMK2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110046

On 12/11/26 8:43 AM, Shawn Guo wrote:
> Nord lite SKUs, with code "AD" such as QAM8797P-AD and IQ10800MD-AD,
> have NSP2/3 fused off. Booting them with the full feature DTB results
> in crashes when the kernel tries to bring up the fused-off remoteprocs
> and the NSP2/3 CoreSight nodes.

Is there a QFPROM fuse we can read and deduce the state?

This by the way, is a more common problem since there are various SKUs
of various SoCs where e.g. MDSS or camera are fused off

Konrad
