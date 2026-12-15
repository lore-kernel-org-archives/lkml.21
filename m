Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362161;
	b=zkoy7zygb8KijXh15LWiqG7xVmZExQ6VVZE67OF12RecrHxcdkW38HCk4F4eThmVygdd
	 z+CY2wrTZoDC9kraCJtI8uxWe+CuCAaZ+suiPe9eWlnT4o9uvhQzLgPnunf3snklxDJBh
	 ZpYQpnDRMHJbAq2UqaBeVIx2/3vm/vEl5eWocl3P66KeKVRWEGBCgRJhaCLvDTMcx09vb
	 uxImRPec3+xZ7lMonPFr9nhEMVbYggP0ZnIL2VXm/tr/050G/0714EnLVyrOzD+WM1Hri
	 GpMywGT1TX1+Jv7qiank11FRot28b3wVJBdyYkAuIw6Ke6iR+PfwIUC/VGD+DkA9L2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L067uF4u9SsODl7iDAzP/y/Hefb/NvwmYPsxOKxLrpM=;
	b=jqQKkT4cN2pGpvOdUnrzY0PREJ78LaMJu7wGUFIYnn80YsVZm+fCng1laxwxCygWyKto
	 /Uc6OdmHxcCDHC9NLRrZwdqWc2uYvWTGxf8l4b2BGis+YVLrLH7/3kHQTCkr6TU5Ml+xu
	 CT/O3Oeewx3MJeYzxpuCi8mxRj0Dpqls7EzzyZo4U0m5sJP+4hv6tCJN+Kv7tHRTI6fQx
	 SplDy5KHzpzzlTaqEQDfpfDwrRq60VuvjdwvJm0DkERpGs0eScL3+NuYyrThI/VhdXvB0
	 v8rIfotrxaCuQ2mWj53Vqxty5JZ8pxjddtny/H/ALGHFHL2VVb0ElhKVTU2PmzltSHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PukbPHxK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eyN/FLej";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC00606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC00606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PukbPHxK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eyN/FLej
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGw8Qw888893
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:16:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=L067uF4u9SsODl7iDAzP/y
	/Hefb/NvwmYPsxOKxLrpM=; b=PukbPHxKnsE9nSN7doucs7MEmLMwCGVfUyUQRJ
	QsIVYzXE/Vz0T5htuKbWHtqPHJ2sF22bVrAUz7IT0JkOgis029LV4CSXNHtz0BMl
	JYDLeqvz3FpWFEWpTyEBFy1I6KP8rlk/oQtm2DwCaWTnNY9tgHsSWgQGeXfh28zG
	681D1DNYWsTtyYqj5GWkGUkUt5N71cnbJ+JqAuV1FUfJhnaVArQ5L01ZL2Icrdy+
	U8ZIbEHGXldhbxsJiZl4IfPl+b3tnk29BtVkuqYB/ZvbtuWFSBUoYg5qbW820o0T
	Sisr9JMzoubbN0fc5WkbGWjd3qM9cytn4a5o2ydz4QVi32FA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48t8a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:16:00 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2dffa1186so158100137.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797362159; x=1797966959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L067uF4u9SsODl7iDAzP/y/Hefb/NvwmYPsxOKxLrpM=;
        b=eyN/FLejRA4ylqN4VGXsA3+4sFTQB/MmVs2e8PUvlzWBkO/jagV6aB1cfJGYsvnxXS
         DDOtIp0M9DuEVkOzI/LrCmf1SB4+a32G9R2v5eojA4hf4xZQkrtG3s+KDybBvsWhuCjI
         QBTI3kh+vi/0pMXHjROvNqxITaXSgf/9uDFjTl0V2NX8ppOrCyvvd3A12f2Ob7k7D8/F
         I82N+fmidYUvYelhz+rr43wOInlu6LoFwBTJC412j9oJxLUM1hPgrb8ddKt70vp/GMBS
         qNcF5q4HlOeuwuyhosNrvYvtCHgLVUwSljka8feDhzSf5Mu9Wiqv82tunRmIInTZj/ne
         jXSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362159; x=1797966959;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L067uF4u9SsODl7iDAzP/y/Hefb/NvwmYPsxOKxLrpM=;
        b=FsrsBH0oOXpmlYMGF6U3mElbXe/D8vwpM9MCPCxLia7MPS8Nr8+4JkOLJt9Pxpo1w4
         nKvGSk4wzWnluGDRhEbqPIFCkH3a7+Rb9V3xBDbY6BrgQjpNtMMqspms8UpXrR5dKV5K
         64Mb2HjTy6LVEoE0NnT5CJa4EqD8edIwhjmV+Y5FMB6Oij6XK7KCgPO8oCWjUP14YtDd
         fBkKqr7Cvv7uALtzWuX0tJJhPkn1Ba7Q8QIR17DBWuueg7a3HMilm1nRfd3vrfy9VtfE
         BDtMHfOQ5GIGulzgf2dr6GcRa7VOOu3GDbL92dPJYe2ShKN8QdI8z3+kIW8iuAOcw0dg
         Uk4w==
