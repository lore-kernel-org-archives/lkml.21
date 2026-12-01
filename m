Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119422;
	b=Zj3wZ/q35VN+KZsI95tuKk0ztk4czoCAB7pA0A56ybk4O4AVvKFJ0kHXxZ17k4A6ByEu
	 3J38xuI7DJh+S1UWYquXHykOXRrkrZ09BDzJXeYYD+QRxdkpxFnPckM4LO7s10/UIonUS
	 Si6eIPJAwxfZ46EcNep2ThVpuGKgNiwlX+sknsJw0NA3mlPWuQODhgkHrMmiLuWdtzU7l
	 c3zHNd83K32XG+tinfLnzKsgQL+Dm2XEzjCaf3ImsTXmJcvhSYeZs9+E8nwAlr2ohAwfx
	 O/iFOROq+PTqN5HDZLA0lkxkJhpCzo7hS7eN+s5uRCwBObsPLyKL0k9jDZXyj0oeFTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=;
	b=bQN/Eh4G7bLKUcf3OfOUlQfKm+m0m8YYrUcWJxiKBf2PJmcFlI9RTzo1N/n28B7TdRrQ
	 XhSYjlxdOzHybUi8Azr+rqEGfMy/eT6WMF+uR6FguWQNRZlzlb2bWVw6dIZ3OcJGo/Gno
	 eb5/U7cdfiaX55lCTAI97dmxYXSX6rx3IVhvN1Xi1M0/nX8pYQIa7L9rqMdiZib+yl6nk
	 /caoboc8f3wGD5Wtk0PnmglAZR9yK5I/LqvKxAnICpwPwEmZ0zu1zbgHkHeBkA5kETcac
	 Yu1b/4f4Nx/SKn+p6X7ydN1I8Z4eidqDNaxe80goFbzIHAIaSvHy5FruXGSu6HlIR5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WjvzCdIi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j7QgOQFA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0ED606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WjvzCdIi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j7QgOQFA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17uuna2693555
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 10:03:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=; b=WjvzCdIiCV3whJJw
	FKPU1qs0GvY/cF4MDSDTOTT1bqyBlItaEiZxm24fDckNw+nxxH+j4r3PJJt3kNxI
	RPz9UyMo5GZyq77IoaoZT8P2elwU0BxOCd2EruBol4suCVZ+YdaSNn6nPtkzGWIN
	8qi3GKO7zIE8pX+IRM89bm4fEF9q9EV7ltt4rfQvGUgqYdJ1IEXTGmKFa9gnJ5lE
	3qvFcHRrKNuJAKv8febwFqkKhaQjKWqC4yepbu/S9Ya3V9Nlhm6Yc4xMCu2AEgwE
	9qWd4sq+e4wWJiARmenTDdMlwa8A2VYmouJjj9uAQin48g7Mbxp+ZykX95qftHio
	u2IXaQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1ghej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:03:40 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a065d0e9deso10030026b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:03:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796119419; cv=none;
        d=google.com; s=arc-20260327;
        b=PKquVcQ+KPghdLBL8pEt8R3qw0dTmSHzqdoCaCOTWRFlDOJooKkQp2dq1ByTJmyoTJ
         eNDBMxa5PCwVKxGtiBqg65EAGJZd0fodHsVMRjrqAGLgg3hkbS7gRh29vf6kjj3lr/XT
         swgA+UCFIZruODAOTupGqAe8uEVYBjgLd5dXn46J3Uvl6roSAl0DNGLpnK7kQ0y1ll8R
         FnjP471y3rAZx9r6bCR6dSLXvJ7Ph09vjOFB6qEEO/ZsT/YjxuAabDqf/v1EXlh+7jAH
         Lmt9SlLaoqS/QE1yMmQnHmcecIW71UDemeG7V3uIQ+hFhd+7qOawmIDszlXTSOO6qkU+
         RKew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=;
        fh=PNhVL1r1sQ5EwoY7mODBbu3XwbSZsZHyMsHYxRNRYXE=;
        b=Imt/k9TUzB2rxtNDMXUj6WQUnLstQJIvHITet+Q3liq466vVQlm7uf6bk0ZUOK7QH2
         ewfQEil6wwhc1zMXcQkylqBo3td5vEc5kTWm+ijmM3Vsj5QVEMuBPdtY3aT8MgWkKgxL
         RKv2LReGXlSEIaW/oG2wjrWUYU8AnN78lF5ZBb/AtHYSgOT1oQCcynQ83YPA6/uYItnf
         bEaAHO0qDKVqnHW0ZK1iaMuxgzJlE1gpOrJDfeDXvaW6kP3iVmtAhHtwqvOtbU8fkc01
         xc63psO2OBtx4t5nbB7iL4moJjGxZKtHt0b2vSiX+yHCppy+XYN/DJqqZVUOMjNjvVAT
         1KPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119419; x=1796724219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=;
        b=j7QgOQFAPTENj/ylJBApPzSInw5B67RiS/dtYwYpBvDINN1uLDH4QU3EGzcDCpJkA9
         DlytUeysATPvzsmOY/EvPQCfj/+VyZNHtwHRbU2aA5sVBQOy2wUx0B8k5/UIYwVCdzFJ
         loVlxmyIl/FwNNQ9j0lRJ3EEzdJpAOLc+FxNVwm4DnueEB/GgDi7rVtYG1DdiDeGRbW/
         +PnXI1mGj8XZA1CaIePB7HqiscoSoMNEwPqKy4g8FMykUyA9pqug3GLITzU+Uu2KmguS
         t6Uoxl0PKJ2CRY4KU3cqnH8ep1RkJV2kPpK2LENEtd+sAGZqSssn2NFHG9WH7lpejI5g
         i7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119419; x=1796724219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=;
        b=GNF1X0utROq4hYsSNqxCDXsxFbMn2aQDv8o4YztJXlhIWJYwuVmqBzUSUnWlE7W04e
         LrKXkbzz66WSYiECrGPGm/0SPFGqcsTdIkOmgYWRNNNe/hou0W/1LP9GQBE3mQIA1nfu
         etHlB/X96oXZFrjsRxWt74pujZX7LiEOEmGT7acI29l1RaddYvpHW3PRsMZWeBeczV4v
         XxGlpbITZVVDBwS1FeAAEXleYFP2H5S3W9uIhldVF1Qbx9pboTciNKPxF6dmnWrPXmT5
         779ECVrgw6j2Si9UoRrGNc9YO/EAEd/0F728uR/hc2aCMkov5dN9sg2vvNn8yAOL1u7n
         jT1g==
