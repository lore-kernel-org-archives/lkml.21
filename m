Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136201;
	b=WzyRk+5q+w0OAMQtd47lckBp+uv5sShkZLP5c1crptnw7VUCCASXKOAtN9kFSfm37m2I
	 zoYw+GlHvcpMrD5u1cukIUd9dhl6e5oWgS2hRQTJKiVUwqP7QWfAsDvTkLi519d7ZmXtb
	 ft2X13A0yd77rh0JH+iFF0SUVEcky0aeHpSWzFxE4ilyVS/jdM9OSMdyuSsld39zB93le
	 V4X2p59FUHh79vJwNdoMDdJGt4LBl8und8HfCjMl+ZRY1DkXYD6cAL49yjUfW3yJkusOU
	 kkJDkYYPlrx1AljR/UtcyNRA6j5MXoBhbbyz73uAaZxJT7jBBfRQnyc3Rq4m22Iv4og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=;
	b=LIW31yqI7oy8nIgfeLk9ar3hIZ4bUddTp/hrNHh+VXH6M3RxU2f/oBHtte4aJKm4MO/n
	 JJtmVb7JZwOEu3+n2s0iubaxRCoutZY5ucblMhjF8BPmLakHyAq9m1xL9Z7uDcrcryqzm
	 l93GvYwk1jdWTzrDxWFpv6zE0/E2pg9H4HtQZSNn2rlQLmGZqlD4eTdWSZA2T7dpco9e8
	 rpiPZ30STjUkHXBrefaBk9aauBNIkVL//ZhEameJJLwR7A9vvC6BeBO8Rb2NN1flQA4bZ
	 q8hnLqAZUmooM5gW8wWvVjWOFgle2/labGqHtvFSDZu9/JCyiEbMVXalVdrjxkLURRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQvXiHDY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ex4FdRno;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1105606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1105606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQvXiHDY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ex4FdRno
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1eYC007074
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 14:43:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=; b=CQvXiHDYjr51nfGX
	Yc3RICmRQTkVR+F04dLuV9FPbr0FkoZqLIdrWYTbfhKoxCFIXPWs8DF2HWYe9xcI
	fiTbp490RrCXlK6ijLTtX9yY61v727aEFVNKcsnSoB4QoKDq+eiMMV4tcCAKUy9M
	UbBiISrgXoS6OBi99JBZKZldJPyD4T2l7Wa7v8GxJ5EQf7A3MZ4wewlT5LVuz0eB
	oFjrcygjOJpM2nVrBOdP3MD2UTMTQnSSFZjp+JuJPa5ogYBTf6KvE4a8HRn3jUwY
	dv8cX9mghSCmh8usow3RQrh8jYEq9Dfy1lYMIbpxpr7Q1Y0yRo4u1jlSoTDN92A+
	hqdWDw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1kbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:43:19 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5eab0ea26afso492279e0c.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136199; x=1796740999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=;
        b=ex4FdRnocqlLyXlfsmjqIErQGd3swzoc3uvva2zVHTj8wTsJjC1TI5Zgh4tXYB9YpV
         HMvy4nFmZRhh2/NXpGS4MA7IgBsggCPvhh73/aOY5yqoXoLHl1ZIeUMdNXZbv5cpyE1v
         0pOc4SKmEeHKlcetkqoSJ6+atpllsYmfpdZBxOuEx986TwxYqDVRl8EaEFPBa2huiGTS
         taf54xfqVGMf/doglYMAxq03cJMJLWdKb0GeenznHggmu2BKJV1o7RlBKMYHoOxRmuMv
         rBEz5CNXMPl4schSWrI9aVtzThFrUQMF/Cu8AOXl6OGRFn9W8p79ZRknazrY4RB2ilVT
         K/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136199; x=1796740999;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=;
        b=zIxoawkZYH+s+uEcDXp7DWVkCnm7KFaiSU7NCi643icGTikBpDjjzquXVN6p/NqhHs
         gKISUZ0vdkQD6Qoe2Zc252XMiEhmymRBAR1dqd4AIZKkOhF0Hl0JXvSwK0Yb1xAbt7Ax
         xPQY9KBE48T+X+Ay0DU8KL2u9DDezWbCBR4k1riI3MoeKr+9si8xnbTtDSVLmPI2gLSY
         +iOvKpbRJVdnsZpWkba9Ka7yO2Sx4AivRKAPQtL5/E8Y2RpVBhXn2i52nzwhYMnhTwT6
         OXYe4tWXnGjGvWaSnc4KaCzGfPiLTN6grDQcNoFPi/6H8O8beDVMV4NJN5OU03N8A3yR
         7qWw==
