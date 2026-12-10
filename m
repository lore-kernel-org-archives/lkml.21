Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900723;
	b=p2mZ3KBfkyvf0EZYgphzcqpxCjvZUMkEFzcdH0DM5rsCC1NTpn6YzMDrOP/GkRiJCnm/
	 HBsDR6Vrp0kJIjhhjlsAIKsL6XnLmfQtVkwoM90TAQrsstNQmNrRatm5lR7Cq3v+BGt2M
	 NfXmrOJUHg+gVoUnFb54QU70x6MuRhcl3LqoHWXfTH4p8yfq6hGmcQ6l3tOG4lKdWjDAX
	 0keY2l2dewBo0T/Xad1DSMdPWhXnleEHyeuQw4P6bV97uEiHhaHIcrmMX2fmmeeq9WGmr
	 5g3tmZavzkbdwU3V99kl85t+by4T6Cqwf8uH1ln2xg0vpXQcTj3YvKDYFNFYOWAJvrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TGSXsDM/duWKHAz0pur1ybk39DmTxA/ktggrV1k74Hc=;
	b=5hQGuX1nRGIkAA9AN3IRVaEu2JesbPL+4vwOVcSwFcLMIDZd87Fxr45dzLnenAM5q1UB
	 AbUi6R71s8wkVcwYBgBSCW6IILyK5bXTMu+uXD07feY9Ht5xtOidT21CUhLxI6iw0Cg4Q
	 /6aJp6SOsQErK5/N/nx/Jo7WHIq+iL/tGONWx096v6B6tnx3332WllVCtcL4aIyDLzp0o
	 ksUUehefMGYc0RNQckcCDlYyu7/7cT84w27QH4BsaOCr7GlOnnK1HrV2csDp9oe/8dAu3
	 N607s1DEiZ9h9gvsmp6PkPlvQmJ805qs6xs1Mjg+4d0qZdqAPK1TtUuO/sZkGV1Kmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TxYHDAdg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlXfb4Gc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FE9606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8FE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TxYHDAdg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlXfb4Gc
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SDQS3900655
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:05:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TGSXsDM/duWKHAz0pur1ybk3
	9DmTxA/ktggrV1k74Hc=; b=TxYHDAdgZbU/Y0DXvQvj65LD+YKjNOtTuwBlZy9X
	QdSn9aSO/7DzQYYRtMfz7P1EspVXDrGtYkFSE+7tTQwrv9sIDFrBUPCJ+s5pGB5b
	yWz96yMMavkmaoxZi+qK+oTg48c5jkkR1J+8qC/+wIAiCHSuv6Df+llicxisrPaA
	m51HIvTN3KoLSKDYKEpFewpgt7Af4VUQnU+c/qRzPwNCPmVu9CJvQ0g2pUeRupD1
	Bz4bMRgZTqqGH0r48ZpIG43bB1rR1LUK4rElsu3Ls/CHmeNARaStQlNK2SSLcUGQ
	2GTo/Dx5nLPRDuOsJutHcjuxfthlB82mXFKF+qft6FfTzg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgsys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:05:21 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99064f8c7efso264254241.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900721; x=1797505521; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TGSXsDM/duWKHAz0pur1ybk39DmTxA/ktggrV1k74Hc=;
        b=YlXfb4GcORV03YLDh1BiMoVszU6/iCQP+9pRw4EkQe+g7tCkh9hB96zf56HAyRxtR/
         gOzYaPujA1UlulOEIamD8zRVHVhTkHbg9muU65u4w2ZnJq/6ffBzfzsG67uNOJ170dBO
         3BznMD20nGaVSkku8kQE+JPCKiVUznMU2ySbEip+fqZsP2nGocPxZXAiMGYCd0MFQWGt
         /60oi6xT2mleQxEDprkfmVSZhjMOVY9VOkuWSTomrb/97Vuim6Wz9Y8ylCWmEWwbrNb2
         1mfACVkDTi1FrzIsy18TyWlbhJJK7fOfCBdvMq/bInQM+gVcYNIVRf2UgRliWJ1zaO+o
         odPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900721; x=1797505521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGSXsDM/duWKHAz0pur1ybk39DmTxA/ktggrV1k74Hc=;
        b=sl8LLFkLr8lRbtkHbnDUIx4caf2rxs6lpJVqStYDu3KcnkWHTc236vA0kQcT0uMLGa
         ggvPs7RUn4WXRYBwSdKW70Dfj+Dr9XsGA9vW6KevdHb2IRvxagyaVygf/p2X/sMoYK15
         20PwFw3giwNakOxK49rwuhnwZNLYrRZsjiXD8i3c+DTOuKzxKRXM8e01j4d2DRTN2XoC
         C8EaE5oj7xlQYgj9Vwz+f1gMjGUbhSRsp6+zNrLZgSEWopdhIe+hDvCTCemr9hhgi2O2
         XRMk6v3I2q8QV3YhLdvoyJSFcECxLVxTJnKOOHTdM0V/hBRjaOYh8oyRGpd/TOvzdb19
         jJmg==
