Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774232;
	b=cYMOWSq1BrwfCDM77DCAA6L116bLVcDfKC+q5wKbOWMxCvk7/F31n9p/gmbFVdmdcaG/
	 F2S2uq5gbiPxaLl/QWrvTNAFfYDY0J85m0N2NJfROWWcgnP3Ds+MmHqhRwFguwXyizvBL
	 A3oRusD08QOIdmLXkxIucmgrci36qi4B+Fjc01jUVZ107tK161gZGi7QukG2E1hYmqSdz
	 JgUwaZXEZ7dJKLGA6cF5VeQrSbjIubz9y8UJ1SNxmi81wNqc0zx6bSTLvzOIzRm2rVn9A
	 72+4fex8sp3XFgyrDChpSU96bbC8n3TZqK72biAyakvJIr30AN18X2bCXClOMPQZJoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j6by3Ezy66q/FmkyNlp2vIQ/pi5Vx9tpLN2faqeJZ70=;
	b=4SftJomS8tO2u2eaN3t2iBJ4ERV8YPlrAbSgX/xf5P4CD9PcGrGUqt3KZptVrNdIB0Lc
	 Jhg10rWeTNd9gDQ5WlgUwknhP83SXnS+cT1F1P5vapHdW58/LfudngrMMePcwkOm2vIBO
	 iW7isPw4F2zv+n1XsY4+2XhDEs3jNNpAvNtXU2dNLyzmZXwPqfQ44Bx1oK2ff5YJWwuhv
	 nfRKPG2c+bCxR6Ggr2E76bAzld9aeoxLeMYnIyLiZSk2J4aYGjFBuYHhzvfdTs/WTL7DJ
	 oQDwt+VssoGqSy9uxq164NKgpp0cgM75D6pu5xutybOo9VOJZHBPMo8tJA9hSvzEtfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Blu5C12T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QjbBQ0nd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12097606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12097606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Blu5C12T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QjbBQ0nd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9p63f3242117
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:43:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=j6by3Ezy66q/FmkyNlp2vI
	Q/pi5Vx9tpLN2faqeJZ70=; b=Blu5C12Ti9LrjmgR1mFlkBpOGf92N7H7nBj7/E
	iOk8Tz+9p+2/SnZBD3lxex6VmG+cTauubME91MS+TSYN15prX3mRJxUugEvT4WCY
	tdZKx/38+2PkDyNGXS1rkool17YkJKGv+gLnrirLpZrOInXAh7fs3OL+FMra4OxM
	qwQeyrXh1xtzszrnIbKmD1aiMhugywtMcCqpeGIrSyl9BDfxPB8gH519HjF/Py78
	mcb3hxO82s3ScN9BNWA4s+tiSiUP8cbWdNBTIe3QSh1AUK3kA26ap5rXfYic49Zw
	a3sdps5g3l5yMBRJuafMUmcDhTJw4kd4PdkRin8ay70L9owA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj5435sq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:43:51 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b7ed723a6eso44007387b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774230; x=1798379030; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j6by3Ezy66q/FmkyNlp2vIQ/pi5Vx9tpLN2faqeJZ70=;
        b=QjbBQ0ndupix12JlWOMDEjC/jDU0AAWyY87A14i9sQtNYN2PnD9rRT1A7YZPuEiAj7
         YbcU2PyjXaRvt5Dh6ZUNMHDmjjqXhkhDOe+OjlGNzqk6VhtRoksZGvYDsSEZbDP/sp9N
         fx5m4Klqh88cHpNQ7zmIaMp/1yF91+WVcIDL3fHP1fZyeOnvnLPP9rejQOBUKc1wgCV7
         2Tl/viyfbks0E4fQaxraXptmJvpUwOkJgcsQTjJEmBv1h0PJwl0QDLGYryCLSHcsmMIF
         ZDNn3EQz8eO5m7aP9znSy/umTiUFKl08TgWvBklg62sJpzbJjFmCSWOvH6MaYY3sdVJS
         FT4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774230; x=1798379030;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j6by3Ezy66q/FmkyNlp2vIQ/pi5Vx9tpLN2faqeJZ70=;
        b=MZZAZOc4kUZdkfLlTWI9sGf3NUG9KOAF3Bd4+M02COdsj93TbCG5ycGMzDvNfeuKlF
         hLRDD1YFFBAFak+Q2XiJE1SlgOkYusc5XCAJJlKKysF9hVrU3c4wWF8PQkuaOVQvnBJp
         4QzLP5lT/AvbnIiJodOleRnZMtVErqS7t+7BnWxGsWZf/x700AWkibnhn8vGS4dcwT8q
         1PknipPeHqsnXI9j7+1bkpzq8mKo6yeB/CSKXT9mB4jCluFUvJA7qv+R5qmbGwUV429e
         aH5DUD5zC2WCmavVnTdzCOclFNeMcEdecsytivrGYtjHALRqHHVNT1VVOmofLXfe2c45
         PqNw==
