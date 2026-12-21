Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858771;
	b=A+qV9ImRbRybS0XK4lbmkrvMdJEjWuSOJocJNwekD8WVFhNKyjQ+LX3ubuWtexP8yc9V
	 U5E+0IsPPMn53QVPD7xTjqPfE3Q3LWWbV5L7gNjiF4++vi9gvoOXpLYWnGf8ZBvmaGUOC
	 UGUsj0zkS0H9VhtBxZDPs8XkogsQJU2Mk5d051vUaKYf+5l5Pt+nyoZqR08cGQY08lBDg
	 6/FvzuUxaroyZyvAagEKSRzelcUVKk0bXUFQBQQkGCAyahLfbLfQZyuJct8vx/CpI4f9h
	 qSLYQCHcltgTxzfTQsi4pdnebZlUm3PAdlNPuCJCY1SC4V2hJe1zQLfpFGvZt7WrFrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFjefE8qDrE=;
	b=edMYrEodgbVul+b2fg9f0cGSjf3IAdXvl/62NgCwKSlQ7u6UeHB2F0YQXO6aSJSetYpE
	 PCFKW3mfpE/YCESzRvEMJ0rn9hgRAzNfjfS00t/ym0dGQ2un/6dW4eL/P88QiD6zP6HrI
	 YJIKpxTVJdorvwDv71a0Z8uc6tHNn/gpjPpc0t0gvBT87aIGk/5F0rx0qDOBEchWS6Y6H
	 MLQpc4VtpkIadWWfD9yLFzHGiHPzr2ZpyeEOLbDwHm5gSHUQ1GtoTWxWTxykoM9UgTe/M
	 V9V8bAYX1dQ8qILHz8wtAzmFuku4DQxFid/JdegQj3Fz6G2x2AynhpDOtTz30sjGU1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TnXfI0jr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UiMoKWlv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1EA606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1EA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TnXfI0jr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UiMoKWlv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVCcu4068170
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:12:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFj
	efE8qDrE=; b=TnXfI0jr9Y8eGXG3AD+k4fu+43uBCvairtBAW3NzFptkFqB1enj
	iYowtJjx3iFcHJcfzRYyMauFiTTwjJz44mkjj2SWEBtitenCLPa0cDM/1GyvLdfv
	Nk9PCtT4N5TqpUtNlCBmZjHIyS2TGXzfe4HrK50DfaTAWJ/3fqLJEpVFe9CbNkJp
	pgl+6Z5uvy/V7IaHIwMks+40/9LGAhr6DKC8AXOs6NMcEicXWbmhEispAUq6qrrx
	j/ZussXbRvE/a0W1CWCwG6NKVZ9nKsNBbMVe6MghhusN5xH8wDaETo6CITDn71ah
	Q6uwvbxm8i+5xi821/iRU259ZLpWhwhYsng==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6sdq0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:12:49 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1baa3f9aeso3866677e0c.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858768; x=1798463568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFjefE8qDrE=;
        b=UiMoKWlvL7/IriCAHPJdWwIIBnFjIBo2fqM4wsoLo1PvpUgbjd4aEEIfBseTUJcHgh
         UJigOuIBA3cd2Ab2L+lxk3Dn+BFS1ja+nltzQpP7FqguYK6BmW5Bo4Eoo77CZlgFYtOv
         vgql+4T3Yq+uQO+FE4Qb0ifBz4sLRghRZr1QmIhlll2Hp/5ljPLjZBa/AWJM8921AECE
         CaAWWD7SZjYaLkx//fdfMWH0PBZfmqq5L3bny/chZWWfFzbm0wQjf4L3RiP9D9qyeyzk
         /DR/DQMNlhed9WcAtHntVQBeOj0hd6o5wiUZD2QZkd3hvIWmSreLyHxZLIw2bQbbAGTi
         4Fpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858768; x=1798463568;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFjefE8qDrE=;
        b=FxkNzQVfJY4/fNUPB54grx9JJQni6ZWbPY+yftxINYy8DNkTm88dhdHsYh0c7+HULO
         LaEW7r4zloIqf8WoDULBQVfvz/hrDaWxt+yZWblfYZhHoKtvetCDbfCzF5y9t1hlZj12
         k4hcuGZlKIZdMeh6g8JbijsI1NO9xORTZR+zfE0DktwYCuFDbUqZPU4RDPVzUy3Fnbv4
         bb+BMJmO/HCv+EKAmK7dBPfau0VVO2yRvarUPJud1Opeq+WLtfV8QoPPORv2/Df1I3Pr
         U2XmOoJ4RrDkgEDjglCn7ctpvzENTvkanKev2Kk3Id6zyEVN/712gt10a2A5QLiIR+xQ
         HUqg==
