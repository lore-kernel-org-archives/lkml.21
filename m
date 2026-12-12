Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087317;
	b=sjL7UR9KEgznWbwAsllgpcmSwNd9iEFUgT8y9OLaAuz8koSRB/cfMBRgO0wQ838T5Cfi
	 zAaZG2rnmYzSFO9HHMDNai4uk0VJ4naEzLoX/Qn4RM/PB2jmUu6yGRM2cEKDQ+jDkKAZW
	 y4xl5YUD1oDCfaUnec2PlhAUsMLW4Bbaw3Zw02NtuQDpicYdsoPsEwwBuByN1uX36iMZl
	 sVizjDq7tdF9FJaaZ68Ri61o7gTbTBetquSNgfRWdsklSQ1PM4i/8wxAMh36BUdrqSmjz
	 gj1tlQ6wo4FVBEzXSWOcU0ZYCx3s61gb9uXo3JNfmRTRj+IBQygNcmKLDlSeyI96P3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xv8TG0iUhrJfy4m9MLTXKYIGF+Efv1C/4Tl0tR+daws=;
	b=DRqUG+dym7+eWQgLWhbDOyLc3ksmT6qe3DhjegGxyXwrniJZoyMKmCycXUwUipUSH8fx
	 z3+XGg44l1V2wTWxhQwsLn4k50al3t6ltx60kZrm4XVa+vdEsf2TiPdYpDY5snXGnuWib
	 rwnp/g9aYbbuN9hRDe+tKVZ38RF9Nh8yMaiGteA85qXn6uJv/6q5bLurmxR2nxnM7ubgz
	 oTGsHuuKiNp0yw/QQY/bUOHXJLxB4OwCu9K1555s73U+3ni78ndXHKMXmgH0wgy/XekEu
	 vANe8fsnPO4pzMErduvU+6+zm4R9wm1X+x1vxCOEHr0CJPoQKJD8bGmzRe3ibU/qF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/CLIIZQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6lmaz1b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27389606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27389606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/CLIIZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6lmaz1b
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58TKB1069335
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xv8TG0iUhrJfy4m9MLTXKY
	IGF+Efv1C/4Tl0tR+daws=; b=b/CLIIZQDq77emWw517ZhOLDoPwAnJ5Az+Uzgn
	AEK8NRiog7N4bUnlbyEPUXZJukPgKJWe9drtDtkfZv0mhcnsB6qzhNQUCC3JBW6f
	enw9pCOwmN3VYvGjnuDR0umGsZ1QGOd+XUlfgCpR8DU+liJfZbx5KJxOtoybQLkn
	496nkGOcM+0Tc4q87pWnXkNRX3rNnUpU/3PQ3yZuyO24PluAkad+I6QQVHRev0LN
	0ftOUegv2ClqJrwXZ/VvD6maSOSaC1kKXeRpXwouTAJZEsUHgR7lCgnZ7tao5x8k
	FL6fWkyZGnQQnjZIqfFXQO8HF25KAMmcSjpXl9JhU6h1KUkA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnrwqv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:16 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso1337971b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087315; x=1797692115; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xv8TG0iUhrJfy4m9MLTXKYIGF+Efv1C/4Tl0tR+daws=;
        b=J6lmaz1bGzhnHs+Ovbi/Uft+qHaHdoi3jMV6MKvg0X2TTC3YQr56TslalPx5IGp967
         aRIDI8X0EI0TlmzacqHy4j2tstilSWu/Pa5qJEG5x6qSclEjfiJ+/a71XxI1B+IuGhOM
         hFDR7FuctwcFSLP+vCt+ss1O9R8JUdyiP6ZvCXlFe8hnSE/iQgvi9maf6vSwz9Nky3ZS
         XPzmBwqHPFjkZ+nB+8YrcHSk2PtyQAh7Xsu97Tm1idQ6MpscCx5M7g2EDLi+AlgygY28
         4I6qs2SmEfJKc+6UMHTZXmeXA1EuFdvl4cNl5ZFhTX7tp8vbreapjtOu612m6cg+GlpH
         RcUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087315; x=1797692115;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xv8TG0iUhrJfy4m9MLTXKYIGF+Efv1C/4Tl0tR+daws=;
        b=aAvumVMhneU2olzObFzHr0e8fJIQ5FUOmtaHO8dvDtivxqMIwDjULSRCmVvLbTZ+sc
         NJOLncNBKCIY+RUzM/G6kAEO9RxQC/VgQR5gZJy8EKV4gt7vWbRknmCUJUpRQslN7vBn
         0xmlEDGUxjLQnwLnN/Paq9YHMi8hslOJZhotBFA5O2TGmFRGPmIV+Ix/Jm6VNOrEbnMu
         WPLuDZzmjdmWVJneGQJmp5Y+nPL4Bu8ldDcECwAO8CDTzcEYg/04onMJ44/PCXZq+eel
         stlR1tl3HIOtM5BXeMhssTB5RgF1IOvyDkJfGoYecL5Qi6Xj69N+c/9YkRb0Jju1xStt
         RLfA==
