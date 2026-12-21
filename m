Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823417;
	b=ve1Hv1RGk+Rhfn0Tobi/VDY2N4rUmywCGFL7FfAizES9sdr3CLqrznhCLQkV+SK9EXgj
	 TQF452Bt70pMNLaIoFOKh0PQsN2DCkA4qoAgfjSYHCQXprfLvCved3o3N/l3ZiUNLNQrc
	 M+mhC6mq+0Mgvbce++xSkHWxqRBfvqg8WAh1By48uLaFe1WdxlN6SvxMJywF802+RW2hq
	 78ToRnJF0xXoMIXZxxYLOe8SQA+KpL5l9nbI58auNuMDl5udYvg9pxUJAiKzM1Si/ECzg
	 g/j6CtVGJoNSQvUHInU7kOWi/Gimq9BJURSC4nx08F79WxDterlzU5dPnubZAWGZZtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823417;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bF78wvkTkzZY1oJPrVpLtGAwq5zjLqlHgRwxWf4NV/M=;
	b=bvtX5cpfPzrNWPherFxP917ZcL1+hfNBW2nfg8Ts/pREYtXvBAo0HFco5kl1SgODlP+0
	 3clrXRNyx+5ozh5cQoMXQgSxJFUNYMwUGHtnW4+pnUMbxLWdmgSRRqv0rtAdBY26cOWcs
	 YbAW3YmnZ3cTJTmaXr+MWWS8lDULx0BtwNIR+6o/WcyHolzqSHRpWw69YVmJgWKTxath5
	 NNRrqoRM2LKZcCGZhxCNzUcjuvvtSwMjKhJDvpk3TVsCzGncq5JENxto4SHiBhB5/dey/
	 GWKWL2tK6oc2CvEWw7jILazINv6WIQQmbMYItHso8BQjhDiXVZMjEL9XH0Oh7cyoTRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hz1oBeDx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7mOZgSf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813EA606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813EA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hz1oBeDx;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7mOZgSf
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v5Q33127893
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:23:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bF78wvkTkzZY1oJPrVpLtGAwq5zjLqlHgRwxWf4NV/M=; b=hz1oBeDxSKo4Dtj4
	8E9DFTDOcdLs58CaPN1NVOGyq4RPv5+lxykuDpbXPe7v9H3HUEfpn9YJrVE4RlzF
	wy2eNG+di0OiU+L2qUIiYMvnExRgsRb6G9guJLOfPyPB54neApXqXIBtPCTh1Kgp
	AECtj2PaXgHra5zrVAhFy8B/cjXKBmDkOYZMbybPyhXI+xo04yHehPDxXSgqo4Om
	h9N6hgRCpuM9S4VHxK9YBld3xnCBD3mjdF5PE10mXv2GDeBFXss1g9lhoGVPZQAj
	ilE3YKf7MF/6mWcFBWqQo9B1KDur0W0iBB6ejjhGkGyCU/5CtW1yFYiQcoqS5WR3
	K8s9ug==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4ayn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:23:31 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2276936b2so1418380b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797823411; x=1798428211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bF78wvkTkzZY1oJPrVpLtGAwq5zjLqlHgRwxWf4NV/M=;
        b=X7mOZgSfRmw1TBg3wBA6u1/d59FyoeCrE1kArewwkTREDMka0K5fvpPiwAgbXoudiS
         /f/iswMYyaYw3yoYTPnBDdGpQ73/oL+gkf5VZu9FxSfc4Zyq31Qqm7DYyQ9LtSFmHDcr
         WY1e8qTN9j4H/eoJUNtXCTCi83lfUYQBEpc7H91Qs4Cif2B8xvushfrfODRzVWriE2hA
         epGw7p7i8ScqgOKvDvNMEfYk0gCwodHsQBhrdeXlaX6VSA+hsfFKg/t+z5PEl2YuORjM
         QrDC5GVXeq/xjvRo7ZEDVr5XsX/dx2KfJYLEy+uP6dLbeafwI0RSQA9DcJZRBO6ZrOqq
         kH4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823411; x=1798428211;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bF78wvkTkzZY1oJPrVpLtGAwq5zjLqlHgRwxWf4NV/M=;
        b=zPQc7iUEs7mJzlvUsVCSCzt6Wy2+nHVVe0mKOaEivP6pdKuGXolHllaEyeHSvyXQ5h
         l7cNnXxh7RLCTlkPNk2UQUxeeI1/+gYyMHd6zLvzV2PUlM1Je3tgPtjY00cModYL1Iht
         7hu9VGxg9lj3einatBpMin2RkXRYJCh2H6sLw46066PdE0Fxk98UME2ZogMVDEzKvH7f
         YeE1gwmT58t2Xoq9uuLgYn7i3UOZO1ots/GE7bjHsJJAbCH8Xk2D5LVk+PVJeKR3SIit
         SvUgaIBG6MPrBO9t/Me4I90zvdnouI1eAUjWNcbdqXqA/Skze0ogWq08xfw/j1sQY35K
         TmcQ==