X-Forwarded-Encrypted: i=1; AL+hErEYi4Mq8yka9j6+FE5l3Tf0V52UK2aNs9t4OV7YHtwva8z7wGPoR2eW8L7lrRgSATAC6xueSKV25UaLbBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwN0klvj1DU2nJpMyvw6OgzmDUpPKGpLRH0Sdk7lEudSvIePMd
	viLfWT2FaNfXxMzDpgJXxi3KtTF6/0NT591t6j68C54+gqOJKEE5af/QSeMAaKClbg3/mz684ZG
	FqFx5913H7n9yKcEpJeMZfDHU+1l8xEwYXOcUgRfo4oiNFdXDBEXLQ8Vtu4obI42gSj8=
X-Gm-Gg: AZFdTZdAPOZJnKdIm0XjgAm9uNMFvQou1KGX5itOBlZS9o0ZD0r8k/5B/8NsQUX2wAl
	wG5ZV6kPh8M/cJHH0Ls/lDMnDvBIw8X7Cq4QGQt3UvzyilvAlkJBvH7KcjwxJ+Yi9I0yYBJA2Bu
	OiZwXPt+AAu2jtnoo2OxitqiPEanOL7m2QeUWX5T3VvO6UB12qT8lMCD3Gywi4cNtGOMFu0d1qz
	LpWQm235AMC1lR640dWgmkynOMuCHhQxAJv/VB8pp8/lHIgIcLfLel7iIq1pSwliUVHcRriRYXQ
	jJpeALO+8UGzLKD9PlnPgTHGWtBW7zaaCGPrmXftn034JOnW6296FhiljnIh/1G72Af6TAtHOTg
	HfvPcjEMLHHViYIJ6YXnAqoXPiy8gnZLTfFgVZaQks6SjWwyGm55LBPVpXDMpmQy8cUHnBzPcVy
	lTXRytXC/MT+qwTJkTdHrEKG5d/mtv3wgxWmFDfWnOnQ==
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2278856e0c.15.1797858768309;
        Mon, 21 Dec 2026 05:12:48 -0800 (PST)
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2278827e0c.15.1797858767819;
        Mon, 21 Dec 2026 05:12:47 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm170230066b.63.2026.12.21.05.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:12:46 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Linus <torvalds@linux-foundation.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] pmdomain updates for v7.5
Date: Mon, 21 Dec 2026 14:12:44 +0100
Message-ID: <20261221131245.341128-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX9gN4JZ+Q6sQZ
 M+dBmxhpbbKaB7wjDnw0QlNVVzviEKAI5Y+7rvWFAeU33XJUcdPRX5NScuS7FAvK2C6qQYHXDFI
 lEfk4XAovSWdF8zR10KsWQzUCfTF+gw=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b2925d1 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=JvJoRe0hyDdSxZhasKUA:9 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: objTlu_HTIBzsbFJET90tnYmbWer0dUJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX2Hdv+CxNa7U/
 hO/2EtcbXrhF+23Owqd65MtUTlArg/LOCcHooSNPyh7AHZlcrRogjHLNydVFpBvjS4Fw4f+wgW+
 iUZHdh8wAd8tmeVZ7mYtgtvBbf3rWh/JjGoEgbUfX7WBtXg7pxiOfKAPG7qIQ991F6/R4NgM+w3
 z7sje5uh57PLn9ucjtqey3urMiD9KS+FHTEOwAl6jLK3wWmBasva8u4JpRV48ZfmGzAVtnrUgzL
 nOty9CGSPx4bEb505GEEbf/h2SmaszNwdK152ojj+yCiFPrWptXc9WcQtlUubdAbo9NI59QsJzh
 5KMyYBqBjoUoXF3ZUqVwt6fwaU7EhrMNvByqas5UUPjrlsGu8Ac+o39tf7Gsiao3AhDSPtdP78I
 JfkHDvPBTYJgOS+BDpqZssq5GRJnoOYt1/DVhOyBwFBNoadraFL+v+Ki2mR5mjySh3xzfs3W9Aj
 S+wXJDBwNjMCJtmpZig==
X-Proofpoint-GUID: objTlu_HTIBzsbFJET90tnYmbWer0dUJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

Hi Linus,

Here's the pull-request with the pmdomain updates for v7.5. Details about the
highlights are as usual found in the signed tag.

Please note that there are a few changes for the reset subsystem part of this
pull-request as well, due to dependencies to power domain providers. No
conflicts have been reported.

Please pull this in!

Kind regards
Ulf Hansson


