Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376391;
	b=vytF++lBhkVLXNkL6mc6s41SnnxgqtTVvZsMlNP2My8uzMtHvG5nj4xUw5PaEfbJdwXP
	 ookFeb6Sk5q1ejyo94MaR8ays4uK48fDx5rp6E3C1swd4/XNXmDR7EquAeen8i1W3f4J6
	 SOxiEDrjGv9IwniHxP+82/KmxjddlhvZaghlxxrKQjUKXHtt2ddk1FrO5xrX6Q4syzWkW
	 dwvZNnmZa4GIuK8L/eT4FfhDEnYlr/eSABojCQ/VwbN3HWSGi8w4MKRi8tbNPjYn/hY+9
	 U4FfHHq3CJy/egUjbS950Tf1kKEcVgPLP5v+wEGWIgO8gdzKEkTIHW5BIAx8n9+6NmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6JUIWWmeF2U5RHAhOU/Du1tZjzA78ucXwib4OCXFnOI=;
	b=gRa43NHbdgxuzd58QeQUNgEqkxvPWW3gOtaX8vcawtXtlbZJjmyHoe6vOL+URHJZJ3e6
	 ZWeQs0vSdDGpMMWvHNId+vBcB9lcna7+rZb1MGbbl8Gw66/TLaDWbBVgXjvpMc5sLOhDs
	 qA7YeYmrOxQ1THkvC3XSEBQcvo+n6b/QNBF9/ZGCCWzjFjGPZmTjFIdZGc7GZ7aJjzawP
	 592mCZKtrGYPAYLXklvZpyahJuze4xfZTRN3lV7UfhFwUVMbBGoK9fwPi35V1VJUrjmVT
	 hAAjyfcTik36IEI2hDDWeh7gzSFtdyVQDyzaSZWKoL6jGWchVuqarVCXOh8U9DSIy8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=enAzRPGe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A4m2VzeP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D97606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D97606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=enAzRPGe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A4m2VzeP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45HJ5T2771070
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 09:26:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6JUIWWmeF2U5RHAhOU/Du1
	tZjzA78ucXwib4OCXFnOI=; b=enAzRPGezS+ZrnRLtWbbRTGblLtq7jBwNunwzz
	Sr5psqkuctMJVNT0mnEgVkkGJ8VGPkbl5fwh/oC3cCpWT47+Oez05LwS8Ipja0sk
	SAZyrEF2hf7YTbgHkNs3aVgG1npfhLZDY9SIW7n9H8JyqCJcMYSUJFEI3R5VaTJd
	gtOJ3NfkkSv8AIyUDTa8TC+OGfvspjJ9aIn8dQhueOPNEDfB96p6lY2pMIuhD/Pi
	mmiz6dOKygRag+0LPaUotjFI3h7ytumRnuSUSBa4eB8GJZF1f8bW922R08mXuavF
	X/WHleFOjgUkY1SwCuSLKWuz4DiJag6dvBfXanjpOmUfkStA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s0qhr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:26:28 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4cc42ac12so11085887b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796376388; x=1796981188; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6JUIWWmeF2U5RHAhOU/Du1tZjzA78ucXwib4OCXFnOI=;
        b=A4m2VzePcL5wCEmI9ZxNprfpIZTAY2uf5PPlgc/XX5RBaDrEwvHXUFq0EHfHRP01sG
         BsVMUCk3nEE03OI1V2mpKKsqYIfJdQOwy52VMKNug3NjPA5Qd5tEbGwtWPZEmS1GjLOE
         RUGtv5kx2hilPzver5SXA0joI+F2bcYoPbazfQtTB6dGLRwaAR3T6a9h7c2Ao/k0ZqW9
         kb33sTaYHtkb48vwcqDjQ8PUxeOWvZpsiAmCCF6gfq0ANmeOS5e43BCVNfaOWzyHFtk7
         LUbUOVSfwRLWsgt38W8OIVfiAZezbQzd/NflwsYfJVqFKWNM3RvI/rAmc3f5+nGhOYAv
         JNkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376388; x=1796981188;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6JUIWWmeF2U5RHAhOU/Du1tZjzA78ucXwib4OCXFnOI=;
        b=GlWIvUbGJPDh/woVFWc575Nhb+Gexgaw4jzTZxPlptBm5IW4MwwUwhB8UptEf3quHo
         YNGwXSxbVay+3t16PwkfzliBcDfMXumtaVo4OCV+VpkWemf6xqQUZeJwOVYGwLDt60tc
         VSYfrAf19/2P50mSNA42z6MRHe95ZIgQ/X/H977GNgaWEdLHyYDaTNp+i9HFj8iF1dxn
         SWCZubfbUqpNGGdn3xvJBvXLu2hwYMGCRTOznTRJk6j/VB1LaiJA+K3Dhs3pekiGhIb9
         fVO6a+u7mBMl8Vvzn5KlRFaQ4Dmpev5he3/WPwET7X7YEzyUioLrcNpTooH1BQeLErzO
         pnEA==
