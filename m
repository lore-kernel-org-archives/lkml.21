Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774238;
	b=QMtQ5b1O41FmyHWiXRb4xf7vl+malH2qIt2YFtava0G5hsAdiZtHI/tFLTUQVnMq2BKs
	 VEFc1KLq46xziHM6HEDF8gTZamZt6A+9kD2SJUjXFk6m664SzgHtfUh6JlZUt9oJvc3TD
	 PGjqXo0HgaOF1Rg/j6841DCOT7cogojgunhP1a7ZYvnUh3XOlu4YHqH1UsmWOIaIjIwf8
	 7tp1kAu4KILWzQAFGPayOyCSOvefExpfRWxBsdLRDzp+hUE9WjQ3OQiZSht0a/j1oAkby
	 58cvYqbTEaBDS/0556YNjMPfYkBSZJjghN6Gh8Ti8MJ1hE/u3PSd4JlODFr/Fbqcbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=;
	b=sDbalERpooJ3jIXvp+fWGUQwkKFlOWV5m7S+2OMJQp6RktY04wDShFDtv2LhnxYrTi3y
	 i600EJuD2AluwCGDizdOsMVJKdSTIBIoHYFYp9T444Xl/FTRA3PUBvVQHnN+UvJhBbT73
	 aNFiBGKdgucQU6pYH7XEUq910T10OlvsPq/Q5rqRtKsSjz1XS5WllRTNVsw3dKiZ6dd1f
	 PBtGg/0Vzm7SJEeAUqL0q9ZmPYHA/CNkn/wVsPiNkHnyB4id5jLD6iLq4BJgvPpnXSODm
	 29h08AbqmTblVIMKaO8BVq9XN9Mo/KYpclSIbjWG0ZgDorbBiuf2l1+gWqADkVfGcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LFHi3lG5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f0IDgx/5";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD8D606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD8D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LFHi3lG5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f0IDgx/5
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pe9b761611
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:43:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=; b=LFHi3lG5BBdi1jK1
	DUGXCmMZgg9lQpqwSLpaD2+rbIqB5tTILWInFitKMfiRGmxTJqf1adYdQ0ze/Zlx
	Mm1enmg8qyzwvkXcfoE2o5Ssoig5UoMB5PI+q3Y4rwRfBkLqHtZ4W1waKsOJ1+6p
	QTAD/K4M3BFGjZnK7kD9XtbWy1/UbnOyg1v6gKbzuA8S/umMsPhQhyAznVSSeWUc
	iD/TBQqqwz9Uu03ovZmgVhrEw2pnVNUZXx045Xjhcyv9xsGWwmqxJQB8rDy2M+sf
	K3lwAAwbQF0vNVE5Dwz2a5OM3VDvuZOpMSs3aomTKLlUO2wnnwZkpX5VnR14JW4w
	CuRZ8A==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyk6w3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:43:57 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-869553205a7so48397707b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774237; x=1798379037; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=;
        b=f0IDgx/57RfDnvzx5D+MaEN48nobYq+p/nM2J67l9qWYR6kbOiTPl6iX439hHtN3UI
         zectiQSLsAGJKksKwXYDiVf+WtzYJoNu779Vh1VjjcKlztDznAckb2NQaSxcOKCT5rcW
         zB2bTCc5NUnsbNkdZZxhOHXe+VGrs3n3GUKxXMHAQXq1luplJ2uZx9jfDLtZoNUVInfs
         Nj8i4TOxoyXdgXOXqo5usSKmqzGMzLpaMr//kULNzd7BCcLu9oTSkIghf8qxeb6WcE02
         wnCYTAuVv+djQd2lL13Y4fsy5EZue2YSoylCwl08bd1zFKn40EqkYYi4Ad1p79IdyJXX
         7drg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774237; x=1798379037;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jJUHabqsSHrsIGtkYQexfZgHOomNslkGffbRQtTDFA=;
        b=nzk7+Cifu9Qx7oOBrEV5CnyNHbrhgmFcqNViotN/4YQYTOcID2DQByL4OMjaRaRkqP
         0uWiBIkSrd9thhtC88lDdfLnvqCD/Kv1CXndVFereie6LF2qREHQWpYHNfNaHwABUoEh
         nEAqzvLBcCsobuvEbE/Z2DobEBDWmx0dUdo8ZvHNzjzuWzR+NK3BiZrkh+WWb8LoegRd
         hmgvaGrXhqTB1pVzSVk/bLHM5ycYixNOIqXbNedAZwVPmbPAszqUcx/8lEbBkaarHnsi
         dH50vaggofLu4ZCU010HTKmSuSK6+wb/aa+o0RVSH9viMK9pzxSgQ3RpYVOyiPZb+kxv
         aA5Q==
