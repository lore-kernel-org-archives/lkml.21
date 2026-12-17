Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509618;
	b=ZZJVFUVDPV8YgioAN6XHgdTYfKdowdMmVSCL40UMpKpA48rZODJv9G4eXDr0Rdmc6zpx
	 QBCfAVEaO9I3f6blbDtfO3Zc3cW7Z0+6gd3hVdGpURfmekJZ5LCXhwVYiE905jKfywsrm
	 vVPXYm3lh8eF+zEU/T+G1BijhcoyopeLU2EIrc2xTq6MxkQsNuwB7i0dMzgBSGUv/6YUy
	 OPdUpVB0GOEZThajaXePZ79apbd3RLLUSkXMikMNGSerBfXXE4WscSUiBbAELHwilwcMZ
	 fJzBTlN9LrE95I76oGJRT8olpZhYc7cCWVJI8SkPNNz8ngyFycYJIgVKFua4ml8Qcuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpfViy5wxvQ=;
	b=yqiRfybJjrODUQ1hHbBGcFeYICfC8vy0jJQH2bHmTXqbTdsgytaCEs+fuK0BVz+Hkney
	 EzDyA9oUovHFWZjBrNcYhHrqClIhRTsNuuCn51xqUIDR1C/nXyukvNl2hEpR7aobYI28k
	 Bh+J3Q7euQoOG0A3ITMUE4gTZQKdWLhx2LA9rqbJfjhvjxt+/LNdlIkTcAMSVr7PJDq42
	 qakTI7qpInJShpCQoXnjljXA5kW3h03gdUO7huaFGhPFREYNbwFQHAQkZT0OJoqj6mALI
	 1NB8RYk60GgCEw2HEck8w8q9lO7W0wy4lRixUodXaXnh8TujaP0teW+5djizDIXiWxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OZXgz4r3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RYoSfJrT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7227E606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7227E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OZXgz4r3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RYoSfJrT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQQmH2912901
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:13:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpf
	Viy5wxvQ=; b=OZXgz4r3GbzJHl+Gk9DMbAX+Rqr3P4zgkgJyn6SWnPOKLpegSOO
	Bov1adnmf2P6UPvXcEYLw3zN8a4QQDofOC++wD4jom6lwcsq6QWCaYLVDVKHHP9o
	CDFWi01kEfitYV+HT1cPKaVTMtvT2jJBAMIuLveQwsrDgteLxf2tNEwrO713KKel
	NjxA9H9KE8NLnd1XHT67m4IGlfWH3YNvI6nE6Cb65S1WGUT3tVf++eV2Pk0WjfiG
	oBW0rCC+T02YrX7Dvx+cQlwibdQ5uln1MrlhMv/QfDAYGjpEeRmdPPMzFqTBRh6N
	bQE9yH7T/B6cBwq76irBj4f0gv+T2peBZew==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxm5xq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:13:37 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923f6e82993so5312666d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797509616; x=1798114416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpfViy5wxvQ=;
        b=RYoSfJrT3U22Otv4m72szOwgosDDinQLk9Dh7YiFTsaEcwnIrffD0kbXyiEM5IoH7L
         BE6hWd/q0pXjB3yhv3NvROE2IXBcesBp+RHLfNkiAw4z637uw0Kx26f+X1hj8W6trF/a
         pPYiaemR+oou2bgkgBQELHrB7ikCnYRlszPkA87jgdF6Ul6sdj4b/W4leeH+b2Pw1wri
         o0IyI7aYccSu8mWUq6TcET9atHbvHoJe0qmYaN0TwV/p55nPJiydaF+yGi/l2XJpT+s+
         b8d7PX2ebKR9fTy2bqIGZy36rYkMDZS0PW+sHHkrR2xLSZO15CM63heNajU2Fjg1+e7N
         LZLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509616; x=1798114416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpfViy5wxvQ=;
        b=jQelaXa/IdQ384hXwn8G82RvHaSZ7TJDH2DZHK75SguL8xb/4ubL7l/aZPJ9zSjITG
         A7PJee+Rsr/I5g/HobPT/g3klHW4xXdX5dGdXzUyANdRpsWbKhfXqSOX/APm94X+0lB1
         0xCvAr4UxZiW+LLm6JFj6SN5aD+aflkPLbT4dJxWwefKxNxNBjVqPU1xnlWaHJHtELu3
         p0CbV2wwallk9+qv8bzmltQ0g2ilboQANLoMTxUBW9HQXsCC7I4MOp4hnCiQj69uRQwm
         Hf5h0TXfbA9Oy0C7kLQd+5dGLhJH3G9NUpEJB3c73bWH0yyRLVRWQllPDYmXATnpqXfd
         8X4g==
