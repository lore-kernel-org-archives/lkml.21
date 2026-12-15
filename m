Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346634;
	b=zcRswYIFYkK6zes4BDPjyMDzWHZsaxKjZnHj+PNFdbaZRUlEEcFE3pRHKtS5IjEUHwNT
	 UAmPaDryvRhdg7YuWHs4HNgzuUx1/Xy4dlUuRk8cCB4p/sYIrUbqJD3roAXARkHlJbYAn
	 KxfCHDuaDcTM+hpWRZF+4nP2tkjqgYTjyvbp5sF/+WR4gd0epAr+AGMYPjn2yUeFcRySI
	 2W8C1JshT+EG+pc+LzolGfY+62dtTG9sfwr7C4fCWDUlM+jPUA5a8NJwEp78SyT3nealu
	 kscly+PxGbY9lWk2IqU+Kd3QKujgdpxDl3rvvjKVu6peErLwuSZ0vet4Eo6FD7wMuyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
	b=fx+ZUXrojVYuEn/mFfS06R6qTZeprQbcPB8Khu+NKG0F0EshI8LEAMWNv1DCPZF+MsEm
	 08n9BxMdDMxR6spkbnl95c4i1C6xr2m4zGUpMG36/0CLmNvXW6PTkm4yw/Iy6CH8+GeU5
	 CQKmM1DcwfyzuembLxVdil69CNGgQJ1znA/T7C0HewzYzsB0C98NFhAZ7YkW/bFu0adSD
	 tM7Hwz55cAO2xewBKUoJZr7zNvS2QY9f2RhPytWSA1sTiDsSvCWS9rCeizbZS4QutqXVF
	 T2E9Hlf89ldH94O5zT+5I9pKCJ21EYyoxOERTtBhcHbQDHyeRYuzm+1UyCjCzSEInlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ltw8I9Iv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMeYvWEA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCAB606A682
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCAB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ltw8I9Iv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMeYvWEA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1dwT4090919
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:57:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=; b=ltw8I9IvKvtnF9GM
	7LfdkZhk4MNJYuQFHPTQJrH91arjIoglEMxOYwSpbu3L2lbx4IiTS0Wd9xr3B/1W
	zxsYeVEWb1ZATkXdaFNHln/N5FxUrtSyP2jcKyDHVB0FjC4ZyWG7afSFQhkkK6uY
	08fMpjo7Nt8hU0X5pTDyZ2JNOkUK6R1uTI7a1yZPZ/Yj6Nl44yzhzNGQXv7SCiLF
	RojLRBQFft28cxI6pa5rtb8EYV28pkEgB3eVUzWRU2kkhKAoivEjO0vANB4aNi5a
	/mHHoQQzrTTTBQtqcsdqpWmwCWpCMxBpLzTWbdDQow2CxY5cGOQBkPsMfV+4EEcg
	u/K6QQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbxn6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:57:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b3ed724ecso10014485a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346633; x=1797951433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
        b=VMeYvWEAZq6W/7s9q+vEWLGjBKYqHE9KZyE+4PyIT9AAVskniFmF3wqadLGw7jcanS
         /JeJa5/KsCZhaxP+pDFD/PB4e0szXMF7VTiE+a95CiNwjF9aEzHyzdQncPBKsfqAxleq
         r6rE9z6ciWgRsi7y3nPwHPOuhFOMoDiq7mMbYUT97BQIJuYlsIpQoElAifLahWUbZdbH
         ox9IYMVyKbRCyYFox/bF0ZoPVlGg+ONUP2Q9tRBCt5qBTTiLE/iY6XL82r5oeI5XfuBj
         6zDd9PG2MSJOZDqbWZxHG1UUngcI6Cw6z9Jx10MlUs1GrYABJ+3tzf9YtdwSBdfbmRV7
         kWxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346633; x=1797951433;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Lee/hSAfavKEZVTKl+wY6Kizsv3YbUwjBDOgWzhiog=;
        b=l/NJOgWq1fli99WTubrAeqKmPSJpPybu8RNGCxCBYEvgG95TOAbMiU4zBEm975D3+X
         cLn4BiM37+6NkyI8R0hPJyoC70zneKMuyYifLHjmMUC3e52uYDgqgisq0Opx2B6otJuw
         k/908qo6bKtdn95IKxXPzlHfbRjmDuTW2z7RcA+cUQlN+LXVYysHomEvwMEKDDhgNUn1
         y1z9JGKqBWDVOZY94gZdpXT20sNRACFLr83RnXPVwkbS6ffAQej8HfEXVyH0zCvVgCzd
         ssactuGEt65VX3bNHVdECt1aqpCF5oK4FLdWLMMh+nfeP0Ca13h2KLDttx4RXJvAmAPN
         Ag/A==
