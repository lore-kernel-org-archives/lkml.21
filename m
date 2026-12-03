Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281167;
	b=H6fL+OJfwd9i7xlQoCvO2GrNO3NXdvjY17gUEWC7pzU/e9UNKLAHXDWwm81WcG0QQeg3
	 7/5p8XvFnZiXP6T29lhRidXSNzYhJ0zogMSLGSkw9bZkeuiY0+2W+fPTj8ya3ILGN1jmY
	 CjwzQQvFzAyGfBYHUibrj8uTPD7YLuiPaNHhi9f89djnL+PjcIk1Z3IUWtyDFXr6EQPCh
	 lptm1HwPgjh3WRUUqigpzge781XKEYFSiyu0iDo0kDmwed6470B1VC8njz50VstALAZ39
	 zcETrbx4MRDNNEuvgWZGUVDEoRiMEp/IR2sx9DYLoA/y9CPB0qek7zbDVku2q1tRpnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5x8Eb8rLGQ4gmLgdG7ONEUbTLqm1e4b7U1VgKiAP2qk=;
	b=yTHzqcF6THRMONDJlwJGEOAMyq6vTvW34rCCn4Mulx1uehLnBzqKgqxh4CBfeWVAmc4u
	 Y9BePPV1JA0/CdB17jwO+bep6NLDXtxvcuz5y/MKP4VzsvoaAQo2GbA/7cW2Dg0DkPOy9
	 AMMqZ+QxEYxhR/LqOk5vwBSDYUCHwZN6QVlZKskzG1WL+QHZW59I9MG2XztdPyA2rYi0g
	 Se+4YYQzmtTIOL7GuHsAZO8qeuA7rXprP/RsARtH509TGM6Yaj0uwE+pYGhbVl/r0NPwn
	 5B9+9zbs+6MRtNUGdPOb38GZgnWfqajbwrb6SIeIO4HG0Xf22besS4effCa0oXyMuZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NvpWzu/t";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iNsG+vuQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4230606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4230606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NvpWzu/t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iNsG+vuQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kaJG1388678
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 06:59:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5x8Eb8rLGQ4gmLgdG7ONEU
	bTLqm1e4b7U1VgKiAP2qk=; b=NvpWzu/tLzYdqPDTNG6LyC1dwndqkEPKJcadph
	Q7ztkGfQk7XDWQj2G+pEnq5a/cJoPkM9hp+g5Ud48a72+99yTAc0Utf1Tx1iFWyE
	HfLm43YbAeMe9AZl29lgXOuBenIxTA0Wlh3YKft4EolcykrGSZt8HIkkaiXO6MWv
	+p9HaeZEOhLRLs7s04gVUWgPQSbj0RCjjQhuhaZsRqJDVkXBxmAlBAEpLgTJ1vrO
	/2lvmo7RYEBdZZ7tnQ1Hi5gqklw73I1SHTTDzGJ8rNPSnyNuM0lYfHvsTZzAFheK
	Zwlu1M5At7M7D+y/FyFNEaOUx6Ai0TNCWONUE/xB9zkSzdUQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f281f2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:59:26 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so2038479a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281166; x=1796885966; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5x8Eb8rLGQ4gmLgdG7ONEUbTLqm1e4b7U1VgKiAP2qk=;
        b=iNsG+vuQzBBIiLjD4xu2iTsrvkxAjBxmjMnBOOkcH885KB3AeVbhI5qQHyC85cdZs1
         u83EYzkTtxhFX7pVpZC3rhNCVERISnHGLNYcAiB3xLX4kicE4GhQ68fKYJieHs6dWpOQ
         dY2/aMjFL5vWERM5ZJie46GeeR1i1rvhU3P52I4734gTScEDrh/Jw6jLX/MHaJRXcpjw
         j14a8TPkGVbFC2fXVWSUyegjyoQVrDnRosi4UcVDJ7z3ZFg5QNHY8lljWRRpEU40Xyf8
         UXQrmfuks8Jkk/fM7lVuRjK9MEFUBaqikFCjX3sNtVmubC9oWBNLyi6gU+Z8BjVoLdNM
         vg7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281166; x=1796885966;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5x8Eb8rLGQ4gmLgdG7ONEUbTLqm1e4b7U1VgKiAP2qk=;
        b=BFuEJ7YZRw/nqDefP9e/DWsy1iG2pGX7cVkYwo0qOqURffiPDST/G8M/SAhkRlwclm
         cqvEYqEAx/vP8w7Mc7kOKYg/BkNTIRy8GascNnTgFY36Fos65XB1yYbsVfXF+JD0xCov
         WNNIH6mV8TooESlXHMQ1TgxdRlEKPVS/SgFYYUfaFP47eZ29IYnP4VoWXHbvbZwtW+De
         Y+/9EeOv1i64Y/r5V5NW7XacgQhQL42yMRxBqFzx3IKnTiAPDu5nbTtJZjQaG5qXGqAe
         zqTzHU9QyfXb0pL4qyL3S0PMRkvzFfN6dWHaZk7PUlJfBOWF6Mg9+kTMszWoz3+Mns/y
         NXnw==