X-Forwarded-Encrypted: i=1; AL+hErEfPr6YBlWwe8AOCxhErO0y+R8A+zsImGPyExlUtPhdYeo2ZXAZBKTqoQ5+VW87qBs0A+cYgOb3TwtAbYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHalxaL46tpCLPk6p/HRQ3x7PkqCAlclyz4sY0KHEb28FN8Jlfb
	dXpwIKiV8GNNxpN+MOGU7IgrQ3qnVqOT7ija5irYySyvcll/RBV+05aFnQ1C+CeEiNw3knF/v3G
	JZtSfBNexpEyEAZdaVBgP0iLgRlxLGEqcnfSNMfFkEwQaJieosKXQ8UH0OO4Bc+pTnkg=
X-Gm-Gg: AZFdTZcanlNNSN0Fchj6bo4rPf1rSM4bQ0TmJDqBiCMd4u8HYgJBXzp1mquVh/jNt9k
	VwjHR/Z+bUVkRrgkffAVDPLRa1JLxCSz7kJxR8jDPzcmfmsiOoUp8N5SX5TnL9x16A2tv4AZvFk
	SMjf8B1OuNQrLZ92940ZhAlL5KtQDj9uWPTXasp71IN6U/GCh+HbdzcmRnSmVe/N5AiceI4LIUk
	CR/5GoG7HKeUG0fMEe3TPn9yLHC/Y/KSEWGxZMBFQ0dQencihTEffwJ8cxBk5W9MpEgTKFbpRmb
	gHQ5IOiqZbdSu+p6qvb6uDZNwaooTuj3sj/sX35a8E19gf8VU0rIYBPLaVW+V066vb6YCeeix9E
	LXcwOWlIRYH4/UcUalPF923cLI0lWTxVsUxEyLrxLdU0fdqwp4w4pC52aagh4ACfKgEm+vyukgt
	NXtg==
X-Received: by 2002:a17:90b:3b4b:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b8e06e309bmr1351416a91.48.1797087315459;
        Sat, 12 Dec 2026 06:55:15 -0800 (PST)
X-Received: by 2002:a17:90b:3b4b:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b8e06e309bmr1351400a91.48.1797087314925;
        Sat, 12 Dec 2026 06:55:14 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:14 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Subject: [PATCH v3 0/3] soundwire: qcom: force runtime suspend across
 system sleep
Date: Sat, 12 Dec 2026 20:25:03 +0530
Message-Id: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEdgHWsC/4XNwQ6CMAwG4FcxO1tCx5joyfcwHiYUWQIMVkQJ4
 d0dnDxovDT9m/brLJi8JRan3Sw8jZata0NI9juRV6a9E9giZCFjqRFRQp+7BvjpgSceKLQ1UQe
 kJCpV6CPlNxFuO0+lfW3u5RpyZXlwftrejLhO/4kjAoLRaLKk1OqQFmfHHPUPU4f1JgpFrPAoP
 7Ak/oVJiEGVOjWZzjJMvmHLsrwBgow40w4BAAA=
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=3224;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=cUUlwMemdRPp64LQuFRAATxkytOZbh8xesq/bT/E9u8=;
 b=hMqqw4FBtmWBoL8KVBeZhTAcIOK3k+AZHunjrXreetIjWPAPb9009Ez/bZfQHMmN10xXw82cc
 MSxBaVI4r3bCFXk+Lf/hXLybmridKzD6Bw6RUsK6IaeU98lOjkXVA9s
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX2FK3IaOxNrZh
 4f8Kul7WdF94BAIi0JpFspxCNyAJALR2IGxN9tbGxO9FSt7+zgRARn1ubUxd5SeAaaJfbXuk44c
 qkpHAsnayc2BGgBkVFcLjMcIeBySJjZvKqbrnn4w658j2Mymyle8JzFpcI6xIbSN0gTZ3SE/Non
 lXbwNngsvqINYuDP+vOhi5eW2tZqGP/DDNiKoBGNEyJU7LeTMdbVO4dw4Du+oTOyd6vRWSSXyfW
 ZL2kBN7a128855UbkwwZCcGddDRhkWe19VsQnVaXuJFNLhppKg9o3IHvyL7gd+PBRoX0LGmLfP4
 mlmW2hCKFx3oeF5s13+JGWfHSyGPpfQmz+7PreGLw/mEXjfsI4vS3/1FYuLnoQ8vZreh8Dr02rA
 8QZkXT/eHZUhU3Ek9Nh1BVzueTwj+er8CNhzOb+yR9QhrSBeALWMuT2jzibzgorfILo/Y1bAjYD
 tYtj5fOc6CeMLH4jr6A==