X-Forwarded-Encrypted: i=1; AL+hErFM2MJQ4NwRpt3atmO2mDK+h4mKVUBZSNAY4CJ6aYVBy+5e1tAQdadR3s253KSjrtpJhuP1o3+yk7jTYTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy7fCWQdybsV9rcsfMVRfE7HvANxDhH4/bj9ny/acjiuV4XpJw
	Kdu8rDpHxXtoEt04F8Rt22m29Dotd0LZEUbSFdaRO3qstpJPFQ79MUomwa7tBnXiqg5kWWGDUyb
	ZE0s5QNS4Hg40vXcYc48rujHC029hbXFLEgZ2nTF31o1OMKa5oXQsIoP2YFAThrwjttM=
X-Gm-Gg: AZFdTZdL7G9hHb1Ejd4yjvWVIP1/vriTV9Ft7a/QiyxoRTgIiDLJJTPoJ+PaJrdhqui
	zxUjGg9y++20EXHX338PIKvX/tsZr7bdd24/v+p3ryGlefXXg53xctjkiFDVpAkvzgNxgx+qhO3
	9WGaI1b3ivje6SvVi9Bo3a+2HBuo1AKXW4KdQXafxe2yUJt6CjwSlwf4h78x3YTBDJOMnCsGRug
	fZnycoAdZXxCx6O7wiVegeG4eZs/ziQLRRXsMVkj97WwvY3/2yAOoDcP1q0ZO5WDQwvWXgyNmXz
	d0JH3K8ffA6kDea7hxAA+FrWU//xN/fJWxo63nhToP6ZeagPHDDvC5MVQzZ4eGvcNJcTF3zw7jS
	fzZ6jZg+Q01/i/NjniSjivERzZvgsWCbk+/kIoqcMobIBpwgZ9wwwzWtQ2R1c8zDhUNZXtapxOP
	3wDSqIA6aCLEFX2j1Kgu1U
X-Received: by 2002:a05:690c:e1d2:20b0:873:5c0f:27c with SMTP id 00721157ae682-8b8e4e05547mr10227677b3.38.1797774236361;
        Sun, 20 Dec 2026 05:43:56 -0800 (PST)
X-Received: by 2002:a05:690c:e1d2:20b0:873:5c0f:27c with SMTP id 00721157ae682-8b8e4e05547mr10227487b3.38.1797774235645;
        Sun, 20 Dec 2026 05:43:55 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm13940847b3.22.2026.12.20.05.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:43:55 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 08:42:07 -0500
Subject: [PATCH 1/2] irqchip/aclint-sswi: Make the old Kconfig name a
 transitional symbol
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
Message-Id: <20261220-riscv-aclint-sswi-v1-1-74488c884a39@oss.qualcomm.com>
References: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
In-Reply-To: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>,
        Inochi Amaoto <inochiama@gmail.com>, Conor Dooley <conor@kernel.org>,
        Junhui Liu <junhui.liu@pigmoral.tech>,
        Anup Patel <anup@brainfault.org>
