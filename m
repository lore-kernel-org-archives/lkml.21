Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140117;
	b=D76szAznXVBj6gbCaNzNyg6pozXnpNHRYZeQ71qpRYiCubZrYpA8Fnom1mv0xXJBb2Sn
	 2GEwTrAi8tgKw6qTHgQse7XKTseR+gxRDP5oF8PcexcyxcdcSB+aIIoqFqNOv+TUGFmTx
	 6FwZPV1uqmO10Y46kq5T2QW0lzNKg+H8DUOu3BWxgbZ7aJvxR35RLkpnKLMYLmHL7Rnis
	 SWyYG31P9g3qfz+C/dONABlY12BUTk6d3QALGOpr62jVJWE1E0mrpyL5J0DvoSrdHj1iz
	 BgqIA5PCLmbs3Spcg7myfeOUm2QrwDlDMkJEi48DthEvQHaD9ppivkOp1FYVU7a+zOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140117;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=;
	b=HBLAnTFEMYWM+JFqP4Wd710iWhIYPDyzD9yT7BK1IVL/4W/jI/NTi/gl9naPBGMilZq7
	 2L4BeVGqF6EO3Vv4PpqR+lc808P1B3kjyy2oHrv9GWgoK1EkpL42nx3cH8L1z/zRg/Y1c
	 vS7jQQY3pojnv9bPUkWRS57nx/NTIQs4s4M2IsJVVgf/jXLJnwZTKz1KxDt3t4nFWCokD
	 /gVXmWkOgvuQJB2oPNNzBUui9ytrm/5wEUwVi0mr2EnS60y2BLCbJOom3nToGJFdOnXY2
	 h7BQ2wVMvrCrzRfGh5oxjfC5S9BSN5aUFncNwc1oGQQOxOqmFdG1vlIIRxRHYXE/OOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvhiHATB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LBBu35eg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A29606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A29606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvhiHATB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LBBu35eg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Exb2749872
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=H2zMEJGyN7OPc42NfPomAI
	pgjk0ebl/QY5sUL0GO2XU=; b=hvhiHATBAY+z5Bg/9sHYDnpi+KTKySi+IFsLKp
	4Bg5RbC56+1ncqx0NZ6Zkyp/C3xgxI/0cl2h6sE+BadEHGuxq3UGwFRUUiSrsfly
	ek14uynvgFU+AIUNHJ7Q84a6MK9X+eKWeaHAerbt35pNPTYctGczpX52rIaqV+6B
	uh3vGlZIih0UtooCoDCiA9vN1RDXmjZNhuipBxRoo3g+swP9QuAXX+v0hEDeaSI5
	Nocg638gmqiSSllusFzqRg86gIHJLI4r37qu5dhKvfZR9PkL5ylkUWnncO02Zocs
	N3xaVQuE6/+WUsWL0e6dTyaB3cLkaNowiFiDpQePKq2zN4gQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33h19-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:48:35 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cde9044a96aso8064174a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:48:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140114; cv=none;
        d=google.com; s=arc-20260327;
        b=LDG7dYvNqwLo1ddzjjVW5l1O96LCefVayHXmK8RuAwXGS6cEZ0c+LSBTL/ZAnpCsr5
         wr4kXMVqVL+9rY7tVJAx7/egkmphPxwk+5k0B83wSgj4EwGNeoiow0/RebX87xhBXJnK
         BadpzwcqMc3k/tsJficsyOWSfIkhiy/McidH/N45hkzM99GcorEy8K/xBF0fhNVR4aol
         zW1y1uNqonc2X/jpPaWkfWECrAz2ix7vKw5SQevSteD+QSjkWAnlVe8v37jxlTfFTQ5T
         v2HX6Zn0ngZ5KorC39eBRg3h49ENr4xIkQqJQjw9p3+IlWi+QC01SYwsux4fsItf48MT
         4Rmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=;
        fh=r/bwK7kiekv/BytRWWH3hQMcY24aQJebZczrziyKcBE=;
        b=AmRDa3HEu1KaQvapLQO1F3Qa/WJ00EJAXmXNWivGXV3qiEfPpfUK4JHgjyn5p8OCaN
         TaWI7bnBNNNu7MS+sdM7FsLdAS2/m8R0feSMWVrgPQdYLSehyFbhigx6wa/c3RP7C06a
         oc3JaomDPQResVXxy/7LaWmYRuFqrC/BVT/4YyWyqEf/yr3nb0siCsbT2zzE6wOTmnyA
         6cd8WKxoDP5IiazbAITpn8vpOB/9NkhlMTYzMDLKHtvSBbBOEFakfWSRgJmjFD0wWxPC
         CJtig4CQ3EuHmjFJPP/1dOjsmwZN2KMwhwBEh6588tM5zwZ/TQg8igEX8MnxbSCQAUvf
         /T7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140114; x=1796744914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=;
        b=LBBu35eg5MrXxMGg1mk3vLWpad7IyI8WUoTHp0Luh60WxNxM04SYmXnb51ezF8LUjQ
         MTgiZKo9gpwKQwiPEAD+U2wonLkLl01ckqn5RbX1kk/DGqzIybgVsblYWHe6liajmcQ6
         1+Hi1CCtSopRGZwlAVK9TlWGx4XFNc79R6vxZFanQEFmhcK+MmR3IQ59nvGvjzou2DDN
         Cf5GeGzghr+ExN7L66QNTbnBwCenXtddrL51mBAvV7lKY6A2mxFVBUadC1ujJ+ZSBSbu
         YZh/UPCddghCiAHu5aqvZ6Bm1jBwPgUuRB9APyLCIjTcp9AJcctTbjFUmyQYRlgTku+Y
         MjtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140114; x=1796744914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=;
        b=urAtYGUt3wpOEf37k6rYXEtIQvICRa41QjYEqn/s9e8Fu7kehc0C/6kv6MO+WG7aL7
         LTZvC3CdJVwKpzHoI6z+GI8YETdRziAe+5glfcFNrG3jCff7n+zqxp4c6N73uiCO6RM3
         uIOzmRbsKAOsB+52Elkq0FYJL0K3ZLu5208r/1Kz3Tl7pP8nxVV/OaeLORiNTSBffWm5
         lbSqu3IjKBM9P28tE93CpfJ9s36GljNJUpR4iao3b7lP8V5hTSAfkMeZzjvg7c89GK/c
         RM/OAzw5bsi4DVAqV7S8sD8oX3QIxDooL8j+LrJhIIyfHjHJdsJ2GjCD7DRlCMdZH0MC
         T23Q==
