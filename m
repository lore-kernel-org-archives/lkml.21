Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925657;
	b=shIYZdaiq2nCCkyY8inLmcEoOUZbnhwbsTaS3CYE4gnr+ZlWnpGjWRbDSMVn78qEIXnT
	 MiSxxZ2/nhO5Pw+JYXCM9Rc/sCpOEYulSVvJgHiKJ0k02kXOkE1nxcKtLshVeS1OY0ldF
	 edjwbQ4xkN5xaQO0HnoSSoskqr5F8+KZwU2rErONIsMse9n9T+HEaFsTCP5/brsmsLXBN
	 ct404Usx1lZwFPhuVxKP9yJJToXADpN3TKxUFlMx/cjsGeBX3eO6f6+sgsR6bdh0R60r8
	 hyW+frQj0Qbm0amY3WLqg3vDZmK42T4amH6OmhKSzPUubeCGd++Y2WXpFwr5qLd6hbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=;
	b=Mc9AMRu7fIauNNazZF+heJy7PmlqmLYP653vJ6Nm2ym64h/06g5HN5yoa1OzUD0BmyTk
	 BZnH/rYo6T01zTm/x0MILMfj1h4/uxTlJv3aNAv1lz9TLKYCSKRVo7WGlDI8reILLwqNk
	 u+CFP1177yg0N/q/ED2F084tss1yc6UnUzvr3qKGYWLAymv+eulYqE0L4N6Q4wd4YT+9k
	 zxqFDvsqtfoPUIDdgzRvzNEmSoEWLRlqiZPrHETHkmk+vHtuBatwJCJ0KfM9QjlVmeWTX
	 hT7BoXAyCwdbpy+rZjJIAIT4d7Z6QyYGCBS+l0aKhLiYRBYOfTwGMVjr5ohxiQIQgPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="oQOzA3A/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmhQCwat;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C64F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C64F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQOzA3A/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmhQCwat
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFkMi62397033
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:00:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=; b=oQOzA3A/xaiv8JxK
	u6tIuF9OpGYtrU2ZEeYvtmrPO1OQ3qQ+XW6vtIbagEy6KipFrDN+6gSmKkJq5C0C
	srlv50YOtbjkUAFLcjd/OmAAcMDkhx2C60I2Zf4b0KblorpSsGMZzJx+8jPwMlAL
	fBiXAZRowK1kqOJde8m0nOqjygFC+3A5P18Q2lUF8WrtePeiXdme3ZgKrxMH4rDl
	+VnzoXTRU+UaXbRb5mWBWcK3mLNMiZfn4psdVkr8RAf/cc36uzAIa0O/ihCs4Qc+
	WXIYSPOcq9OdRTwbVpzDhTT6AHjkJrUvG65OgaB9Ai4h+tqnw6B0Cr1J/yr8MNsn
	ZzOeMw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nbc6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:00:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso48886a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:00:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925655; cv=none;
        d=google.com; s=arc-20260327;
        b=nkFU+Xj0YLzEaE5b5ucLQF9BRHCRo8xLJQVtFcyUJM3fa2KMEFwHejZjj9rHXWfIBi
         Ps+4UyDA4P1ohu7MJR9wnsKqcRsT2f+JeJp7lYk0Szv41/aLiZU3HVIc261xiosUU0x+
         /0G6sy6SuguLDdrtQ/6Q0QL4WStGFyoazdafZIJTZiX8OR2vw5Wbc8+Ucr6uzD8uCt6m
         Veji8w80q/aoT8ierVasoMwESgYk4axaDDMw5hak15egiRWKiaQElkEABgFVkvYSuSEQ
         Fie2dkWCA/pYNytB+vk9Ch1DhMdzjNyHyrAuiVjGAzu+JmPiJ5r/y1MYBsq5WtIFAlYc
         DmKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=;
        fh=0xKLd0RG381dPTxt/S3y4UEZ83L8ZD3I81Wto28n2+k=;
        b=li8yo15a5QXHHaNsYgaIet8Cb3a3llcO0AhnRfKnj2/HZYSjMvay5whwnCJx3QU0Fx
         M/YtCEl0Z+JHABKr+OAClEE2Nrhoxlq/ZadwZf4N5Vlu5ZHQ6dvjI6Ij3JECM5C74fmw
         2qNWLMYvARotvTiYO1oIh2HjEU7zE94mon6mCQ9NX77sIGJJrwzROsYjlz3gTieHvIal
         uDxqRtAZZAkpDoLQZxSOx90f+5xHjVP3Yn9HURmY4X0jYUFUAHdr0rYr+H8KqTiSqGYC
         w152vyzBC1Zp0ZlUp81yTZh1kt/4QRBPVzwcoiwRTjyHVNBdpxmploKjeF4Eo2SVIeCG
         vx3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925655; x=1797530455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=;
        b=jmhQCwatS3aVbUtF8PSwusAdBsHkbWSA9fPR16mHHAbtfL6jZvGUBm3MFlUicHDnCT
         6NRVPBIMDi7zCk88pC87/ZXAe9taj+eGEcJfaIpjyiSjYUn0aXZ7W/BFM2Hc0Hy9SSHV
         oSzEgQEBB2pCs8FV/3hvAm0wVXYsr5FL5eH/3kFKD9GSRa8PlCm5Jxd5B4oVnNwXGoeF
         J9LVJ0EigfEDSkT6oKIV9VO5IOTkwEvTxN34C58G6RbiP//Zf9GEB4FEXEWFQhQuhEJ6
         HvXqWJ2qhpF3oNligm0Yfz6LOM6n0T8zoxkf7wypjYsGrrFjS6lSQja0fWLNyBYqSRfK
         Mh/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925655; x=1797530455;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=;
        b=pE79kkYBuPlyW2rpwhFjdVAaOKqAavGDOjk8OwSZ3IIKvGt6mPQ0jm23Ayo7gNYsh9
         xWdf4lGIMWoJlySBpdkq0XmaNzAhkZeEKXeCYW46ELAApnqKKdsaJrJ4vIxxXNdK60lP
         THpWmq1hwpl9YlSpP1nRIQvWbBPMvuYl3+/W9yCnhhmHSJ4rJBhaoRFuZwjuIeyqZocm
         gYJ8Q4Sm4I2weQb9nMnGqExqbsBvxMJ3EdzbF60EXbGyOQLst/v6nOkGlnq4hnE/nI3p
         lshK0KGK3/a8Lv0G5N1glX24za+8WBGIIJqwNjt3Og6VIoRi2tVH7/ubU53oaAikhjEp
         cbtw==
