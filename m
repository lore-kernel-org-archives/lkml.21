Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769372;
	b=W7NVmJaHo90GqqDIsYt9onlcBHeX+HQi+14fgrS1FfOGT6W1APOkoMbPx2qoSAPYE7N+
	 Q+6U5TsaZVt+tgXaFpgmBdBCedQkYkX4TnJg7H3xn+7E7OHQNqP1L3PdEAz5ShqIi0FcU
	 Vn6e2w8nyKx9Rtx9fI/THEVvK/F+BYmzCZ3C3sjDk0z/42WG+TnWW4LPFq92K+ZICBDeF
	 N/YGc8gKd91UnF9QI50b4M/45rYvDvOVychKx4OfJnY/Op8m/Apt6yYBoJfiZP6aHPfLb
	 u9Fb1LYJH/AceIfgEtnU4VMUAuyI9u+JATx+mF8A11l7JD95aYxKcIR5W80zvuYS0yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+zskbS3jpN2WxYOxekWGcjbdLToZkyyHyp95JEvzRNc=;
	b=CPWC3epBnGm8UctxksDetQWBffQUk7MiQgNDXtL/i3wserGiTB9Rp8Vo+xYywa6wans3
	 Mex2JrZ5QB1gtgVc+eeNloOCvbuwjadZNkSrykeJ4Rkn0Ez4IOw3NJZO+zW2HrCwiKBTJ
	 9EsD++b+OiDV1mK7Bju4DOOmTDinUw5YXmxX68C/kZEH5PhfFAbIsnW+dlSwgeaMgH1Ba
	 Ol97RgTJaESEmuFlXLfIjHNbb9iniU0jizTMY4ZwVczgB+K+C2zxa5njpZR6o+bwlxSEe
	 5SbchJRHSJtEwkyVDQpZXJkW9xI95zE/q3t9daE5e36JcnIfWl6sGKpmTAf46vUM1Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hHPFFlRk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byuJETic;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FF5606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1FF5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hHPFFlRk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byuJETic
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9p03X4179854
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:22:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+zskbS3jpN2WxYOxekWGcj
	bdLToZkyyHyp95JEvzRNc=; b=hHPFFlRkgf0VXdGmpAD3xkhL1P8kFMWl4Bcd1/
	J7xMk/HaptfKc/j0822oxnxBkbLutpyqfNDlqHn+PcF4Vsk/sbp6vu8t/DkjJ/hO
	1eJXTEAmaa9wz/UccdCiJd8ImS6iPed5JXubBUbxeCcj7zFU16A+9Y6ufsuieuAy
	Tn+oA3qawX0AW8BH2vMbpIi8V/Sv3q2ePhqIHu/sJbKZQU+g2sVv4/3jrzuvijN3
	v05GHPRiZAF+N5dzR4gOmtDM0VL0KPckhAM1r73WZaxmJ5UtsuxLJssZDXtD+M0J
	y8LH10qIUUU0SxQjDpIIaaoa61WCwpn9xP/ttxRRpme3adbA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6k61y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:22:50 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so55275985ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797769369; x=1798374169; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+zskbS3jpN2WxYOxekWGcjbdLToZkyyHyp95JEvzRNc=;
        b=byuJETicjwkBdXX7zqQ9QedaEMKRQQjJ84SYTalfYxEMW19S5nq8pzgi/9yNpML6Gz
         IWamLvy87tEFZGcmOofLgXPHa95OgsLZ56marwLDQSIr74JLdLMUpO5tBhwha/tmz2J4
         iyyQycolT1hz3bDlUeMrBPG/lQnlOZe3QbitMls16EP8a3R8jrvJLSyZYQZn41w0vn8T
         eXzyiKGx4IL2xI+3k0iSYTJ1k+sJjLaxJ6UwGGxwQi/DXOIZDKIqYVemkh5jD9euwa5E
         SVDsn6Tt8disU5ghIXQrxjqOyhgVFrDT3FQo9/3/0lOtIzDNU+Sh+rBaa3X/B5JbJTRo
         pvMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769369; x=1798374169;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+zskbS3jpN2WxYOxekWGcjbdLToZkyyHyp95JEvzRNc=;
        b=q3BDwrzjUqnWS1SIEMfqWSgKIyX+rnGTfM/vIVfHPj4XKWlJ5guNG7g5AEZfKP6z17
         EHSBu2wp39XSy6VvFFCiRwkWkm+ZRmmKqk1AoCwMBzUHsPz8dN0UrpOkasE0Mh3VXzJo
         AuGUF52JT01T/i76prPbdwijPjlw6txWTvr5r7A9whmHL5HjHKKl7fB76rBC07pV4RK9
         K/1DfJ1XIzwe9RpbrUzO/0y672myFM39DJ3rd1XscIkNdtGks93tAto0obOnlDU4o9QR
         yW5431KjL8Wqot9y0nAGS4Die/Nh9RYQOponXagxyEHx4HaE82qXs/usfVETQ0r+hpbI
         4eCg==