X-Forwarded-Encrypted: i=1; AL+hErHKKxUQqPbey0oTgcJKvO3f6ziDz4d2mclj739ytYtqqzQE9wPWn5i0UtjnR8rx5CytsaJlBq+bNs2pv2o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PVpzAnvCGXoXuEiWnvgetZgADs/xN0YQvPyl/ZM4GqFeS6Myt
	pLji1C1Hr5kql36KJdYFxkl+eEkVRDElu/NvCg+LJto8w5Esv+p51Lrxc85P1gBjEkBFYFEO12R
	WroGRyJ008Q8iPuH97tr4/LhLhV3+Y8LC5HSwy9g6tNLV13REFCOHwRFDLcLaygQF8ew=
X-Gm-Gg: AZFdTZeYU0So5I8aZFg+EO6Jw2NkN7s6XqrR6TVve1LJWYrtm56CpkHchvFFcDji6Gs
	GjyzvDVFznh/yMVz0io4RSJp6UTtiIH28h3+Kka7fGFR/4dP2jligEbsezhY8TBtYkwf1CCBccl
	Qo0KmPDeu8ffuT2aOjtJ7W8ky/jrjzC3EXJAMtviZX2UudZ1WNkseHbC8S0uQRPv/FgAejWgr/K
	IIQgbacYFQz039O2eBFvAcgrUUo+Ff8HgH7ulnzr/A0lw3WkmWvafLikhWqR4+emb8IzMXZkzzI
	AUidbNV6SjGYFmJ5TFE/n9fpZfdTHfFRMgriwYlEwghO/881+roOsn8iJc9o3jBUwb32XmDwsM+
	YMthpjK6gVKwxRdE2kS+gDh88yA0JxqFwMmejWQpnWUEkhVdO2cvWVwFRhpJXkhmq5PDFP52Zik
	91kXqMlf8=
X-Received: by 2002:a17:90a:d2cf:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b41c8fed4bmr39798687a91.31.1796281165465;
        Wed, 02 Dec 2026 22:59:25 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b41c8fed4bmr39798672a91.31.1796281164928;
        Wed, 02 Dec 2026 22:59:24 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm2886842a91.7.2026.12.02.22.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:59:24 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: [PATCH v4 0/3] media: qcom: iris: Fix IRQ synchronization during
 power-off
Date: Thu, 03 Dec 2026 12:29:04 +0530
Message-Id: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADkTEWsC/3XNTQ7CIBAF4KsY1mJgSn9w5T2MC6CDYqpVRhuN6
 d0FjdGFZUHywuN7D0YYAxJbzh4s4hAo9McU1HzG3M4ct8hDmzIDAZUUQnEfbrwNZGyXnuKZk/H
 Y3bksLfhaQiOEZenzKWJqvuD15p3pavfoLlnLjV2gSx/vr+VB5t5npJ4aGSQXXJW1qrw2Glpc9
 USL89V0rj8cFulieWuAr5bOpAZJa1AWvmocoNcTWvGjgZjUiqyB12UlC62c/aON4/gEMu0v/3E
 BAAA=
