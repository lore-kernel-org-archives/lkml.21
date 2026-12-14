Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242787;
	b=zQajRVEDplQEEJ3pR7WQKsVdw/SbaTpMB8Mf09P7RyWkpPOlHN9iZ7+ZDCw337Y6lvPd
	 H6Ud0ekdLuvoXSkExoRbOeEMKk+rNkjtBv9jwknM2D/bxQF1KAFZKvENtw5+/h03EGUrj
	 1s59QBC6UYR6k5lZWBcR+uf3i14KBmJJDc1U9cWRCgAIVxk4DJAityRBiozIE2sEyDy77
	 Y6Quey6rv8iYd3bLv/1w9Jt2frOdnS+8RSRPTetFMup1iEbAhzxG+C/w5aIMeaJoqHcOq
	 a2sOf6yaviFYBnFz1fwc+eItrhKW6XrHmqxMJJaQJycmfP5qyT+9XmMLUSzoydh5Feg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wqCI1MM2/NuCcws3DoE7ZJ6PYD7HZVlusvMXWZfYSfY=;
	b=yCxQJPjy1+HnxlydjZP66Hf/pxxseX8XzvwM8fDGfZlBADeckFHDGYsitxaMEYiLeaZH
	 /qGQqKMk91ecraEKUlYAWV8bPx95gxb1aAXXDWRBi2k3kjmRyvpdL5/Ub0q3Dorr4ljRz
	 iswmnLXrRbVEAXP+j6SjpLCnKCQBj6r0/c2yrtovEicpM3g0ccqn19x3hjHQ0tWd8JhYg
	 MM21HZntUe2N6BerAPuUV7OWFtTidnmDN5bIi5/9gx3IF+daUh+ytZo2HJiWFkMRvIkrZ
	 QmjGA6/Gt4CL7WL82594r30w5OqPISWsY+gpjP1z8L6CRP667mDzXwlKI1UzhuUR30g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCfL1Zzy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YU2fKLD2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768E1606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 768E1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCfL1Zzy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YU2fKLD2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V5FY560175
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:06:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wqCI1MM2/NuCcws3DoE7ZJ6PYD7HZVlusvMXWZfYSfY=; b=XCfL1Zzywxs5slhb
	04U+86V62zUxiDfa4wMEatYAujDwWNgcgiO+SQKW270SnUyqvMmYLPcIBjyWy+47
	CxpAXc3CJTksgKpINjupqGpuVTi8WeYRTmGJbp91/UHt/WN86cfCOF0wdzDWRReg
	ta7xkyFNzV254WWOqLriO+b9pnPdO4pEWAS/rHLRtiB4WcLWED1Y39UwNUzSqGrm
	aUsOTM818kM1q8L1+LPhlL/8Z9FJWhPBDbSrlw8OlxFqFrb2PAadH+QQO5P9fqKs
	EieC9efk8/FRwGf/di3k7AtAhd2h9J5+H56GS5lNWXTSV2DQ9xDjymY6qfNMic7U
	k3w2YA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj35fwn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:06:25 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1970255b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242785; x=1797847585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wqCI1MM2/NuCcws3DoE7ZJ6PYD7HZVlusvMXWZfYSfY=;
        b=YU2fKLD2hUbJGHdS0ico/fZliMYoTdsZH9nc6oj9BY06Ia1fdf2Q/smZNUjyOFG5dC
         qPmOfIIoxh3zk3ZIdRfSes/V+ZfxGpdyKMjr50DPCTtQVwwSw5OOcjmldotBWPZAMMx6
         KHIOGveQ6c6bbry/fyhp7Trg35hFDg+HljJ/uAzVxfClktak9EVVDVe4iML3dtoXUmi5
         a5Tfv2CCWoXguFFMH7yBeoDnzuHkcFB4IQeROkNZCXhg/hPduAxp7lRKCUjltvx1vOZ+
         tI1+6kAnC5T8amrSZ5MtC4GmuF4X61Fu6iQ8T1Wdlo0lyClzXDdHnd2H402xqKWeOl85
         9UHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242785; x=1797847585;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqCI1MM2/NuCcws3DoE7ZJ6PYD7HZVlusvMXWZfYSfY=;
        b=Cc9MfBINCQlZZNSNpz2tGer8JG9PzkI52u7siSXlKZFkdFlq4yFoCm6TxT77oh6dt/
         GEm+nVtYFwcCJL2GwK8eTl4JevD965gTj6pTWo4ITNaAEG+qMl3ff+2SHamD7DTx0cog
         wb0233bWRZZXys00dswSkjeikQTy7Pac2GHipXuQfOY8/eocwUZm9xTpyx0hXCxyy3On
         diw+apNGXYRnJjixV1czBOb8meG5X/wluS1fF9S/46sAYxJ03u3yKstN2QoMgoxaCoTV
         EujUbJJ1lJ9MQ7m1xb2GxQ3W0Eck5Hiz4f9LiYhdgvDhTrkE4Kx+72ic0lUSu+h71oyS
         y5yw==
