Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320676;
	b=Hg0BG3SRMIXZCjmfpulN7qYvsEkugyPfji8p1yYZj+JZ2tg8C01gVTS5NQCWpqEjVVkd
	 agiO+D78olG7Ncmy+LeNhJsPoUC09xHxomf89jdhgjmX8ykN0g8pQxyBVHovaeCLn7im/
	 ItGAhIqkuRmf170tv01wX5nmtfX2Wp25k4nzv37nFHWZeQ0vbZarlT5osbOY+kMe6q8NI
	 4Pv4wAEe360El+gEtp1JKpFtXIayguchAQkOfT23MBIkpaD+LZrJGenbTUisFAgSJw1oA
	 Tmv2uNYqiVLy8UxmbmIVFyumbrradtOLUqUyZhB3wbcZlUGFz7N3pspcj36KP4RdmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=;
	b=Wz5MFZhyblshyWiQFf1JW8vGK0F+19mRrhLEfvIdQL+dSbp3sI8tjo6z+dglCCiqXDor
	 f6DE2EPgxn8CLPLDN4I76dfXiZC6WtNQIfdbkDgfSkF4CMagX/HjvF2gswr/mcJC0AlBM
	 a0pdGMueO67ehERpK+U0TPISoewn/uSv45c+5a4mTZtLLXgHvHqD3IzOxs+l4jM4cM0Ig
	 6GHA9H95vT/BMboWRkkpxdvui3L1KbdcyzAEg8j5BCO5APdxU1at2M8dxuWqaeXLY40pg
	 HC06yEc9LJ+pC3/0i4ejRp73rdB1eDP9ctV4e22FWs3SvEASwv4mdG6W9bUErRYPKEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OR4xhKNo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VBHLO+Cq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEEE606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BEEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OR4xhKNo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VBHLO+Cq
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nP4q1749267
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=; b=OR4xhKNoHLd9PwnS
	skQxsGvptGMwBuILg9nbbUdR2YYVgHxpMRNrijB3T9Oy7fZgycoXdATUPBvDH0/c
	2YfonL/E9wbAaXEiq/JMelLso2YnLcofKvIYYaeKCifS7qBa3/P4KT1fGl+4Cza9
	CroQgT3x8i0AdxjOFYnZz7EVPq3w+bmT5GJfrisuLp/DTeEtoD4qxMadEuE27yxq
	rn/ii2xaQqpBn0CODryG80N1kdSnVWO1PKPqYzRw+Y1PSHE69ZXWDDAnZGsXsGx1
	GDov0M4UIyhg+BcD0U8iToHnBwtxMM9eGJugE6bdy3XetfFYQuS39MXwtSfCLsNh
	EddiJA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma06e8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:34 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so379071b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320674; x=1797925474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=;
        b=VBHLO+Cq66Efgr1JYAoji2+zb/Db/xG3vadOl0QliNk9swbCELA1nKn2HfozmSOQOZ
         SMXiv/w6UVbfa27K/PMd2x06Gi4TeS0B+zntLdu3R3njwb+HEKHL5q5o5KR2sW2KIhhS
         Z9SyTq4c05JlBk01ombjFfwp+5ahWG6csUF5oOoGo1M35vfDd4dA4sv5dTev663W8zlK
         Qax/FpoEe365jT4c46/iMTJhulRyd6hc9r/bAIawDPdTCbhpR7XJYFDBiF7PsPeNEN4H
         9/FtFW/pdE6weWj9h+Wtua1txuJfd0beKLFcawalpqDS+XsAxrzKw8VIQ42C3XOBfyIV
         qArA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320674; x=1797925474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=;
        b=DrcSCUkCukUHQ3fxOFhA62ECrRKGgHbEUKyoV+y0M06us76RUhLymZm/eDCvZJbGeP
         4MtURqr0/FXSnh/y8tfglIdIUcyWexHqb9zpjDmLnG11BFeAOxYQEXi03dUUBNicJAG3
         hX5FEPSDALzMtQSY3I7MUK0qRv+fBWJ8hRkudpp4bGrVHJU6UQxgEGqT0j6KHHTJ0JKx
         frFwuJ6/16WV1b/i+NJBqssNKIsx5JdjO6UsW8vfPX8FywOyo7LObvnR2c7dTLSsAGzC
         LG7ncThUtByvyW6ktsSdy59LKMBnV6/PAhvNiAVL17RJjq55/ExJz1+nnyPKdCmk03js
         wPWw==
