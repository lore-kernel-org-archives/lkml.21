Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913134;
	b=sBvQQhRdyg2c7pMwdBgvdwU3aJrYnyaIfPZw0zosc5C8u6fL+QJh+SMbHGODeQM86QVr
	 Iwsudgouy+jQXCaZULz7E24PTEmnvXKCIlRo++myXHtVWKMuubQwGkoEVnJPP4VBEKCHh
	 ouoDzajXDE/fIE/TvbwirmVws9KBWNsGst9e80QpTo6q4XVKmcltfkP7BbQmPKlckYiOi
	 1EA7c4rxYmJuGSfKc11jTdD+ZrNFJxIieWdwvJhNpdmS+XmlcCcknT99T+wgsl9HBpIln
	 vuw31wfG+ZkEhtSCAdvVKtk+USLtucrwI0ZWAqYOVFfLjtyvW1w8PTRi0aj5ayCfv+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
	b=y1llZHsS0tBAg4tvDWv3crFNcE9u6a7oX8qB5tzDiHCs7eGI9TjpA6ulb/MAon/WfB5X
	 +A2ikIb7WVXP2IA4toiSR14VN6r5Uv7vxmtrqvyZ6GlAo9jKxtDrgynlZwZB4Jb/V/9vv
	 ikADynGh5H+JTKoKXYHm68ACpaix3xA9byLbSu35nvaVtkwHZHpjpIq7NdsVuAOu/5EGQ
	 l5x4j7EsV5V5GdLFesDjRc8vaBq3EV0yaYzLAryWTBJrwTIyMBBkDYLGwrOqvK7fTDsnc
	 QrItDf9RwxM9Vlu3lT2J+HOsilzhGkPM5PkUvMaJu9mCBnlPQ0yPG7ZvDXX/pZpGGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AKoHJI//";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2H75flq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E62606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E62606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKoHJI//;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2H75flq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABiA6p4012926
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:32:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=; b=AKoHJI//ix7l6juW
	11GCWF2Wl5hB15b9Xp2NvQtWXO0Lq1YXlv7rNMGYqP2pZq7PxmouMP35uL/yhZV1
	Wx2VZq1i+PapzVfiv6z7rO2WEFKCBear8dyIXamZfxGQvZBCZzSspNcFP/qOu3mk
	yAme3VtjDqbv+N58Aj69an4+DSHAaDCvmdXA5RGIlnM6+gS1+PaNzL1M93ohxp3m
	I6lH4aJLvVcjh/e+XHddKC4q6ohFn7IkHlvYeofkHPFeexcVAWRDJhptdaFc4CpF
	LsuvFwbine5tnYfJ9hCvn4rXf/+bKnEy1nfcuSAWHDw7Inr5RG6hHq9UKisi6ReT
	yFdsdA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9ukg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:32:13 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4bb8bf464so26807367b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796913132; x=1797517932; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
        b=R2H75flqJ0HfypwMVuphaIpTa49WIhZIlFBTI/tBQL+pZ2epxvDssJbhO7vIEUtein
         ivrdR/1DkX8wN8WsAc6+QGpwSzZk1d74ukZ2tIo07i3r+hRPOG06cM37vmBBuHFaY+ND
         vHZOwEHU4dxVj6xjNiCEoZoqwP5xY/ZlSzMCWQPf6IZ9qG+rhBDlg/GyFK1o6O9MFo9T
         tib2BKOFvJWH/VzgTjHLiMApm8Ik9XAfUwI7XanKB1akkEVcMthtd6JWLS2V84BvAQXj
         7fBZgBW0P7KKkCbmM202Tf0wOawHb+h4S5TrkHJbRbIBtlCoZ254xgdLR8J/VtsLXlrO
         tQow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913132; x=1797517932;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
        b=MYyMp4ziSJqg2vkOeLvOnTdGjuJe9cwx0jNHtpXaYq1uZP5376Ohaz+9GBYVeG6NI6
         Tm6/+LSIpHof+b3ePL6nyrEdJhrXmrwF/HfdLWbGmh0G5IJLI9A+ZNxcWql4l45kFzE1
         TMiYROAq/AiA5iHjrdZ1OKz5ZDnHDKcenJGHoKhj84xL9WyfY18h+EclS2SHWr6bVjWb
         XZsYKiTFOl+os0MuL+4KVkXqNCMjyHzsu7xix9mNvhfMtYSOIszULyKDfKgsoJmWyxdR
         pL6xKlSbloBy/K830ipgH3DNflaFHlX/PKSubXga+WE5Dxn1XTdv8it5V0x9WxbxP0vq
         wZ/A==
