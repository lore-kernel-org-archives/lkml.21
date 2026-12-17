Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501980;
	b=4uZ294kV1ce6Bhlq0JfgxuDmjy91Ddn03CJV/y0zg0xHLK7pnOb4Hihw+/x7AGqlZuUq
	 27EoqKEq0JUdy6cyO50edLLP9uAMEfYWU+GectOQa2dZreGvwU5RQ5oEk0AmobrQeI0vL
	 y5yDVi8CDqvEyy+FNikWECOyYgpdV+Q4njjknIIDFNFKT2QAhlODoI0iZ6lHtKCC/JbsD
	 MWOkObGJ5rDlmpcH5jO7o7UShWO+Ulwy8e2ZpfFcZEm1xc+FTMVfNuWS6Pidjj/JbgG7J
	 HAJoNOb5DLAgFh8DmuVGl5vrV1UJaW+GKRk9LAZWyauouUKkOXFZLbxx9ZQb0zWJjBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
	b=tHNVfcvzNJBd/0mIoT7NxZKVsW6fLZdeEywWNrwodvDyw1XbCLII9f+Z3K2pQNyQzc2y
	 jPeUDzY7KwTo5cjKAEER9NpV1A0AGrWv3b4mNpiFnoRG6xhTASFvIBFKKj9CvbI+v2U17
	 s2lt6iC/MMEaacuX2Aweu/ikM4YQia7BTutt6QBOiCNDnDKVf5Xyiyg4ohzV4LFW3DpDQ
	 Ph0jNqSUTcIy9ftbDDd+gdvrvp2TrHg0hVNVm8SMv/AL22i/gV9JZZtMX+X5ip1YP9akK
	 5PKi8Q+5f+e2D4fFHeagnCG6UxR+VXMGWouLvJfZkb06vTaXaj6IszhOJu9iiTZhWHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izXOfWRj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZShdJORA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3948606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3948606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izXOfWRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZShdJORA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iWdx3860302
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:06:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=; b=izXOfWRjjmMm6wCs
	PrUrGza/+3YuUFXN1ChBSsp20+XhGyvehC6RavCzVvKsfrnF2vpv/jyyAH+S13pw
	rx3oonnuBCK+vRaKmmmh27rGoIXZbPJq0JTkJ+TCFcB6C/BcnVAwkcG/GuL/ldVo
	A2fZgU1QBtvyqASqRKaUz5R0UCJOGk29C1BuMhoOlOmCCpDg3gKZZQvhiiP4kdKv
	weOIxwdpssPt9ay5Bt0kXqlfs7DbPuWMVg/JpkBNg8JNIsUb2Fs7YZu9hJ5M93Qn
	Fj/MGq9paWUC27p9OlzBDqlnkZe2tddcnSMyTSAsnvoNucBbHK83GK+Nml78onRz
	I/SHog==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce83nx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:06:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so795921a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501978; x=1798106778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
        b=ZShdJORAlfnP78+33pg53gdaLJYEauSr1GDf6eJxWxQAFgg92NCmKQugMYHNxwzXuG
         UgC6y8Ih06GxwzsqSqL0nMYDft7C/Pt66mb+0uYb4XbRXWjyX9pzbQ8QsK4AHn/XWPkR
         znzg0W/9GF9eg8OMObbm9U9aWZ6HmCk2kUDa5NiwNjIhoZv/4V7SsBAlHDVcdqhQcQen
         tNpecDAezJfVl3mkMtMgED9VpPNBGR8E+whsgUcRvoRj4fUG2RqqdvvDdJXntidsB2CP
         sTYyMczvACjWpRKVQkwYkCBX+6g+mYad7K1E/91zdsWamTFiJjsZy2bRkJaymvqja5gq
         YuFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501978; x=1798106778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
        b=OYO+5TjXE8y13/dAUgRH97ebZQ45BBr+dUsrYg4VWKb6BGF/ROuEXHDjvMX+RGKH3W
         w7LQE3nWDx8cDVJ/VmDedfKW9IczbH8bcwkEWQe5JFDAvfsxdhQWslCXFACIMwbZYV0D
         Ja/ffD+oFUEe8AaJwCq6zbywVX6vBppSUR0C+8ansl40fZb/+9lFydmzY32ppPuPJxDX
         twKzOAvZwlB4PeEgrHt+hjriMe9LM1d7D7ARXnzPruRENlCyYMpKmnNRthklEjKOkxRh
         +0BjjDS649Yq4c9xIWIXODzh4EFSMinOj4gkLl7YIVoDN4Rj+GBqB25CL3MD4mNuHSCe
         fQeg==
X-Forwarded-Encrypted: i=1; AL+hErGq8Dli2/N+ZWDVZTEtanNQ7Gl+1c/Tk7+QCO1S4V59cJVlqryG6vM/YkucYjVRUjo92ZmyBgx8AuM+le4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSfXb4EZqaYcVRSPum6NB+9Q5g7s/o9mjEKShJmuc5FrNsP0pi
	Sqm/T/deZSjweFCzM4b7qkrpfS39zcTK03BOdpP1gTNIjc/87Jw2YQLEnBnTSHA8SFlW25w6f+w
	oQIYuluHSAfYn5nXkZ9YrUCNidu7zHZNV+cR97d/EKPXbGHVlvkXwHM9C4pu8xWM/WA8=
