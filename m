Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599190;
	b=dAdWSQFJ5lL8JvinKl41Ev5LbsKXuxRWvxOLSkJPkkb6coUzLRH49+4bOqq7O8ajLO2D
	 wTOrw48NsfN2cjp368O5VxzwcYhvXUoEH+9gg28NSu8A/ImjqMUmTjAgjp3WG1wf86jNg
	 5ui+MGvkX5k1WGuelDIPyHB1FO/ML8Ux4FKE6/FI9yBkzlxdpZzUKI6KJSBX525FN1f1O
	 GHLo6JVV2xmjrc+23YYQdy/ZNRixd2kJsZZgLF/VywhNBw1TaaAekzzqUFr6c0c5+srQM
	 1AsApo+hgwt5t3FqIAaQNhmt5HjK2lsRN2haHHl1SY8EhmCKuLCDoN1E/+oo23D1xfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=;
	b=l6S4sf9Tn0QKk48gmafwksJTA1D1FG4awVj8dAKnQrhqx2nnngHSo+tqg0lSmcwQ0spi
	 LfJLFtTHjzq5gIuIdRiCG/KbdY+uVbT9mOKmBWlpsBMtoX9TRuYAqrixobTUxU7yW/VLl
	 B4CHlWuJSgj0SajKj4MRGn0UX4HK+Gx/VxsKmO78ecoeqzcIL2eRQfayh9mXI0rzCXU1X
	 Nqpz4ArNMG766G2St+W3tVBIqrCtDWcROEFoTgjddZhm1YaVkv4yvk+5vH/jqZaz0Viif
	 M502gGLLIOuJYxQy8+qgTEnyT8SfmAMq8d/VK98zjOBaQz1yMfxzUThbkU5UTIhW9xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCwQwzSC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FzIC/6GH";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F60606A691
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F60606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCwQwzSC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FzIC/6GH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbFDo303303
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:06:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=; b=dCwQwzSC/v30dFfl
	KpxuFsdEdPF7oGraOi6pJIV39L1hoHc9S+8rDkU0pRTLL8yANAXfJWJxuG0g6nf7
	eUgsZhpCdfRWeafy6Djyk41LH3FbATRUxsnlZD8fYVJm8hriylPT5jMLj3cZdPlv
	2s5/eMhlZJLLF872C04xgFHDiqEnKsnRSvZKhO3lbJ+GVHd5yUrVZCCDXtYV7fsD
	6re5DlHoNe4Q18viwcfeslkB1qQO+03XIBu7xVx+lLj9KLJN+CD0KzIw4vZQQM75
	7WORMUta/F0+uyczxpKRf51V8RKWQqDYTJ3u0S4pthhYqMd8QMrXwGD15snvO/Q3
	ngCH3w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e03uv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:06:28 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9539f7f9fso425109a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599188; x=1798203988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=;
        b=FzIC/6GHL1x71FvYjumHhypP7gG5L8P+dYs9VHBsjEn+QyEclUokLuDphFnMtVmjZc
         nGk1nVHbQmxOieYG3TVeZSg+w+CoMJxrHRXRUTu0nfVA0VenoHl6JvpMd0Zws5x2eHZL
         aTmK1YcAi6+ydqLoE48SSgF8nme5f+6l1Kx0N9Gx/FOFzGpuqU8s2KzTLZ0sR58TQX9n
         q3SGW9i976SmLF9rOxUV7de7U/aLhsQLJD4mjPVLjI7RvNk7qpNXMG+n444/wNfF6fBE
         HXL55Gx3fBbB+BF1BbVi7lBP67fIawPZD14hVPWziYXjhS7zIYbKZeAh3vppYkXPWBdf
         Peqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599188; x=1798203988;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=;
        b=zzv3NRUHvwuwL8d2dfejrZfC/Pkb7LPesy1FbJKy+EicuLvV2MRQMHYhqC8KcKzt2C
         eo2rnD90aHMdbeT5yhwudTQ+6JZfx9x8VWsBnAZl3QRBofibrjjTSEeg5mk4TrUrkFxP
         Eai2PjM4t/4e8aRcjeU0sQRcCBGu4i+/UVQEMjW4/UzoVunoKrqT+y2F/c7SikB+S6Yu
         4qvDbdjl74ZPQDfnRnE30od2st4raOiWd0OoMV2Hl+8QXCUY3f1vRgqvJtOZ1Ze7jSkI
         Pl/3+/r76gQETAzLpBCWofMNNXGiFdXzNpoW/nAprZLvsjJDWwfDn6kh4//OwnygpRzT
         33UQ==
X-Forwarded-Encrypted: i=1; AL+hErE7Dib46WPiPsHrhHQM/Z/F1krM1fDo/zicvqApoPZNzdx1TwivQCc9QWpwuFCVPmN49uH80mpL1SUx69s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOcOSiIGRLoThQnO9M/Yp1vWUv55m4rkNqtJN66ici4DjmM0n8
	nZo4K0f8MqtVLdryVNrJHYoHdsoWhjlWLlbHXvfexHGflyIofXWOHQH4IUVBXQSX+xuiGRA7v7P
	l67Ik4hUxwels6QS+xayJdc6KEb5ybWkrqT54LtQq5Kekp9NwiB1SJk1raQe0lGAx//gxLB0fUB
	c=