The following changes since commit b04f713a9e00297db9f43b9714a3e5f9789d0033:

  pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors (2026-12-14 12:00:21 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.5

for you to fetch changes up to df8979f53af17d5c2e3eaeda8c751cef78ef0f87:

  pmdomain: Pass genpdspec to .attach_dev() callback (2026-12-17 12:33:14 +0100)

----------------------------------------------------------------
pmdomain core:
 - Add tracepoints for domain state changes
 - Improve genpd_get_from_provider() and export it
 - Let the ->attach_dev() callback use the genpdspec

pmdomain providers:
 - Various minor improvements for ->remove(), error paths and to logs
 - amlogic: Fix power up of all SM1 NNA memory for meson-ee-pwrc
 - imx: Fix support for domains powered on by the bootloader for imx8m/gpcv2
 - imx: Fix system suspend/resume order for imx8m
 - mediatek: Add support for MT7629 power domains
 - mediatek: Add support for MT8196 Ethernet power domains
 - qcom: Add support for RPMh power domains for Seca and Halliday
 - qcom: Don't clamp the vote for the NSP rail before sync_state for rpmhpd
 - renesas: Add SCMI remapping support for r8a78000
 - rockchip: Enable support for wakeup sources for RK3568
 - rockchip: Fix power on for RK3576 NPUTOP/VOP power domains
 - spacemit: Add support for power domains for the SpacemiT K1/K3 SoC
 - st: Control DB8500 EPODs from the power domains for ux500

reset core:
 - Add reset_control_get_from_provider_exclusive()

----------------------------------------------------------------
Abel Vesa (1):
      pmdomain: core: Add tracepoints for domain state changes

Arnaud Ferraris (2):
      dt-bindings: power: Add IDs for MediaTek MT8196 Ethernet domains
      pmdomain: mediatek: Add support for MT8196 Ethernet domains

Arun Iyengar (3):
      pmdomain: rockchip: keep the pm_qos regmap error code
      pmdomain: rockchip: use dev_err_probe() in the probe path
      pmdomain: rockchip: report domain errors where they happen

Bartosz Golaszewski (2):
      dt-bindings: power: qcom,rpmpd: document the RPMh power domains for Seca
      pmdomain: qcom: rpmhpd: add RPMh power domains for Seca

Chuanhong Guo (1):
      pmdomain: mediatek: scpsys: add MT7629 support

Coia Prant (1):
      pmdomain: rockchip: mark PD_PIPE as active wakeup on RK3568

Daniel Drake (1):
      pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA memory

Dario Binacchi (3):
      pmdomain: imx: gpcv2: Keep the domains left on by the bootloader
      pmdomain: imx8m-blk-ctrl: Keep the domains left on by the bootloader
      pmdomain: imx8m-blk-ctrl: Hold boot-on domain clocks until sync_state

Dong Aisheng (1):
      pmdomain: imx: scu-pd: Drop unused IMX_SC_R_MLB_0 domain

Geert Uytterhoeven (13):
      pmdomain: Make genpd_get_from_provider() always return on first match
      pmdomain: ti: omap_prm: Use pm_clk_no_clocks()
      pmdomain: ti: omap_prm: Remove dummy generic_pm_domain_data handling
      pmdomain: core: Remove unused generic_pm_domain_data.data
      reset: Extract __reset_control_get_from_provider()
      reset: Add reset_control_get_from_provider_exclusive()
      pmdomain: Make genpd_get_from_provider() return -EPROBE_DEFER
      pmdomain: Make genpd_get_from_provider() public
      pmdomain: renesas: r8a78000: Drop MDLC name comment
      pmdomain: renesas: r8a78000: Replace sentinel by explicit ID map size
      pmdomain: renesas: r8a78000: Shrink IDs to 16 bits
      pmdomain: renesas: r8a78000: Add SCMI remapping support
      pmdomain: Pass genpdspec to .attach_dev() callback

Jiaxing Hu (2):
      pmdomain: rockchip: manage the RK3576 NPU domain supply
      pmdomain: rockchip: settle RK3576 NPUTOP and VOP after power-on

Jingyi Sun (1):
      pmdomain: qcom: cpr: avoid 32-bit overflow in cpr_interpolate()

Julien Stephan (2):
      pmdomain: mediatek: mt8365: fix defines
      pmdomain: mediatek: mt8365: add missing define

Linus Walleij (2):
      pmdomain: st: ux500: Implement more power domains
      pmdomain: st: ux500: Control DB8500 EPODs

Loic Poulain (1):
      cpuidle: psci: Do not log probe deferral as an error

Ronald Claveau (1):
      pmdomain: amlogic: meson-ee-pwrc: power up memories for boot-enabled domains

Shawn Guo (1):
      pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state

Stanislav Aleksandrov (1):
      dt-bindings: power: qcom,rpmpd: document the Halliday RPMh Power Domains

Tian Xuechen (2):
      pmdomain: amlogic: Tear down EE domains and their OF provider
      pmdomain: amlogic: Tear down secure domains and their OF provider

Ulf Hansson (2):
      pmdomain: Merge branch dt into next
      pmdomain: Merge branch fixes into next

Vitor Soares (1):
      pmdomain: imx8m-blk-ctrl: fix suspend/resume order

Yao Zi (1):
      pmdomain: rockchip: Don't log when of_clk_get() fails with -EPROBE_DEFER

Yiwei Lin (1):
      pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage counter leak

Yixun Lan (3):
      dt-bindings: power: spacemit: Add power domain controller IDs
      pmdomain: spacemit: Add power domain driver
      pmdomain: spacemit: Suppress driver bind interface

 .../devicetree/bindings/power/qcom,rpmpd.yaml      |   5 +
 arch/arm/mach-ux500/Kconfig                        |   2 +-
 drivers/clk/davinci/psc.c                          |   3 +-
 drivers/clk/renesas/clk-mstp.c                     |   3 +-
 drivers/clk/renesas/r9a06g032-clocks.c             |   3 +-
 drivers/clk/renesas/renesas-cpg-mssr.c             |   3 +-
 drivers/clk/renesas/rzg2l-cpg.c                    |   4 +-
 drivers/clk/renesas/rzv2h-cpg.c                    |   4 +-
 drivers/cpuidle/cpuidle-psci-domain.c              |   3 +-
 drivers/pmdomain/Kconfig                           |   1 +
 drivers/pmdomain/Makefile                          |   1 +
 drivers/pmdomain/amlogic/meson-ee-pwrc.c           |  37 +-
 drivers/pmdomain/amlogic/meson-secure-pwrc.c       |  36 +-
 drivers/pmdomain/arm/scmi_perf_domain.c            |   3 +-
 drivers/pmdomain/core.c                            |  74 +--
 drivers/pmdomain/imx/gpcv2.c                       |  77 +++-
 drivers/pmdomain/imx/imx8m-blk-ctrl.c              | 191 +++++++-
 drivers/pmdomain/imx/scu-pd.c                      |   1 -
 drivers/pmdomain/mediatek/mt8196-pm-domains.h      |  58 +++
 drivers/pmdomain/mediatek/mt8365-pm-domains.h      |  11 +-
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       |   3 +-
 drivers/pmdomain/mediatek/mtk-scpsys.c             |  14 +
 drivers/pmdomain/qcom/cpr.c                        |   7 +-
 drivers/pmdomain/qcom/rpmhpd.c                     |  26 +-
 drivers/pmdomain/renesas/r8a78000-mdlc.c           | 498 ++++++++++++++++++---
 drivers/pmdomain/rockchip/pm-domains.c             | 178 ++++----
 drivers/pmdomain/spacemit/Kconfig                  |  21 +
 drivers/pmdomain/spacemit/Makefile                 |   1 +
 drivers/pmdomain/spacemit/spacemit-pm-domains.c    | 425 ++++++++++++++++++
 drivers/pmdomain/st/ste-ux500-pm-domain.c          | 269 +++++++++--
 drivers/pmdomain/ti/omap_prm.c                     |  39 +-
 drivers/pmdomain/xilinx/zynqmp-pm-domains.c        |   4 +-
 drivers/reset/core.c                               | 115 +++--
 include/dt-bindings/power/mediatek,mt8196-power.h  |   3 +
 include/dt-bindings/power/spacemit,k1-power.h      |  14 +
 include/dt-bindings/power/spacemit,k3-power.h      |  12 +
 include/linux/clk/renesas.h                        |   7 +-
 include/linux/pm_domain.h                          |  11 +-
 include/linux/reset.h                              |   8 +
 include/linux/soc/mediatek/infracfg.h              |  21 +-
 include/trace/events/genpd.h                       |  85 ++++
 41 files changed, 1933 insertions(+), 348 deletions(-)
 create mode 100644 drivers/pmdomain/spacemit/Kconfig
 create mode 100644 drivers/pmdomain/spacemit/Makefile
 create mode 100644 drivers/pmdomain/spacemit/spacemit-pm-domains.c
 create mode 100644 include/dt-bindings/power/spacemit,k1-power.h
 create mode 100644 include/dt-bindings/power/spacemit,k3-power.h
 create mode 100644 include/trace/events/genpd.h