X-Forwarded-Encrypted: i=1; AL+hErFXWKYAle2bBDnlDl+VDwdKPRF4qKXl0SK3Cf0E+O/lB8qMd1e/Qmgyldqad38WStGAAW9PwCVM0JWjgdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhZK17CKo730ZxK9PzCyYzUPYd7Vy+Y2VDbaCcqsUz8u6eQYu2
	mydtn/qiVaMXvQSldxZvTWothfUJUIkXMmRpfw7+HXNRRMqvFApFJ3bc8dSwYNLFJSt9S5H09DH
	B5Muf9aTiVfW5XwRtGRKizdv+FU8RroY6EQwWpI77CwV2L1qZnXdXF7LakmucS+zV/QQ=
X-Gm-Gg: AZFdTZdPryQdMDpTJV6UN9flieywbzfu/74VqcSBgtTeGXFtKg/isTYo+TaWXSR8l6c
	W3U8Z8y1n7YnVX6J8JWrJLsTPSrqUqPnT+a2Ah4Kmz+4i7/+8fMaWKW59DoAort+ZYrnubtFG9E
	MfvV9dUr57YJKiFnO23af6M0oeiDJU4FeYWwNTHLAQXl1aZZgHZylul37RL5jMeCqBHnJv2pf4j
	isKOK5nh8RTzWWEwaP1MyBqv7t08xGTLfEl7j9nSM4iu9p/W3gFWAYbegEuBvAjrcOPdXqnRgpl
	gw9VfMorL9WYAJXW5BdoF+wyZ3BhXVOYBiAg4nfsDrKA4yVAK+8eac3I6MUfyf28xM088nvz4Wo
	EDevYV4O2DyHacOIK+COLc4zaTw346AvMtaxX9hwf5FLXUyCBuh4Q9uMFkKOL+1yiBI8xABwsE9
	hurCOfLyixMJ/YRA==
X-Received: by 2002:a05:6a00:4189:b0:8e3:8263:7ccd with SMTP id d2e1a72fcca58-8e983577292mr4818301b3a.15.1797242784953;
        Mon, 14 Dec 2026 02:06:24 -0800 (PST)
X-Received: by 2002:a05:6a00:4189:b0:8e3:8263:7ccd with SMTP id d2e1a72fcca58-8e983577292mr4818278b3a.15.1797242784432;
        Mon, 14 Dec 2026 02:06:24 -0800 (PST)
Received: from [10.92.162.102] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535d066sm3154691b3a.37.2026.12.14.02.06.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:06:24 -0800 (PST)
Message-ID: <43b6eb8a-e447-471a-b304-f7052980d619@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:36:17 +0530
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
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto
 engine for SDHC
To: Shigeaki Asai <asai.6265@gmail.com>
Cc: andersson@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
        konrad.dybcio@oss.qualcomm.com, konradybcio@kernel.org,
        krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, neeraj.soni@oss.qualcomm.com,
        robh@kernel.org, sophon@radxa.com
References: <ba395834-0bb2-4aee-bb5e-e3616747057a@oss.qualcomm.com>
 <20261213143318.2359117-1-asai.6265@gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261213143318.2359117-1-asai.6265@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: WTrDVmK1ffIY8vov2vQjnFwNQa9k-1vz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfXwJOlP1qgALqw
 Gmibnabzmd09JDdzQdWor+QmG727qeHnEGYJDgnd9vz04rKItLhoUsWV1P2zewf8WbpU7f4nRT/
 AqZXX8YJsuyUqsLRBuZ2KAGrF2mFov5u4/GmVqSQ7dF1AaGKU02o3Lnvu/nb72FCnGNUsyfDqMG
 khYAAIlOf8CKjq7MjKl6+AKPPyF1CRc+hgwWhaI9sdXAjPYqu/5SoaNaalW9Fs9ffBxdN4zYrf7
 jRKne3h6SQWJ+hkzRx/FckZsnbCfBRafMsCRUhq3d5MxIkgq09fr4zPf4+za/UZRowvdAhPsc9D
 Y/ETvd3SdfVsr+DYknKRAU0/shsjHGZ+9EYp69kxsVBycx6TinRDeYPlhDRvywuBzQMOl68gEZ4
 gzZ5v1AMvu0D5LMSvNSrJ8qWdfAC5jC0iBieWPDJcpeCGw12v+9KWb+glYU95QAmRldMXIocqnZ
 y3/fVlTd3Dkr9g1T9Pg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1fbfa1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ksxQWNrZAAAA:8 a=tBmmHzOCrU1KnCi9TDwA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX/gdo3zL5sIvb
 UanM5bAczDIPdCoBU/9hNSuC35ZDWy7R617kab7LwZLvceGwc+ve86Ztt9CgjRKMYfWebmhlXmD
 F3nhiwmkENtgDS24pK20OYtaZ1eZOWU=
X-Proofpoint-ORIG-GUID: WTrDVmK1ffIY8vov2vQjnFwNQa9k-1vz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140040

