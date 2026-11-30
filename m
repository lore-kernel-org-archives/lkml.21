Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022141;
	b=wfPmrWWGqn4B6YTYJvyzuxmtMG6QzlAqeYJXRnrd4+SXWIBUaBqe0PS6qT6SLZAEvxCx
	 Jhy1Pw9KZQu7dHQAB/OoD5Fv/iZaJxBxSSHSaN7yaH0NrqcEKelfMw3HKrVVBx2kQ0KFd
	 MjhxYuERpCRQ411IX5aSbSg0LG3mqS7ooesvBSDGbqGptRY7lULmJzkFvfabuc3/zgxDp
	 VOVDPQX/PQEFKqVZkYpx0ONN102on84y3WXm93Z+sf8qAJU9/8ZC2golOM4d9acYkHoc5
	 nu7HB9dIeIQRvNgjMSvwwjuYqew23HS71lU1icJzqowU+TO1I0UynAv9v4B8ZawIzLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=;
	b=IUXQBZm0FzhU539+FelrsD/HwcGSMClaZXCwgEVuq1oXY/WKjl5NVt1h2F7X/yLFONHn
	 Cg7PrMRU4oZCDUlC7ILJTA8qYsK6l9W5r3LY0szm/3hgzLtp7rMftZtCj82XJ6d1nzkHB
	 HsXL11aUaJP4+ONlds+VmnAy55g3xgfkhyp3U9w6y6o4S2lBBAbkUTWPOV0uR31OJS19n
	 /k/wzY1JPJttRQDbPbpPk2egSaR6BrCkH8sr9wTeE/0afA3avbiUFFARQEBJY8KDSm0z1
	 Gp8LE2wl+lLBM9SaDk41exG3MfwIx/cw2lelWPC7htuKP5OFVYxpE+saaBMjoFmc6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOAj51Xf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="T/c4hu2l";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36730606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36730606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOAj51Xf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T/c4hu2l
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhMN787192
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=; b=SOAj51Xf8L2529I0
	asKOdLy9LwjGnjburR00R8e6cdxC7RWfj9pqzfpjEr7D0hJ1IZOQEimvlpwIVbxi
	+rnKg/d14hSBOK7VkzlZcLqSwQ7MzteZyQ2vuSpbq5qWAV+zJynTT+j0TrQuNCov
	OcM+n8vcgsIE2NWYLZOQmxO6eagKdeTVd9rSoU3D+gC0kBmjvQJKfrwCeU4SYjiE
	a6PIvlZzLIBwgIztvr6i+p+PWAqMcpOmsdjjUsGtiJPof0AA7IL8XsGQuUYXhDLq
	mgx71P+AlWwYeB++OwBry1BhJOdWAcKyTE/uxkExa3SEy2mcB9opFMP5O1f2P4T2
	TAxv1g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89cwcv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:02:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so2183811a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022140; x=1796626940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=;
        b=T/c4hu2lG47fVokZoQn416Rtn9afXh+q/tuZTrsyPW6gXMDdmNMxGZWOKW7VVkJAI9
         diEC+p+6ct/1DTMTXvwwUZTPF9mD/StVSjdPcOWyxhoTt8UT5ctZMulRPzXuJNIb2j8U
         01Snq5KhfWK7nU7d7SP89aldW0CYDz5O5a7ohINTiFsTXGDEil82dHE8I1ME05Q9UrY8
         u0dTh6WUSGTX0t81+bY2JxvpMv/qeXjPwCD/vCv7KjmtE0KIdiKm80aIVxxDoHrmWNkP
         sg/dDzRqQraCkwnEcMnDsi9IGKSesP66d/TvSB91H/OslpsR00DlDgYBoG/B2hbT8KiP
         pKOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022140; x=1796626940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=;
        b=MA4YBHF1dPDeLZU54blszTuULZgVF/NIlTBDSJ77f/AQuIAWrknxO0oVqQOfnVy1mG
         K+FLtM9GIFdZOXQEyewmk+YzwQ86yZrB3fVUhPDoPN7fILx/RRr2/T5jrQz6uyA0E7SM
         BijEaavlGYmKYiwoe/ti0DXZK2iAyweVOAJc1nmVh/F243q5W2XAnkkjBQlbbiu3bAdU
         d669KCeIh5dE4D0Ozyo1i3ygMfrbgT1RyuDicrHNIRk3EV6ZP6L+9QMHndmNLLsRgwve
         OnsEAqp+2CuU0dlcKvoLfLe7A/tUNzLrk4aMd9TYVipSNiw9WjVnN5aZTgaRCEkg+TDB
         1A5g==