X-Forwarded-Encrypted: i=1; AL+hErETBrpVH7/33U4sQjO91MlWSU5Pi5ZRpXtV4Lk/ajA7dUCS3yQ+L5fd+18VcYRDMG6d9DVqQp6zoGSPs34=@vger.kernel.org
X-Gm-Message-State: APuU4Z9o0XaVYOPG/XgRTVSGbGBDguNzYEN4zMXcbNW9q9M6GgTwnts1
	Gg6qDBn869spJaKXZdLu2/zdfEgw1uK4Z/Iq6YJDhF4/PNsckXsQcR3vZ7WZEnuf+rEbjTPCIuU
	0VWbVpYrvtbBONuGOHUTsemNbPNeqTLWw6H05ss1aKuYpKiRYBRpDzNbKnZM4DNdKoqeXZ1CXZn
	IioZSVT2YnpUa7+igZwahj51jf6kB5WQguKVBn5i4BIQyvpd5xKYFV
X-Gm-Gg: AZFdTZdpCPre/c05JYX8Ata4Xw5R6cgYb7Bt/yZC+uubdVMkbB/VAgf9azF/jTpQGnj
	kBvyyK41rVbD34Vg710tmH1Q79Xp2X4fk2K20oY9JQWpP7KrvrELqBeExEW5zJ0aamS2g2U5+hs
	jXWWSkyc7iVecib7zPM71SGlvbfq+QV62dnQBYePHjktWoVfHopdMXX82OnQ==
X-Received: by 2002:a17:90b:2c86:b0:3b0:a9de:9886 with SMTP id 98e67ed59e1d1-3b41c8d9179mr38015407a91.12.1796140114488;
        Tue, 01 Dec 2026 07:48:34 -0800 (PST)
X-Received: by 2002:a17:90b:2c86:b0:3b0:a9de:9886 with SMTP id
 98e67ed59e1d1-3b41c8d9179mr38015376a91.12.1796140114028; Tue, 01 Dec 2026
 07:48:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:48:22 +0100
X-Gm-Features: Aa3M54pt6bcCSAV1NzWxM2CE03jVA6tpr4NzhpyZUokkX65ADIBvjo5jE78Sk8Y
Message-ID: <CAPx+jO9_jWqFA3nnA++faQQL2Aer1K9QmiTgU-8moZptdDLU2Q@mail.gmail.com>
Subject: [GIT PULL] pmdomain/cpuidle-psci fixes for v7.4-rc6
To: Linus <torvalds@linux-foundation.org>, Linux PM <linux-pm@vger.kernel.org>,
        "open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        "moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: SfZIQmSJlQAiOSuCLY2eXd14ZDbwJKGS
