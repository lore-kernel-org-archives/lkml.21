Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831291;
	b=GBwh7Ug/VZmBcCwWIPLAlc7oCr+zT+MN0ShMOa9diU5FrIrIsVgfPpLkFbo7YDeCZTiJ
	 ej48xZtC5zIIDuV49B/ZTQLZfCmYU2VEMUc/g6dc78z/e9pDHXmHU7pFGPgC1e74AFVpE
	 04XWsoGwHaM85BXP4RYC27Y+ynBjnXU704tt5ONRGiS2xo68uItyip+Kq5vv47+dOe/S1
	 /ryINBmQ6SdSfKZkjjseGoSZxy2+6JjbgQz/yk2ReenGmOIcd4SObLgB8e/iSN4MpBTS3
	 /4sYHS+2UONYzyp1hDXULal57Ju8VH2HLM2mPiCSVQ3KYW5TtQkQOxLf9CeI93+9/Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=;
	b=ccfIw0YVTUTEGR8myV3jUYZexYq4OUnJwjsUQ1tg471PqbXW0fOJAqiMiAopeE6yjB2M
	 db40o7x6eHHo3OJdZAZErDPBsaOIvAlDgX/IkfJV06o/gufsJJyQX58fjcI3ifxT4NsT/
	 l5sdiDT0EHciaxy7mv09ohZk3bitJKbuz3pk8VQlaEqUG6z2Bp9vU/1QKyAOOPR/M5pm+
	 4NECQs9TB1/UvydDHo2f9Dd/F9hi8tP501IbpKAXmYH/QNCSTpUmDdWIDJsLFxraQ+C74
	 J01zFqZWVcp87TnrgFGwsccBp8i/frVvxljbMMWJvzTnbvx/WgkIoKzgjwO++5C2yGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TtOZvKos;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ClD3DLXQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF722606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF722606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TtOZvKos;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ClD3DLXQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMG552019505
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 15:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8/EJgOQN4r8lWtq37gIiKfE3
	opBMO7JhjVVICpgb5BM=; b=TtOZvKosYxjNlHHf0594Jk1QeCu4TdGFOXuW3jld
	IqkBK1D/JEIlHABtazp5F+r2Vm/3v1I5oCemcFAULPr3mat1A0SvM3jYHKTo7Hej
	vo7uJPiY/vOzogmx8jVqG2ms86YTpbzWmbM4DT2hQ/I2stylYKpt6xWcpOsMvqmh
	8sGJmBqGpVfHIvoqLixDVtQz/AaYrsg0kwHSJkg6DWPCWlDW8TRqvTOY6JteISZw
	ImXIFEKq0wB/KnrYyvyYZBpaZz0ex/mjj0MZvPgcB8RV0TgETT3UzSev30QP9ZND
	qoQsXI9dwaIvWljrjmBzOhz1DU4nmhRmUmqFEltBxOyhYg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn8fm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:48:08 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so807231241.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831288; x=1797436088; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=;
        b=ClD3DLXQhMHq2LgTxYcDD34yHBeFFn1/RDOLFtiq63gTJ7L07iVBvEMNBfpRotLfJu
         iufcxP5sGsDDB+i1fTGpZ3criJLh91wGGKhfXHDEFgvja+fqcL2ABmG/adXGjRwDnKRb
         o4nZIyIdyeCVZy1nSe8lvBZJT15B+6zYFnBaXlpIS8Vmdq2nEWDr6KNo0+PakelvYVvs
         Jf8DBoL6Wxp9lN7A+hUcK4cTDZqwjcSmiPvYDeTq4wZcD8iCyof+SXGuHM0tqQGpFmBq
         ZzfSuQxjbVQChdDhJWQlS2GiTwTh81MSX3HGAhN5HamyYWyediChAxUir1N1FJ4gD/22
         tfeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831288; x=1797436088;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=;
        b=QBmCWJxoCgaDUMViYISqgFjd+b3RpALTUAZaDj/90iZx3O5UBWjbNrLrxfb0FRzxk1
         peqSAbu4dm1k7CpLqWqQDPSbyiMq79AkWlqpqwm7PALarVk5jYFHhUfWTRTHlbZNXBTI
         +m36VFUBkkdXdBhTsr/hvqbhr+sfztQGzBvQ3019GAEjRRf1LAIjKHqfdfk6hgxgDtY5
         GKqh7EYM0Y+PRsAqT5vaemFtoNZ2hYnUAnEyjyOdY4RaUx4f1eWtahWWvENXFl/i9DIE
         qF+s2+mObsL2zmbt6Y+3YIPBoLDnDCrzojwanaHIvx1wuNxvElYC9spG7LQ6aijtT9oI
         t6zw==