X-Forwarded-Encrypted: i=1; AL+hErG+LYd3FO645h48jXXYeyPEQghcyABWEsIp/SnHa3+PHZArWms3DYj/eIm1F4X9ynklBiwnsCw1xsJMfFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+f0+IAMyPLsFfTj+Jb1oO4tI5jy1C0Ki3GlN94RpTqOz8LhY0+
	1M1sqHmWMMugAb3pfsXY+1VLwoKL4eOiDZWd2i0V4T9nuGE1gV6anH6CwqeYuTyMGNjSk3zreYh
	6ESRWM3UctP6k6NnkVmDyo4FFVeven5IDGWJ+RYvs982e2Rjifa26aKkZNI/CpxceISd9bRedYI
	l1fFmoGErGryO0R9/YX9EpIoHDyI1efPRhcB20R/fFYSzpUe/NLnUC
X-Gm-Gg: AZFdTZcqz1+FpxDWLpBK/FVvrvV3Oe5QLaIHaEligt8yYRBaEu7AJOoAnb1Vhz8G7FE
	1L0sBRgHuezMJpIfEOHx0diYqr024DvHOC4dGdwbFMWioucOJMwYTX9Nr5CLvFuCtP35iUvtx3o
	eoeKB05Tstw3AzAhx5ddORtZh35biNCRoEO/QD4uAQmYKBllSk5LOT0zbr/g==
X-Received: by 2002:a05:6a00:124f:b0:8a6:8f27:d4d0 with SMTP id d2e1a72fcca58-8c8792b667dmr27545621b3a.3.1796119418846;
        Tue, 01 Dec 2026 02:03:38 -0800 (PST)
X-Received: by 2002:a05:6a00:124f:b0:8a6:8f27:d4d0 with SMTP id
 d2e1a72fcca58-8c8792b667dmr27545600b3a.3.1796119418279; Tue, 01 Dec 2026
 02:03:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127181958.113639-1-patrick.delaunay@foss.st.com> <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
In-Reply-To: <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:03:27 +0100
X-Gm-Features: Aa3M54qZHFwVAe8Vzh2jpQRJ1ntXmAvjeftblj02Efk53ohqvLs4wixDj2mqhSA
Message-ID: <CAPx+jO-Dqw94c5xbT3f10bcwS5pzzsNcsT7RU43KCmp=STpDhQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/7] pmdomain: st: add STM32MP power domain
To: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: yGmAgZpRCQHrw98HtpO5StEqgutqacfA
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0e9b7c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=8b9GpE9nAAAA:8 a=SRIYwMtUNH451uaLisIA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX/v+bRYnv8kgm
 R+EYmbuDeYds+0nmxYzNlmPn3dyj3ITmeyP/+O2K1bZtcoF2Qx50P5qdylaZmDrHq2mqM5qYFF5
 GZ6bTBDfGw5Ma9NhGFNuQNsnWlE1bnQ=