X-Forwarded-Encrypted: i=1; AL+hErEYz3IoMqQB1iKBqKqJoErRO5sUE1iJ+P+DII51gAU1yaehO/jl5YR444rPIqhlxezF8QKFen02krG4HNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzzLq8yWBz9eMZ8YYtpk8cnbD6ou4eokVhdCiqX8NAdhn1kWDk
	Jir8s9SaacsVHuiYCHyLq8Ubxtl/pg+rIlPJrKj7Q0WDG/RuiJHZ7j8J9hiQn+EWVqIy8HbSeVp
	1gtCYkURgUbDfArABBLE1//7ZZAnTzi6IUwO5ciDKajqSCnxvYLYk0c7EAEZCEZThNcM=
X-Gm-Gg: AZFdTZf/3fOcJ1VYEMzhglnxouw9jPGmBSJnP5C83G9koz5o7ZZ8e6t0iYq46JCbpjO
	VgOiJBbHWEbO/9L76EDsZdc2um517RolqtkKNn6ia/dX3xCUL+qkAvf/XWCGM6H9FtuMLPnuYev
	fnWmloW2dtVYf8CxaDlSFIPfD191MO/DDzaYqnBSnGPbxZm2EOidfttGIcOglxxhutrRRM5XxyI
	lxdLvCT44VCr8IpM9bH65QPvObUQK41RDwEzo0EUo05QFLra7DS/JcQZjqvHbkwAcVXQcaD/kE0
	P5G4ODKlpQMQXD291rFh5ZSjFMgT0zMOM9L1pwDWyzU6XonYDJCFLrFV+EdbyC8yEjRkfKl8mCp
	FDy0jtMXbVawWLI1Iw+APvqEEfX7nkNeT29w+5ROxaWgkrz2y3TZ1DmakCXXDDbGtNdOuyfF+DM
	onV+QL7OFVgPR0C5LxiEfh89JNVDlJmAxk5H/u6kGB/A==
X-Received: by 2002:a05:620a:a18d:20b0:93e:c12c:f147 with SMTP id af79cd13be357-94f13b33d92mr174698585a.81.1797509616483;
        Thu, 17 Dec 2026 04:13:36 -0800 (PST)
X-Received: by 2002:a05:620a:a18d:20b0:93e:c12c:f147 with SMTP id af79cd13be357-94f13b33d92mr174695785a.81.1797509616012;
        Thu, 17 Dec 2026 04:13:36 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cade60sm168270266b.8.2026.12.17.04.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:13:34 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Linus <torvalds@linux-foundation.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] pmdomain fixes for v7.4-rc8