X-Proofpoint-GUID: 0xCOUI2DhAWf0mYGJS1Uvvwn3DNHgaUm
X-Proofpoint-ORIG-GUID: 0xCOUI2DhAWf0mYGJS1Uvvwn3DNHgaUm
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1d6054 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=aC53tySuYqYypJ-LUGwA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX3HlTdDl8yMvS
 BYOXZX+3mFS0LRkJb97P6BMn2FLIRHj1Abc9xmgUe7DxAj0VDoiHSkv4vj+f4BPt2ko/L05i3E+
 SB8Rr+roLzn2ofE4DtBpNg4Be163Io4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120059

The qcom SoundWire controller only has runtime PM callbacks. When
system suspend starts while the controller is runtime active, it stays
active for the whole suspend, so the bus clock and hclk keep running.
On Glymur CRD this keeps CX and DDR from collapsing in s2idle.

Patch 1 moves the PM ops to the current macros. Patch 2 fixes a wake
IRQ that gets masked during system sleep and then stays masked while
the controller is runtime suspended. Patch 3 forces the controller into
runtime suspend at system suspend, but only when the bus supports clock
stop and no stream is set up. The no clock stop path is not changed.

Tested on Glymur CRD with next-20261210. The WSA884x speakers are on
two controllers, and swr2 and swr1 are a multi-master primary and
dependent:
- s2idle entered within the autosuspend delay after playback: the
  speaker controllers stop the bus clock and gate hclk, and playback
  works after resume.
- s2idle entered during playback: the speaker controllers are left
  running, and playback works after resume.
- s2idle entered with the speaker controllers runtime suspended: no
  change.
- In each case the primary is forced into runtime suspend and the
  dependent follows it. On resume the dependent comes back first, and
  both runtime suspend again afterwards.

Patch 2 is not tested, and the problem it fixes was not reproduced, as
the Glymur DT gives no controller a wake IRQ. With swr2's wake IRQ
added for a local test, it never fired: the WCD9378 uses simple clock
stop and does not enable wakes. Sashiko reported the problem in its
review of v2, and the fix was written with Claude, an AI coding
assistant.

---
Changes in v3:
- Add patch 2, unmasking the wake IRQ in system resume when the
  controller is runtime suspended, as a wake during system sleep only
  masks it (Sashiko)
- Rebase on next-20261210. In patch 3, leave the bus checks out for a
  multi-master dependent, which has no bus of its own, and only force it
  into runtime suspend if its primary was
- Link to v2: https://lore.kernel.org/r/20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com

Changes in v2:
- Add a patch moving to the current PM macros (Sashiko)
- Only force runtime suspend when the bus supports clock stop and no
  stream is set up, as the no clock stop resume path and set up
  streams are not re-initialized after a forced suspend (Sashiko)
- Leave a controller that is already runtime suspended alone, instead
  of disabling runtime PM for it early (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261112-qcom-swr-system-sleep-v1-1-a61a83f6475d@oss.qualcomm.com

---
Gopi Chandra Sekhar Reddy Kanala (3):
      soundwire: qcom: use the current PM macros
      soundwire: qcom: unmask a wake IRQ masked during system sleep
      soundwire: qcom: force runtime suspend across system sleep

 drivers/soundwire/qcom.c | 62 ++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 58 insertions(+), 4 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261112-qcom-swr-system-sleep-e42144d69ecb

Best regards,
-- 
Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

