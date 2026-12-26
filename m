Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265394;
	b=o0G4Hcx7NADf7LRu8WZi4CbPZ+bp1EIC3Fobhz01x+6coWHTCuPMpAdNUV7VtV+nOFj/
	 Dc9H3qR2GeWFdbdOny3pu4s6PUFO5sfyWasHFzLisLQvNaMgfBx+utVwNR4naklxE9PGN
	 slilFyRHzj4kXq5sCNLzZHjZQFRePiPFkVllLbgeDECSuXKtvSkXK1g+ohjTxYZa24QUd
	 3/3sRZ1WuQCzeGC6nl6w+kR28ACRwEPm4UJcR+PQhYaC92+QK/enClhBKNj5eEuMmMlDK
	 oblWHl6deEJpy1jG7g720fzQ35urcCfVZrEhr/PXlg8+Xx1ZfYYsXVQjtTXNZq5Xo9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d0ebNYI1S+I58V2Ll1HWpdGZM+5fOW8Lu1PBCGntosM=;
	b=Ld0U97qTzK6K6Kn/895Jx9EqhHOToOoqxnp9d9OZ0rXj3M1GWG0FLs1W6iaX7KnLtkPw
	 maAwjYQYN0iua81UE2dluujCweIWNOg4fbiyylo95ssBBAiI7z6C3eRbux9tFQZW5j7Qa
	 Fek/j2RlNK1YtRGF4hZZE1iY/i2IGfpSmlMRJz6AMQp6HD0SMeCuE3iJ/xxdp4RlpccA3
	 xw3ZPss1VlolYQKjQ6MG1vZoCDsdygVf+DcWauhrQ9UqP/umJ2yoA7CBenEbjUvMOYfBR
	 aVCwYVpUTEGBOJ8TYFxqlqTAlnJQNi1N4OXbHaCdsPqmdi+I2V73IzkxO/tjvevWfcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TIN1+OpU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjMRBPko;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86287606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86287606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TIN1+OpU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjMRBPko
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ3b8mt1978203
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:09:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=d0ebNYI1S+I58V2Ll1HWpdGZM+5fOW8Lu1P
	BCGntosM=; b=TIN1+OpU0mifo32F2oulIfNL5Uip6/1LTG4tQr3o08Kp3JOt9US
	lpwnZ5SN1RKEwSQ9JuLCxs2mXYFO78MJno2KrcANCtIXpLnB0icuKTZqogl85VaS
	cXp98xVRAqPS7lkjvLoUGr+Dp1AObOX/xhoJKQjCPnUv/tCgr9J1V/lBKZgOBgSn
	s5X2QaCTJPMpG/o8v8Xlwnap1WvVrOLShn5p0LSyWLwWIilGHFhi4HlhWZhfiV7m
	zEYhcqwokayi6qUDkXQj4TXScl1FgpbD+6vSH6pNZo/qyGAWfangtUNaiT/t4Myh
	830UmXztHAB3ChixuCIBV48QEAxqkGaFFiw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yg7hk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:09:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so2246020a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798265391; x=1798870191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0ebNYI1S+I58V2Ll1HWpdGZM+5fOW8Lu1PBCGntosM=;
        b=cjMRBPkoLCud2CNKPaSkQk2LTlmNlXWslarI0hU/AWk+d9Kowr3p9hDkVG8G1s448F
         ui6sOn1JzWd4524QyC3zTm2Hdum6foAPdp+TfWTN+Vqpu6bqxM2jP3Uhaup4UUXJDfLJ
         NxtOgVStDus8XGqf67J8fVmujW4ESfbrXGxoX13ae6pLbLP4GOp7srgMF3ul9DCNMU//
         22WBOEYIYQTCcheazSXECGXTxGxo1gXWk8lCqs0jT4as4QOn3913xZT691j9ykMsGH4a
         Tz0r3zS4eRgQQDzkNu8NeNya47wjQ3UEZkOXMV7LsS7PuvkMCjOEgpe/9P2wNs+7VaBc
         O4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265391; x=1798870191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0ebNYI1S+I58V2Ll1HWpdGZM+5fOW8Lu1PBCGntosM=;
        b=uXWISSU3OC009mFNNqEeVG1EZqDvSR1IjqECOMGxWIOxpVYT9VojdDSeOt311bafBU
         4DwAi+lZ62p3I42bv3zfw1YP1OkKMnLkWe0vV1moUko1FgWPel6n92EkIbFKfEFxjV7y
         rHFMYy9eKbUZX/cnLVoT96ZZqSGPQCAXi5d9SiLvPHEXTb4B2cgEXGfJZ9NBroF+VVIT
         WRN9lQ3tcaLdzj7FoCRs7416b+cqYaya+6gA8hq4UilvJO68p42nL56EZFsE4Y7sJsb6
         GoK0OpFIF3CsLZTCLB0f/ZXB4uU1N/J0vLzvfsLlON77By5k/siwaz4y1SADKBFUChzy
         VFKA==
X-Forwarded-Encrypted: i=1; AL+hErFDYPDeCnpDoDYZ3HFQcey9TdGJmyVtmAH+6NoB1gc3iRfgeri6uW6k3mvQuHqG5FIbpL7D1R/zjBdhGLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP+P7LQxoH1LesXOSha9siGYkeh7bF5kl/zXIdiDLnDNl8GP1K
	ymq+7Kteo4D/CFMeUt8vSpwlC3IgJ8hFbXOYIJz5hxKjCsuZl5LOI0Lu5reKbzz1abzwA72v3Zk
	S0/5XPJVpEjsAPIAIW4V2u3GJxpsvZAGL0ggPrC5r2N/B7q4/wA6u2DjiiyAdOdvCEMc=