X-Forwarded-Encrypted: i=1; AL+hErENculdumM02+HVhr4B+nzJI8CybI0HlMf962RYP3tmsIbfzidTLNkmqyof+qtdgbhUozwolzyF1HqVVoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBIVRLTKnrY9PIUwsiR3MPBEnSq/9mhdnNECBtSD6SfWJw0wfu
	MVtqYhqN7eYMSo5+54c7azednc/Ejv3PT/U7yoY2nMaTJZc93O7wOnfKAVz5553HtdUPXQ31FRm
	xFbjFuUet7ulP76oKj6cHp3jCXf7gYkUiuZO9OYsYXYrm/CK/GHN5w2p/M5m3uErRGfY=
X-Gm-Gg: AZFdTZceRO7qJXz2rx2j5UcsikMcYindUteGiEZSLuCMF6G3AK+9lwmuT8afzoLdXSm
	z/K1z854OWw9vErW+I6L1bzqw7lYNFPjNWHItyWfWoBSJNAWNvf6uhWZ1s6AyrMfvW6QfnbKt1h
	RzwMqz719P9lrrpP9QbUFtMSc2jHH3cJa0+/qX5bmEpiKb4aZpz0Z4f3DgK71sxg/DgalE6ip7B
	5zCIrFthRhBVy7BPiAVIFGsZ1a+UrQKBY4tR23NRaz5jNSpbYWU6Wj1bAqEsfamzfIr9Q/0+miF
	Z8djM6O73evOeyW3VvyKbpi9wogPJQFLLT1sCNqdHCUkSep9YIjCgFhfukvPH8K9R8FRxMQ/rch
	IKiXUQUiuV9efv3aSv1MDZSR0i63rkKqFLtR2qAs/9twnI7mkT2rX5kxw8nxJpCV66x5k
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr1399437137.35.1796831288085;
        Wed, 09 Dec 2026 07:48:08 -0800 (PST)
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr1399417137.35.1796831287616;
        Wed, 09 Dec 2026 07:48:07 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm7561573f8f.54.2026.12.09.07.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:48:06 -0800 (PST)
Date: Wed, 9 Dec 2026 16:48:04 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com,
        lukasz.luba@arm.com, anarsoul@gmail.com, tiny.windzz@gmail.com,
        wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal: sun8i: select REGMAP_MMIO
Message-ID: <axl4NH-M_n61ORYm@mai.linaro.org>
References: <20261130132741.84221-1-hppiscas@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130132741.84221-1-hppiscas@163.com>
X-Proofpoint-GUID: sWTDaPHuiNNWfpBXHpM5MYrGwlpPYDTK
X-Proofpoint-ORIG-GUID: sWTDaPHuiNNWfpBXHpM5MYrGwlpPYDTK
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b197838 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=Byx-y9mGAAAA:8
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=CjuIK1q_8ugA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfXxxCgMmQ6GU4X
 NcfD582RyAUX3MLi9Z3K6oVL/XCmvi+FNYDbmSScsZrZpxdQaqGsMayOtXFgjYqVR3Q0ivyxhbb
 uQQy/6gO9zhFjLkNsdnXI1pH5PHzYik=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfXyq+6Zbt/jmyF
 K/QPrKx7Y+4KzxlMjd2KczbquiMALcSJoSLQdTrYKf69emHzfIaaYhocsPcMuZ8fo2bcc5e5+Oa
 BGSONHeLX3NgjLMmw9LJFH8+iDWivBegQRRM30QTEDJfmGZ/T2bSNyekYIBt3f8Ed2qZSOH2kAU
 cDWqhNaU+F11GYZSbO3DvoJGJOz4m56bPebbJV6ZrYS8ZPr0qXp2m3sxgA/Xk6sbtxjmNTfcAX/
 j4xGp8CC6J9eHaXRY73PXTG36BXlLmqHrJRob2pPfunnHIcsRaYOHbmbVYltbanVBL/xy1ooCQk
 fnNTVQMJUTkSTXtfw24dvWfQtU5TpVlR0XeVW6psPCIN2aUIG5CpiiykrZsS8jfwkCi0FvILEL5
 Cj31z3pL7ppYQgjiWhkmmiPsnp3bNZFkOUVHVSr7bCvenDdaIqmTzIGTaUxZ0xySlGDlhcHMcXa
 +E9faiX4ro2YzUGXgZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058

On Mon, Nov 30, 2026 at 09:27:41PM +0800, Pengpeng Hou wrote:
> sun8i_thermal.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SUN8I_THERMAL does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: dccc5c3b6f30 ("thermal/drivers/sun8i: Add thermal driver for H6/H5/H3/A64/A83T/R40")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Applied, thanks