X-Proofpoint-GUID: yGmAgZpRCQHrw98HtpO5StEqgutqacfA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX5qoT8B3BgNd0
 L0RhEvOl2IC5qDfVih/61f3T4z/ylT85O8yyMKSsQFarxVPxAIsGvHmEeAbDbaV15m6lK2poZrW
 YWpBboDvsKmYFC/uOEzH5YH2DtvVBBG5BCB+EWBfRXNp5/uUX0UaMNgwUZ0M0gBHQyWkbJnMms7
 Y5zdODtxFYzOSHxG2Qk0a27SJamMI0/5dDFNKl88V1roU1D3mNTa4pL1QVeWYnGMOqFGp8lZ694
 5Xyj9juEoyQCHMWtLpygsOGNwCWbaG9T2Rk6YjOtaebOrgVm2k24l2gUpn0MgGastJ08BN2xWn8
 ictbDWTvrscpQ+9KSd2DVX2GpuElaRgyLvWGUUDMORvLtJfCT+ds/L9Id6zKR8e4VaqyFpY4dVw
 KFkjkERFpQ3wdC7hzPjO7xWBUdwi56Hi20HHlJqyf3cQoQ7aOJ48NZB4gzLh3MPH3cVJ+JX3Fer
 TACBwcunYaLAIXPjN5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010039