X-Gm-Gg: AZFdTZeQjLZF9wvaLxXfH31nmCutdpCe8BWDaHom/pD7RL6XjJxJ2jA4N1bI4dIDrq9
	Rb5h5aHbvTL3G0Wt8Pdh7ZMI546FV1Fn9HaAT/+uLLvaxImfRmvYepB6ws16S/ikNz+LaTgr8rE
	sfUgH7L6IxXOfzLtmMAxuCgTaDh4FZT75XS7XyfA+jJxiRfRLaDXhjiI3dUyuAdRbpbwMXRtSyv
	p/vmTbxL4oQnZSHZNKFrJj5Z2tbL5lC1vQSsW0kLoELGxzTFHxX9dyBo+Wlsa6TD7UlQAYpFXRO
	7hb1UL9C/AjtnvmQrQSdOCQD6dt3GotV+IvGdAi1B0PzukDcrDlwvsS7lZn2bVQEizEaHCi2pJA
	g7s0ze8oamP1la94UNB/iRJZnlnKlTCR/MNiD/F/Uto0nfTNNze1dzK885S/C4sbRxCchCsJiOg
	G4f5CIIyDzfmtezLhouhH/xMqp9Q1D8fdY6j/4mNo+hYU=
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr11138329a91.0.1798265391221;
        Fri, 25 Dec 2026 22:09:51 -0800 (PST)
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr11138317a91.0.1798265390749;
        Fri, 25 Dec 2026 22:09:50 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm12927693a91.2.2026.12.25.22.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:09:49 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
        Nayeon Kim <nayeoni.kim@samsung.com>, Bean Huo <beanhuo@micron.com>,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] scsi: core: Include scsi_proto.h in scsi_dbg.h
Date: Sat, 26 Dec 2026 14:09:40 +0800
Message-ID: <20261226060940.1490945-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAyNCBTYWx0ZWRfXxLQi4ca/W0Tp
 Vpylelf9SGegfCWTwZssTxi91SOzScqe6IHxhn5hewGaFl+yp6W2Fy/dvdGAng2idg1vC5OeaTk
 a64kh9X/ufiDaBJGFGFcuib57cFoF50=
X-Proofpoint-ORIG-GUID: 8yqnzEoz5eTTa9tPmT6_WmrR5TaRz8Gr
X-Proofpoint-GUID: 8yqnzEoz5eTTa9tPmT6_WmrR5TaRz8Gr
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b2f5a30 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=zJU7c2DFRYlowFXkvxkA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAyNCBTYWx0ZWRfXy0RBLPy8VJF5
 8Zu+xXMbgaNvZDhyHr+uiqS21/IMq5w2R6EscpUp2ANkqmhVWkbghzNQn/UzJKBe6yLLO5P8fte
 r/w9dbyLhVK4NP5REew4oOdl+5Td1g1993RAesT/39U1W0N4FdbytW9FD3jKq/bkcsFTYK1vsnu
 mkS6dtOHfAU87+P8oY0Tl/xib5p9PxnJlNHIZGmDhTMLBXDGBmwAXHFPRvz3HA9YXAoBcf/af2U
 EXJD9oMcIIUA0QJFE+kF41pqcY+FZ1fGCHf1E7K1k2M3B2+zEaeM2DEwrw2yJwS/x6RnILGwGkj
 LOKxZFXWjxAgU81ukHGFtEqhT+kBGcdNLAjRyQ+mc/Qkqbd7ay+usH+N8V12htqPs9uAAHIMN2W
 6V0+pWqDBdLv5MSu1ZrD/L11qEnChWPDPeHgM+tdI5f6Cgnpd/bhmlbWfBdyQ099Y3DDJBLb7Kf
 BrYxHiIwDb7WvWRzzEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260024

When CONFIG_SCSI_CONSTANTS is disabled, scsi_dbg.h provides an inline
scsi_opcode_sa_name() that uses opcodes such as VARIABLE_LENGTH_CMD and
MAINTENANCE_IN, but the header does not include <scsi/scsi_proto.h>,
which defines them. Its users have so far included that header first.

drivers/ufs/core/ufs-rpmb.c now includes scsi_dbg.h before any other
SCSI header, so the build fails with CONFIG_SCSI_CONSTANTS=n:

  ./include/scsi/scsi_dbg.h:34:14: error: 'VARIABLE_LENGTH_CMD' undeclared (first use in this function)

Include <scsi/scsi_proto.h> in scsi_dbg.h.

Fixes: 8bcfd8f64734 ("scsi: ufs: rpmb: Return -EIO instead of SCSI result on failure")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 include/scsi/scsi_dbg.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/scsi/scsi_dbg.h b/include/scsi/scsi_dbg.h
index f21a5e3caca9..8ff47b636820 100644
--- a/include/scsi/scsi_dbg.h
+++ b/include/scsi/scsi_dbg.h
@@ -2,6 +2,8 @@
 #ifndef _SCSI_SCSI_DBG_H
 #define _SCSI_SCSI_DBG_H
 
+#include <scsi/scsi_proto.h>
+
 struct scsi_cmnd;
 struct scsi_device;
 struct scsi_sense_hdr;
-- 
2.47.3

