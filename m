Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489749;
	b=NNPPKdmOQ5r2HsgzOHcsvetgRpvegTBkGIQ8Kv70z+1GTm8xt7wxLif1eOpXfY2FHqNN
	 eGNNBduH2lsfiSASYzRvy/BtzkWiyE5RPV303rMThYbt9NnZR+7qLlZhBq6EkJX+5Xtq+
	 eXAxtRTkfGWdOzNbUC6c/f3IH6OCvU2Fs/3W4zJuTHbcBHl+2jicAtcq5jIRz5QzqbboQ
	 rkIThGOX0lQ4mBQ3xNpI1PeNB5zYaE3S79BPAOUUZrNeAh0uxnEZj8CSiIrhZNLyDfClQ
	 XAyMAL9HfBvz9lMC03OnJmhfyJ5Hc7EuN3fCtny/zH6YZ2tSdyQwBvHhWHrdYEpip1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
	b=2OF2/AGNLd//sq7aqh6DXfhJYMBgX1I7LP8Nvu3t45IU21DI5ZhYHuX6N0J+E4uBFKnw
	 2sCgATd0m1FuSs9/OcdQj+U1HrnYZdjArXuPFafRX5JhNhAiEKj70LsYr0JrjCePPCv8s
	 xvatc9FmVrBhR+40eYYFdXoi9PCqdMu7wsG1lZm3s5OB59BiFqCrQ3XbeuCUWfLFlwW7Z
	 Z85MGuPSahUdhl96LBrCPMhVTzkQ0tjKIljhpPrwXd4sPq3E4gquk5C5i5toOTIb7BdhF
	 Ln7WIXAKz7LI1C6mQTfjlFkd904iP1BvpYbHMzaPaQA8d2TWBipezZr1sVjueCZrtXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAbOci2R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fBIgs/si";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAD8606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BAD8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAbOci2R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBIgs/si
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bMtl1451910
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:42:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9q7oc+1RkrLFopK155+sMwig
	WSAN8lZTwWxRyGMh24c=; b=AAbOci2R1027bxU72PXvB4QsRcsR+Mb6zhZxXz/A
	VTiVzLqpdmxjqWDARsCSA8lN5u+CsYFoeSa3by8R1IP4i+pHkBZKcZ/jnwhV2D03
	LohRBLDxRDSsQNyXACC4EztowteShcCGO3XiBiO7UzrHc3h3xulxRWcGJggBjnTA
	p6rC95uK14TWXAFjCKdDwGJSq9DNFsqsDJ6wlV8V6AcQz26woPs3V4JVWjMPK7L4
	IQZP1YUjjlPZCg2adFJ3RUDD41i1hW0g2eo9zh+vWaV7pzhD3uJWe0Qgbr/OQ6tr
	KWuS9NRVeIHnka3TIlCp5Mjd/US1AF+PSfqA8VrZrRNb9Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbjwuh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:42:28 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso389384a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489747; x=1798094547; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
        b=fBIgs/sisbrfuPPvG0ob4CGCUznKvI9xQF2I3exVgQJmiyATchhBL0Q/84eMBIFffk
         h1ZB+czqgsVSA42DHyxbmjbfvUJCvz9gaYlLb3an9rX8SzaUCJTw9lcK2I6hwP0M6t8s
         cN+J6zZJbwhbudRCwCVxOo11Ty/Ia31jxuECMkTnhYQ29uv8r/FxuIl+t7VmrEg6AVZq
         KmpSxhKJ29Lf0tcccXSi/OyxhBgKKph++4hdM8RtD0VUqljxRtkycP84dvWn9+REsw3m
         Txbd/QgcvHqdp3iPazI68QmsRUn1qlx/dpfJZGmHio+I0MLJxWCmZcVHfgXwQksDl9IA
         El4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489747; x=1798094547;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
        b=yGt9Cu5/W56IE2iU92+qVF70icJSfxTnEqEpfTR69eF/q2kB+qFDZFCdTQLdCZ3XTq
         YK0af3/h4mx5velUtdZPIDZumHbrxa2GVZ6NORR04NEBUYYHgrpdjZDHeFLb2eoopOri
         dT3Hu1los/kgY04ApWhQqShGTWIM6eiTFlJlF11jiVrbOAGXi9ose6uxmNRrograpdUg
         wkgGazRf0e8o6hM7Mf4RC0pxICtrEfQrrh+Dn67bN+/U4gSeN+ovQzEhH1RGfKkda9bK
         fybAbyfutwlFFOx9vk9MSUeQk5BrCIbVvS5Zb+4Li1uy23A0rds7znb6wnmqrC6bQ5Df
         1e9w==
X-Forwarded-Encrypted: i=1; AL+hErHzqRCs7UafgjgOscnTfVzrtp6nJU5maI6T37YYadalfLhTqj981r6OWq0ILCe91smNyyS1HTk6xlqojmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCruElXTA/lduWi0KxRSYiSLtKFFbgvaqF866QSk1X/Hg4jF3/
	6I4fzZ+1S3k+XCw1qzaBSYTXptaIN46JA7w0XGb/vYiwVS1tw4e7CLIQ21ZZemXnJoY0+XX/bIA
	npUxmtxAYN2ZWZncBNyzn8U20oTarhSbcv+IEvXWl8RmCCXx3gt17mVsRNB1TFdkVmgo=