Cc: Radu Rendec <radu@rendec.net>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Guo Ren <guoren@kernel.org>,
        Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
        Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
        linux-riscv@lists.infradead.org, sophgo@lists.linux.dev,
        spacemit@lists.linux.dev, Guodong Xu <guodong.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1801;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=JN94Y46H0yOOF4YVcEwryLLBXsXAWsF0+Q9Vpm18MHs=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz12z3C7Y/n13XNmfOp28/0vNT3i9GsxwWFw4NfCXcuz
 N0kkmfUUcrCIMbFICumyHL4aEv21lc+0b7POX/AzGFlAhnCwMUpABOZsJThnwHzGvaADz5OHpcu
 brT6/726SD+bmT3/ULBc+Zem3zU/lBkZJheLb6phvxHR9nv+dn7ZiycPrO6ZdE6qrfdELSPTHAl
 zFgA=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX4L+6ma+iK1gb
 reS9eGm6na8o5lCVOlVnVkbqs4pFXCrdWhsUOxG73KAkvSODcbAzapxzA/apW9EsKpk0k0CIHPG
 HLhNL9k5mme+VHxKdIUsEQ5Kds9/89I=
X-Proofpoint-GUID: 3OlEHkMyooSA90Be656IhDLO16pvUfOR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX2aI8EFQecFNb
 UUXcHw/5YB7gQJVqxdeBy5M986z+eEOuDRyopy7OMtwXeuelXGpgXUz3j7f2cnIM8w+/+s1EU82
 SPLI8EIEqvwVhUolOADCgwGsWPv7say4ZlZGThtBsarx2+9y4bd+mVPU60iM5tfnN0zfAbrTcdw
 O4LZw+rwXHQo071UvL3PYeBBj2/yi2pqmIgqgjy2XVV95mLZz/6w8ExxCZn2XfJUmeO/LjUUnVq
 uJHCHDHLc7gnTtqFoIgSbW9ESCuMhURKjaDV+EXQMc60reLmOp5dx8UKzCiMsZzvunkMJ8iep7N
 tFhVVuseCG9BAx3FDR2s6gcLoffDiweSeHHJccZ6d+flcdkqIfI+4XcpMJz9MR0cGuJ/qH6cLiu
 43rVi+AljqfKtOmzI51CSSyF9lWY1y6D9AbcoWWQpxhKY+cyif36e4VH7Z/HD4BkHnsfMKyhOtP
 AfOdPz3RTAituj4WFfw==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b27db9d cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=gNcLsWtmOGy9LzOdkx4A:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: 3OlEHkMyooSA90Be656IhDLO16pvUfOR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200040

Commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed
THEAD_C900_ACLINT_SSWI to ACLINT_SSWI and kept the old name as a symbol
that selects the new one. The old symbol has no prompt, so Kconfig
discards its value from a config file, and a configuration with
CONFIG_THEAD_C900_ACLINT_SSWI=y ends up with ACLINT_SSWI disabled.

Mark the old symbol as transitional, so that its value becomes the
default of ACLINT_SSWI.

Fixes: df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize aclint-sswi driver and add MIPS P800 support")
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
PS: the 'transitional' attribute did not exist when the option was
renamed in v6.17. It was added in v6.18, by
commit f9afce4f32e9 ("kconfig: Add transitional symbol attribute for
migration support").
---
 drivers/irqchip/Kconfig | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 136bab41f8011..6620cb7586362 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -681,6 +681,7 @@ config STARFIVE_JHB100_INTC
 
 config ACLINT_SSWI
 	bool "RISC-V ACLINT S-mode IPI Interrupt Controller"
+	default THEAD_C900_ACLINT_SSWI
 	depends on RISCV
 	depends on SMP
 	select IRQ_DOMAIN_HIERARCHY
@@ -693,10 +694,12 @@ config ACLINT_SSWI
 
 	  If you don't know what to do here, say Y.
 
-# Backwards compatibility so oldconfig does not drop it.
 config THEAD_C900_ACLINT_SSWI
 	bool
-	select ACLINT_SSWI
+	transitional
+	help
+	  Transitional config for THEAD_C900_ACLINT_SSWI to ACLINT_SSWI
+	  migration.
 
 config EXYNOS_IRQ_COMBINER
 	bool "Samsung Exynos IRQ combiner support" if COMPILE_TEST

-- 
2.43.0

