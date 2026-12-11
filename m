Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985168;
	b=y6QZxkudq3B0Xnft3REw197T8OkuvVPn9550+tMzUzIOWm333KtR7z4JACHJS5ROjUbU
	 vUHez0Ft6HhFZuTC3eukKLZ6ZZtfHsDGicnJEB7JEq1COSioQElra7KqNGSVJ6HhuG5b1
	 Nc5EQyZ5AQuNA55NrA2mS/MXyY78g3NDzgvLeF/7j1tgG2uBF0P6xGFEBp+A88vNVvdf8
	 Hi23us176kYznbkBnvJQ0Pn/aCNRhkqH2mP5F7fNBYyZLv44C6yVvI9bIXBqkguO2Amc9
	 Vq+rP0jYdWjz39u1/fmaWAPH2EyxpE9RJ/jUgHnUgkHIrkHhgPxqPXzh4UEdXE/TIZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTOqAaRnjWs=;
	b=Xa4mc+1+7JScz+74PYKSWsTftawMfUrlhwKxGYnFhszXf8rK6zx2TvBWWVfV4hy72Rjj
	 Q0Gd28GHbhkzc7tnCBmIlBm9g1K0SbAsNNuERtClQIcIDkYHCgNkqdIN9nPRFEy2ABwXU
	 QZfMuHTGBjbAf8KsVSV81mpsug155DSnW89uOh6Am8Xu4+tljVIvVSkxRnK44mkIh5jVP
	 Y9TSgTransh1TjKjGABOfCUnL8hkkTqjLYddTI4itGoh7YyXwpY1IhVlPD7Qz/RNJixe0
	 9BieozrC1xPQmr/J6GjtKdecin46Nk5kDbqZIgaxvOuooTajUOaEP1/iUUlfQmo9qOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpljrx3v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlhAP2Mp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CBF606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2CBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpljrx3v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlhAP2Mp
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pNfn3882581
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:32:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTO
	qAaRnjWs=; b=cpljrx3vJ5PyWd1y/nlZ7YYlGRVmHyjEvOYtqe1pju92CRSuJwE
	9s9LEiqk4fjxIaCMUU9h0r0CXxdAHvaF+e3RxJfvXIuis+6YNvDMm7g2mTdRlBWM
	bn4hmHCLBq5UsuQH8skvwjTUxrTXrxPDrO3KX6shS5K9p1a1v0R28JP1p87QjF5v
	hTdmDSE6GM6F4p4E8zmxmQ4qPi9NzwmQV75zdaUcS02DBkpqpQQv2uCgspDkNv8n
	JX5u7T0xzUZeqfYe8VjuSPBzOpRP3G0jpOK6ycXkTru7202DwdrLJERH2PGsCEUe
	LdhMCbE+AwgljVBvpNobfjvUgaLuWBpcuGw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv0x29-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:32:47 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d62b80650so22341901cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985166; x=1797589966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTOqAaRnjWs=;
        b=YlhAP2Mp53i3Jqj1oMGN8JFvGVFTEF6jrGx9l/bawew01VBcnabFKEeoEdn30Vhxz8
         kCinHOMFvgUiKkk9qDvYeGoXLBp7aahAX4gKeE/a1UjIvZNphJRKre5Kv/g1C/NsFH+m
         2ok/gdssq6ZK/pUrSLurQgAGzQldfAvoiuDEJAvoTcHV1KnoPTSXB+Yd1ieuLsAnqsjR
         VYt5exEk93HbY+zvjtNornPxwsSPotE5QDjh4gQ2Pu74dampBrqKt9rBg3PIPXWL/7RN
         7aDgN7Ot4VojosS3TvyMAeQEiUop06FQU6MRTMFJFLI0+MuNFq2iq6trO49xZs7GoMjT
         JA/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985166; x=1797589966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTOqAaRnjWs=;
        b=ORUh453hJbluNYE/5aKILqKQ24+M79+ig+DRmDT70eNxNidXl3NZMUCBfV7iHUzt2M
         ABOOc/f6Sn1fFKNmXtsxxm8dskzfHTJnzQ2tom4nJxwQzbxhXO3lD45GxbxpdJlB+lh/
         2TA7LL1AnQkAcA3PdnyUT8dvTpLtGecjcUWqUdrNr6q632+m0OxVJWZkC95ICPNj31E4
         Spwn2UEG09CiGQIvT2Ac2j71itKxoHuQirNS5QeSBNWVKG+zOLxDEsKw1vUuF3zbjVur
         dV5yQ5vk95pcKdyBY8z3Ul6/pBI0uQFCIisY3wvTcKxK9kWu2IyeZtzb5Dp8MCJHFtSa
         zNtQ==
X-Forwarded-Encrypted: i=1; AL+hErFRoNXDkYl2u4ZjmGebCR0mvV3X1OMajTJYvuegBPKpJCzG1WkE0jaWy7LvkqDpXHL0hPCIYazdcHbCVLM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Hs23heFcZNXOCMkVvj4JreJ1k4J+1kTkrV2+wTMqtFvE622fU
	A6Std/kxu+JPeCrL30YT5qu/ggunsVnpxmI3nmUEWnGUDChTiuAtKly7cxafbLUmWikqYcJZCVq
	YWaSZow8NpY8Uv9kgQ8nV4H2kygDdPrYCE193kDtjTztgM1o+zclWRoUEIbtpVhp2sAruXecZXh
	Y=