X-Forwarded-Encrypted: i=1; AL+hErH5puWO/VeQlY8IrR9GADvD9oUO0CPRN58+Ze7HqfVh7Vl4Iv45BKX7ESgshI6OFDfTyrzIXil8h8ZZtio=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7OqNrxno5MUanqkfdTHv6Xux76/0TVE66sF3/WDNjShFubNVG
	0y+W/hrntPQWIpovA+qZcvTtC8DLGt6Z2kCEp5ppaoeUHzKTyfMCt2TrG0vaK5GqRTqFPHXxYb1
	UBz1b3ojEwscJvUvaTLR/IDNX5HB6IvuFWZncgPrYvj5p9vQbECjy2MS15BHgaxsBAUg=
X-Gm-Gg: AZFdTZej9QyZnf+mdfzS6EJcRFgmoAyoIJUI4v8oY7PUPSxgHpCZ26/IFm+4NtVV2c6
	CVerRvEVcFyvqiDI3EUWNvvPKmJXxM28Sp5wgWj2bQD/GJCABIJvM71mRqYDrVnF87DJ6gGO/A7
	WxWuQ46P0Gg6RzFuy4wQZU6szUiAHzbW1tv9gAO47HigpA8y304cQTuoX8WuoubQCNOLWaef2hX
	NL41Q3qkVTvFBFDEmTlR0o2scHd8nnM7Ouzp7AnSHKE0eC6WrpzBhim+wcVpDxzz6xpPItv2aj0
	1+2ajKCfQY6KCgB7eZFW3dH8CZgF1RhgU/LOpQzGKgvNJlbOs5IQ0RGCTYhtG61R0KyzOVbwo3g
	Qs4YY2jyryMVDtO57g9cQ624u1pTPGZFR7wPMJ3TKqdlktcDm/pL4oeNQ2fo8biS3w2xqomI5pn
	wEcfSHIimVLdpwEy/K
X-Received: by 2002:a17:90a:c093:b0:3bb:82b8:4225 with SMTP id 98e67ed59e1d1-3bb82b84613mr1099778a91.50.1797823410630;
        Sun, 20 Dec 2026 19:23:30 -0800 (PST)
X-Received: by 2002:a17:90a:c093:b0:3bb:82b8:4225 with SMTP id 98e67ed59e1d1-3bb82b84613mr1099768a91.50.1797823410143;
        Sun, 20 Dec 2026 19:23:30 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm4117589b3a.55.2026.12.20.19.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:23:29 -0800 (PST)
Message-ID: <171d0bbd-eabf-4d37-8549-748cd0fedc3a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 08:53:24 +0530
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
Subject: Re: [PATCH v3] PCI: dwc: Do not treat all-ones read as enabled iATU
To: Jiang Tianyou <jiangtianyou189@gmail.com>, jingoohan1@gmail.com,
        lpieralisi@kernel.org, kwilczynski@kernel.org, bhelgaas@google.com,
        mani@kernel.org