X-Forwarded-Encrypted: i=1; AL+hErGl6PpIkRe3OuLBDZP91glHtyvIEje2ZhMJYPMgLkiNkG1o4Cfi74RPLUaOQvZlDK8KboN/nMkBgNQpffs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX8ZmBr9LGl+NvqpQtgBxdyXtpfvnxOwHhfHd2LJWm4c7OHMbW
	nUwmzJ8Ni2h5P3VNYa3tgXssYydd9o1inQPyjaTGStIIZGYX8vRN00brwcmq3BPsMRTxcOh0AX4
	y95U8U0QLqDYVZpQ3QFtvRF53njcYytTNrtLC8z6lH/fC4N+JLGNBVNJuHGl9xmd8O4TxX0M0sn
	TYtk0kRQFpeZyjIh0pxyoVM9rPpF/AHURFyXCGmjU58A==
X-Gm-Gg: AZFdTZcjYWymLIQwxjWSmAYG9NOXDcch2n4GjH60ilydr0e7MMwPFcYU4qscyDOOU08
	WDY+vZ8+G8WK08hf7ibo6XOQF8xoz0G9e+bIkp+mwNrQt9os8VUq9Yo04jNy5VnhCfXILwWNhqd
	IU0QWH8MzncCu2NafYWSdjyNnvIb8BusIdqVRzHTYalT2LhZz5Ti3toH7piA==
X-Received: by 2002:a17:90b:1c02:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b86f857ca4mr6849740a91.62.1796925655156;
        Thu, 10 Dec 2026 10:00:55 -0800 (PST)