X-Proofpoint-GUID: SfZIQmSJlQAiOSuCLY2eXd14ZDbwJKGS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXw+dPDVqgmlc+
 ibUoDs9MNvge3IcmYX5tj5pQfQLSRZdsfmFx7/jlRZJ0ymPoC2FNvfP0IeBPBM5VG57K4e4E78P
 mLUItGmcGYzFtx4QPU0NS2ZmQZL+xiN2HT0NwMZLRIkIu0AkZFizDKQIXkQOef/1y1OiT0dk7dk
 OxvBkY2fgCf0eTEr13PfvMcReRZQ62MuEvhzyktjnAGRknRkUF5PRLCgd3UW6kSrvQZeCm/koIu
 Xp3pbJBRzrSAs+KWHRVnQfO8SZLMUg8W2IsQ381VakRzin8Pxi9nWywsULdGu+t26KfbeC+OWXP
 B7oalxQaFbMtaMoi8DDaehkpDMRXZR9So6iZOCpHbUykUY3EiXh0sTdZiyB/W3Nqwuv8LwTW9e2
 h6ZVVgPE2bOjG2JJOLiL+HXbJTgqjhacM8/SGI+6dQZdPE96lWfDM+MAMQcSCqK/ithvY6TSXYT
 YRzAuJsjTKgjDpwl2YQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX/9yDMatLN74P
 Dai6zOm7QRyRAWgVo+FeMd/3UIFlCB4JbCUIRkDNQY5/fp0DBPJbWhj45VW16fdsIkAVVNNlxDg
 FDI3jmK2RiiXCuT4InedAWGd6jnnoJ8=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eec53 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=_ShSeisApqc3NCtF-H0A:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

Hi Linus,

Here's a pull-request with some fixes for pmdomain/cpuidle-psci intended fo=
r
v7.4-rc6. Details about the highlights are as usual found in the signed tag=
.

Please pull this in!

Kind regards
Ulf Hansson

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb=
:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git
tags/pmdomain-v7.4-rc2

for you to fetch changes up to 249b101e717607a60904d46101916133997e3ceb:

  pmdomain: samsung: fix device node leak in exynos_pd_probe()
(2026-11-26 14:18:56 +0100)

----------------------------------------------------------------
pmdomain core:
 - Wait for device link removals before dropping genpd->dev
 - Clear states after freeing them
pmdomain providers:
 - Fix some memory leaks and reference countings during probe/remove
 - cpuidle-psci: Skip SET_SUSPEND_MODE when OSI is unsupported
 - mediatek: Fix a couple problems in the probe error path
 - mediatek: Fix silent audio from premature sync_state for mt8183
 - qcom: Don't clamp gfx and gmxc before sync_state for rpmhpd
 - rockchip: Fix a couple problems in the probe error path
 - rockchip: Manage the RK3576 GPU domain supply

----------------------------------------------------------------
Anfernee Cao (1):
      pmdomain: core: clear states after freeing them

Cunhao Lu (1):
      pmdomain: rockchip: Roll back power-on when leaving idle fails

Dario Binacchi (1):
      pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure

Guangshuo Li (1):
      pmdomain: imx: gpc: remove all initialized power domains

Jan Sebastian G=C3=B6tte (1):
      pmdomain: core: Wait for device link removals before dropping genpd->=
dev

Jiaxing Hu (1):
      pmdomain: rockchip: switch off the subdomains of a regulator
domain at probe

Leonard Lausen (1):
      pmdomain: rockchip: Manage the RK3576 GPU domain supply

Nils B=C3=BCchner (2):
      pmdomain: mediatek: Don't power off default-off domains in probe clea=
nup
      pmdomain: mediatek: mt8183: Fix silent audio from premature sync_stat=
e

Oleg Keri (1):
      pmdomain: qcom: rpmhpd: don't clamp gfx and gmxc before sync_state

Patrick Delaunay (1):
      cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported

Ryan Brue (1):
      pmdomain: mediatek: Don't power cycle domains on probe deferral

Yao Zi (1):
      pmdomain: rockchip: Only put clocks that have been successfully obtai=
ned

Yige Jiang (1):
      pmdomain: imx: gpcv2: Take a reference to each PGC node

Yuho Choi (1):
      pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak

Yuwei Chen (1):
      pmdomain: samsung: fix device node leak in exynos_pd_probe()

 drivers/cpuidle/cpuidle-psci-domain.c         | 10 +--
 drivers/pmdomain/core.c                       |  8 ++-
 drivers/pmdomain/imx/gpc.c                    | 28 +++++---
 drivers/pmdomain/imx/gpcv2.c                  |  2 +-
 drivers/pmdomain/imx/imx8m-blk-ctrl.c         |  4 +-
 drivers/pmdomain/mediatek/mt8183-pm-domains.h |  9 +++
 drivers/pmdomain/mediatek/mtk-pm-domains.c    | 70 ++++++++++++-------
 drivers/pmdomain/qcom/rpmhpd.c                |  2 +-
 drivers/pmdomain/renesas/rcar-sysc.c          |  7 +-
 drivers/pmdomain/rockchip/pm-domains.c        | 99 +++++++++++++++++++++++=
+---
 drivers/pmdomain/samsung/exynos-pm-domains.c  |  1 +
 11 files changed, 184 insertions(+), 56 deletions(-)
