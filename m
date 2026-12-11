Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999161;
	b=gNoWudWFMvVzBGAifLZpUjYYwWb6Wy9S/QviQoJFkK8oxxAWzZNgPxZkJ5ge2c8fez5G
	 8PzcwyRSJ5jiDj/wJ74cs1hBI70/AhOc7Ns2WZJjXkW6+jFfd01i5ZhbuHLKpVZ1pK3Ee
	 HXWNeRoIjfQ+IBXqYcOEl+/5F2grnSeCE1M73zcY6YgsRMgtYtFO0veeq1DLT4gKTc8EB
	 Dhxz2a/1n0l3xeALKQrnUW45RczOruoZP/D0d56IwHwpNQi2PL9lSOJWyzCRL4JzvJei4
	 YkxA1kyGfsBIIsCsi/n10q7JTpnHslCzU3S5nk8P0k8SKQBH2XDNwvzb7RGThRu50Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
	b=OoSGXMxRvMoEu9ApxxtAs8CkCvtG0LL7gHNiK0bArTXbeSXx4cr8K+Deu0O6+/wyrkp3
	 GJxrehs7YGZKlVVslCiu99V6YoUMPm4SkuLG4U8kxLoCu+FwkPKxurRtXw1s+LVwviLDp
	 he2GXEDNgxNk9YTGMGAICVGZ9sZuDVNaspg8sGsieWZVf+YzDwAXZeWLltnYcySKJmOPR
	 w9d0qxVD8P26hb4AZ4n53DCMqQOtoMNbAcvNa/I7ARdXyrOinV5mWr7rDYgCr0PpD0kV8
	 ub0dZmSJVtlmM1IFM9Sw7PxluIbzQT9VRhMiskcl9ERbYwFmFHOhW1U8vSNjS/cpRXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FY6uai5P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K6dxUyZT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E7E606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FY6uai5P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K6dxUyZT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p7XP130772
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:26:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=i/KjR3XlimM
	Ha+GMxY7miVAaf0hguwki2xaR+FxLO6Y=; b=FY6uai5PGrSpYcDhcJm/gI2GczQ
	r2gNF9w3bkqL0lLEJ4KcUNTw1jh6hBVhfDTDt4Zp+7mmPT9CgVYMiZxw9NuRxGLU
	mn9/Sh+UR0e6AQo+ORbW/KWv+9nogRVvlqeaPZcw+/jJWAATUSNm0Jeafjdgz2NT
	dCyCTyxrTLOSLHf1Q5UDFo2gm2XiuZkp22u6hxySfRT8jHektAowZZRa1kC44F0I
	NICnAj5FYy+2i5p0X+LHeLH/dvesHm8RDB0aSWoOSwkyfeWnjJy8PwxjMVYLURWs
	X9FPiWcMRALLeezRYB2+gQI6vVKrazhco777IDW7+MxPlBe6x8Dveq1sP1w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hma7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:25:59 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce19537cccdso477852a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999159; x=1797603959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=K6dxUyZTiodOvEuJvpL7MIKmMT26lbWNyusIJtFgtJpZAfzd+vx5uizXKtIEN0bTSb
         tXIGWbXnnEMAyajNnBRMkatSi6ynugI2LYf43y4oStRvtfs/8E6F2Fg/XukZ0rZ+rLN8
         XmfS33ZB9NhfwwNLN7ejoXXs87pS4T+Tj0NSkpfA1Oywc9LV8ZU4FB36lFJXLMuLZQFK
         lSAkdgYU0qkT0SJQmka+ATMxP5AFhNEWamA39CgtLjj7P36ZNym8zzq/N+MAE94Dts/s
         LgseI8AOfTL6TWWKQKPbYrsSfxd9XoF3vBaUfY/iLFF22JQtbqkBX0ReY4AwnZUGF+kj
         7g6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999159; x=1797603959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=F3+S44leErdVna/SOjDs4wq3rOMyE9w2fargw8XzW6ZUMe/XNTFjMATpww3NkK1Hs6
         hEtTGvTR4PIw7jwu/cy1yDbzeMeeqaxGSLRRYcialpBmDpALwoOAe2KPOgSWj2vfQs1+
         nPeiF9OcZ8SbP7l1xiXtMty0ueRE7DlfDK7wB4T9Aetmd/RfxPdndnxQ0xXCg3le366S
         BwK6CYk0x4N5atn6HQ7ECdlDPXrde7gRBxuy9qHjWbLETAb8TL3pjYxl+C2tII0dqBC5
         5Hz0ZOEEKcxXeHwOLkgcftlenzDmFz275P79UKVQ6yurmEdeaSfaTKe/RW2oWORIf+lI
         SRUA==