X-Forwarded-Encrypted: i=1; AL+hErEcq8/ju6cMG4nndIDpebsrPK7bVfoxXxh80jKJT5On4geWDPUR+QXrMwOcwgKpDdCTu/aklcOdDnPP1y0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoW8rIBAlsW9qgHSRG7/6M5wmsI6y6wzpcIVnqo+idkTqt6iQO
	GLXwT3h2KqA37sIpmDrNuMSElH7pqCsWGQw779vUKDCWcTHPIbkRzJ7bZMXuR/p5QNymoZ+yRAI
	k95eMQfq96XsWBLP6GPzD7jtHxbxb2hbpegi9CpJ5UDHtEcQOCkh7zc7bsGreqfLNEf0VGcKyDf
	Dp7CdD
X-Gm-Gg: AZFdTZdnDR8yBeZOc5SkGtO2EL1kd/VlKLKjF4RN0weOaZWdI2NufrqQ99wxYN4ikzH
	pLqsKP1cFRdrJiy0KDWqqyB56Ghge1zcd73Yh2mwwKwSMzDWloka+1HRFknfy45hslsnQpGSurd
	Fse0kEHc4jwslpglPO/UWcBitMavXDS4u7ySy2Obgj6/KTnuRfYOf9tx6WZykV6cDjlRFxXH4ha
	/nWyDp7cuCElZAscfQXPHwpCWwiwOOPPnUTbGuLB/DKjO3phL94N07B4MLZZHrVyHha53cl1klC
	/8WwVFnIOjO3TCCe+hNUW09nLzMFl0ojtz3Z758Z7+qpN+Ow9nSxoYpj2xT2enIPwH8y0611jFC
	KvbCA5tcx7pE1eq9Ya7+XsItbmClFybke83OJ/Aa76oEyCla8tl+OprpC0tyIuYuSp0Of7HXWc6
	Yh5u6qbZbxSVekeSknHFDj
X-Received: by 2002:a17:903:40d2:b0:2f0:3b8b:9145 with SMTP id d9443c01a7336-2f590f09f9bmr30420665ad.55.1797769369198;
        Sun, 20 Dec 2026 04:22:49 -0800 (PST)
X-Received: by 2002:a17:903:40d2:b0:2f0:3b8b:9145 with SMTP id d9443c01a7336-2f590f09f9bmr30420555ad.55.1797769368611;
        Sun, 20 Dec 2026 04:22:48 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm17384065ad.70.2026.12.20.04.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:48 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 07:22:16 -0500
Subject: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI
 nodes as reserved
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
Message-Id: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHfIJ2sC/32NzQ6CMBCEX4X07BJa5M+T72E4FLrIKlDtAmoI7
 27Bu5dJvmRmvkUwOkIWp2ARDmdisoMHdQhE3erhikDGs1CRSqWKjnCPwYwMzC8CQ6yrDgGxME2
 eZRhHqfDLh8OG3vvrpfwxT9UN63G72hot8WjdZ9fOcuv9N8wSJOg8UaaQiVR5c7bM4XPSXW37P
 vQhynVdv03CMC/PAAAA