X-Received: by 2002:a17:90b:1c02:b0:3b4:d4a3:3639 with SMTP id
 98e67ed59e1d1-3b86f857ca4mr6849675a91.62.1796925654150; Thu, 10 Dec 2026
 10:00:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126164058.2373605-4-ivitro@gmail.com>
In-Reply-To: <20261126164058.2373605-4-ivitro@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:40 +0100
X-Gm-Features: Aa3M54qLf067bpV05BHirxb1aHq5JRwOSHL0H5uvmiRanN31hfVGP7M2jvOVJTw
Message-ID: <CAPx+jO8trn3vjCUfkWnzFo5vA8m011YQMrBd8WpcAUX6-VM4fQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pmdomain: imx: fix suspend/resume order of the
 blk-ctrl virtual devices
To: Vitor Soares <ivitro@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Vitor Soares <vitor.soares@toradex.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, Lucas Stach <l.stach@pengutronix.de>,
        Advait Dhamorikar <advaitd@mechasystems.com>,
        Marek Vasut <marex@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
        Adam Ford <aford173@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX5XAXoTJb1jND
 FB/NqedxXMQMhXUEVAOT8fwa++wEnadnEgMEXP3W87v6lgacw86yq7N3QkT/oNb2miVWMYmITWb
 VsqkTKP7FTpBXU6Ei4Lb+QwwuwNiu/IMJFwcGk739PSigaSRdIZS0A7PGhVHYwKt81QrIjAPFeY
 4fAZqaK31IfgoLE5f9YpBJsC2lnVHiZJoGPLuvGnu94hVZuz1XJfqwsDO3gRNbgoOd6xcLW5yVM
 AisvDAbOK72SglM6KgeuKcpjUIBk7KQcGSqESauJYZE4hdnzA8cwxqFKl+Tlr/BfWjGTBngjdM4
 QEjHo7vHj0rb+3k8AOnJf6X9przy7uehVzZ9ZO0v2V8ZI4DWjGURdvBEsMPI1l97IunOCpGyv0L
 6h8Dp51nFEh4+FF89d/g4R6Pjhokj1r8DniHr8Fg/tlo8Qw92Kd5f4B42xJ7O5bkw+YG6Vrc7fL
 zyd1Q2VC0P3BUAESp3Q==
X-Proofpoint-ORIG-GUID: Ruz_Oi02vEB98tfNnb6HBEHBzp68AuAZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX9Kst4qp40ERA
 NXUJy214/q2YFpIm2pBPDadyqNCcGfAWQgah+K+b533I4OQ+bT8gH6EcsE2ndgTzq/WT2SzppwZ
 bREht2T9YUyiuxPAGnys9osajxHd3iY=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ae8d8 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=m8ToADvmAAAA:8
 a=5E67qLcY9s8rdVdcnZwA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=kCrBFHLFDAq2jDEeoMj9:22
X-Proofpoint-GUID: Ruz_Oi02vEB98tfNnb6HBEHBzp68AuAZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Thu, Nov 26, 2026 at 5:41=E2=80=AFPM Vitor Soares <ivitro@gmail.com> wro=
te:
>
> From: Vitor Soares <vitor.soares@toradex.com>
>
> The i.MX8M blk-ctrl drivers drive the GPC domains through the virtual
> devices from dev_pm_domain_attach_by_name(). These devices have no
> parent and no device link, so their position in dpm_list relative to the
> blk-ctrl consumers depends on probe order. When a consumer ends up
> before them, the system hangs in the noirq phase.
>
> Patch 1 fixes imx8m-blk-ctrl. It is v1 [2], now also linking the bus
> domain virtual device:
>
> - i.MX8MM, VPU: the codecs resume before the virtual devices and the CPU
>   hangs in genpd_resume_noirq() of 38310000.video-codec. On Verdin
>   iMX8MM this happens on the first suspend to mem.
>
> - i.MX8MP, media: reported by Advait [1], the CPU hangs in
>   genpd_resume_noirq() of 32e40000.csi. His debug prints in
>   imx8m_blk_ctrl_power_on() show the stall at the first BLK_SFT_RSTN
>   read, after pm_runtime_get_sync() on the bus device returned 1.
>
> - i.MX8MP, VPU: a normal boot works only because the Hantro codecs defer
>   their probe until the blk-ctrl is bound (the blk-ctrl waits for the
>   imx8mp interconnect module), and the deferred retry moves them to the
>   end of dpm_list. Loading hantro-vpu after the blk-ctrl has probed
>   reproduces the hang on resume.
>
> Patch 2 does the same for imx8mp-blk-ctrl (HSIO and HDMI) and is new in
> v2:
>
> - i.MX8MP, HSIO: loading phy-fsl-imx8m-pcie after the blk-ctrl has
>   probed puts the PCIe PHY before the virtual devices. On suspend the
>   HSIO bus domain is powered off first, and genpd_suspend_noirq() of
>   32f00000.pcie-phy never returns. With the module loaded at boot, the
>   PHY defers, ends up after the virtual devices, and suspend works.
>
> On Ulf's question in v1 [3]: the GPC domains cannot be genpd parents of
> the blk-ctrl domains, because their power-up is interleaved with the
> blk-ctrl reset and clocks (see 25e252bcf159), so the blk-ctrl drives