X-Forwarded-Encrypted: i=1; AL+hErGpL+Ij6WlmZLoaK6gfm/T+nMEcv23KAUhpzobUSS4h5g5bhIMnX3BXMKKwoWmtXfyzMzSB36Ur6qP4t38=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs9AhRcADfbTVVYkD2p6HaoyjDKm8R0gUvCLqrOriC/FJpobQd
	OyjcWAfBtDK/Y6PPkkwfQeuxEu+9eM1c72KfDJakboFZgRg5GdbnMnpbpAd/WkfeYofMEKu09xm
	bHfEb5KvLWeYPa8yzJZGq3UN5YWBLaDkiBt7lrk2vluMcp9ehBOpZqk1fglDf2wBGhOU=
X-Gm-Gg: AZFdTZczb+q/hb9arpsUzyciSApsUmfwX0Sc7ku0FwL/i16b/wMTjX7czNtfRu+X0EJ
	OObtxEqpQ4pi+pp8F8GVqEg7jZdpv0Zbd3Mu6j9As930crh/rjnbSCLUpIBV4GxaHsnuS9qxKZ/
	+2Il4SgDSS2QgJVwX1t/U7ckvWreFi8IOf7muk+Pvi6pkMwkwjNehPGmAlrn6HD9WkleF6T/08P
	6pCj0+/5gD1sUf2SXGd+Yvqu2qfBLU/UZmjrz4jupwFjyWhL0zjSpxDKziAO6Qz3YOYU4QzOoYA
	PWwyxEW8pOkyQqW1hLS+eEG2cQWMG3muJ+QTVo2rtJb3CvPKCfEPLfcaFNV24mXdpsZcnGESTvd
	7d5CWWAeH0scB3aA8yIXl/SvXa7zr8kSWNEJ32+Z9FVz1U3xgg3z1hRR3sBY/qjxZxb3/EDQlzF
	EM8ZB/5ItWpw4QFN8nRZvE
X-Received: by 2002:a05:690c:88:b0:8b7:f43a:cc59 with SMTP id 00721157ae682-8b8e336bff9mr16396557b3.24.1797774230119;
        Sun, 20 Dec 2026 05:43:50 -0800 (PST)
X-Received: by 2002:a05:690c:88:b0:8b7:f43a:cc59 with SMTP id 00721157ae682-8b8e336bff9mr16396457b3.24.1797774229408;
        Sun, 20 Dec 2026 05:43:49 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8fb6befadsm5274937b3.27.2026.12.20.05.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:43:48 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Subject: [PATCH 0/2] riscv: defconfig: build the ACLINT SSWI driver again
Date: Sun, 20 Dec 2026 08:42:06 -0500
Message-Id: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAC7bJ2sC/yXMQQqEMAxA0atI1hOwRQS9irioMdWIVGkcFcS7W
 2eWb/H/BcpRWKHOLoi8i8oSEswnAxpdGBilTwab29LYvMAoSjs6miVsqHoI+tIW3nTkKuchdWt
 kL+fv2bR/67ebmLZ3BPf9AAohSLB1AAAA