X-Forwarded-Encrypted: i=1; AL+hErGkIIFnSt2YJyA1gCKmTu0+QszXZNK5nCl60IF/Bwm8ROCb2Haq/NulIdn+Qq618BJApBqoVQvsjtJj17Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu31hbX6tr0SoXfXf0oegDdsk1cFBslTQrVH0CNP5/U4Y58hMA
	EzMSBEyWW6LV0t/ImP9k8qrUEJniznh5rmw9CI+PdnOF8EuuLej2YTzJHYnD824koAgMumhsOM4
	USZ8QhWcT1eFbAiUoS/07ak2wuqmu1Kbrk9rQohOKkN/UdaIKrypfpEVnxopCIcP0nMM=
X-Gm-Gg: AZFdTZfnfg/eDFQWA0kGw3myOIwAbJknyQwhfL4ZeBXlOZ8EJwx471oGuDF070RtGYp
	qu1fYo/JUEJCNfx7TnB7JTcy9t+HW4dfAC96ztGYCWUXMOFx5Hdnv82UxaUAlxnYx0cWOYdalY9
	fxTWJ4b7L4rEHY5WzKwZPPaubiGlMstR6FvaYERrczT7bCdjFRIXnNx4t/mwUsoUhDFsmjKQAil
	LX7NG/coySZXkJNsT56fTKpZESwhGf0nyd+toJuWZ8ZFFZGCAzx0kCHJ90NYfzxYba9jtEerWr9
	Ly1HAUUxgu2W4YGE3eGF5CnNPgoh3TBtxra4ITzsnXV1HFJulaPWxBdY3VDWAolWqyiXV/o7koF
	jLQUMASvbWpLuneT2sgh+KxDGoOQeGcgB62G2nCDziveFTGYoFckGyEZ1vKBeFp9vYRtdID8=
X-Received: by 2002:a05:622a:a909:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603018877emr42667071cf.1.1797346632725;
        Tue, 15 Dec 2026 06:57:12 -0800 (PST)
X-Received: by 2002:a05:622a:a909:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603018877emr42666161cf.1.1797346631807;
        Tue, 15 Dec 2026 06:57:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657367282sm70741766b.8.2026.12.15.06.57.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:57:11 -0800 (PST)
Message-ID: <f2475507-82ad-4ea7-a653-42012cee0add@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:57:06 +0100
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
Subject: Re: [PATCH v2 04/17] drm/msm/a6xx: Reject malformed GBX RPMH tables
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXxyfv3Os+Yiy0
 3hiyUHDkaUHc6sG45Wb15AujfTPyu7CGhRmO3QVS3kRfix2Xufyhd/ipJch0vaA+M9KpQHlV2Yv
 EaaSnMo7ByosAX+eYYB64Sgsetil828=
X-Proofpoint-GUID: tjT8C4y0d5EJtr7w0VDY5h98bmFl03tC
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b215549 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=D2fHGdhFf6W2W7X0VRwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: tjT8C4y0d5EJtr7w0VDY5h98bmFl03tC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXwUHjtwiZJqKx
 zth3UI8g44HDAN4ODRU9kpU+JO5Ye/tgE5hXFwAN0bfphKvIDbDSIPJtmhj/gKxgC+433rtFOOO
 0OpoC4/6pTvPsz+8RwaWcEt49tER0kUw9P04oyEOgDE9oq0/SwX5rlQXTLfnKsDO4+1emHgZ4FM
 x+qSbNSz45xhtI64yXLFFPklUMX8clL9yHGT9rED7pLhl0KYK4bHQ/wyTnXLVMfHUgFQIjXyoK4
 iPpwFIiOUhXduLP84Gt6S0SpfrDgrE3KFmcjnEnC3AEo3iKC7eGiSQ0IbJNSoPv++x704lhFuCh
 1LDonRG7Bn6apiSKJ1tBhTg0QgmGJteRsZYfHhhMM2q1X7vDEYIF9inTWlyxXcJZuMHxWmZmGdd
 vFxG78WyN2EB3d18scAeA1YrjknUl8pFxKJOZ9IdOyZwpr5Ogr5BVgE/OKVU9clxcWn/bx9izKL
 EzOwhhE5rTP8FaFCJzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> An error reading gbx.lvl currently disables BX voting silently which can
> lead to hard to root cause issues. So, skip BX voting only in case of
> -ENODEV. Log and propagate all other errors.
> 
> Fixes: 020b8eaa1db8 ("drm/msm/a6xx: Add BX rail support to GMU dependency votes")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
