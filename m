Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314270;
	b=bpaFqusW7cgoYjaXNi8fmsEgtQcVapqOz3FH5UF7OxIy2cTeQUzBwtagPeG7B+TPg1YS
	 N94Oxj1kK5m2Bwi3YreWdS9FlAQc+BwF+JIfv+W1q8aq5jMTfT8iRckvH7FaTUUTu1wuE
	 A9ZDKyFDCzFXpzmAEnX683h782ESrobZZmfLiHREW77m9b7dcTPFs0v6QPaDaf9hQIoht
	 RcAmPtyhuXyHRfj6k5iwy0Copy30Phg1UxlQSncLmaVWA1AQL6O7U3Awn0iI1Kjl2NcVS
	 MpO3TRwoDNqwDypmoXNi2j0ZgyjHfXJT9XF2iF3GX/wUMEuBOLQUCcMu83ErPv2oyYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
	b=qR+iCkXC1IyIx//JJebYwuC8t3C+wJW/+TB/jb8NyX/fRguyeT7B4Vu42OTM1a6fbCQV
	 TAen9tPjIAAjK3MwN38UAM4d+qkSggYVaIa6D6knM2yyB7g/nVlbLs7k1om0XAZ8vwl3o
	 hZpsqhH2lcNgkYPRB9UDEddeanwVbI+HlTW58U+V7WR3/qJIEBwnDzMXiLn1MzKB4o+F8
	 Lu6R3cQ2Pj0IUTdEVerF9MFgnIQT3XDjMhR/DrVO212XDCHJzpF84TSxnKTYkKcMpdOR0
	 Hiywn01eM3nU9DG2oPS+FX6xZNOiL7SQcNjdBuO7Bcyz7pRV2x/lEMchgVe+cnl6l2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWC4Dygp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=II14T2GX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C60606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56C60606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWC4Dygp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=II14T2GX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmNIS1101123
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:11:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4VBGEnrwjZU+Nq62m5Jnuu
	utLPfK5pJRLcvsjsPqkkY=; b=KWC4Dygp/zGXVoryeGbUbRGbmDfSyjOnh+YfPa
	KxiCWeXbsuF/f8BqO9HE0oaYpDsECkET6x3vKPzQUv7/UN2Scyybp97WXS7FHySX
	tCkrk4ShLCPM7+Ud7yEAI04G7/FtC5BxzAeCTuVdZlNmvIxnTlk9Kk2hyRumxMAE
	zsxLlEUIs3HSPUDDeSHEXr3ogN1jJ0FO/14SBV+OOL55u6ITRi+NcHu+UgX3D9xf
	/M4JJ5cYXoSp3NKpdBhpYEX2kAFBCvLHio6PSVFqqA9hHhLk/dWsmKngY0nIlyYc
	D7yowAL7b4dMPgV8CrHho0w5HeWYy8n2Cl0aiQTe4w+8iOow==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqjkpn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:11:08 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a05b68f851so945560b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314268; x=1796919068; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
        b=II14T2GXwkYJDggz9nwDsDvdmWWqXdTDOZKpbA9pXzaq5FCQsZKuytTa2nwjbhgBmq
         YQOxD6fyVQs1Qq5dKEoF32ffPP27HaLVaGUub3oHViPOvF32BKHzZyEanv1AQdpvw4Bv
         BLHBUEcd8JpmxmsU3B1uNgR9a4a/yDnUbxDvVbR31VdTmkxxNH4Lb30GaWOxvXOROsY6
         JepXJPkSBDKb6DDVFLbDGW0LRTI9V+yzdnDQ/Fvxe/i88nI5Xr8DB6GsLx8EzBt7U/o8
         WwAF8RWg9BYOxar05NHAA/nSHOmwwec/VooFN+zQ5UpdgaXi7APkWiB2jIQFskrP7+0F
         uEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314268; x=1796919068;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
        b=FLYsOi+Fh2B0SWGwAMTcux0ZU2f7ktoQUu38ByzXyIadra7sbHBXkvR2X546onsGfe
         pieHdu2+jjP4WGX+dYc0urQBqvsTl7hP70RmSHTKuK+3QuJxjkSwk1ygk0wG1x/qX2Ak
         tdxiSK1AKZk58S20Rkv9jBGoNA68LeFVCRYr8RWUXpfA6FbSk2E5+SbGnLqVX6GoS1sY
         8kE1k1v0frjfH+2x9bgVsGMs41Vcpl4O2jwyOP0wgThItwE9DVDXMsDcjDEJPw+hy0yl
         YGDc/xh5+3Mx/bok9lFAjwNqEfes4jAGhJZJedrSfS993X7dmY4xkA8zMoAueuciFmNB
         Qoyw==