X-Gm-Gg: AZFdTZdoSaLk7+0UEptX3IRPcXozD0oG4N41uMBq+kBvE6jYsY6TmbBL5iGPKs0c6eB
	i5OpTA9Jskaf4PxetD2Wz1D852wk0RJ8DH9C1f1iG87iNCWjoloRozllAe9PG58cSEpeLX+EI4A
	6YTebEgDy0/WPOVM+dxF1zYCZK58EKlbFRRQsW4x6xa+Snay6+XQielLQcmwGwUJmHZPCMBxMqj
	9sfd/O8DUcFTXNBZKRAg+RRDtdCncQsuXmv7Zf3+fMBoGybvzJY1o4I9aQkk5KdxYYHP+pD8Glw
	cXvnTydBuXTg7y7pEnyEXytNyCDu1Pzg4zjY821QRBorvyBYTgwv+rBjfk0KqDnM1XXzSAfJLLF
	QzuR9MIV2e6FdROe8nQkUkgoBZs4dRr4ZgmB+9+jbdfwADfkTrcDeDZo5UDgGM6YAzCPGi0N9eQ
	==
X-Received: by 2002:a17:90b:540c:b0:3b9:47d5:4c41 with SMTP id 98e67ed59e1d1-3b96f55a249mr636310a91.6.1797489747150;
        Wed, 16 Dec 2026 22:42:27 -0800 (PST)
X-Received: by 2002:a17:90b:540c:b0:3b9:47d5:4c41 with SMTP id 98e67ed59e1d1-3b96f55a249mr636266a91.6.1797489746583;
        Wed, 16 Dec 2026 22:42:26 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm14555464a91.15.2026.12.16.22.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:42:26 -0800 (PST)
Date: Thu, 17 Dec 2026 12:12:16 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Message-ID: <ayOESFhBoDzuULDw@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
 <3f400afe-e157-480c-a08f-e77e979d590a@lunn.ch>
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
In-Reply-To: <3f400afe-e157-480c-a08f-e77e979d590a@lunn.ch>
X-Proofpoint-GUID: Cdy8FRKJz8tO2PlzOG6AFksXa6jXc7Tr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX25H+Pk8R8acY
 HlgGechLB50B+0D0Fq54eMVV1n3IVRNMEQMRpuCDKb6RJuHic7R7DXBbvhzYkayoEOeRVlXdllc
 CHwInHroGUzqMSmJ0jwMmPlTtdijy4w=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b238454 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=2_h2fYecv1F4Ojg9QoMA:9 a=CjuIK1q_8ugA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: Cdy8FRKJz8tO2PlzOG6AFksXa6jXc7Tr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX8vshf8jSxKR+
 qfdiL1Lc1v36jAMuy5hZmr1Fgz3vztZZU/BY+Vef96mro0ydcD6Gej5WDQfXIwF++7Ivn3yOnuP
 Jb4uiyuGQNAY6RDOza22DmNcFfebv1tMetJg4ZTNj6k+vj0iVmH9fj3mIuBgHtXesCmIBuWDPjP
 II9lgQUUCtuNfv0Gil4tDnTxdrqjE585hxvJx6J9AsgUch0ByX3vsO3zHrbsnyU5YHSOlN3pM3h
 13u5vAQHCc4sLleq0nCn/MvQ9IyJujjZFjcmwmEJ3L6F0hpxYgbCaZLv+qC0cRA4HDzcR78wuGM
 x6v3uUk2rkAlX+ppZp7IIEWSBWefauCx8EfSHJGpl4mSn4iamJDQiHFE489QmB7JkXf7RsPlNr3
 k4BqiezHOF0ysGFsXn3xg2zlDGfZ/lqiE2Lds9qjAtGJjp0scVtbQ05bwyfoUiV1lTwFKR1VYKZ
 TFwVSqP3TVIQQb46lOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170026

On Wed, Dec 16, 2026 at 09:18:06PM +0100, Andrew Lunn wrote:
> On Mon, Dec 14, 2026 at 08:23:12PM +0530, Mohd Ayaan Anwar wrote:
> > When "rgmii-id" is selected the PHY supplies both TX and RX delays, so
> > the MAC must not add its own. The driver currently falls through to the
> > generic DLL initialisation path which programs it to add a delay.
> 
> This is only part of the story.
> 
> "rgmii-rx" and "rgmii-tx" mean the PCB provides some of the delays,
> and the MAC/PHY combination needs to provide the other deal. "rgmii"
> means the PCB provides both delays, and so the MAC/PHY should not
> provide any delays.
> 
> > +	if (!ethqos->data->phy_managed_delays ||
> > +	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID ||
> 
> So this is not fully correct. The value of ethqos->phy_mode should not
> matter. Just don't do delays at all if phy_managed_delays is true,
> pass ethqos->phy_mode as is to the PHY and it should do the correct
> thing.
> 

My bad, I got too tunnel-visioned on ensuring that all boards use
rgmii-id with PHY-managed delays going forward. I will do what you
suggested and just check phy_managed_delays to determine if the MAC
should be in no-MAC-delay mode.

This also means that I will probably remove the following warning (based
on a Sashiko suggestion) in the next version:

+	if (data->phy_managed_delays &&
+	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
+		dev_warn(dev, "Only rgmii-id is supported with
PHY-managed delays; configured %s\n",
+			 phy_modes(ethqos->phy_mode));
+

	Ayaan