X-Change-ID: 20261004-fix-disable-irq-safely-15b2f712800b
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Wangao Wang <wangao.wang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281159; l=2577;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=Lu7eIG02aH5Z6uDk9HEsD3TJrVp47G9GrE9kMjZVONI=;
 b=79MAjAAU/QliBQEGjNJTfHzXicqnAn6SWc5l6CtCv+DH5GDeT7Aq5DVb7qKWLUmW472m1b2j4
 UTuQElQaXysB3CfSyq9M3+EZk0vYWuGkoEAub9lwcwrBEQWeGmbT9J+
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX6xzAMshGKaaE
 TnoClz5WTaAOA12CG1mnE9jYOFQXaim94E5Huzoo7b8z3dxDRTuK57LUIMf1IwJBHNb04+hWv5K
 J+iT14FAvhKswszM/UOPDvTc9rfsqxZH3XhJOOaBPM3Aeu9OXBW/JXpAK+Hp3WK8KOkYJheXv8O
 cyh30Gzxe9KkrNE8f2zDrJdhhGvWIr4sICT+6PeatJbOA6ARQJOYQvqKVPO9pPsHhcBUdlb7/s1
 Xspkeg0I5IqH4zixceVYifCuvsDriwyqDNhyPWwiFfCLcQIHlFfDmLC6/6D6eeclIPPq5yC400x
 KSBNmM9/9AJ0K3l8SPFq04/vRc6ibSvQXJbocsb+G2gugzvCiAJnejCzUHeT0G2LcnLiDKhe8XD
 eeNeReUzGk8AkcTioTtEk4gib2UeoEpf+e6LBLxGYhLGQdKMV5J2veSdkYeRq8JDOTzzNCo+Im4
 vAu4YbEiAWwkbuhhuCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX2RdZa1fT4+HC
 Aqntx+krnA+/7HJAMa1NZutT1fI7hByL9Dbzstwtvjo7sGEEHS+LhwUA+//1VkF8K1A7I26FP0N
 vrljGEiUjZ+RqAVodh33YxJLNO7svlU=
X-Proofpoint-ORIG-GUID: kJZ6Ezvj7qhVvmQeMWdYBLcJGTa17uxo
X-Proofpoint-GUID: kJZ6Ezvj7qhVvmQeMWdYBLcJGTa17uxo
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11134e cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=P87UKV2BOb1Sjn_7k30A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030027

Commit b9c2215bdedc9c ("media: qcom: iris: use disable_irq() during
power-off") changed the VPU power-off sequence to use disable_irq()
instead of disable_irq_nosync(). This was intended to stop a queued
threaded IRQ handler from accessing the hardware after power-off.

However, iris_vpu_power_off() is called with core->lock held, and the
threaded IRQ handler (iris_hfi_isr_handler()) takes this same lock. If
the handler is queued when power-off begins, disable_irq() blocks
waiting for the handler, while the handler blocks waiting for
core->lock. This results in a deadlock.

This series reverts the commit that introduced the deadlock and fixes
the IRQ handling around power-off. It keeps the IRQ disable depth
balanced across power-off and power-on, and makes sure a handler queued
around power-off does not access the registers of powered-off hardware.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v4:
- Masked the watchdog interrupt instead of disabling the IRQ (Bryan)
- Dropped the wdt_irq_disabled and powered flags (Bryan)
- Updated the commit descriptions
- Link to v3: https://patch.msgid.link/20261120-fix-disable-irq-safely-v3-0-82f9561394cb@oss.qualcomm.com

Changes in v3:
- Used IRQF_ONESHOT and dropped the manual IRQ disable/enable (Bryan)
- Avoided the irq_disabling flag, waitqueue and unlock of core->lock during power-off
- Skipped the register access once the hardware is powered off
- Link to v2: https://patch.msgid.link/20261111-fix-disable-irq-safely-v2-0-8e13f68c2ef9@oss.qualcomm.com

Changes in v2:
- Added new patch to handle the irq depth
- Link to v1: https://patch.msgid.link/20261007-fix-disable-irq-safely-v1-0-45746f9a92de@oss.qualcomm.com

---
Vishnu Reddy (3):
      Revert "media: qcom: iris: use disable_irq() during power-off"
      media: qcom: iris: Fix IRQ disable depth imbalance on watchdog interrupt
      media: qcom: iris: Skip register access in IRQ handler after power-off

 drivers/media/platform/qcom/iris/iris_hfi_common.c | 25 +++++++++++++---------
 drivers/media/platform/qcom/iris/iris_hfi_common.h |  1 -
 drivers/media/platform/qcom/iris/iris_probe.c      |  5 +++--
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 13 +++++++++--
 drivers/media/platform/qcom/iris/iris_vpu_common.h |  1 +
 5 files changed, 30 insertions(+), 15 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261004-fix-disable-irq-safely-15b2f712800b

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