X-Forwarded-Encrypted: i=1; AL+hErFr23dz/55oaKbn4bNwgwTxSWoMz05D75aK36uuj0Hj/Z1LirZ+2BnC/hM40ii04Cnwsq0U+bGnoHOJsps=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmFTAACHcHpYoiO+xnM2BZY+1vos3lju5AK3PwvlzD+LqrFHE0
	2rzJJkH48rSzwbmYuBFzvhb+RoRaHjaTWr62nJk+FjTzGcaUMNvirfQLoZ/uGmEi7Cr+rJxycN/
	0L0pQ7Wpp2NhyUdAx8rNdkDOdk6cW29Whnyp13Wmk3BvEyJwKvcxJyExwdlfSD2z7jrg=
X-Gm-Gg: AZFdTZfGHH53yn4WNJJ7ZaLwS5BH+TQhJKqg6Nxmy0rd5vsTxQsF+s+dnlF3J6rCDMB
	jf4o2wCB1fBW042N4/AGSCnG0MGh4Pn431F+P5NMUgoTcNFp9Zgx7/lgmhz/+j4kXUX2iSyFPNi
	SHIpN1GLf1a7eWC7NHwxfzmVMuSuAWm95b+T5/IZqoshVCXdg49SIiGPBJhxH2cEam6uWM0DXEB
	66cpVQQ5yLsLuZdGtti0bUd11HIDS3a8BxkyEspawJbhuSrON9BxVxwPEANPTWODS1bd/zNrflo
	dg0OIzMeef8iIefiHG6Pvgc6Y/rTBJEunJSjc3iyiCIL52kPrfTvevpCbmqdGxgBx1l7o/aMPZg
	pE4imo0Pqym5IgtyiUBdBrZQTsCGMCgHPTj/GYZKoRDYk3gP3WOK13nsT8OO3oKo958sJIBi5Dc
	lnt0jj7ceS0B65LK3gU3JXzJdn5DxtZg==
X-Received: by 2002:a05:6102:80a7:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7dbd02c3c18mr381095137.34.1797362158899;
        Tue, 15 Dec 2026 11:15:58 -0800 (PST)