Cc: robh@kernel.org, rathodpriyank@google.com, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261218-pci-dwc-iatu-all-ones-v3-1-25fb839144da@gmail.com>
 <84a7c06c-843b-4912-9ca7-71d1b47553c2@oss.qualcomm.com>
 <tencent_515DAEB8ADD55DC97B68F39F77D06824E106@qq.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <tencent_515DAEB8ADD55DC97B68F39F77D06824E106@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfX/Q43HQj+S6d+
 WKxtBdwUitLaqri+OhRmHo6WMgHzySwOeGYXZWmm3UOV+bHKf00Xf34hX0B88vhHs/oHLI4ZwGq
 mSyjPi72QeHG0gM3stNeETgpmTiAtBY=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b289bb3 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=9SsJS8zlPaK1VH-MyUcA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: 13kkOqxFkIJi13VwV6v00ANAG_PDBx6B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfXycK0Z8xWp5UM
 x0zlXTIaLE5VO4zwK961AzXUdXChMP6vFM3jiJDLFGYj9ujdaO862nNaxr6zkOeNu8yQgJie1/u
 SU9L29MFTTLLR47ThzhYc7lohR8XvzpIFv7DrpQ9xKRZZqtLCjnxzvTXSM5K/ZFuOaxNy4b+KXA
 wBZqZ8xjtk3WoNqyT4d+PJpAOTq9VAf34ABve0z/rqrHNusO3Y+4j1XZMDVLJSyw9fpi2bFdrZM
 ksIt71g1WrShzzoegFNgoBQFuX13A5o/Xe+miUVquIv0nu0p3sRYT4o520uEb38uMoRV9HjYI+W
 FUWze8in7yzvsz6TzjLTrbVPYyJHD98BWV+qZtH52t3RTRToIwgdYSVf/1vuvrDaT95HKfwH6OJ
 Y1pIwpSBhVvMsvnZYCs9GE32H3RUL5SPopj8LXkYYhQ7lqUbhiyiYaYJve82qUe3QsfZTbv0orK
 N8mV7Guz6sjT8JW+Aqw==
X-Proofpoint-GUID: 13kkOqxFkIJi13VwV6v00ANAG_PDBx6B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210009



On 12/18/2026 9:06 PM, Jiang Tianyou wrote:
> On 12/18/2026 7:03 PM, Krishna Chaitanya Chundru wrote:
>> Still there is no explanation why you will log floods, you might see atmost
>> one or two logs only, lets for current config access you will see all F's, but
>> for next transaction you will see link not up and atu setup itself will not be
>> called.
>>
>> dw_pcie_link_up() is indeed racy that is why we are having this patch to
>> address it, but I don't see why we will see flood of logs.
>>
>> Let me know if I miss something here.
> Hi Krishna,
>
> What I observed on Exynos 7420 is not just a one-off race during link
> down: after a sudden link-down/retrain, the ELBI LTSSM register returns
> to L0 so dw_pcie_link_up() continues to return true on all subsequent
> transactions, while the DWC DBI/iATU slave interface remains stuck
> returning 0xffffffff until the controller is hard-reset.
>
> In that state, every subsequent downstream config access (for example
> during driver error handling or config space reads) passes the link-up
> check and hits dw_pcie_prog_outbound_atu() repeatedly, which floods the
> kernel log without ratelimiting.
Then I would suggest to use dev_err_once.
> On platforms where it only happens once or twice, dev_err_ratelimited()
> behaves identically to dev_err().
My concern is that dev_err_ratelimited()is still overkill for this use case,
as the message doesn't provide any additional diagnostic information, such as
AER details.

- Krishna Chaitanya.
>
> Best regards,
> Jiang Tianyou
>