X-Forwarded-Encrypted: i=1; AL+hErFH2AcXWI8KkSIqlqxk/JvbqSC5nkxjXpH24G2HL/OaXH0pANyKkaC7AIm3z+SLDPI/uDhJONiOSv5uPwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGigYR5+VCFjnWPTw/izmranXxhXe3JakfVuK5qWHuEgyLe4Cn4
	JT22tTSK+QXa49R0MGOQvvdcP7VtcHtvotPaignwFBn9FluukZI/IcTeNG2CYa332M07uK9Jvk5
	vtPGuOtjdqZzNPv3VRn5N5eyYag/3MTAIirIc+qIShFnj8Dv4v0PlEYVbpk2ZJ2qsBF0=
X-Gm-Gg: AZFdTZc3//RKCJzZIhFZwi2gQbpVIB2DyNVOkJoJDI7iHWCisM+oJ2o6vSrSIw0Cjnh
	O1t+RAMyhyZ4bM3Rm1PI/Y9lLUI5kVmJ43Ih2HwSSn07v9NbBmkCV5SyO33zV5rhO/7aofjrsgh
	mvMaikXX5VNWGa447Nq5YI6pZVWGqXPAYtTJ201n2Tmr7LkdrjP7YoEFgvn1zCjxtPoCZRPsMeE
	468gnuuCsFwTaZsKcBYIRjVtFZ+rlPLZjJmRSz5iR746oAcE9WY4RTJsteeJHn7rL0HZ6j1MJNH
	esbUSJMiME6DeVW3HFwlO61U/7zRsz0pq9eCPjikQUnicYl2rX9rIeAZOatVOiOaWq0QpAXo5Wi
	4xyOXZTv5i8KE/rPYlBgAi5xwR42kQZ9L/dgMz/3LvsI+cBknt9++kqi4XnqmGEiK/s7Rd+ZKbj
	hRHk8TB2igejJc
X-Received: by 2002:a05:6a00:9505:b0:8b5:a10a:a3ea with SMTP id d2e1a72fcca58-8ef5059341emr1258592b3a.50.1797320673566;
        Mon, 14 Dec 2026 23:44:33 -0800 (PST)
X-Received: by 2002:a05:6a00:9505:b0:8b5:a10a:a3ea with SMTP id d2e1a72fcca58-8ef5059341emr1258572b3a.50.1797320673080;
        Mon, 14 Dec 2026 23:44:33 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm1128610b3a.2.2026.12.14.23.44.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:44:32 -0800 (PST)
Message-ID: <d1afbc41-df06-4a9c-83da-1432c0f8ecb7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:14:28 +0530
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
Subject: Re: [PATCH 04/14] arm64: dts: qcom: hawi: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXyfBfIxzSKEOe
 /76w/a3VdTHftraKRokkSUfFeDuwQD23oh30GrI13V5xmOYbkcW9k/VLoBu2Df0HRBrueZ/4Px7
 dak73+u5JmWK6XxmKZx676OwbHSkJJw=
X-Proofpoint-GUID: 55UGdkFbgc7i1G2AxGrF6-S2rAN_TQsz
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b20efe2 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX05kz03DXEuJ8
 rSP0a1vEMKRIi5UN11Vi7+RMPLv0soMJ79tX2XHcAgqh61bV8WLjFx3b5Hz8LRsvTMlP/tdDTWF
 Ksvu9GduKPY5/bI0cXvlmBb8d9xBTBT9/q6rLXYw3gFWSh6scvnPiX6rLQJqkzX+H7ICHJouiTX
 ox+SsBIrSc53Imf+2QUtanSXUYUW0Z1Ob5iaO99ei6bny7/tkRXBJH8tHsnOJwElxPbFINqJkdN
 cws07sDCIs3Si8ahbZRrBk5vNo/DjGBZWEotcCVkQTP3MDxBJ2Hz+aQOAKQFy6bU3oOBr2XB0Sb
 0ND2QHL8GGDNfdgZ9+3n7E0RR8/NfEbtkNgMAHeuZuCLmmgpLL2tXI84L6rp250tCFudcUhMESK
 Czz+zbjgyNNDG6IJGI5TPe0grDvCEq5PCOgmwi8d1oeLy3f1S64of0JPleSHw+Prw1WmSukwInY
 tVokbLQbTZoeFSesjuw==
X-Proofpoint-ORIG-GUID: 55UGdkFbgc7i1G2AxGrF6-S2rAN_TQsz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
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
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