X-Forwarded-Encrypted: i=1; AL+hErFs9FqMVuI4KANUA/+UQ8UH5BkIGHStz/X1SF9FaaAl1JVYDjkf5CWDUFgDfm2TeFgg+RATmSNlIu7MfWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXzqkofpqGx6TNLtf3k4qMXLO5+JWMtl6OK2BOpOKJbQ1Phif+
	XCSs/bbN3cgGzhY2eEndipWCzM/GFv/1SvwzVdmRlyzMeqDs2+FRGdYpK1vvm2pFNl6/JP33r57
	H60JadN4RmEeAoCR157e15r5z8Eu14IQnU/+VRJlOlOGjBboXGVE751wVKQw/htGoENs=
X-Gm-Gg: AZFdTZdK5NW4VOEYc5HAooTciCyRz92p2PDG+SQePUrw+n5ItCK+LE8FNeB1rPsgs0n
	xTQxm4PrgA9vuimJsAU5QoJicdys1sdjka/hm280MJ6DNdg4DY37S/1fbI6RJBHegCA+bAtuEKR
	aASWZ8WOdPYX1Pa6lGH7GViZClrrCGnjwrE1UFMSZggSjFZI69Tv8pn+uBK0mbNoWqjCxz1YNbw
	lBLIfnAWsXwH/Pgg1zTLWnhzzAvQHIQSDkK8t6QC3qMsKUuqotStlTCXHsly10SJbkAgDh1PcQL
	M6i0yWqTnPCIMQfuQj1vf5NehOIAt5lgl9eB0KikgXz4w7AVeE7wnWuF2Nmmqe/CW+HULcx6nEE
	sDjOL7aVw8UEYk5BH38jCthFxUSlp8sDnB6PGEZJA5whvYmQgYy5quYXKris4WFvh/QiVEyJ8n8
	J11UgSh1Xqf3JSzxvhyYCoj9d3v2jDRakjaWKBgHQJDpieE3d1LmloCEw=
X-Received: by 2002:a17:903:1a4d:b0:2ed:146c:cbad with SMTP id d9443c01a7336-2f47bb0f5c1mr29896655ad.19.1796999159312;
        Fri, 11 Dec 2026 06:25:59 -0800 (PST)
X-Received: by 2002:a17:903:1a4d:b0:2ed:146c:cbad with SMTP id d9443c01a7336-2f47bb0f5c1mr29896375ad.19.1796999158729;
        Fri, 11 Dec 2026 06:25:58 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm19723105ad.52.2026.12.11.06.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:25:58 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: mailbox: Add Seca CPUCP mailbox compatible
Date: Fri, 11 Dec 2026 19:55:53 +0530
Message-ID: <20261211142553.1238359-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5bfd311f596ea5945b7c2251199d2d0ccff41133.1795517617.git.yadu.mg@oss.qualcomm.com>
References: <5bfd311f596ea5945b7c2251199d2d0ccff41133.1795517617.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXw/Wy/F39Xr3K
 QKQX3EEXPmHyJfAWNxV4qGcpFVc5giUldDrD1mJ+CLOnPXPuHUzbmH+E/Cu94hoC9FoMjnHYG4j
 onH2/rqLom/rkKQ+oGXB1DYQCHhGRXKBtUNx8RKjpV0Js/ES97hsh7i8hIa7kB4lTvtIhOhX6+z
 zRVow+8prfKfuhT09q82lf/1eK+4txV/qaTD8qHxSsVoRrbiptUKfrMng23/iB0UtelXJ6Fzia5
 miTJsa6oLnfeqXKm9MPaNizuS6xORRGDnvffSJ4C7bbss5UaWZ178GV5lwbjymOB67NwBjet1lW
 w5Ol68Gk+fXkCO6Ybv/8UU+wFZJx53AfOvCGgp31/khascFAb8bf7Ux0is4HHbUi+jcguBatlAq
 0rUNXBwQwbCc2lTSczc1ZmwPr5ro/LvxPixprn+F8OQQLc3sytq4w9S00LtjSXIV0MuPMern9oh
 akWaI2muYEjELvMsOrQ==
X-Proofpoint-ORIG-GUID: axfKx8TGQz7WG5tGbv6uQVAxDG2CX9-v
X-Proofpoint-GUID: axfKx8TGQz7WG5tGbv6uQVAxDG2CX9-v
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c07f8 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=nMnFlzKntiaO6Jat-1kA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXxWzq8j5ehT09
 ypZJ4com4AGsdNvSGk2gLAZ8jkCWLmRoWhW5BbpMGjRfT6jRu/O4sHP3iB/Cf6Iu1tgJYKEq/IQ
 znMyhySgDfQQPLE8xDFESdjTuCQlBpw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110057

Superseded by v2, please drop this one:
https://lore.kernel.org/r/cover.1796215830.git.yadu.mg@oss.qualcomm.com

Yadu