X-Gm-Gg: AZFdTZdO/hau4ua1cadScNfJBJGNGVYr+qTvEaRCDYGCFMf0UI3szt7gMENSb8RNYGB
	nI2ZBBfNkBI1qomdyOASDtIjPPu2CktQixHe4lrwfxWp51LVnZS7lHq3mqNY42kXC1zwfwQ81D9
	AD/Q16SUPVDVMaTWCv7V18N2cXqycDHhTeQoC2xWzpywCa8rRbJbV47dAtQgZeOpy7iF87MSXca
	bre6VBkD7N+4JXkS0GmEILY+JZQW0kMHrykFvPYjhTxCFkXv6Bj0fxxskgBZs7eso1Sl5UcakC7
	sE9LZJKc6FlltYaSe+k9vJNd/IFEOqoCOaAoxqgv2t/KY/gyQ2VOaU5DGj+xK2iqRyXMAUc4X6p
	j/fROcqLDhD3DsV3Zt+C/dmvptQ9aWu3rGSfYt4xmHcEdel9DaPxI/Q/UcCBRih/YB94D0yF7Ak
	emQ3OnZg==
X-Received: by 2002:a17:90b:2243:b0:3a8:9db2:a59 with SMTP id 98e67ed59e1d1-3b96f3c0d6amr7099043a91.0.1797599188007;
        Fri, 18 Dec 2026 05:06:28 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f1:cb96:99f0 with SMTP id 71dfb90a1353d-5f1cb969bc5mr586744e0c.4.1797598881083;
        Fri, 18 Dec 2026 05:01:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ecesm264742766b.78.2026.12.18.05.01.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:01:20 -0800 (PST)
Message-ID: <997c4bf0-d1e6-46e2-a1a2-f4e23903f52d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:01:18 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: gaokun3: Disable the cluster idle state
To: getfeus@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <CA+m4KrB1p2u_y92phm-xpn3up=kebi1OmiVc3X4CCdFzHT9-5Q@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CA+m4KrB1p2u_y92phm-xpn3up=kebi1OmiVc3X4CCdFzHT9-5Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b252fd4 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=foaXouvCAAAA:8 a=pGLkceISAAAA:8 a=EwZssfJniK0XEB3xBjkA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=lBkOZJTZZNyIbKe29SIT:22
X-Proofpoint-GUID: 8NtkU1--G9tDRkbsEWsGoXkaVyc7_G2Q
X-Proofpoint-ORIG-GUID: 8NtkU1--G9tDRkbsEWsGoXkaVyc7_G2Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXypH8oliNEUXY
 prlwRr15YgTsDHmoZRM+0O+C7XyA31jmgPPzGZrcawhdLVCgWSTmLE7eZRuKsbQ5b1DjZ4BbvVp
 ICPmFxEf5Bjb/V+scyd1kEz/jbTdWGDmaTA/VFQ+ZI2GiM7R71g248lY3pamKCqIhJnb7IFKBra
 CXeF3yhHAzJirO+zvIgVnDdEUClwV1sicwCL9dWzJnJsFvSF+2tfxS8WdbwQx8KUcyl5djkDt8R
 4IM0QD2kyLPUw8SgnAUm7ewLKK0EXezEan6zLC4yuFEROl13sHzPB6ZHqWJvXphi90vN09/uV/m
 uY3SG9CQ4neG9LDWqM0SYgNvlpiGQmvxAJAvV0905QzUwcAZMfd2vL4ObxANvcOltPcrerOzAKD
 3sZ9WGEDU5FfEYxN1g4UsxvbpKg4BVxjebjAZfZJoZW6BNWMHMt1COGx3mjliy1g1dx2p+bazOy
 U1WJ2GZX4OShQE7kNcw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX3g14F4T5ZYQn
 5XrXWbU2lEb8lTyW/5TJ4h1CouIgOiToKoD0z/LS1rts2aKYr1FvSsUb1jMqE5KXQnN0KeIds0n
 HnV8aVlVyKA5AfPcoe5w2KTdTNbUdXM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

On 11/27/26 10:28 AM, getfeus@gmail.com wrote:
> The Huawei MateBook E Go fails to resume from suspend-to-idle when the
> SC8280XP cluster idle state (PSCI parameter 0x4100c344) is available.
> In a same-kernel and same-initramfs comparison with the RTC alarm
> disabled, the power-button wake led to the boot menu with the state
> available. With only the cluster idle state reference removed, the
> system resumed in the same boot.
> 
> Remove the cluster's domain-idle-states property from the gaokun3
> board description. Keep the CPU power-domain topology and per-CPU
> idle states. This also removes the shared cluster state from runtime
> idle on this board.
> 
> Verified on a GK-W7X with firmware 2.18. Using the same local kernel
> and a DTB differing only by this property, the system resumed in the
> same boot after 5 minutes and 19 minutes on AC power.

Can you check if

https://lore.kernel.org/linux-arm-msm/20261208213516.3216-1-alex@ironrobin.net/

helps by chance?

Konrad