X-Forwarded-Encrypted: i=1; AL+hErGU+9BF3ZTy4cLl5VWcjpa+4s7FBjiRzMJ4AHfRudlYyP6Zs9IhCyafWOUhGKH13PM8y0alOE2Lix8sPLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0bT9Y15sDks6kpK/hbpu58dOvQte+ZTjHZJTYN2rS0rR4gJtn
	b3XraDOgLTY0Zt7Mamyc5hJX5j0YDfnkYX5EE8sh1kbfxlybAG0fcyd8s8uSOBANJ5xhSJUJIb6
	0Be+WiLHh0gaaQQu6c0WY2+192ZvAchtGPsyEVn8HfY0/iMm6gSPe+HqJjMYjqpxIshs=
X-Gm-Gg: AZFdTZduZr8vZP9jkdsD4iqOw9+QqqOOAYI2wEs60Bqlc5xX1yRh1PE2LuZm6c+m2TJ
	z5IDkHvokK0sWLn6kUrSq2KJrPKYYLPXe+8G4RbI7JDQZQX2yLK5sc/9AT36cIL0tN+yUAzT2pP
	gVqPl1u3zsgPUT/D/NKCfILS7Y0ou9onVfSTdBwetn28PjDxz3wo1oBob76HJUDWbC3F+YwyNcO
	5eOt52cIRnpvCyGdB7ZoE3nQlVqqQxCTxii1uE4MOUU6Lasi8V02k2V9eKlyxiEYC0JBZOXsl1f
	IRTwuG2/CcVTe7+ypFG8VBUgTQIJ36MditwJWbK7W1Ygk1+x2y2Z0jvCRhKTTKrJ1lauY/7eExu
	YolOwMM0Jxz/yBJpFa9SyHJk+U/Poqd2uNa6+CxU+fxlGl5+aridVNH6w55DTeA==
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr3615952137.35.1796900720801;
        Thu, 10 Dec 2026 03:05:20 -0800 (PST)
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr3615932137.35.1796900720286;
        Thu, 10 Dec 2026 03:05:20 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm12415954f8f.59.2026.12.10.03.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:05:19 -0800 (PST)
Date: Thu, 10 Dec 2026 13:05:18 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: abelvesa@kernel.org, sboyd@kernel.org, matthias.bgg@gmail.com,
        nfraprado@collabora.com, gregkh@linuxfoundation.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, kernel@collabora.com
Subject: Re: [PATCH 2/3] spmi: mtk-pmif: Convert RCS interrupt to threaded
 nested handler
Message-ID: <5y244aaa46ecxrfy3r5y632fis4lmubq5irtazvtldhj4oziag@iofnmfqdtfid>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
 <20261210103440.11083-3-angelogioacchino.delregno@collabora.com>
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
In-Reply-To: <20261210103440.11083-3-angelogioacchino.delregno@collabora.com>
X-Proofpoint-GUID: kNjeHI5r7shI0Bvzh7LkQsqUw2tkbVXB
X-Proofpoint-ORIG-GUID: kNjeHI5r7shI0Bvzh7LkQsqUw2tkbVXB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX/JxcPfvX589y
 6jFc2YuFFY6QBovDcjaqHAQW9RSJdNmYnWUpse8UZEP7mf5kUTfUGD4iXoURA/sWuyoKLPkEJC0
 JlZkL9cOo9z8Jm56+WM59R3tVdc68ng=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX3e2TmmKtPHDc
 4AIiiCWDD1u5HaUa4gUPUwIh33ufFS5epssITWGIN011TD6O4MUEpqFaZJz1zguEhHCYG8GlTZ1
 Rs6OmiBtpl/rUHPEspZdegeu//IowhuM/F8CFapHOlmyW4ySSgIfA0ktiMtd75IpTArxEPM2qYa
 TDX+m8Lhh56uLcrNV7oPk7r8GlYKJDZIMvX8Sq7PbAJSHePLjIItC6kQVNneKc2mZ4YRr3bBBvA
 9mMYHAh+0OFEKnQdyzGymU3bjORfQPLvFPsduSuiuQj9gFau0sN3m3vi3YJAOJbGIM7fLxFqWvP
 4+U1lPYTAOY2fpDfDNS1Me26j3z6VF8uD8g3HESf2ElLyhsmRlzY9GRxb/8U8zyWyhvf9ggw9gd
 Al1m6jclrjJ1jQyxukatndV3ETUtSzpmVV2BP07HFc/IK00+i1CEu8yh+UYEhppcGSSvrrnjXD9
 VELjlMPRCYBVaIRU7tw==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a8771 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=QX4gbG5DAAAA:8 a=EUspDBNiAAAA:8 a=g8VevvC8tv5ILSua1cEA:9 a=CjuIK1q_8ugA:10
 a=zZCYzV9kfG8A:10 a=TD8TdBvy0hsOASGTdmB-:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 26-12-10 11:34:39, AngeloGioacchino Del Regno wrote:
> The MediaTek SPMI 2.0 Controller's Request Capable Slave (RCS)
> IRQ serves to dispatch interrupt indications from devices under
> the bus, and those may need to use threaded handlers to avoid
> blocking for too much.
> 
> Convert the RCS interrupt dispatcher to request a threaded IRQ
> by itself both as an improvement to avoid blocking in the second
> level (where the first one is EINT or GIC, and the second one is
> this driver), and for other drivers for devices sitting under
> the SPMI bus to also be able to use threaded interrupts.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