X-Gm-Gg: AZFdTZewJ1tULUx6Z0LM2gjV42IdaeAOa+OWHCyw0yrrPufJa9lZ2iKOa+kk9CxEYFl
	WZnA6N2JJgEEKSstFaBmPFNoGBsg2CSXebO0kU2JmIyB//V371aSllQOfclsmLWNKzCwjcKxT1j
	/SjQuxxz5XH7u0zhLWyl6luUDnrn88KTNzC2SY70hBN09WoQtYzt7K81hX19YlYi3cKYDAJpHkT
	GwjUaDSQv4PDFWokqiCUfnmf7UmthIY2NGqiB96ENbmTPsZkkQMIfdMEEn05KR0zfydCoTOEWMn
	Ua8PuxbxTaNXKOiqzTMbs6BTBWeI1w4THqW3TuS3s5030aKTyafVOzPc1Nabx4W9NX4vZlLc75w
	PWeQ4pTk7r7PeNJ7Q4WE0pw3374kLrSWQ/50G2JiryTdKWPAwqO+RAll//uJE7soqXE8Rr7F7EB
	+YyI8ci3QEpA==
X-Received: by 2002:ac8:598f:0:b0:55e:29cf:65b8 with SMTP id d75a77b69052e-55e99144fcfmr39296851cf.58.1796985166014;
        Fri, 11 Dec 2026 02:32:46 -0800 (PST)
X-Received: by 2002:ac8:598f:0:b0:55e:29cf:65b8 with SMTP id d75a77b69052e-55e99144fcfmr39296441cf.58.1796985165300;
        Fri, 11 Dec 2026 02:32:45 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243caccsm4312275f8f.35.2026.12.11.02.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:32:44 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: imx@lists.linux.dev, NXP Linux Team <linux-imx@nxp.com>,
        linux-clk@vger.kernel.org,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] clk: imx: Updates for v7.5
Date: Fri, 11 Dec 2026 12:32:38 +0200
Message-ID: <20261211103238.1888385-1-abel.vesa@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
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
X-Proofpoint-GUID: njEaokPJFvT-61IEegRz5dpW7YoCUMBT
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bd14f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=Cb2_Q8YfTQsDjjc_npEA:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXxsWugKIBoEOZ
 pJQ3/qW9FK23T3ie7y8Isr3oAmJsX7SvdKm9lFLek3Xf13xnxJBV4FTOvxJnn0XsTE81EZwPfwS
 /JlRmnHFQqFZclZJ8FlzhgavJThUoL8cUVZVH7xhaH0eT8r21gOiKegVBgk2dw1ef6rObkK+z4O
 F6jCO1flhxmBFosVJ1nJ4TvEQAPxA0kAuni7jQ5wDKMu+WlS2x1Tki2huXapYefo/e2vR0BICzr
 O40hop6MqsEHMGrd60SSyCEpEg3pSOGzNVrjRjNQh8V0NgbM61hapOt2BoxfoiqpXsw+iQNR3R+
 6DOel9qJWFbjh1FcZqQEy1uXLeS5k3yp8ZRLJ6BYioo7TfgxGjSYkr5keT1p8VonbtPLSoemCOl
 3oqrSyYtMnnQLMm80i6joiXTOKH6NOjs0GtR4egF+Hdu2S3L5+Z9AddJ45s3aaCp7LP2rpbMUwJ
 b72G+VqQV0X9xven4Uw==
X-Proofpoint-ORIG-GUID: njEaokPJFvT-61IEegRz5dpW7YoCUMBT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXwMQJKe9ZTkRQ
 4VcBWtlg6QHO0BGJf5Sbt/j5lBdQWDj4a9VTQGhEppG5vUC4l+2bcdCkvObRsQnoVRQAfEfYy9G
 YKQAR5nYe40vWsPG1f7yA0VFq7uGWks=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110041

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/abelvesa/linux.git/ tags/clk-imx-7.5

for you to fetch changes up to ef22a96a4d7de7d67e91a766f1b47b40f25b1f57:

  clk: imx: imx8ulp: select REGMAP_MMIO (2026-12-05 23:58:51 +0200)

----------------------------------------------------------------
i.MX clock changes for 7.5

- Harden the i.MX8QXP LPCG clock-indices parsing: reject duplicate
  indices, prevent a stack overflow when too many indices are given,
  and return an error if the parent names cannot be read.
- Fix a potential integer overflow in the PLL14xx rate calculation.
- Select REGMAP_MMIO for the i.MX8ULP clock driver.

----------------------------------------------------------------
Abel Vesa (3):
      clk: imx: imx8qxp-lpcg: Reject duplicate clock indices
      clk: imx: imx8qxp-lpcg: Fix stack overflow with too many clock indices
      clk: imx: imx8qxp-lpcg: Return an error if the parent names cannot be read

Florin Pavelescu (1):
      clk: imx: pll14xx: Fix potential integer overflow

Pengpeng Hou (1):
      clk: imx: imx8ulp: select REGMAP_MMIO

 drivers/clk/imx/Kconfig            |  1 +
 drivers/clk/imx/clk-imx8qxp-lpcg.c | 20 +++++++++++++++++++-
 drivers/clk/imx/clk-pll14xx.c      |  2 +-
 3 files changed, 21 insertions(+), 2 deletions(-)
