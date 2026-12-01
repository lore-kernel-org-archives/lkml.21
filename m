Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092046;
	b=aVUAsjvrhgzDsT3zXmF+Mj+T1Awe8/VnkuiXQABPq/UJg5W8DXwEBMSOxbDEWzI4Wfp4
	 QksMYDGfE6TTnB5aNubykWvdnvStlVTaWYJzHbcyWfCPzhlpSkRVh1BJYISc2VtRkfw2l
	 GkLfLDJhpYD1JdKv+RBUZYr5JJvFf86CPv6q6HGzuULi6/VM/51YH7qkVA7y1TirCoZdV
	 hCiHeYj/7eduTjgIXx6YHQF8lWPCTgcrpp4i32xLXFeEOFAWrQNM8TKQPo69ujcyZRdy/
	 XUMwy9Ntsogi+6vPt/cuvB1pho95CCbFigZxorNwR3yklVyaLb4/YwYSQjmFxS1GsJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=;
	b=g5yNIiPmpe8vMGvkq6lZw8t7Gn3cW6jDIHYeNjWKbag1HgClima44kC3act6iqG6rwis
	 MELGuCWqJoaf2x3Ppkkz1OcLrcf3YsMUMYnXgF8ymKWAz9WLlGRrcDGda9OjCh8lXQsD9
	 SiululzyhG+LNhiFgn7scjV8TwpQh86tw/yL3kt6Zp5hNsBUiFHu94f8DtWN2p7ATidR6
	 gFbcfTrz21c2/wckTRiLDV62lWfQZfpbnK9jd0Tvf3ySLiDpcITF7effTVKV/+47uRxUj
	 lBC+IKz01Sf+47Cp1dnkN9w3elMv5R7+2wJrTY4WEC5YynIm9TdY2vuSyf/2LEZ3cIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO5f0Bds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmIravm3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31658606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31658606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO5f0Bds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmIravm3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LRNs1946686
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 02:27:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=; b=hO5f0Bdsl2V2NnQ7
	WGC+75cOFOKrZ8UGqcfbA8bWiy2Ev1uqVmeaj+SiE/s29x91Dkm/TLt4DLXh7LnE
	xTb3j+AeG/1s4JDBhgWknbBJyxABiOC5l6aaU3pX3sC9F6x6yymkAyUqlVGE8h4Q
	uY1QfvDcLKo+6Z0k+yubhaHMLUh+Q7u8h5Nxe6FE0qVdaBJjX9in3/lZHB0ehRYO
	05as7iRRh++9ZZgCztKeU6uyTv5wXrKRNdeHmDThkSNge0fYzzr3Kwbctgpnr7FJ
	TWTyLnmxcpZxMCRCMHVIrMuOOG8NBrPQ72mAaCkakylbpmvp33KUBqKehJjPtZ0M
	MlBdiA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cpht23p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:27:25 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b588e4bd7fso6756154c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796092044; x=1796696844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=;
        b=hmIravm3KmmYa76hEniUvuQyG7EmrOh/K2ObVPnelgySlfybDxSFxkN1rFuR3uOBAk
         s+Lyyy9KxmUyIPow6wbosn4wlH0+Z3U5eJRuYhunenrLhQzV7kAAR3LKjG6potQapq2v
         IZzt5+cei9m2OfjCImCh1ifvyLrDBrWFMLBom2FFQ60RgjSx/Ldn6rOlbXc7LmCBLBBp
         ICoPdy4O2pCRKhMk85xKoLT9z/oq3YCqW3wrIIw4peajUb6LrsHpxP876tlj1eAa44QB
         9OSAKugm8g2FZtobbUQ0RdT/ZSQBgpdbxHUvEu4Hd0OfR95Itztm0ZmFuo/Ux/VoL8fP
         4x8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092044; x=1796696844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=;
        b=LY6SLEBY9WPQRpLyv96K5EYG+Gcm/etfFtsMO5T1y8s0srzrpoZ6KIAZoVWX8aSNGs
         B8pJy2ElXGRM+5DCP+nJYHlSoM6iDwhl84MRn2ONEi6l2vYE4uca3hCQUf/q/zs7UEPT
         yWU5lhUPasiOba05A0PnE2rz7jRz46JN2KKDLOXKcUGmt8yRRB8hVMWK8PrHwvMNcVuv
         js8+7adX1waALWVSI2Ian8HkgIpwRevH2eR3RXfr+KIIVMMTO99/vE0fK1KXEDwz82+6
         +fpNd5Q139BYqr/jiMa/6VedtQ7HfgBp7WexiTMV0RRtC8usvq75dzn6uhyOXb/EWfmZ
         buuQ==
X-Forwarded-Encrypted: i=1; AL+hErEpKC7iaxtQGVg/Md4CpfTzcbtcfWBe5i0mcMEwut0h/2x9Gayv2va1iMEQn5PWuk2XfbSOMqRYz9PhKTk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/B4TIDG48InwdO1K5BSYEu/mP2/3afip2R9CQMPX7bzHJNPcvs
	2shMUO7ABHXRZcctZuGL9+MiroNpwsDKJl95NlrucQmeFGe03BfJ4SajItdKLcpbnvPRn4w8LZi
	fyXuoONu9kFaiXI6tB7e75KXN3d9oN2Qu3kMHn7Ux01bPr3Ro1q15TTf8kHNzjyXi9lE=