X-Forwarded-Encrypted: i=1; AL+hErE3JsXqxKFjqD94nnoqur3wBIJ9lgwTWxklTNRniJN5B4i85DDKVsw66l6A9G5IshAgfgIyU+2wggZwcQM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8t6VCnCNw79jK/S9XreMJcOSBTqIvOGwTCPTeGJVJ9LU5zl4y
	5nAGRP6C/DGfQ821asnJIHNl3TQmAKR6myalI9AiGA5UU2WvR6JEmYiP29/u7N6ucQsMqtxFbgB
	vsEpEoCWxoibs4bKaZJxBfxmCZ1fNkDLtceMfMW2TAdOWFkGvLfkfJoEAcXHs8So+124=
X-Gm-Gg: AZFdTZfNPuy2Z3aE0QOuG5ArQp/UklLpfLmvj4gNA1G8wPgWmM7MDTWlpDjth6pIzHt
	syKej/cosjxHmcmHoxwLugXevvBmXsyFB6UpDpctxtH/NYb1hnNY8/f1lr1cYruJMmiCZfJXFBO
	1wWDkKp7c8sQsJrUfEgAuuiLoa06zLyVQbZYgKmULbo17Fv2snf0eb39RpDvUTfoWRDvslxhMGu
	xwibt1D1tFS/ZuP34vgDbh7qImBZ3FBFuSsatDpN/EkWtAyE7LJfIxrW9Vk1op3tpkA0Qh4ogOM
	WjrToJMdTCQxcsUTy1Lh6jt3f+kFZq8JrT2rp16NdYbxpS8x0oZ1Duyr2pd+9auCachAkwI80Aj
	EjcXCHfk6VOgRSO6tNnpq2Hn2//dXkBq1EP9ISPY0js6W2FS6VruwqKRmHABNC4V8CNjoVZcoMf
	qtR7ugAD6Qvw==
X-Received: by 2002:a05:690e:138b:b0:67d:bd3b:2887 with SMTP id 956f58d0204a3-67f6ec69dcfmr874805d50.24.1796376388132;
        Fri, 04 Dec 2026 01:26:28 -0800 (PST)
X-Received: by 2002:a05:690e:138b:b0:67d:bd3b:2887 with SMTP id 956f58d0204a3-67f6ec69dcfmr874781d50.24.1796376387502;
        Fri, 04 Dec 2026 01:26:27 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2da22sm872201d50.23.2026.12.04.01.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:26:27 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 04:26:20 -0500
Subject: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI node
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADuHEmsC/yWMzQqCQBRGX0W+dRfGMbTaBj1A22ihzmfdCo259
 gPiuzfV8hw4Z4IxKg2bbELkU02HPkG+yNCe6/5E0ZAY3vky924p10LCaGL2UglqdXOjkOvQraq
 KhSuRyntkp+/f9YD9bovjX9qjubAdvz/M8wdZ4ZJVfAAAAA==
X-Change-ID: 20261204-k3-dts-sswi-disable-ee9df877e306
To: Yixun Lan <dlan@kernel.org>, Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Anup Patel <anup@brainfault.org>,
        devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
        Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=4393;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=6E8dDl2m0AMJ4VEXHimE3VFxhQbiSggAaAC+QH+YKg0=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmyhdrvlD878dyyRbJxTIPzVk7XmIFeKY2pLwv8NDGcEY
 t61PlvSUcrCIMbFICumyHL4aEv21lc+0b7POX/AzGFlAhnCwMUpABOZvpzhn7GjXRULs+BzlbZ3
 +g0hcyylN/ly3Jbw116VeLMgsLZkFcMf3ujPW++zflk6IWR7u9njiNztDG2hsoeKjWfMu2w58WQ
 9DwA=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNyBTYWx0ZWRfX4UlMWyQkRXS0
 ZJndpiytWQH+XaCCD+XW1CfeZy+XlO84uPqrKbZdbzV1LMPFPQXrT3rG1h2SLHgi9No0mr35FZt
 onz+y0wE4cFs6rStxNSibEJQcne2XdJfQLmOWHwglxwW0lrvvgTg5E9hGF2WTFPzpdKPe18LZux
 HDvvhduzYDHAENoHoqVXEivFMar7Z0XNAFH7GwxCLmYL7av5XG7gNEuPJzHdT9ZehLbg5wOkjQH
 EJCdPxfwaclov3p6UrWORgjnXOEyYCqOe51xgtmnzsMc8ZJX+ukGWfaIUEDwBNemk1L7fgyjWsU
 OLC7MwZ0T4QxAlUu5jpqvGAo7gJCvIjP2NDbdHxmb2owfb6EVbeCAcrTSFDqgT7H1EZZn2d3TNb
 GPP+EmAjTgf+aRDVdXjaJRuSTPteFVp9YT5Gx53P4YeuOWQ86rHhdmZSOql4QVMYJa2PI6aML1N
 /jIyNDa73FRyHl6DiNA==