On 13-12-2026 20:03, Shigeaki Asai wrote:
> On 13-12-2026 12:05, Kuldeep Singh wrote:
>> Can you try with this series applied too for sdhc-ice?
>> https://lore.kernel.org/linux-arm-msm/20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com/
>>
>> If still issue persists, kindly share the logs so that I can check more.
> 
> I tested the v13 patches 1/6 to 4/6 (5/6 is for the monaco, 6/6 is for the lemans; neither applies to this SoC) on Q6A - BOOT.MXF.1.0.1-00549-KODIAKWP-1, but problem still occurred.
> I have not tested it on Radxa's newer firmware, 260916.
> 
> The following is log
> 
> [    0.000000] Kernel command line: boot=UUID=1312-3204 disk=UUID=9e406edf-42b3-4bd9-a7bd-7e6831abbf6c quiet earlycon console=ttyMSM0,115200n8 console=tty0 coherent_pool=2M irqchip.gicv3_pseudo_nmi=0 systemd.debug_shell=ttyMSM0 ignore_loglevel initcall_debug keep_bootcon
> ...
> [    9.330260] calling  qcom_ice_driver_init+0x0/0x2c @ 1
> [    9.335555] probe of 7c8000.crypto with driver qcom-ice returned -517 after 2 usecs
> [    9.343442] initcall qcom_ice_driver_init+0x0/0x2c returned 0 after 7895 usecs
> ...
> [   14.070549] calling  sdhci_msm_driver_init+0x0/0x28 @ 1
> [   14.075948] probe of 7c4000.mmc with driver sdhci_msm returned -517 after 11 usecs
> [   14.075983] initcall sdhci_msm_driver_init+0x0/0x28 returned 0 after 66 usecs
> [   14.076079] probe of 8804000.mmc with driver sdhci_msm returned -517 after 9 usecs
> ...
> [   17.331007] qcom-ice 7c8000.crypto: Found QC Inline Crypto Engine (ICE) v3.2.0
> [   17.346200] qcom-ice 7c8000.crypto: QC Hardware Key Manager (HWKM) version v1
> [   17.353616] qcom-ice 7c8000.crypto: A supported HWKM is not present. Supporting raw keys only.
> [   17.362538] probe of 7c8000.crypto with driver qcom-ice returned 0 after 31729 usecs
> ...
> [   17.694968] probe of 8804000.mmc with driver sdhci_msm returned -517 after 4 usecs
> [   17.695028] probe of 7c4000.mmc with driver sdhci_msm returned -517 after 4 usecs
> ...
> [   25.924313] hub 2-0:1.0: 1 port detected
> [   25.932448] probe of 2-0:1.0 with driver hub returned 0 after 15877 usecs
> [   25.946448] probe of usb2 with driver usb returned 0 after 29902 usecs
> [   25.959927] usb usb3: We don't know the algorithms for LPM for this host, disabling LPM.
> [   25.977533] hub 3-0:1.0: USB hub found
> [   25.985287] hub 3-0:1.0: 1 port detected
> [   25.993410] probe of 3-0:1.0 with driver hub returned 0 after 15880 usecs
> [   26.007594] probe of usb3 with driver usb returned 0 after 30119 usecs
> [   26.021073] probe of xhci-hcd.2.auto with driver xhci-hcd returned 0 after 206146 usecs
> [   26.037554] usb 1-1: new high-speed USB device number 2 using xhci-hcd
> [   26.038773] probe of a600000.usb with driver dwc3-qcom returned 0 after 230402 usecs
> [   26.067881] probe of 18591000.cpufreq with driver qcom-cpufreq-hw returned 517 af
> ##### Here is reset
> --- next boot (XBL) ---
> B -    299784 - PMIC A:2.0 B:1.0 C:2.2 I:1.0
> B -    301584 - PM: Reset by PSHOLD
> B -    303932 - PM: Reset Type: Warm Reset
> B -    307257 - PM: Warm reset count:0x1
Seems ice driver initially deferred due to qcom_scm isn't available and
later probed successfully and sdhci-msm try to get ice handle but seems
unable to get and device reset could be due to noc error in QTEE which
might be causing this issue. NOC error details are usually captured in
TZ logs.

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/drivers/soc/qcom/ice.c#n569

Do we have complete kernel serial logs? Not sure why qcom_scm didn't
probe on time as it should be quickest to do so.

Also, looking at device environment you shared initially,
https://lore.kernel.org/all/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com/

Seems only UFS storage is being enabled(in DT) and not MMC and hence,
UFS-ICE will be applicable. But then i see sdhci-msm probe too whereas
there's no DT added for MMC in the shared link.
Can you please clarify more on setup you are working? Does it have both
the storages? If so, which one is boot media?

Please note, ICE works for the storage which is selected as boot media
and not for the secondary storage with QTEE. If UFS is boot media, then
MMC_CRYPTO should be off.

-- 
Regards
Kuldeep