X-Received: by 2002:a05:6102:80a7:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7dbd02c3c18mr381039137.34.1797362158186;
        Tue, 15 Dec 2026 11:15:58 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:b6e7:fb2:3099:32c? ([2a05:6e02:1041:c10:b6e7:fb2:3099:32c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm87306055e9.13.2026.12.15.11.15.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:15:57 -0800 (PST)
Message-ID: <8c5df025-fd25-48b4-ba6e-a5159ccaee08@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:15:56 +0100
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
Content-Language: en-US
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Lukasz Luba <Lukasz.Luba@arm.com>, Zhang Rui <rui.zhang@intel.com>,
        Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
        Christian Loehle <christian.loehle@arm.com>,
        Christopher Hoover <ch@murgatroid.com>, Cunhao Lu <1579567540@qq.com>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Ilia Snezhkov <iasnezhkov@gmail.com>,
        Julian Braha <julianbraha@gmail.com>,
        Julius Bairaktaris <julius@bairaktaris.de>, Lee Jones <lee@kernel.org>,
        Patrick Fischer <admin@tsv-stahl-riesa.de>,
        Pengpeng Hou <hppiscas@163.com>,
        Sreeshankar K <sreeshankar0910@gmail.com>,
        Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Svyatoslav Ryhel <clamor95@gmail.com>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
        Xianwei Zhao <xianwei.zhao@amlogic.com>,
        Yaohan Li
 <shunsheng1218@gmail.com>,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
        Linux PM mailing list <linux-pm@vger.kernel.org>
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Subject: [GIT PULL] thermal drivers for v7.5-rc1
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfX8yWcHF+FAbX0
 3iK6s2i95/Z5Zzmed3yQr7uY7L5doZYVgEW+X2PdBiE+XmyS/XS1fyNLl4VA86yx2VN1dCVa4p+
 3nCWXybVZHi+/TzrwFD+TpE38vKOd1M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfX3Q+PJNbr6oir
 rs/oa/cCZD6HiBYYQ/70bE7kf8N5YDLXW00Y8mujEl+s8NapSE+SQHYM+29fUuZES5Lh0FU7m/r
 lm9jCkqf6N1PEVeXFgUFI5cNFy8IGINJ4iIpvMKNpvBhhi0enksG/2JBNDRLdMfH1/uLOhe3tqg
 G5J8D+FKDg9ieEF6TLUdy7w19UxOdP+I0DJRA5d8p9xGwDdcmZdOngy4y7qp90zxF9Izh65On+s
 XbHgzR7im9j1xMzRj5l5F/ZL89K7cOg3F+NRssEqxuKSOWt0ranWaBwKQLjxXoKVNzgrZoOmGbo
 K657WVqjxlxdGnrDRo/KXxlp37Ti/1nc2///jQE9J2XuGCk6/bKUbTH1gPdP9D0GFmYBzhlXaa2
 9BBzqfsdsss9pCaTIpY4Kv0+20r03WT+aYK1NKEm9mubWg1kMCuHbmsD7KTqnL1kjP3kZ8Ymm1q
 Bk7PYyKequSD7QY7naA==
X-Proofpoint-ORIG-GUID: JBdZNBsmerEEMrNIo3CvsJLFMK83Ph2I
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2191f0 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=0OSd5Cmlzq_XEg6uGVYA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: JBdZNBsmerEEMrNIo3CvsJLFMK83Ph2I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150076

Hi Rafael,

please consider the following changes since commit 
0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

   Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

   git://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.git 
tags/thermal-v7.5-rc1

for you to fetch changes up to b5766b1c196edb117fc9b36701a93d50393beb14:

   dt-bindings: thermal: amlogic: Add C3 CPU thermal compatible 
(2026-12-15 15:53:52 +0100)

----------------------------------------------------------------
- Add Rockchip RK3308 and RK3572 TSADC support along with the
   corresponding DT binding compatibles (Christopher Hoover, Cunhao Lu)

- Document the Qualcomm Halliday TSENS compatible in the DT bindings
   (Stanislav Aleksandrov)

- Document the Amlogic C3 CPU thermal compatible as a T7 variant in
   the DT bindings (Xianwei Zhao)

- Replace the hardcoded CPU-to-cluster node mapping in the Qualcomm
   LMh driver with per-SoC match data to support asymmetric cluster
   layouts such as the 6+2 topology on SM7250 (Sreeshankar K)

- Fix spurious CPU throttling on GS101 by programming the ACPM TMU
   hardware throttling slot from the lowest active hot trip instead of
   leaving it zeroed (Christian Loehle)

- Fix the Exynos ACPM TMU system resume error handling, disable the
   IRQ across system suspend/resume, implement the .change_mode()
   callback to keep the hardware sensor state in sync with the thermal
   core, and rely on devres for the probe error and remove teardown
   (Tudor Ambarus)

- Fix IRQ locking and error handling in the Exynos ACPM TMU threaded
   handler, return -ENODATA for disabled sensors to avoid an endless
   retry loop, and annotate the lockless sensor->enabled access
   (Tudor Ambarus)

- Add the missing REGMAP_MMIO and PM Kconfig dependencies for the
   Exynos ACPM TMU driver and use the linux-pm mailing list in its
   MAINTAINERS entry (Tudor Ambarus)

- Rename the Exynos ACPM TMU platform driver to "exynos-acpm-tmu",
   disable regmap locking for the INTPEND reads, and clean up the
   Makefile, probe error logging and runtime PM error checks
   (Tudor Ambarus)

- Release parent-bound resources on probe failure, validate the sensor
   count read from the DT, and disable the hardware on probe failure in
   the QCom TSENS driver (Daniel Lezcano)

- Do not arm QCom TSENS thresholds outside the hardware trip range to
   prevent interrupt storms when there is no trip on one side of the
   window (Julius Bairaktaris)

- Write the never programmed LVTS_CALSCALE register and fix a 32-bit
   overflow in the MT7988 temperature-to-raw conversion in the MediaTek
   LVTS driver (Ilia Snezhkov)

- Serialize the MediaTek LVTS set_trips() per controller, recompute
   the shared thresholds across sensors, mask the interrupts before
   updating the threshold registers, and skip sensors without a thermal
   zone in the IRQ handler (Ilia Snezhkov)

- Fix the Tegra114 SOC_THERM shifted_cp sign extension which broke the
   GPU and memory thermal zones (Svyatoslav Ryhel)

- Avoid the Tegra114 SOC_THERM intermediate calculation overflow, which
   capped the readable temperature range, by using a lower precision
   mode (Patrick Fischer)

- Fix the teardown ordering in the Amlogic, i.MX8MM, Renesas RZ/G2L
   and Broadcom Northstar drivers so the sensor is not disabled, clock
   gated, held in reset or unmapped before the thermal zone is
   unregistered (Arina Kharlamova)

- Use pm_runtime_resume_and_get() in the i.MX91 .change_mode()
   callback so the registers are not accessed before the device has
   resumed and the usage count is balanced on error (Lee Jones)

- Check for sensors before reading the calibration fuses in the
   Renesas R-Car Gen3 driver to prevent a NULL pointer dereference
   (Yaohan Li)

- Fix a device_node reference leak on the Airoha EN7581 probe error
   path (Xiangwu Lai)

- Select REGMAP_MMIO for the Armada, QCom TSENS and Allwinner sun8i
   drivers to fix build failures (Pengpeng Hou)

- Use signed integers for the thermal zone coefficients property in
   the DT bindings since the slope and offset can be negative
   (Daniel Lezcano)

- Remove the dead thermal-fw.c and thermal_fw.c files which were added
   by accident (Julian Braha)

----------------------------------------------------------------
Arina Kharlamova (4):
       thermal/drivers/amlogic: Disable the sensor after the zone is gone
       thermal/drivers/imx8mm: Keep the clock on until the zones are 
unregistered
       thermal/drivers/rzg2l: Release the TSU after the thermal zone is gone
       thermal/drivers/broadcom: Unmap PVTMON after the zone is gone

Christian Loehle (1):
       thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling

Christopher Hoover (2):
       dt-bindings: rockchip-thermal: Add RK3308 compatible
       thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver

Cunhao Lu (2):
       dt-bindings: thermal: rockchip: Add RK3572
       thermal/drivers/rockchip: Add RK3572 support

Daniel Lezcano (4):
       thermal/drivers/qcom/tsens: Release parent resources on probe failure
       thermal/drivers/qcom/tsens: Validate the sensor count before 
initialization
       thermal/drivers/qcom/tsens: Disable hardware on probe failure
       dt-bindings: thermal: Use signed integers for coefficients

Ilia Snezhkov (5):
       thermal/drivers/mediatek/lvts: Write LVTS_CALSCALE in 
lvts_ctrl_configure()
       thermal/drivers/mediatek/lvts: Fix 32-bit overflow in 
lvts_temp_to_raw_mt7988()
       thermal/drivers/mediatek/lvts: Serialize lvts_set_trips() per 
controller
       thermal/drivers/mediatek/lvts: Recompute shared trips and mask first
       thermal/drivers/mediatek/lvts: Skip sensors without thermal zone 
in IRQ handler

Julian Braha (1):
       thermal/drivers: Remove dead thermal_fw files

Julius Bairaktaris (1):
       thermal/drivers/qcom/tsens: Do not arm a threshold outside the 
trip range

Lee Jones (1):
       thermal/drivers/imx91: Use pm_runtime_resume_and_get() in 
imx91_tmu_change_mode()

Patrick Fischer (1):
       thermal/drivers/tegra: Avoid SOC_THERM calculation overflow on 
Tegra114

Pengpeng Hou (3):
       thermal/drivers/sun8i: Select REGMAP_MMIO
       thermal/drivers/qcom/tsens: Select REGMAP_MMIO
       thermal/drivers/armada: Select REGMAP_MMIO

Sreeshankar K (1):
       thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings

Stanislav Aleksandrov (1):
       dt-bindings: thermal: qcom-tsens: Document the Halliday 
Temperature Sensor

Svyatoslav Ryhel (1):
       thermal/drivers/tegra/soctherm-fuse: Fix shifted_cp extension

Tudor Ambarus (15):
       thermal/drivers/samsung: Select REGMAP_MMIO for EXYNOS_ACPM_THERMAL
       thermal/drivers/samsung: Depend on PM for EXYNOS_ACPM_THERMAL
       thermal/drivers/samsung: acpm-tmu: Fix acpm_tmu_resume() error 
handling
       thermal/drivers/samsung: acpm-tmu: Disable IRQ across system 
suspend/resume
       thermal/drivers/samsung: acpm-tmu: Implement .change_mode() callback
       thermal/drivers/samsung: acpm-tmu: Rely on devres for probe error 
and remove teardown
       thermal/drivers/samsung: acpm-tmu: Return -ENODATA when sensor is 
disabled
       thermal/drivers/samsung: acpm-tmu: Annotate lockless 
sensor->enabled access
       thermal/drivers/samsung: acpm-tmu: Fix IRQ locking and error handling
       MAINTAINERS: Use linux-pm mailing list for Samsung Exynos ACPM 
thermal driver
       thermal/drivers/samsung: acpm-tmu: Rename platform driver to 
"exynos-acpm-tmu"
       thermal/drivers/samsung: Drop redundant composite object in Makefile
       thermal/drivers/samsung: acpm-tmu: Disable regmap locking for 
MMIO INTPEND reads
       thermal/drivers/samsung: acpm-tmu: Clean up probe error logging
       thermal/drivers/samsung: acpm-tmu: Simplify 
pm_runtime_resume_and_get() error checks

Xiangwu Lai (1):
       thermal/drivers/airoha: Fix device_node leak in 
en7581_thermal_probe()

Xianwei Zhao (1):
       dt-bindings: thermal: amlogic: Add C3 CPU thermal compatible

Yaohan Li (1):
       thermal/drivers/rcar_gen3: Check for sensors before reading the fuses

  .../bindings/thermal/amlogic,thermal.yaml          |   4 +
  .../devicetree/bindings/thermal/qcom-tsens.yaml    |   1 +
  .../bindings/thermal/rockchip-thermal.yaml         |   3 +
  .../devicetree/bindings/thermal/thermal-zones.yaml |   2 +-
  MAINTAINERS                                        |   2 +-
  drivers/thermal/Kconfig                            |   2 +
  drivers/thermal/airoha_thermal.c                   |   4 +-
  drivers/thermal/amlogic_thermal.c                  |  25 +-
  drivers/thermal/broadcom/ns-thermal.c              |  25 +-
  drivers/thermal/imx8mm_thermal.c                   |  17 +-
  drivers/thermal/imx91_thermal.c                    |   2 +-
  drivers/thermal/mediatek/lvts_thermal.c            | 220 +++++++++------
  drivers/thermal/qcom/Kconfig                       |   1 +
  drivers/thermal/qcom/lmh.c                         |  63 ++++-
  drivers/thermal/qcom/tsens.c                       |  98 ++++++-
  drivers/thermal/renesas/rcar_gen3_thermal.c        |   9 +-
  drivers/thermal/renesas/rzg2l_thermal.c            |  35 ++-
  drivers/thermal/rockchip_thermal.c                 |  54 ++++
  drivers/thermal/samsung/Kconfig                    |   2 +
  drivers/thermal/samsung/Makefile                   |   3 +-
  drivers/thermal/samsung/acpm-tmu.c                 | 308 
+++++++++++----------
  drivers/thermal/tegra/soctherm-fuse.c              |  17 +-
  drivers/thermal/tegra/soctherm.c                   |  21 +-
  drivers/thermal/tegra/soctherm.h                   |   6 +
  drivers/thermal/tegra/tegra114-soctherm.c          |   4 +-
  drivers/thermal/thermal-fw.c                       |  12 -
  drivers/thermal/thermal_fw.c                       |  97 -------
  27 files changed, 596 insertions(+), 441 deletions(-)
  delete mode 100644 drivers/thermal/thermal-fw.c
  delete mode 100644 drivers/thermal/thermal_fw.c