X-Forwarded-Encrypted: i=1; AL+hErFep8OJcYY8xbwJV1BYgOYzap719BbsDvRl2pZDEA5PBWOIabzZJyyJ3Xg8wr+AOAl+/wJb+IrLoxxOShg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pkJc5JcAzIz55kSs+kpVutKyBqG46masrfYVZseCEePFLAjMt
	oPHxFOkuvM2jHmSOJJcQRAv5au/pkzJYSmXJdvU2K0l3IcxKplguyqpZ5gRLuvDz2xV/IriPnw5
	p7rzXVOfWsFDJb++st2ZxeugEM1Ea6fn7miB9MXlAz6Z51Yl6s3CH2RNJ65U2qARzVjo=
X-Gm-Gg: AZFdTZf81AeW9kOusv7TqavbkhFH/rbtHL7gqWJ35IC1Pgd4jMHUKbzUFjtDKMNUSk+
	XagE60D2FHU/2AXHq35lidB+ott/PjMlDVnlxg+iHlV8EmxUJZGdD1gAcHy0L1zWHJu1UwhKzH7
	CWPTgiCR6indN6+jdJoUIejzLuvMb8pa6VwXSOcIu+Hf5YcVgkp9AE7awpc/U2LR3ii/OFBXlEE
	mZb59eByvP2ICNWqe3+7JPFpYGtY6FWtQsUH6OI65yncVMUJxvs1hMBrkRROGY2lGF51gObsikk
	fBhFnNwZDY56WVcTnDOGc74/ePmQ/2GJeejCxR6A4rtNEnlVGuz7g1N2EO+MrP+wzKElL3urqQM
	5J/fdwX1NhkNosQK7HuiYimk62Bni/KiOYW79cZdWWZ4wimo1bI3la1GMn1ZIBgxSPLjAZ/H28s
	B1i0dYeR5Log==
X-Received: by 2002:a05:6a20:2446:b0:408:3e4b:799b with SMTP id adf61e73a8af0-413f7376e56mr2083609637.20.1796314267849;
        Thu, 03 Dec 2026 08:11:07 -0800 (PST)
X-Received: by 2002:a05:6a20:2446:b0:408:3e4b:799b with SMTP id adf61e73a8af0-413f7376e56mr2083575637.20.1796314267341;
        Thu, 03 Dec 2026 08:11:07 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:06 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Subject: [PATCH net-next 0/3] net: wwan: qcom_bam_dmux: Add QMAP support
Date: Thu, 03 Dec 2026 21:40:51 +0530
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIuUEWsC/x3MzQ5FMBBA4VeRWZtEG9ffq4hFMcMsWrRIE/Hum
 rv8Fuc8EMgLBeiyBzzdEmRzCSrPYFqNWwhlTgZd6ErpQuExbRZHY3G2V8TDmh2rpm655rL5MUM
 Kd08s8T/twdGJjuIJw/t+0o1/Pm4AAAA=