X-Proofpoint-ORIG-GUID: wqcEdlOOUsSeteGuNub10t3546vFpxLc
X-Proofpoint-GUID: wqcEdlOOUsSeteGuNub10t3546vFpxLc
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b128744 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=bDdBU3oEAAAA:8 a=EUspDBNiAAAA:8 a=Ndc57xQYtFYL8CYtHEoA:9
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22 a=DN7SgORnOiO7RqxRx1GC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNyBTYWx0ZWRfX8ssGTPpv+RXl
 3v2n2c43aBKjPmRk6mrGTIMdE/67VTtubLTfBw6L2ujcOgW+PZ5+5VitKYEV95GrdDDAQp81PdM
 2ShCX81brRrQvZmyf12z4MjNLK6NcRc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040037

The K3 has two devices that can deliver IPIs for an S-mode kernel, the
IMSIC and the ACLINT SSWI [1], and the kernel uses one of them. The
IMSIC node comes first in the device tree, so the IMSIC registers first
and provides the IPIs.

With the SSWI driver built in (CONFIG_ACLINT_SSWI=y), the SSWI probe
then fails on each boot. On a K3 Pico-ITX board:

[    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
[    0.000000] irq_aclint_sswi: interrupt-controller@f181c000: register 8 CPUs
[    0.000000] irq_aclint_sswi: unable to create muxed IPIs
[    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)

With irqchip.riscv_imsic_noipi [2] the IMSIC does not register for IPIs
and the SSWI takes over. On a K3 CoM260 board with the vendor firmware
that boot stops with a store access fault at the first IPI: the
firmware does not let S-mode write the SSWI registers.

[    0.000000] Kernel command line: console=ttyS0,115200 earlycon clk_ignore_unused irqchip.riscv_imsic_noipi boot_mode=nor
[    0.000000] irq_aclint_sswi: interrupt-controller@f181c000: register 8 CPUs
[    0.000000] irq_aclint_sswi: providing IPIs using ACLINT SSWI
[    0.089686] smp: Bringing up secondary CPUs ...
[    0.094223] Oops - store (or AMO) access fault [#1]
[    0.094233] Hardware name: SpacemiT K3 CoM260 IFX (DT)
[    0.094235] epc : aclint_sswi_ipi_send+0x2c/0x52
[    0.094243]  ra : ipi_mux_send_mask+0xa0/0xc0
[    0.094267] status: 0000000200000100 badaddr: ffffffc600040000 cause: 0000000000000007
[    0.094270] [<ffffffff8061aa86>] aclint_sswi_ipi_send+0x2c/0x52
[    0.094274] [<ffffffff8009fbca>] ipi_mux_send_mask+0xa0/0xc0
[    0.094278] [<ffffffff8009f9d2>] __ipi_send_mask+0x1e/0xe0
[    0.094281] [<ffffffff8001bcec>] arch_irq_work_raise+0x32/0x3a
[    0.094346] Kernel panic - not syncing: Fatal exception in interrupt

Disable the node, so that the kernel does not probe the SSWI on K3.

Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
Link: https://lore.kernel.org/r/20250716123745.557585-1-apatel@ventanamicro.com [2]
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
This is an RFC because it takes back part of commit cc6371a7f519
("riscv: dts: spacemit: k3: Replace incorrect CLINT node with ACLINT
nodes"), which made the SSWI node available to the kernel.

Junhui, Yixun: is the SSWI meant to be used by Linux on K3? If not,
this patch is enough.

About the firmware: the cover of the series that added the node says
that OpenSBI leaves the SSWI range available to S-mode [3]. On my
CoM260, with the vendor firmware, the write faults; the panic and the
kernel command line are in the commit message above. The kernel prints
this about the firmware:

  [    0.000000] SBI specification v2.0 detected
  [    0.000000] SBI implementation ID=0x1 Version=0x10006

Which firmware was [3] tested with?

Background: the RISC-V defconfig does not build the SSWI driver at the
moment. Its entry is still CONFIG_THEAD_C900_ACLINT_SSWI=y, the option
name from before v6.17; the option is now called ACLINT_SSWI [4]. I am
preparing the patch that changes the entry to CONFIG_ACLINT_SSWI=y, and
these messages showed up when I tested it on K3.

I used status = "disabled". mimsic and maplic in the same file use
"reserved"; tell me if that fits better here.

[3] https://lore.kernel.org/r/20260918-k3-aclint-v3-0-cf4fd4050e14@pigmoral.tech
[4] https://lore.kernel.org/r/20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8cc..79003d977b995 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -1495,6 +1495,7 @@ aclint_sswi: interrupt-controller@f181c000 {
 					      <&cpu2_intc 1>, <&cpu3_intc 1>,
 					      <&cpu4_intc 1>, <&cpu5_intc 1>,
 					      <&cpu6_intc 1>, <&cpu7_intc 1>;
+			status = "disabled";
 		};
 	};
 };

---
base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
change-id: 20261204-k3-dts-sswi-disable-ee9df877e306

Best regards,
--  
Guodong Xu <guodong.xu@oss.qualcomm.com>

