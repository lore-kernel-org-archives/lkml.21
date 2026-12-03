Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305954;
	b=0JbrbTN3IfZyZIY7VcdEJL+D2mDp0y4cievUhRRT7BLe/rr3VXT2vTNscDhuCyKLBU5v
	 QR1wE3US1j56XdQruOLmd6KKnGOj4oKcZMkMn7Oxuftwz4WLySpEJ3xa0s8b8MY/ay2iV
	 1gefX9FZxfVr8gQ7tfAN2sK/5b2ulDIDPlsr/XFr4fPJCRA9w3FlK/BdPEQSYrelaQTGu
	 S7iRvpLyFa+44CY0IWUBnriKKhl+2KSNJ1vHMa4rnM0/OIzt7vUqTDdzWoYu4DVTwLTNx
	 WB3+vzv5CkhmnQXYKtzcaA7ukodqbkNkGi81iZ+hH8dhlEIGPQd39aHSzxjXwn1b1BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
	b=Q8AWGDYH+aLo3jK54NBu8gby4INOuDBrTP8nMpobzt54BZSNXWlK2F9+2ym5pek9yQOx
	 tadMljJdZN4oCNxvvv0lVedzSvzAkfFKD6Ka3XARhodoWZQs6dc0WsRmpjkITol0WNYRb
	 H1Nhbzcd05NzxuVHrDtsDXzdJidqZRdyGVaUlFPkS5xyLQKf2QRQQY6KdMSIboi7MWQ3L
	 YoMRyG+9slBTBNvZdqXff2rg/+aovAktSOrfBjHM1QeEdjLEvDGpKdCH3ayB5yzO/k4Yi
	 kYCw3a6TwPpuPJIGXVDzBcJOcBAUI4cc2n83KKiYWANnel6ryrut53LHB02Kc15n5RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TiJKuc2G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwLD+9NX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AEE606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AEE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TiJKuc2G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwLD+9NX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmZlp259413
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:52:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=; b=TiJKuc2GMqi2wx+k
	FGtO+jXs4gZoJ6iOiFZtWg4q8ktCRgiIulrUEU2Ca22opKaVvIdce3D4HQi9eVBk
	FMl2H4Qn6qfxpXY0i7+BiLNl4Nh88UTP8N7pK/AWTjuxtODupMXJWgzofdUzHYed
	aaetOSi8+KWq7GlQO5joTDbDjOKvrglanNlrBE/IUXSvqyUyWuhFLVp04mE8/Od4
	vEoVvFjAdwwQQQiNY96Mvl5o6dtb6JmIhmFOO0ikolTPEKXTk3gsiZQKJTOE/bEL
	7a4aleGjXlf274jM3xecUFuRBO+OoZhBXfUdSquVvgL1tQ7s1dloCZaLO9AQusBv
	LFQ+FA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395htj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:52:32 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ec78f43e7fso781392e0c.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305951; x=1796910751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
        b=DwLD+9NXuWPIwgdxWvRufLQc6bDRkfAoXPanZ+rSrXczXFwJ2YJEJfgBg7K/znKWMp
         tUwBFoOgMC//nCP4kQhIYfqDHUHhHLSbf06u1/bHYHHrbUHBifPcHEEb332gcM3ASbjl
         fkSP4EwiwkoZzUIcmHflu04QHW65FB4HAVAMvEKSwE/6xb61Kf7UfhHXJFe8Xqv4Xf0a
         zCsI0N/acfs6Tq4rHZU+P+lHiqMjV5pxH9usj6KTZ/JyL5rmcBTJadOH9NM5109wZHvP
         t90ISqvPsPwPRdw3JjTTNqS6thfNqLTUyD1tvbHaLHlg7Lrs0sIEqxBv5plQ23SziTqL
         N1IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305951; x=1796910751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w0xjny+LKG6f2/00FwkqcXZq6qiBl/MY4MTq147NtAw=;
        b=cRoyRvIhJ5HOq2XXG+pm6dEvWU/9W2lXzKwJVvK6YbEgcSN2JQWGap/0GdQ0HPTtX0
         hTon6zKbMfeN1qPVMegFEs6sQbmw+u2wTn8as9Bk3hCD5kTbEKb36Pih0IcvgW6EJPi6
         ZBTvISOEQYJsdksXX7WpznNcSdhasgCbL9mNVZtl6IaVuhRoVU2vWUbMVh1ffYofuN+x
         J4NNjMq+i3C9nVMy5y5Gv9g/wStgA1o4vY/Z4ZmMRHVtR/4sNdZ36VrJPiRBluqmo+WR
         3LZJZ0cnkpxT9h62vCTikGb5O6/SjJvqt7HiywGJVdAEkUZ8uUEU3Y9XQFsboc8JP8oE
         0WHg==