X-Change-ID: 20261204-k3-dts-sswi-disable-ee9df877e306
To: Yixun Lan <dlan@kernel.org>, Junhui Liu <junhui.liu@pigmoral.tech>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Alexandre Ghiti <alex@ghiti.fr>, Anup Patel <anup@brainfault.org>,
        Inochi Amaoto <inochiama@gmail.com>, devicetree@vger.kernel.org,
        linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org, Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=3605;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=HuzHY6jARUf5A3r+tgIfRXhyYhzTPxXJ/M4e/XXl2f0=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz1E837XawYlidnyCyra9rMdHrNhTXclm9aIlbZWzzii
 k76nvK1o5SFQYyLQVZMkeXw0Zbsra98on2fc/6AmcPKBDKEgYtTACaycC/DXxnHv3sPTnYtZfsk
 sOtnZadQD+fbTzPzW2Pjv5x/EqW17ijDL2Zmp2DdH9k7jbqfOqv/dDd1URc4n72YITvrhPebJOZ
 EXgA=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzNiBTYWx0ZWRfX3tBD8KjQs9g/
 eY6cQ7ROOGuV23E8XJmMOqpGQMih3PSbWhgtwovvNAHdyhG/Hv0uaEPKCHWWt7QZ5/Nmv4hG9Lm
 7Ugr66cIt7bIrMsUk2PcqmcaTJVT3yhtfWAbUFonJ2MHZ9opBFfrvV7EydySk5NrVrxBgPPq07/
 t3aTEtjVBaT38OJv4EZtH7Xxs1JWHp/UuyZAzcN34ER8oJdxPf6BVTs57muau/P0XuS6FjmufxQ
 YZEakctmiO0SR8D5np8hHMoE/Wdy30uvDja1I5r17zmTDUME3MZIGxCKSXT1Zofp2+xziBIhY0D
 Wdcp2NTHaSdCvPhbCsS4AY0d6cO0LzROR7yXYDlt1A/FUFaTVWy74WfWCx0ccey7F7R/pmegNxx
 bRWTN0IQOiZBs31rFSxAPmCZO8gMrWcxbR6Ytqw3h12SIAaumnrqmlOg7Qrht56vPIXjc10pNLV
 fePkFAIF8lC6w6i4S0w==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b27c89a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8
 a=TjYpR6QoLnGEfGSRbukA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: bb4AGkHA6ty0XUxE_8zAdbXez0182U3N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzNiBTYWx0ZWRfX0i1EROs6ydwN
 l0uYH7hF5B/n/1C4a/rbqDW4/u8y585ZEmxclB/vvIopM/GSyBhu/yqs8w+p1bS5uW5KbVLLXhH
 JP/Bz1oDcx2XNzYLDH6tBfUw8PDmeYc=
X-Proofpoint-ORIG-GUID: bb4AGkHA6ty0XUxE_8zAdbXez0182U3N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200036

The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
the ACLINT SSWI or MSWI [1].

In S-mode the kernel uses the one whose node comes first in k3.dtsi.
Today that is the IMSIC, and with the SSWI driver built in
(CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:

[    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
[    0.000000] irq_aclint_sswi: unable to create muxed IPIs
[    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)

With the two nodes swapped the IMSIC fails to initialize instead, and
the devices behind it get no interrupt.

The IMSIC is the IPI device of the ratified AIA specification; the
ACLINT SSWI specification was never ratified [2].

In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
MSWI enabled OpenSBI reports [4]:

  Platform IPI Device         : aia-imsic

Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
device in both modes. The MTIMER node is not changed.

Suggested-by: Yixun Lan <dlan@kernel.org>
Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Anup gave the same advice on Inochi's RFC for a priority among the IPI
devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.

The MSWI part is not tested on my boards: they run the vendor firmware,
which has its own device tree. It relies on Junhui's test [4].

[5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
---
Changes in v2:
- Drop the RFC tag.
- Use status = "reserved" and add a comment (Yixun).
- Mark aclint_mswi as reserved too (Yixun, Junhui).
- Commit message: updated to state that the node order decides which
  device provides the IPIs. In v1 I mentioned an access fault with
  irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
  is gone since v4.0.7 (Junhui).
- Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8cc..93e10c15a6cba 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
 					      <&cpu2_intc 3>, <&cpu3_intc 3>,
 					      <&cpu4_intc 3>, <&cpu5_intc 3>,
 					      <&cpu6_intc 3>, <&cpu7_intc 3>;
+			/* Not used: the M-mode IMSIC provides the IPIs */
+			status = "reserved";
 		};
 
 		aclint_mtimer: timer@f1814000 {
@@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
 					      <&cpu2_intc 1>, <&cpu3_intc 1>,
 					      <&cpu4_intc 1>, <&cpu5_intc 1>,
 					      <&cpu6_intc 1>, <&cpu7_intc 1>;
+			/* Not used: the IMSIC provides the IPIs */
+			status = "reserved";
 		};
 	};
 };

---
base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
change-id: 20261204-k3-dts-sswi-disable-ee9df877e306

Best regards,
--  
Guodong Xu <guodong.xu@oss.qualcomm.com>