Date: Thu, 17 Dec 2026 13:13:33 +0100
Message-ID: <20261217121333.193026-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-GUID: pKa3rTpRufKsPfbZzLSyC-m0wdOEAcvw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0OCBTYWx0ZWRfX+O1WWn/TDIKO
 YvOT5loTRIuADWVeLqRRs3n7z0hzPfTCBBemg/hKVnyPiTAFlWAGJKTzTYxmLnBdLLkAy/icKFo
 Nzd4EsEAgBMPwY3mLJ+2eCLuJpDQ7dw=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23d1f1 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=CaKr5iV-ihaJG3ZqxI8A:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0OCBTYWx0ZWRfX1AQHOHwOT1wJ
 Px1axr32yG6TOjhUWssRmRTU6fz1XVQNrynY5lPiuDIaEkGlFnFKeZu9bMY7LByqma/wF55DB4j
 skwmrf8G+qItfL05KxBnpXYqCBjLRXid1oe9wOp7l4ZuHnZSo3rTVfVxX8HVFwOZZQFxmLZZmTr
 Q6plNpA71uUP1nvOop9ANKcglyjFOkNFWD8B+fZS6dgf2X/ew/ggScNaXhuL+dHfmTk71wpKyTA
 gXPH+r4X0vzr6BHSiQNlBcl3+cr6d5arqaQYLPID6GGpMUJiitH1RoRfEyETXacTPdI/Xng3wTn
 mepHu4UA6xpD+8XEt1ludwhTOiHubbdKhrD91kB6ePJ0z+Swd3j5oUepBtYbv5MXcYYuR3uCF4J
 ygK0KDwhcCf/lLbJV/0lry11WKAJIUk48YBqiQCIBCPS83mT9QlQoITFoV1yzYc4REWyysMllQz
 s8HkZEaPOHKrr/BzCHA==
X-Proofpoint-ORIG-GUID: pKa3rTpRufKsPfbZzLSyC-m0wdOEAcvw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170048

Hi Linus,

Here's a pull-request with a couple of pmdomain fixes intended for v7.4-rc8.
Details about the highlights are as usual found in the signed tag.

Please pull this in!

Kind regards
Ulf Hansson


The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.4-rc7

for you to fetch changes up to b04f713a9e00297db9f43b9714a3e5f9789d0033:

  pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors (2026-12-14 12:00:21 +0100)

----------------------------------------------------------------
pmdomain providers:
 - Various fixes for provider drivers to error paths and to ->remove()
 - imx: Fix suspend/resume order for iMX8MP
 - sunxi: Prevent NULL pointer dereference for pck600

----------------------------------------------------------------
Alastair D'Silva (1):
      pmdomain: sunxi: pck600: Initialize pd->pck in probe

Arun Iyengar (1):
      pmdomain: rockchip: remove subdomain links before the domains on error

Jiawen Liu (2):
      pmdomain: imx: gpc: Abort power-on on reset clock failure
      pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors

Tian Xuechen (6):
      pmdomain: starfive: Fix potential stale domains on probe failure
      pmdomain: actions: Fix potential stale domains on probe failure
      pmdomain: samsung: Fix potential stale domain on probe failure
      pmdomain: sunxi: Unregister D1 PPU domains on driver removal
      pmdomain: arm: Unregister SCPI domains on removal
      pmdomain: ti: Unregister TI SCI power domains on removal

Vitor Soares (1):
      pmdomain: imx8mp-blk-ctrl: fix suspend/resume order

 drivers/pmdomain/actions/owl-sps.c           | 14 ++++++++--
 drivers/pmdomain/arm/scpi_pm_domain.c        | 41 ++++++++++++++++++++++------
 drivers/pmdomain/imx/gpc.c                   | 28 +++++++++++++++----
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c       | 29 ++++++++++++++++++--
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c |  5 +++-
 drivers/pmdomain/rockchip/pm-domains.c       | 33 ++++++++++++++++++++++
 drivers/pmdomain/samsung/exynos-pm-domains.c | 17 ++++++++++--
 drivers/pmdomain/starfive/jh71xx-pmu.c       | 13 +++++++--
 drivers/pmdomain/sunxi/sun20i-ppu.c          | 20 ++++++++++++--
 drivers/pmdomain/sunxi/sun55i-pck600.c       |  1 +
 drivers/pmdomain/ti/ti_sci_pm_domains.c      | 22 +++++++++++++--
 11 files changed, 194 insertions(+), 29 deletions(-)
