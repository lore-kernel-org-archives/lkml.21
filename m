Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791400;
	b=pdtqOWVqlKoFbENY51LAQjbUHzebV7xOzmZvv92VUPILP5yuMApF976K8Cy/aRMxYXk2
	 s+ZxoI2f+U9syJRKKA6sui4JtEy3ONX1/nubALU9/TqN2N8RDtRBMNNlNJHnj/ruouM0t
	 7m8kUkDv1cuby37NvQmsgO1V/3oXBDymzksKidKFoy1i/CH2oAF1F1Ebk3JNg6BSUa04c
	 oW2njy2fVaCiYZcsGjPBoa9/IsFGdR0wwd/6nTFnW3lzMRQx1o1xIfXhU2vyKsdqIDtHt
	 zoNjJm9PI8wuZAdrfqmY/rGgR533Z1lc+gvgFwnp8B8EKOG3HeQg9KtO4NnCuFMoA/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
	b=40zpBa8NDNUkV7wA7Pm+8vYAzu4/TZav7nE4iIG82SMqkQug7na+i21kXTV8IMWIq9n3
	 lUWbZr0fuPlKszkEHZGgeFASKKTt0atc2wLCluGpjBs1QNiupSwFn+TYHQNj+9902dgHr
	 qP/NAHTaZiRqTvy+Hd7vzdxNN6RdBDM0ISDyb/3IQFsHSW8/AzIxLz7QVmC275PGrFOXO
	 tTEWEDa/4qAv1U0VtzH5uTZIZjLNsdIW7mEfIiYJBomZibGWWMOHNduUwqDLfmaJKr20M
	 /XhoHcvnHL9hHo4+NIuFKFN1pG2oYph9cg1DyXnI4jdbOuIrzQuDkp6w29R0/ly1Qfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbXoYQtq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=frKBzl1m;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4376606A333
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4376606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbXoYQtq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=frKBzl1m
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xN0h1092349
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 04:43:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=; b=XbXoYQtq4n/ZnIY/
	VngfaaZ3gqXGcLwR00l4ln7/d0kXWuarIirGtuYzQTli4xZb2DGQ7mkPahDdFjSq
	Q5rz1FgSiUTxnrK54FyFIDoCTf1yKY4syWoVHmX5EiG6TUqJObZj2QMVYQyKC3Lq
	sWJIUFaeYYoEy2FLexzAboeSQnzT8h0IZIvd+vqA7HKXmT+W6uSWp2NXz5dr6k6C
	MlBxTyMEpVNT2qiRNREgaKadIOw5Bl+LyFFWnN5Ie+qilR5ImhNROe7VDnBgxN+s
	UzbwoEsZRRJ9uEzwr+AcNNou9T/xAbLeRbRAod7JwZ+QZoG96QFFl8pmlfnz2aX/
	bEp05g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcgght-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:43:18 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so347195b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796791398; x=1797396198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
        b=frKBzl1mr8+P8N96eBKtfQOLCCrBa3td9xV5Pk2IpFQgb6WSTYtiZF7LiJ0WBl1qk2
         vh9+eZ3CySo9aphxyRPoY9TTmlezcKMDSHyVz6l2AOxeWHBzD5iiuBMdlCfxjSMopbtd
         U+0xItWuzjpqVucjeHgHfItAaOL2BfhGy+Z9MF084WIYrSpzF6eiwODYBU3nIze/5OVh
         dfKN7e8PvoSFUrW67nM92WQeEcloE2M7FOB5/M4wRFR0rhpEhJfp2t5kTyrJMjlJsL0K
         WKnrCLp9+otYmAutFxS+R7ui2csl5UzSU5w8wC6EPBL9jOMYmJFQVg/XUHgDyT62uaNa
         afNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791398; x=1797396198;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
        b=loH0A7XpumttvN5zpAPbvISPl7bbjmPLOPCpvTNAMYbNECNn8XK1Xgi34XVvO3621G
         9EUu19/RPr+F6k0sWd5XifdkfnuX3OFrQGwbOtbebdgfDsmwMvkJ/8EE+1A6ncG6+XEU
         wUIpbMfKcG/93x9FWxRqn3jkNovJ3AMyaVtjyh+HEofmnueddScwPCz0jH1r4IRVxigQ
         GBO4W5CsIrpNnpZJhSFWA7j7/u96c2Xdj+h83daOoUd+psvU2NOZ2cEKc8WiOxtbgqN4
         OLvnTGR2svYqnbok6zQgqN/nMylmhGlg8U26oZOo21K7q5W+wGRs/Qx1a2ltXlpNeOu2
         RfTA==
X-Gm-Message-State: AB4q+uGiS1AJF1Vgmx4lDBWxeaPp48fOmjwJPnf7xCGVo5l4SvQJOhuH
	g1CIfJ3hcZjP8e3OG08EK1jt4XjWSJBYlEoh88gT7Jck+1FU5QKzuMTrbNitKEvmyLTIHhFPOR3
	mUciDta+qW7UY90fsVa0b+OZbPX9tdlwcYVJck5CfK899g2iyuWeXY1HZGj+JDxBhIhc=