X-Forwarded-Encrypted: i=1; AL+hErGkNCRBoNrjk2bdEnruwvpyMebndX0LuVruFb8TUuaT2YEGLVTprBn11RJmSsHTEWot78xODwfJFTWfcyY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dO7iBya5+e+vS8vcQgtJnAKmv9/KTeGc/dYpQjvxe3C55IK6A
	R20KQI33QWy9CBQWIJixbGlW/MRAPkDC3+2SKRf2RJiVgTVSpCSu/68OiV6wq6t7fGAUasG+xDi
	PT4Ok95xwfRBdUmJA2lEvVw06h3pJtp9SNutqsCajt3aUNhbe25s7gp750U1HmAcxKag=
X-Gm-Gg: AZFdTZcS2qp6gPRL0RLB9fFH+29MNI1CNly8VfhnJMbskAh6t+npU/HyPA8kv40NYYK
	jlwuPR4ceaWQ9fSB9eMkc+vWggGgPWPk6iHjNyDcxV65HFrWNea+ptgtNm36ERCY1ei7H6lejrG
	a0TPrs4C+ZRdzrFct4vZ2MAjqGSFrYrvhwkN+jVy3IrAzaZikUlS3Ivd45FiUyC+rj5zDKjqphX
	SsXd6lujxl15jL+bgTP62Rx5BanVTRy9HiIMQWj2CU+MKugQp+4W17K7TAAmExauACU2zAs4nFP
	lsHnJUJ08Oq2T1xqLmbhyUx5oxKzdjJmdWwAaRMdveR6VMRzoKpEnDypKcdgTNM7Yqh+hE0rwRE
	gohnT/oMUtBimxTU5PPwTR7VfZzZ9PWEvOZViRX5R9HW5/99Jm9nsPTJYU9bMoHLKZTYaHA==
X-Received: by 2002:a05:6122:500b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f00f7a6597mr950902e0c.3.1796305951310;
        Thu, 03 Dec 2026 05:52:31 -0800 (PST)
X-Received: by 2002:a05:6122:500b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f00f7a6597mr950879e0c.3.1796305950804;
        Thu, 03 Dec 2026 05:52:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe3b0sm1468510566b.8.2026.12.03.05.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:52:30 -0800 (PST)
Message-ID: <e0be0b6c-6ac8-464e-9556-4505211b3f79@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:52:28 +0100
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
Subject: Re: [PATCH 6/6] arm64: dts: qcom: sm6115: Add Motorola Moto G9 Power
 (cebu)
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Michael McAllister <me@michaelmcallister.org>,
        Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht,
        linux-kernel@vger.kernel.org
References: <20261109221453.658316-1-val@packett.cool>
 <20261109221453.658316-7-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261109221453.658316-7-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b117420 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=IYARjNXci0ppEEgDRxoA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX+wWELK20fEIg
 XRYDaQt8Kzpwfldv4BrE70MvWAKaLgpzMCwfkRffT+8GjMipgtjYzcjnuitjyKVibO1RILmkUBh
 /TJrYHDoHjtJlyNZrNiZEGrZslRGVEN7h4Th+kqO61pBlHuso9jSTLZvcTqu2Z4a8IwsKiYdrH9
 UVmgG8ml3h/k6njS0O7GdNKGEBINiMSThkVGrvyw5KxWwKDE9/DKtl4m8JZ7b5IrCD4WNydzGaL
 nKYIIHYmyPzNQQgzL/P5Vtz1eWlqYybOgkgnPiEOiSgglQXhoOgWgoNKV4cccv9O0rcTnTNe8HU
 WBo2BtNFe5xJ7zoVnv/xemCHWJiD/E8Y3ntoszOy9uXM4qCUhAxfo121YFP2QqjaTQZUG4cvSBR
 fSc8yzXks/5kDfNZmIuka1z4X8R0h8pPtQ9a+1zKeerVqkOkrs8iNDriE2d3lgipHb04RgrLb0l
 OI83yNvCvCkf/Qmh8XQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX9ZtnDqmWiBEb
 ZCse0P/k820RWxcwTAKhC0iAhD+CLqFWgRB6iKIlVwR/tmLmljyLBgNx+sgJISp2GUFRtRZUmiD
 p1HgjmDU9ITyv91TF21sp+Gp3GFBHd8=
X-Proofpoint-ORIG-GUID: ep3bXQw5GgdgrgSxxykGijQNfemzLeSg
X-Proofpoint-GUID: ep3bXQw5GgdgrgSxxykGijQNfemzLeSg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/9/26 11:14 PM, Val Packett wrote:
> Add a device tree for the Moto G9 Power with the Tianma display panel
> based on the Novatek NT36525B DDIC. The panel driver will be added
> and enabled here in separate commits.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
[...]

> +&i2c1 {
> +	/* awinic,aw99703 backlight @ 36 */

I have no idea if that helps whatshowever but I see there's a
aw9970*6*.c

Konrad