X-Gm-Gg: AZFdTZenwhzdBj8p8RES283aO3bYqdtRtFYqWHVNsiWpkPt64mHTTs6yiHl9ulpvVwc
	k8mStYWQCvKtkVACLt09zj7ASJHr5I5aAL06GhseGN6fN8CRqCelrIwbKIjUJoxPWjAfgjaBqdu
	4ZH1NiyJdvbVnsxjTnodZsZc7QzCvmdctGTK9fIR4+35/jl8JYhA7AbQhNOCeSdFk8icYlpLzcS
	13kq7WM44p+gNlxDRRrB2LUdTddhGG27pj1/PXiZnDgr29LveMG875ywe4qf/GHdopAh58qELYU
	OJV37a7AYSw7wc/IgDYtpy82SDtDP6Fqq6qVymsWWx9R+duy1Afi0aLbldPxj1+Qxn2c2UHox4W
	ILS7fhCjdM4MA6e1bGP1rLzESbbDFCr7kCEWfY4ugtjwj/KHvjKSbCqje4ZBZq1GVJ1Wq5Z3Yy3
	Vi6ypsE/7F/RvGmXomNGXCRAo=
X-Received: by 2002:a05:7022:1585:b0:15b:7f7a:730d with SMTP id a92af1059eb24-1b55690c5a4mr35982904c88.28.1796092044000;
        Mon, 30 Nov 2026 18:27:24 -0800 (PST)
X-Received: by 2002:a05:7022:1585:b0:15b:7f7a:730d with SMTP id a92af1059eb24-1b55690c5a4mr35982860c88.28.1796092043181;
        Mon, 30 Nov 2026 18:27:23 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm100005774c88.5.2026.11.30.18.27.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:27:22 -0800 (PST)
Message-ID: <7a87f13c-784f-4850-8409-1c3bd6718d9d@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:27:22 -0700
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
Subject: Re: [PATCH v3] bus: mhi: host: pci_generic: Add MBIM-mode config for
 generic SDX65
To: jimmie.lin@gmail.com, Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, daleyo@gmail.com,
        Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
References: <20261120-mhi-sdx65-mbim-rfc-v3-1-20741d24da0c@gmail.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261120-mhi-sdx65-mbim-rfc-v3-1-20741d24da0c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e308d cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=y2ZT3rVQtDScxoNAE1MA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: ERFQLssefi1nmciG-nEoxWr4-wj2OMSI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOSBTYWx0ZWRfX15vT/CNiZ5XR
 tdXgEc1cKK5FNwkF8dMadbCsZ+Q/CEoTjVFluaTmJfgfSsHJOSzb/FY035vqE47P/oKOxU9Ub1j
 erz/dqpX3ALYof5iYomj+6zCPUan+ik=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOSBTYWx0ZWRfX5/Aytb4WTSdo
 vnqEalRuMNb03KVy72dzF56HKpI0HMIKKaVP3Hpo3Hxk4HAL22lmjBCNEgC/nJ5UITVjuyywcrN
 rteBikG1s3Etg6kXmiMzlP1vJKqdYG4doM1nKyaP8nmOam6ZxWyS3KGAon44heAVX+S32x1cEiq
 OJv4eQsvEEKhWbxqxEh/EkjXHZh8ms73z6A6pBRqLw533Us6C48LUL2SybnwUuMK8/8iBoL5TvD
 t39hni99PczJON8ZUyirPjHxthYAxTaeXyRQ5ozMq+cL4M25d9OnP+fTsITroPaxwfroBCDv6Sn
 9Fj7RwuKQCHiY2N2yCWJInPD+ZKmWZBxlx36zF4/oKa2VgY168/KLl/uAfKzrnqE5E0XEgU7c+7
 00VnfwL4XqJKhOmxCjknS2S+oFGHY02+TSyed+W6GhgXGuemnfIf5paZF627TJdWFhcRthc9XIK
 Txg/qUHClADnbF/9UGg==
X-Proofpoint-ORIG-GUID: ERFQLssefi1nmciG-nEoxWr4-wj2OMSI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010009

On 11/20/2026 9:30 PM, Haipeng Lin via B4 Relay wrote:
> From: Haipeng Lin <jimmie.lin@gmail.com>
> 
> The Surface Pro 11 5G carries an SDX65 that enumerates with Qualcomm's
> generic IDs (17cb:0308, subsystem 17cb:0308) but runs the MBIM-mode
> firmware it ships with for Windows.
> 
> Control is MBIM only (the QMI channel never answers), and data on
> channels 100/101 is framed as MBIM NTBs: the modem reports a WDA data
> format of raw IP with MBIM aggregation, up to 32 KiB downlink.
> 
> The generic qcom-sdx65m entry names channels 100/101 "IP_HW0", which
> binds mhi_net. mhi_net expects raw IP, so no data session can work.
> The MBIM-mode modules in this driver name them "IP_HW0_MBIM" instead
> which binds mhi_wwan_mbim.
> 
> Boards with a Qualcomm-ID modem in MBIM mode have so far been told
> apart by subsystem ID, like the SC8280XP CRD's SDX55 (17cb:010c).
> This modem carries the generic subsystem ID, so select an MBIM
> configuration by machine compatible instead.
> 
> There is no known way to query the modem for MIBM mode before the
> channels are set up. As a limitation, a separate SDX65 using generic
> IDs on a matching machine (e.g., via USB4 PCIe tunneling) would also
> get the MBIM config.
> 
> Like the SC8280XP CRD entry, reuse the Foxconn SDX55 channel config
> which works with this firmware. The MRU is 32 KiB to match the
> modem's downlink aggregation size.
> 
> Tested on a Surface Pro 11 5G (Surface_Pro_with_5G_11th_Edition_2077,
> modem firmware 251216-DE-dc49bb9-00197) on a v7.2.11-based kernel:
> ModemManager registers the modem on wwan0mbim0, uses wwan0 for data and
> wwan0at0 for AT commands, and connects over LTE and 5G NR.
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