Right, but rather than using runtime PM to control the parents, can't
we use the genpd power on/off notifiers to control the sequence of the
reset/clocks? I did have a look at the code a while back and to me it
looked doable, but I may be wrong.

More importantly, the problem with using runtime PM for these kinds of
cases,  is that I think it just works because of luck. For example,
what happens if user space writes a value to the runtime PM's sysfs
control node for the device? I believe that could break the required
sequence, right?

> them with runtime PM on the virtual devices. The consumer drivers only
> see the blk-ctrl domains. Runtime PM is disabled in the noirq phase, so
> ->suspend() keeps the virtual devices runtime active, and the runtime PM
> calls of the blk-ctrl do not fail in the noirq phase, while the genpd
> core powers the GPC domains off and on through the virtual devices. That
> requires the virtual devices to be suspended after and resumed before
> the consumers, which is what this series adds.
>
> Lucas pointed to v1 as the correct fix in the original report [4].
>
> Tested on top of ulfh/linux-pm fixes:
> - Verdin iMX8MM: 20/20 suspend-to-mem cycles. Without the series, the
>   first suspend hangs and the watchdog resets the board.
> - Verdin iMX8MP, hantro-vpu and phy-fsl-imx8m-pcie loaded after boot:
>   20/20 cycles. Without the series, the board hangs.
>
> [1] https://lore.kernel.org/all/CAAPs2HTo=3D4+AEw1+vcU6c9vt_O2BfF+gv3FFvx=
9G3KLLzCOsHw@mail.gmail.com/
> [2] https://lore.kernel.org/all/20240418155151.355133-1-ivitro@gmail.com/
> [3] https://lore.kernel.org/all/CAPDyKFr9Vzgm2C6Z57Bg5mUQxg5LK6goN2og3+RC=
3BkTZjiqJw@mail.gmail.com/
> [4] https://lore.kernel.org/all/8636fb8d9809aaafbd8274ec0dbfc250e1113c73.=
camel@pengutronix.de/
>
> Vitor Soares (2):
>   pmdomain: imx8m-blk-ctrl: fix suspend/resume order
>   pmdomain: imx8mp-blk-ctrl: fix suspend/resume order
>
>  drivers/pmdomain/imx/imx8m-blk-ctrl.c  | 29 ++++++++++++++++++++++++--
>  drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 29 ++++++++++++++++++++++++--
>  2 files changed, 54 insertions(+), 4 deletions(-)
>
>
> base-commit: 458777762756acfc7d2c20067cca6cc817cc8dec
> --
> 2.53.0
>

The above said, I still think the series makes sense, at least as an
intermediate step.

Due to conflicts with queued changes for
drivers/pmdomain/imx/imx8m-blk-ctrl.c, I only applied patch2 for
fixes.

Please rebase patch1 on my next branch and send a new version. Sorry,
but it's too late to manage patch as fix, so it will need manual
backports to stable kernels it seems.

Kind regards
Uffe