X-Forwarded-Encrypted: i=1; AL+hErHqsHuvbO3hr/7QMjGF4WhbXKesMhHvGSEtE9hAWKudaFs6Bq9pxq4WTo1GXZqFBX2beAFIv/uVHLQqRIc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QiY9WpqfZ6u452GOpa/1mFLi/g1iFeFeyi1Ym0MS4LgqZg9Gk
	Oyd/LeqxO0vP5JZUHRCovEYMoSPnxKkDZGO/Btn5uVgZZ7tZRrDaIq+kzjsSb1DsTvIuPnj/QlF
	MfIeIp5jsX2e9Ecp0D78fk+uVXQxsAb9vl2o3VcW4+EkhoDlW9ojLI7pWJ0KXgMMCtY8=
X-Gm-Gg: AZFdTZequqQuwfR9GFGYxmdVO/IU6C5ABMfLwhwMesaaQZEWuGRwUwgRXNy3lbS7g8C
	FEobkrfiub0PxcYefZGqvC5S3FBGk+4yAq9bU/GKDvMUv8olNPUt/aaQABJY1Mid0I46yKgEagv
	Op/bNhWjX/+PHjEvX5Q74a907yZfezF8JivgRTYB0cM/1nUx1K9ssCYIX9lykDYxjzdBRP1gbkM
	dJXOiMtPu1vzRcYRpKzPXwPKTKFXchXadaG+tk+XVtcYL82uWa8L0S8HdJcmNJUVxxYoW8Q2++I
	WbAN0B4gsNJ4xLZgs9100yvAoZNEPM3PB55vj3VAlx0x1u0K5D6kwJN3uGkm0g1ulRknHT8gH8s
	dyR55RvFVkHZCOjukkD7rszUiSEem4fsYEAcwxjaOqzQ3YpmdCEpRdojhN/5pUjvn77w+l4jACj
	fafArM1g+3el6SUDqv8SmEUxgBsXQLQN5iHjM7U1ge5WnD
X-Received: by 2002:a05:690c:a58e:b0:8b3:7621:f691 with SMTP id 00721157ae682-8b735b13be6mr19974827b3.58.1796913132093;
        Thu, 10 Dec 2026 06:32:12 -0800 (PST)
X-Received: by 2002:a05:690c:a58e:b0:8b3:7621:f691 with SMTP id 00721157ae682-8b735b13be6mr19974527b3.58.1796913131410;
        Thu, 10 Dec 2026 06:32:11 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366bad39sm25261637b3.27.2026.12.10.06.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:32:10 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject:
 Re: [PATCH v6 1/3] dt-bindings: media: Add CAMSS device for Hawi and Maili
In-Reply-To: <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:32:09 -0000
Message-ID: <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1ab7ed cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=c-OOIIv4HYnJOzxZ69UA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-ORIG-GUID: hk2ODDxiOUaf3GZS9sVVDXT3MXQVmO8Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX5oBXJEa+OYwv
 jk888JQyYyvY5buTeF76Niap9hQDkGKWhAjXeHJTQLvIbRCb/u5GRuUdQDEsKnV8f8AVdCvXcTr
 n6cD2/TgdsAMp/aQ/eMkNcMONUjiye0QlNmsZdCsXn+SfXtvUtiCQG+Sowvt5uRUb7sHY5Aewk8
 jX4tZ6H3ADthimW9GW7qZaMgXTWk9kvC/q9vccve2RpYEJoQK1NrdyRUpAbHTR/d6yGl//gw8kF
 NzeYNH7zKmxLunbBnMnyEVyFIAIaD0WZVSK4u2+xrXa6BuY7pETe1VEgfDALntWXiIba9uZfc2o
 TdpSLcalFOlm+TQh+NE0TI3ibojRMm7DlQkSiOVxAKh7lBtCsxhe9dfcNP1malUk7h4CY/Bx1k1
 r839rgs6k+cfr1/oA9ki4fyLx5TrrnFkd8KEwPZPEc5BTGmDFbnj657gC6vTmqHjYxeIJCv2a1C
 F8jVuN0CTCNG/0++aNQ==
X-Proofpoint-GUID: hk2ODDxiOUaf3GZS9sVVDXT3MXQVmO8Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfXx9e8bgdXy2it
 B0I8SNy4GybcGAj0MKM0ifLIWpx/dNdRIxugESQ7pcvGFzmmKutUp+rlQqhf06MY9ze6l5loALs
 01uwK7ZLdN2WcK6gv837UGA2OuQPmKc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
[...]
> +            interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 433 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 436 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 457 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>;

These are the Kaanapali example's interrupts. On Hawi and Maili these
lines are ESPIs: GIC_ESPI 665, 667, 495, 669, 440, 497, 500, 521, 670
and 441, in the same order, which is what I used on the Maili MTP.