X-Change-ID: 20261201-qcom-bam-dmux-qmap-6879f7f485ff
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=1628;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=BD6aIzsmX588R5LcIT5+i7sgty9xhc7ZZ3YJfgxAFRM=;
 b=izA5LxWXTwEx8+qGQXm0sdX5QCNbCPQ/bQipF1QJkNVfQQ1fs1gRlWJTSJpvMY0M5ksHLRd56
 857Jyp5Q74MBTPQ582I0XV46HSoCG21OVkQepLoMFBAMATIGKkyoIdt
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX13kuR9iYj7Op
 qpIAm0ozG7WbriWdhFmfUI1rvTQIcJkktL8EmDIwtH0wwgyrPo9t0B/uUctzlOYzjJZGBguGGbO
 r53MnHW9lpaZ0KSElwvJgxeP0p3GZvoAmxvezallEK0iLrUHv08y8J5EMwIIPnZaUzAwaqJ/AWw
 nRav+gUstNcQ0Pi1iyJ720fAxW+SwaU4wPik0xIggkyP7NI7/sZV0VBabJ3CDy+ZRrwVHqqdF+5
 sIzGBZXe9jReDMsF7/YqPxafGw0mrSfukFJgVjLAUfCQlWaYb5JGzwuJNe2dg4fJWdK4czMjTAK
 /9KsqvpzzUFaWLyD2QLLqhjNGXGgSXWjpY7KAHoGSYP1TcfnDqzr08BCKvRUCanE4zyLaCTGZJH
 NDrkUz1CNlmmt+ClF93lvaLVIG1fKO1/FMz+kZH4abUh+hdIulyBCocdyGeSmuWG303FkUJHb83
 26zdRY+8y+T9Mb1hPdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXz9rjHRbZHj8J
 eSzS2SEL5k6k5Hhk32RevIc2CcO1xV/e5sDSUil+P07u5LOscEMO6zhV9+9QTHJHo2aZr70gUDk
 b8F3IUcBTO1jzNRfxK4gq2Ep8Imu0j4=
X-Proofpoint-GUID: RAFGnQ0xYvpWQQ4ysML6SMjrENRjh4vp
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11949c cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=b1Mqds1u8HVsHpZKM9oA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: RAFGnQ0xYvpWQQ4ysML6SMjrENRjh4vp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

Newer modem firmware supports QMAP as an additional multiplexing layer
on top of BAM-DMUX. QMAP is handled by the rmnet driver on top of the
BAM-DMUX network interfaces, and allows multiple data connections over
a single BAM-DMUX channel.

Two changes are needed in BAM-DMUX for this:

- With QMAP, the modem sets the length in the header of DATA packets to
  0xffff, which means the payload covers the rest of the DMA transfer.
  The BAM DMA driver does not report the size of completed RX transfers
  today. Patch 1 reports it as residue through callback_result, and
  patch 2 uses it in BAM-DMUX.
- The modem only uses QMAP on a channel if the OPEN command it receives
  has the QMAP signal bit set. Patch 3 sets the bit if the modem set it
  in its own OPEN command.

Patch 2 depends on patch 1. Vinod, if you are fine with patch 1, could
you ack it so that the series can go through net-next?

Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
Vishnu Santhosh (3):
      dmaengine: qcom: bam_dma: report residue for completed RX transfers
      net: wwan: qcom_bam_dmux: use DMA transfer size for RX packets
      net: wwan: qcom_bam_dmux: enable QMAP if supported by the modem

 drivers/dma/qcom/bam_dma.c       | 53 ++++++++++++++++++++++++++++++++++++++++
 drivers/net/wwan/qcom_bam_dmux.c | 50 ++++++++++++++++++++++++++++++-------
 2 files changed, 94 insertions(+), 9 deletions(-)
---
base-commit: 34d30f9e1f2d8cb25c12ae48572143411a6d278b
change-id: 20261201-qcom-bam-dmux-qmap-6879f7f485ff

Best regards,
-- 
Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>