X-Gm-Gg: AZFdTZdUO4cmVOVt8PVn2FPD3eGO9RNGvZUgo6YRkdqNfgkzfyv8jN5yjtN7eqt/1MT
	uhwA8LL3Z6+n9otWkzReIvyF2sufDfru7xLS9Fs+NpOw2gxk5g4paktkoVNIECzbD8UDb6cdlfb
	hN5j4j9OIrRWLpTeJf/+W9yWRHLNG0DNQsDzLsSC+AIPe9Ck+doaYcES6Dsi6rY4Opjoo9TRdcr
	dmFwZ0/asCUzRLia9VDIubHZlaukmlDYsA3xs4xWfCPxGtXwDHP0IRN8mGashk8+Qvv6J3Ejwat
	ul1SZnRt3WvFdIlW0XHIbuj84kuoFa/Ckn+mFjSJCVIAEwdJI8ZFTqV4WHYUBJp4rvyxs7OQgR2
	pPCUQz75QUW8O9rLTe4aQ4oMC5+HziflYTZwybOenQmHoPJmfCrXao6BlkqC1IwQxlw0DvUpwVX
	VvcooAtkXrqOgZgW5jCxiOHROwsLAv32EA2Mo=
X-Received: by 2002:a17:90b:264d:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b96fe685d5mr1054200a91.18.1797501977588;
        Thu, 17 Dec 2026 02:06:17 -0800 (PST)
X-Received: by 2002:a17:90b:264d:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b96fe685d5mr1054181a91.18.1797501977152;
        Thu, 17 Dec 2026 02:06:17 -0800 (PST)
Received: from [10.133.33.87] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm16183525a91.6.2026.12.17.02.06.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:06:16 -0800 (PST)
Message-ID: <fa22e91f-f4a6-4c8c-8276-d3d5af62a35c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:06:11 +0800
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
Subject: Re: [PATCH net-next v2 2/2] net: mdio: Add AHB MDIO driver for
 IPQ5210 SoC
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel
 <p.zabel@pengutronix.de>, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, lei.wei@oss.qualcomm.com,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
 <20261215-qcom_ipq5210_ahb_mdio-v2-2-3f94c718e1d1@oss.qualcomm.com>
 <73ba8762-f9b2-4289-b598-bdd8b58bc21e@lunn.ch>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <73ba8762-f9b2-4289-b598-bdd8b58bc21e@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b41a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=mqn6YTqNp3iJm31GWRwA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 9kdo0jFY_V-elzrUldWfUUA_9SRF7CUG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX3gJF4TlUIvUb
 IQT2xkPazPwm2d6lLuK7y9yb6qKelomjszoGlBoszvgyGO4fGjvROaJ7C3pyYbj3kITIN4DIznJ
 3b+1AYJ1/kgjN2prmriDxylcPvy6mOg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX8EenYWXRogQt
 phCJIgxSXbld0ORZH9dfariul1mzwFsISvQvNi92qbueYhSFJj5sisZXvSKiWX44ZhtD1+PAQOc
 d9vQYx1jNh26elvDqy6JRVb9bQJdWAdHz63HXHQFZe3PbHRki10TMMWwNpUclrs3WJq5U9yAqi3
 OFU+B6r97/bxE65oB85MrGFmXKH0S8lG7aHdTuyVRDB3YvqUwE4eWCWDPIDV9uX41TxZfNf3pPp
 WxWRBlhzl2ymQ9weEYXLRfD+3WJwszclAxpNv8HWa17oQs+cqAc0ab8SJ15Gg4Xefmkeqa1KxS/
 n8+fBarFTaiykWshNdgPBeqWIrT9FetOXMqMTyg17pGwTnoVlg0ZxYN60ALyi25lQE7cLnxWS+/
 6Dg7y1XrlDv/g7yRXZCpRMGXCWRdYg0WUulz2Sd2BgcphYxa8FS5u4FgWvKTtKxLkDY0sWsevbH
 hyYxAziDyKSVRtTSOGQ==
X-Proofpoint-GUID: 9kdo0jFY_V-elzrUldWfUUA_9SRF7CUG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170040



On 12/17/2026 4:25 AM, Andrew Lunn wrote:
>> +static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
>> +{
>> +	bus->name = "ipq5210_ahb_mdio";
>> +	bus->read_c45 = ipq5210_ahb_mdio_read_c45;
>> +	bus->write_c45 = ipq5210_ahb_mdio_write_c45;
>> +	bus->parent = dev;
>> +	snprintf(bus->id, MII_BUS_ID_SIZE, "%s", dev_name(dev));
> 
> You can set phy_mask here to limit which addresses will get scanned
> for devices.
> 

Thanks for the review.

I looked at this, but since the bus is registered with
devm_of_mdiobus_register(), __of_mdiobus_register() sets
bus->phy_mask = ~0 before registering the bus, so a value set
here would be overwritten and only the PHY described in DT is
probed. On top of that, probe rejects a DT PHY address other
than 0, and the read/write callbacks return -ENODEV for any
other address.

If you still would like it set to ~BIT(0) for documentation
purposes, I am happy to add it in v3.

> Otherwise this looks good.
> 
> 	  Andrew