X-Forwarded-Encrypted: i=1; AL+hErHNEHiUsdeAqPvR9VMpVMW3CG97hmszHMlTtG/EUyPDis315mTSK7ob94iORTCHkmxyfio7YB6PzOKofHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BlsRJd5jIFRS3pBSpHyTRoDD6HKHud3PJV9CZs7TjPhWYn8WK
	/1riqoxuI1WEm4Y4qSUkY9GdOvVZ4yvNUYYv7EZr459T08r2dMPwGkySUpclgYyYMeyUTR0L20x
	Nzk0IFl2uMKFcMx3IRpg2OD7123I/gm7EJS7DF7sUeXaROcE9QTxs8cl9hq3oRaz4K24=
X-Gm-Gg: AZFdTZdCEtsqcvYD4xzWoqkodjCkZyCRI3+BTysN+eVGbDR2vtpj9ww276At9udr+Fz
	iG27xjN7+otm4R8Mos6CvsHEMmzhpIovFEiK1DmOiNYINmSSo9IKcvd1imWeUPg2AmlV680+SOt
	zY9cDLt4WraFwWDROSHYiUGgJtXyyIZ95Kwo9DIp4lMh+o/za8KZ1pfO28AAda4Ef8J9GEuqeuF
	RE+hLsEM75UwbUXVag6giS046J9JgX+iADXRz+ztiJN89mdt24lMZK+Ssmw7cDvsHJ1sahMHrFI
	XZikowZfU25wYbT8RdZ7ndvzd1UDJGPIEMKnUtfKc9VR+W5ZIA/IUuF1oV8pKPcCIAm6kJ9VH/n
	TkJh+yUdgO26xaOC99aDWrHVfc01ah4y0L1htRCwmo7u9fZhR8KZrN+UFkREUNoCfpi4SkpoGfq
	jC9SWI
X-Received: by 2002:a17:90b:3d4d:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b41c959e14mr32115714a91.44.1796022139757;
        Sun, 29 Nov 2026 23:02:19 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b41c959e14mr32115674a91.44.1796022139263;
        Sun, 29 Nov 2026 23:02:19 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm38099679a91.0.2026.11.29.23.02.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:02:18 -0800 (PST)
Message-ID: <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:32:14 +0530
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
Subject: Re: [PATCH v5 0/3] Add TPM support via Qualcomm TEE TPM TA
To: Jens Wiklander <jenswi@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org,
        Jason Gunthorpe <jgg@ziepe.ca>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 4OqeaKD6BR0HgZMhWDR-DnNmAh9vql58
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX9oajkaSOeK1S
 mIXqiG9NvCvszAgbPjIqGg4NEAh4mqQ2MzeGrxzmLTQsy6uasgGipc3BYqLABVt3uP3fv7RIc0w
 80k4blvpb/e1TyFvLValYEA8AIOPrHE=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d1f7c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QTb_0JKWY7oM6lVZCfEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX3M4MN0xwFjj8
 /i+8J9plT2yUA990DFY96u7a6vF01FDmOS4Q06DNqjqi3W9ikbej3Icbjjo5hb/S9O9u5UzNstu
 ElL7+nOJNzujXzx9moesRFmwjEZ5grxBq10PMPuUfWQgfrpV/2WQOrDsFLsaj1yUb8RsHFeTnvh
 Ljm5USljEHOrtHH2iIh/UpdlPVRzCJeXGxknoPp2/T3u6QbCw2eEraFqOM3hh5GImmrj9zvZKdg
 QyYrS2LF8Udnzye8uSsHr3vFoR0jWcl/QG568+gvXNohFFcBU3pUuWJhd9LbVVqCnpuGgI5sC5D
 EkawFgrBWz+VIbO2i35UJOpEjgDy8P/T2ob7eYVx1+QGTsejMo89U1b/uOvsYEzJ1A0pMXApR9m
 mtTTq2EYjrUoVjmdugLbApG+2bLuD74EecDNFKA4dmvwMryWQ9HCXjnEfqrau3bKJSoo+bJADcO
 9a9NRiWXpTuywDXpK6A==
X-Proofpoint-GUID: 4OqeaKD6BR0HgZMhWDR-DnNmAh9vql58
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300027

On 20-11-2026 16:23, Kuldeep Singh wrote:
> Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
> a non-secure SPI channel from the kernel. Arm's Base Boot Security
> Requirements (BBSR) v1.4 require that access to go through TrustZone
> instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
> fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
> Execution Environment (QTEE), which talks to the dTPM (or implements an
> fTPM) on the kernel's behalf.
> 
> This series adds a kernel driver for that TA, built on the QCOMTEE
> object-IPC transport (drivers/tee/qcomtee/) already used to reach other
> QTEE services.
> 
> This patch series functionally depends on below(first 5 changes specially)
> for qtee service discovery.
> - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> 
> Tested on Glymur-crd target with tpm2-tools utility.
> 
> Validations:
> - Get capabilities
> - Random number generator
> - RSA key creation, encryption and decryption.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

Hi Jens,
FYI, The dependent series[1] and this series both are now in ready to
pick state.

[1]
https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/

-- 
Regards
Kuldeep