X-Gm-Gg: AZFdTZfuSMteknkvX5Z2NYjCF5HQLpRYnr5uuHOrOx82N90zCAnfC7Li0dbPwtLr0/W
	4ACzVfR/+xun4U0tSwjgYjz9g9Q1MRbmXMdfLBKBCoy+yRVa7QPNR7Oq1Jc8/TcgbhEl5MaAybj
	PdL+UQG/eXqEQf+mZEyBwa2I+yV7OEw6+dkQUAFAJvTrZ54ZcESQ9rXjlQ5D5JIVz1pxC/IK1Yb
	y5OS0thkW0k9N6sQs0tL/lFDkSGRkzXdA6kw/GcJf7wIYiWRr+g+m/x+82P7T8DBj22M7ZsCBjN
	/yGqe2/0jWdR1bhqPThtqHYeb8A87t6/CTiH0Txpj9G45bJqlsDX6opZnU7/tK8iqehdGpG5VYP
	nbEQ+qCi7CEZcggpYiP5fGY8h5Xd5Uddm063RyC4HshJXYGBs0SjYyjJ6QN6gOp4ZHiL7x86st5
	mgDyA=
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr1984694a91.32.1796791397536;
        Tue, 08 Dec 2026 20:43:17 -0800 (PST)
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr1984677a91.32.1796791397055;
        Tue, 08 Dec 2026 20:43:17 -0800 (PST)
Received: from [10.218.9.97] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm222542a91.4.2026.12.08.20.43.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:43:16 -0800 (PST)
Message-ID: <10557d9a-d36f-4b65-a41a-3a8485fcd9d9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:13:08 +0530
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
Subject: Re: [PATCH 02/10] i2c: qcom-geni: Clear dma_buf pointer after
 releasing DMA buffer
To: Lee Jones <lee@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Roja Rani Yarubandi <rojay@codeaurora.org>,
        Akash Asthana <akashast@codeaurora.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linaro-mm-sig@lists.linaro.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-3-lee@kernel.org>
Content-Language: en-US
From: Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>
In-Reply-To: <20261203183214.1939736-3-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: KTLTAabDRDc9jDwsw2IWXWc2r9S6U-O-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX0U+/zTTBbjYo
 0Y1L+VQOQr5kTcB6o7/iuuwIKNg46nkXKkyq9b+rAFboiiOlwuRjiU1fgwlz/UJBFmiMAOr+lB8
 BJnGV8Cia4GbVzaFvVWN4lZ2C9TSKNM=
X-Proofpoint-GUID: KTLTAabDRDc9jDwsw2IWXWc2r9S6U-O-
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b18dc66 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VCuK1kI2h2WpsOX7V50A:9
 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10 a=zc0IvFSfCIW2DFIPzwfm:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfXyxbOYfgTPh8Q
 ZaHd5HpfQgH1TMMoAA1ixM8W6V1QePFvrQQDqrDGnXs/wUJifX4YnOOQ8HcR5ETv6vEaksuWGaH
 dvNl3pFLscAwUWFNh4l99f9C8Aps5BxajTTvMRmKQis2nibg27aErSqPNnN8tK+lI3667kdc0Lk
 mAOdT5IsF5Xu7wMBz0/dD11EzsMMjURlHvNetCCUVo7mGpbtyn/kcz+36pmEBr1Bi+1abYXh/5t
 IsxyObHpLCRqKVmz7XL+5ZE3fx92jhH/zGXJll2yZnFIFYHk6bRoMDYyLwM2p0veaR3Arm7Ei4z
 wPyTcOdBtYUMk793ENngmTNg/b6eN96xLSMSLVpNICq6kfBPX6B6Bq8Rx3d4jDKdKzrM4yCaiBj
 GkNNwxI/tgnLf5hXZJWR6mteKv5eFNySeGmz/aKRoNKBJHkkFLE6FUMw4VW755CgSisXHNbajqH
 QcY55a726zKIQUG9quw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090015



On 12/4/2026 12:01 AM, Lee Jones wrote:
> geni_i2c_rx_msg_cleanup() and geni_i2c_tx_msg_cleanup() release
> gi2c->dma_buf without setting it back to NULL.  If a subsequent
> transfer fails geni_se_{rx,tx}_dma_prep() and falls back to FIFO mode,
> gi2c->dma_buf retains the stale pointer from the previous transfer,
> causing the cleanup helper to unprepare and free the buffer a second
> time.
> 
> Set gi2c->dma_buf to NULL after releasing it in both cleanup functions.
> 
> Fixes: 357ee8841d0b ("i2c: qcom-geni: Store DMA mapping data in geni_i2c_dev struct")
> Closes: https://sashiko.dev/#/bug/linux-d60db3da-ca85-40ac-8a6c-62b1d80be7ac
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