X-Forwarded-Encrypted: i=1; AL+hErH0OXXHu4g5Xi0UOxau7/7k0/tYBZnMaQJp5ymP1MfbvfSDXlISQKzqrU1JzyV6wttXSq45GrIlM/JklVU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+BQAn3lQeleloRrKNwnWXUqw+gvZigTd1qTyUZGzcDaB8KIff
	ceMFJCRCjoYKf7KTXzvuLoHXjlEf3y5Gb8kWwklEwdb2mJw4VXEDepgKrBqU3BXxvfj7X2ArvA6
	BE7g1r8jdCNEBGpicOaoWiEQu7/HAZgsdwamQenU5EFVDYW0EDa1izyj5dPhMFKqd6sgTP3qdsj
	0=
X-Gm-Gg: AZFdTZd53flu+pk8oubnUACUIz46SJZXWtFjkAjWJ0va/bLU8+M85ry6Eh8fQKFJ8DQ
	eeJnN5RDahL56qGpxwvlRkaEPGoBN09MeE2dqVOiMUht6cLZSKnIB4sRmSg3DFNiHWyZXpi5ydd
	blQptTb3Fv3Z6JpHlY2agCNnwYfITgImwxErjgy211IMuG/4BTUM2CwrUKFNsFrihI7QE78D2Ap
	fqvZ3dx88+mZboGAMsr6KWhfzsprBT59Wz+en6OkNDSO0j2SmCTx7Tvf/Snx/FCF35yVxVP92kQ
	mPIgfuuujkxuEodmWOD4qf5ppk60Kco+CjQgRuNFGwbovVHyApLmHDj6wsN9BEnta8I77t3Nj2J
	Zqxr0coNxUIc0V+ULqZxESnFMmbhaX80uj/4Ny1ykw5TkpszZ3YlKGuSSaiNd1Z5a+aYbdw==
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr23964119e0c.0.1796136198744;
        Tue, 01 Dec 2026 06:43:18 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr23964072e0c.0.1796136198222;
        Tue, 01 Dec 2026 06:43:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710601esm15296537a12.27.2026.12.01.06.43.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:43:17 -0800 (PST)
Message-ID: <1ff38370-6788-4c53-aab5-2fbc158b5dfa@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:43:14 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: x1-asus-zenbook-a14: Add the
 DisplayPort audio links
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-3-d0b2b8b3a38d@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-3-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: YXU_YLa-bYcALG45K3RZ9taPzWWSeePO
X-Proofpoint-GUID: YXU_YLa-bYcALG45K3RZ9taPzWWSeePO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX+6EflM0BK5ZQ
 CDpNtCuR4J5dxwia5/fju4iu2z5if6/9qfvxcBVswfwLRkaZg0K8AdeM+ZVTtjdnGqQGp4QVViu
 Yh2x7YcudJyZ+G/5EgLcat+fXHM7A0iwdyiop1XS3Cm0Ck52N5oB8P326Xp+gPP30iRMA4OAQPu
 HARiTImdM4ALxBUC0pN6L7nj6ZDABYfrjobvzPqaITt6BBhvo99NyCkn/cXGayTaOHoDHRHNdBQ
 0KYctGfQRuyTYZlugXKymG5ycKOY6t5P16p7iVT1vD/ZFNWwzz2+vojowuBuIscfkfOE/Sv7qKK
 gA/pFF4akDsHJJqUn442+CPWaldDew79Swap7JuparZUca25YWLvUoXKP8U40j1gC/f+vewt2L1
 1Og9ypCOTgqtlDABLdudoRmOSzBdT8nAEHCY//FrjVrsqZEhVKdCE5wFxn6GlEE/t6EtGVqJK0o
 873ErKvZywONHHOC11w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX6ijYsZqWfJTn
 pQkzXCBXXu9KjZdfMe9FdAXud3xpQoRAU8tgUWUttxhQpesw+UGhkSCrc4ZMn0RjWE1EOw9e4ji
 QvNEyzWqR3FmNK3Sh3gnXHUkPY70Tq8=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0edd08 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Z7ZON4zMt815LeeLx4QA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The Zenbook A14 enables all three DisplayPort controllers, for its two
> USB-C ports and for the HDMI port behind the PS185HDM bridge, but its
> sound card has no link to them, so a monitor gets no sound. Add a
> playback link from each controller to the audio DSP, as the ThinkPad
> T14s's tree does. The laptop's topology in linux-firmware,
> X1E80100-ASUS-Zenbook-A14-tplg.bin, is built from the T14s's and has
> the DisplayPort graphs.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