On Fri, Nov 27, 2026 at 7:20=E2=80=AFPM Patrick Delaunay
<patrick.delaunay@foss.st.com> wrote:
>
> Register the STM32MP D1 functional-dependency domain as a generic
> power domain below the PSCI cluster domain.
>
> Devices attached to D1 require the cluster to remain active while they
> need their RCC clocks. D1 has no hardware power-switch operations and
> does not propagate active-wakeup constraints; wakeup routing is handled
> separately by EXTI1 and the retention domain.
>
> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> ---
>
> Changes in v2:
> - update commit message
>
>  drivers/pmdomain/st/Kconfig             |  14 +++
>  drivers/pmdomain/st/Makefile            |   1 +
>  drivers/pmdomain/st/stm32mp-pm-domain.c | 128 ++++++++++++++++++++++++
>  3 files changed, 143 insertions(+)
>  create mode 100644 drivers/pmdomain/st/stm32mp-pm-domain.c
>
> diff --git a/drivers/pmdomain/st/Kconfig b/drivers/pmdomain/st/Kconfig
> index a77a70211f61..da8a54d44158 100644
> --- a/drivers/pmdomain/st/Kconfig
> +++ b/drivers/pmdomain/st/Kconfig
> @@ -1,4 +1,18 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> +
> +config STM32MP_PM_DOMAIN
> +       tristate "STM32MP PM domain"
> +       depends on ARCH_STM32 || COMPILE_TEST
> +       select PM_GENERIC_DOMAINS
> +       default y
> +       help
> +         Enable support for the STM32MP Power Management (PM) domain dri=
ver.
> +         This driver implements a generic PM domain for STM32MP SoCs, al=
lowing
> +         the kernel to manage power domains for various hardware blocks =
using
> +         the generic power management framework. It is typically used to
> +         control the power state of devices and peripherals on STM32MP
> +         platforms. If unsure, say Y.
> +
>  config UX500_PM_DOMAIN
>         bool "ST-Ericsson ux500 Power Domain"
>         depends on ARCH_U8500 || COMPILE_TEST
> diff --git a/drivers/pmdomain/st/Makefile b/drivers/pmdomain/st/Makefile
> index 6d8b617eb834..0e8131b7fe9d 100644
> --- a/drivers/pmdomain/st/Makefile
> +++ b/drivers/pmdomain/st/Makefile
> @@ -1,2 +1,3 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> +obj-$(CONFIG_STM32MP_PM_DOMAIN)                +=3D stm32mp-pm-domain.o
>  obj-$(CONFIG_UX500_PM_DOMAIN)          +=3D ste-ux500-pm-domain.o
> diff --git a/drivers/pmdomain/st/stm32mp-pm-domain.c b/drivers/pmdomain/s=
t/stm32mp-pm-domain.c
> new file mode 100644
> index 000000000000..1a6393840f56
> --- /dev/null
> +++ b/drivers/pmdomain/st/stm32mp-pm-domain.c
> @@ -0,0 +1,128 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Implements PM domain using the generic PM domain for STM32MP SoC.
> + *
> + * Copyright (C) STMicroelectronics 2026
> + * Author(s): Patrick Delaunay <patrick.delaunay@foss.st.com>
> + */
> +
> +#include <linux/device.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
> +#include <linux/pm_runtime.h>
> +
> +struct stm32mp_pm_subdomain_link {
> +       struct generic_pm_domain *domain;
> +       struct generic_pm_domain *subdomain;
> +};
> +
> +static void stm32mp_pm_domain_genpd_remove(void *data)
> +{
> +       struct generic_pm_domain *genpd =3D data;
> +
> +       pm_genpd_remove(genpd);
> +}
> +
> +static void stm32mp_pm_domain_release_subdomain(void *data)
> +{
> +       struct stm32mp_pm_subdomain_link *link =3D data;
> +
> +       pm_genpd_remove_subdomain(link->domain, link->subdomain);
> +}
> +
> +static void stm32mp_pm_domain_release_genpd_provider(void *data)
> +{
> +       struct device_node *np =3D data;
> +
> +       of_genpd_del_provider(np);
> +}
> +
> +static int stm32mp_pm_domain_probe(struct platform_device *pdev)
> +{
> +       struct device *dev =3D &pdev->dev;
> +       struct device_node *np =3D dev->of_node;
> +       struct generic_pm_domain *pd;
> +       struct stm32mp_pm_subdomain_link *link;
> +       int ret;
> +
> +       if (!np)
> +               return -ENODEV;
> +
> +       /* The OF node must specify us as a power-domain provider. */
> +       if (!of_property_present(np, "#power-domain-cells")) {
> +               dev_warn(dev, "%pOF lacks #power-domain-cells\n", np);
> +               return 0;
> +       }
> +
> +       pd =3D devm_kzalloc(dev, sizeof(*pd), GFP_KERNEL);
> +       if (!pd)
> +               return -ENOMEM;
> +
> +       pd->name =3D dev_name(dev);
> +
> +       /*
> +        * Domain based only on PM clk framework, no GENPD_FLAG_ACTIVE_WA=
KEUP
> +        * support, the wake-up path is handled by interrupt driver with =
its
> +        * power domain. GENPD_FLAG_NO_STAY_ON as domain no required sync=
 state,
> +        * domain allow low power modes even if devices are not probed
> +        */
> +       pd->flags =3D GENPD_FLAG_PM_CLK | GENPD_FLAG_IRQ_SAFE | GENPD_FLA=
G_NO_STAY_ON;

Do we really need to use all these flags? I can see that the
GENPD_FLAG_NO_STAY_ON makes sense, but can you elaborate on why the
rest are needed here?

> +
> +       ret =3D pm_genpd_init(pd, NULL, false);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to init power doma=
in\n");
> +
> +       ret =3D devm_add_action_or_reset(dev, stm32mp_pm_domain_genpd_rem=
ove, pd);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add action\n");
> +
> +       link =3D devm_kzalloc(dev, sizeof(*link), GFP_KERNEL);
> +       if (!link)
> +               return -ENOMEM;
> +       link->domain =3D pd_to_genpd(dev->pm_domain);
> +       link->subdomain =3D pd;
> +
> +       ret =3D pm_genpd_add_subdomain(link->domain, link->subdomain);

Rather than using pm_genpd_add_subdomain(), I prefer if we could use
of_genpd_add_subdomain() for cases like this.

> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add subdomain\n=
");
> +
> +       ret =3D devm_add_action_or_reset(dev, stm32mp_pm_domain_release_s=
ubdomain, link);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add action\n");
> +
> +       ret =3D of_genpd_add_provider_simple(np, pd);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add power domai=
n provider\n");
> +
> +       ret =3D devm_add_action_or_reset(dev, stm32mp_pm_domain_release_g=
enpd_provider, np);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add action\n");
> +
> +       ret =3D devm_pm_runtime_enable(dev);

Instead of enabling runtime PM, I suggest we call
dev_pm_domain_detach() here instead.

> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to enable pm-runti=
me\n");
> +
> +       return 0;
> +}
> +
> +static const struct of_device_id stm32mp_pm_domain_matches[] =3D {
> +       { .compatible =3D "st,stm32mp-pm-domain", },
> +       { }
> +};
> +MODULE_DEVICE_TABLE(of, stm32mp_pm_domain_matches);
> +
> +static struct platform_driver stm32mp_pm_domain_driver =3D {
> +       .driver =3D {
> +               .name =3D "stm32mp_pm_domain",
> +               .of_match_table =3D stm32mp_pm_domain_matches,
> +       },
> +       .probe  =3D stm32mp_pm_domain_probe,
> +};
> +
> +module_platform_driver(stm32mp_pm_domain_driver);
> +
> +MODULE_AUTHOR("Patrick Delaunay <patrick.delaunay@foss.st.com>");
> +MODULE_DESCRIPTION("ST STM32MP power domain driver");
> +MODULE_LICENSE("GPL");
> --
> 2.43.0
>

Kind regards
Uffe