X-Change-ID: 20261204-riscv-aclint-sswi-f624f1bca9af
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2373;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=RH8IGhaS8UXqAACP65C80/pmJcnV7rqKu5c7j8946Ho=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz1220svzY87f535dvdHfUOuvY/7S5xp8TP+Zi70fnnU
 7Hlc/XUOkpZGMS4GGTFFFkOH23J3vrKJ9r3OecPmDmsTCBDGLg4BWAi/5oZGSa8ihLf4e1pnrCw
 Q4Bf9o/Ob66Ay6XVsQJ+Ae97Z8z+F8zIcLZDstbrZOjyJ7+2yt6x4NxzrunblinH1+bl6h/bt6J
 CjgUA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX4RSi0wokOtmO
 uOocM0WYgWyrB3jcp9AS55+WuDlXc9iIuOSydxRijmkTQgNvQCID++0E1YNTkGKHkQ25ta+ZiHC
 t2S4ay36pc55PnNSdHs0guj9+p/E+bJjyJJccq7GDyxM2GPP7pAOV77Q4lLFy+MuaVjK1bqkwff
 ZH9J4XKnNOvUT3RfNL9xddgSLdk8KtEdIRNpjdy1OOMWUM4J2FWv8+nWYuzOj9ght66A1+qaGY/
 yX5Qf2Ccjyb8Sc4gAqcVpYC+DLke1MybNGEWs8uMmhVxv0a9J1iM+dcAFnUE3azYvO0wBzZnMr3
 g59NEr8FdXzrCH+WUAyDiXvXMl2CIKGaaPHsFELqfil9B24cgt2q9X1Fl8sWXBKhEUKE6FaHney
 sOFw/emyGyL8LnLabOV00e8Tx0xqy7FCfB905r3MQtx8sLt98wk3Rir8V1Z5DgCxFtCl16CNWvq
 yE5/uRDtmEXX1qwhAEA==
X-Proofpoint-ORIG-GUID: VI5uEW5aItqLq4kie9iIjTgLzBKJ8Z1Q
X-Proofpoint-GUID: VI5uEW5aItqLq4kie9iIjTgLzBKJ8Z1Q
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b27db97 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gHkkM5gKTUV8O8rn7LoA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX4fMfLM7PBh8g
 j72T5ERhMCthcfUv2v25ikMrr3QYYlg8dYUJWvOwF01qHpnAjYHm3XAMQQVKpEHAvPzYJ3WUTPm
 LMtz/pThc0QSJd2Q3t6rKG0GR21K2Lw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

The RISC-V defconfig has not built the ACLINT SSWI driver since v6.17.
Commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed the option from
THEAD_C900_ACLINT_SSWI to ACLINT_SSWI and kept the old name as a symbol
that selects the new one. The old symbol has no prompt, so Kconfig
discards its value from a config file, and the defconfig entry under
the old name has no effect.

This is the separate series I announced in the defconfig cleanup [1].

Patch 1 makes the old option name a transitional symbol, so that a
configuration with the old name carries over.
Patch 2 lists the option under its current name in the defconfig.

Three platforms have an ACLINT SSWI node in their device tree:

- Sophgo SG2044 and Anlogic DR1V90: today each IPI is an SBI call,
  which traps into the firmware. I don't think this is the expected
  behavior, as a trap into the firmware is less efficient than a write
  to the SSWI device. With this series the SSWI device provides the
  IPIs.

- SpacemiT K3: the IMSIC provides the IPIs, and [2] marks the SSWI node
  as reserved. With [2] the SSWI driver does not probe on K3, so this
  series has no effect on K3.

I have neither an SG2044 nor a DR1V90 board. Chen Wang, Inochi Amaoto,
Conor Dooley, Junhui Liu: could you boot a defconfig kernel with this
series on them? The boot log should have one of

  irq_aclint_sswi: providing IPIs using THEAD ACLINT SSWI  (SG2044)
  irq_aclint_sswi: providing IPIs using ACLINT SSWI        (DR1V90)

and no "riscv: providing IPIs using SBI IPI extension" line.

Based on riscv/for-next.

[1] https://lore.kernel.org/r/20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com
[2] https://lore.kernel.org/r/20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Guodong Xu (2):
      irqchip/aclint-sswi: Make the old Kconfig name a transitional symbol
      riscv: defconfig: enable ACLINT_SSWI

 arch/riscv/configs/defconfig | 2 +-
 drivers/irqchip/Kconfig      | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)
---
base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
change-id: 20261204-riscv-aclint-sswi-f624f1bca9af

Best regards,
--  
Guodong Xu <guodong.xu@oss.qualcomm.com>

