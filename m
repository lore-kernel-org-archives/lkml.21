Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206134;
	b=F2IdAj18yPLvAyobYlxDJyydfL43BSiK9isbYX2DhGYk0174sKAeVieltjz1pPu9lLGR
	 Xm52ZKT8Cz90l+inlihgT5DBy1DqVy1CUFDAfHuO4bE+oXK4EjrzpAFV9uqCvriPGfZnp
	 6z2IKoFOq5s9n+XliZ/ReaioWhznfLJg8FGG1x2VKUGQAP87dktGxqqlmzs5Lbe1IjuU6
	 IEUAYQHsztscxATXy7ajMQQBVFEs4kuatrbBFcfG+2oiSQwxotKh4g7cg04nMZHM6hHEl
	 4RaKM3ZGY+jlGbjpX4PD7Fl6FZXdMKsgTRpkNR8ccM9cfw+KgsAn8GKVjjmQU8sZU9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3pPQ2MPJWP7iHxqrkweJijxjZURjy7kGO4poiPjcDec=;
	b=eKLxesXqasiDxLpQ5ye6Zck7Mi1FQfPsdnsYggJhz34sWaedMyxSNtfcHLDXK1x1Hfw+
	 airWkKrPlqfnXxuVpYqaPBZlqirV2OGeNKUB2DovIELDpcckaz+3CXwZiOU+t50XWkREX
	 WABh8IhyprD/Dni11sD5AsaCt/no1d6TisRlYJGg9dqwcvH4ActPOGWg4UFpkXWAiUqMp
	 d5Solc9eHkieh07Yqug5qBNYOtz+0S6mTvDc65MGlc8ndwhDBTZEVNf7cc/lx1ll/eqr/
	 ZozD5Wv5zOaSRqvjFlJU/+yqgx3reTX0kNZH/lOPk7wEmnOFWCdXaGpegd0/Xn11A+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1DBDldM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtlmTweH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53033606A68C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53033606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1DBDldM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtlmTweH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAxI3684801
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:08:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3pPQ2MPJWP7
	iHxqrkweJijxjZURjy7kGO4poiPjcDec=; b=P1DBDldMAJpD0QXXomLu8EnPL+6
	T/yZX9PU+jVm/jQx3dDZB/tZOZfzA01uq/JvIcjZjxHt712/sNLHI0tXvKnbCCB/
	RwEMt6K/ZNkUOyQku9o2TeRhfpnuhoBuLTveL47yDwRtjBetnvNFyVXTrqWO7TVm
	RT0jQ4Fvu6bCaC4G2II//RmMHVlhY6vJV2aQR5gx/yg6+gjflqQ7VgyvLFmUrZq/
	sOuiH2kLAy4e1Z6wpsBHpatHoFvMpIXh7A1bMFn403Nwt+YbbSity6IRCTEYOtev
	2VemIodrAXGFLJgasAQTvse6zBlpManC1lpJNPpXywY3lObrd2FlnbIeabA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b1kv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:08:53 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8b260bb4so7450244a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206132; x=1796810932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3pPQ2MPJWP7iHxqrkweJijxjZURjy7kGO4poiPjcDec=;
        b=RtlmTweHafQZqxkqm83TdAKgnUGV9ZspgZH/htiTmOHKnbmP7V1o+t1Gb7Q+QhSKZk
         l7S8hBvgxpTVlv8zamQNrSpJ3/e7est926jePhpkicePueDjl04/T1s1grjE0eQ7zbuG
         CJ5iq7GIJHpa8JHvlyYUqMrJXb6gKbbIkPONturKWaixSukOOn/ZqamCUDsWyniJKpfk
         6I/RpHUtc/HlDdf/9V1qwDS8WItRRLldfBndqG5/W+MAmkhpza8+DnAN1AX8QmsdBI2B
         mcVY1j2jCDtyDWQeg+hJ1+t4yU0L/XZYwFE5iBvvamC18MObSzl6rfOf5Ivutd7l7hAu
         e/lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206132; x=1796810932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3pPQ2MPJWP7iHxqrkweJijxjZURjy7kGO4poiPjcDec=;
        b=UGKkopOBOWb0bXY9JmS35DIYMMH+J0Qy223t4XcJH6eQ4J+/+LTPfu+lvukoaUaRCy
         xinNgnRGrH0Tqb7iWBlrwElSdw3hQ8qQ/13xs9/l6tGxxl55OJj73EWiQQcrBmIBKVO1
         9gTzwahz9tL5lcKhZ/YhlNPVjVSAqfObkCFo/4hWLIw2zmzD/KQacEYST6fXfoWqQ0Bq
         NxHX/HaqZi5OgJfXMhkq4hXugy3mdV64+zZxGGsQrDfS+AscxShOZ3XXlv2Z7SPyXRLG
         jABA2juq84QK1c4raivuxXD8qlbmuHDJM1E4hoATdNwbJ42cCl1abWaVnnIQ0ZGZtzDZ
         biBA==
X-Forwarded-Encrypted: i=1; AL+hErGNulL16mckjopZUaa0b/uz0d8W+mjScD6qKASa+FoMfVFkgeCWV8VS7/OggiEW+YYo3JCAHesyOWt3mR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zllLJxadubf0c/MOw//fwVrtio2aGvp5/giupz/kwIWqXnM2d
	nBRp3m1HPHso9MSK4LgFceihSE5jc0uj0G0kekXh9ltvYMbL0Hr9NX9VuiibdaW4j5L5KOcjoPh
	3VMWDF+D+s/qtjVS3fPe/MMpw0CntqfkD/Ww9NyFdQbe1MTNZRid9MzoylnuH2dkMnH4=
X-Gm-Gg: AZFdTZeeeZ85c+n37TBp0GUb4bp+OjQIKkCuf/HO8lmWupxuiJReZaztlvR27jEx9Pb
	eQ3vB7U1d0aPtghqOHVilGmYo0fkvPg4kgchyTpRQ5y5qxbHxUn5hnfA4nUbIu4GbM6WfV7asb2
	ZI9RbsocFgo+wFFrCnXjgloKPC93WZeTrhDUC/N3Ivr0mRlD7ReoUEsIOyt237Z7zVCDyhmSg1K
	iSHP2gBFEi1jfEKrCAIcTVUaR2YU8eIEuV+xtsGV89JEW9qZXcNfwQ8+vJbviZJtKP6pNDUgiDU
	weaoyzI9K32Y6odtU/eTpkVNnwmNKwEM1tUB1Liuz5kOWUvJeyHaoV2y73w/mH5ERtIka3SfLl2
	jsL4yT4hgvWuvYlEulMP/V2LxNYwXKaDV7i+YVrroOgg9hOb8MxqO+732v2O4z/Yy6LcUV18xvp
	LD6w==
X-Received: by 2002:a17:902:e543:b0:2f1:2fce:ff4f with SMTP id d9443c01a7336-2f12fcf0118mr148897195ad.16.1796206132130;
        Wed, 02 Dec 2026 02:08:52 -0800 (PST)
X-Received: by 2002:a17:902:e543:b0:2f1:2fce:ff4f with SMTP id d9443c01a7336-2f12fcf0118mr148897005ad.16.1796206131664;
        Wed, 02 Dec 2026 02:08:51 -0800 (PST)
Received: from hu-prashk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm204391955ad.2.2026.12.02.02.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:51 -0800 (PST)
From: Prashanth K <prashanth.k@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Subject: [PATCH v3 1/2] phy: qcom: qmp-usb: Add PM suspend/resume callbacks
Date: Wed,  2 Dec 2026 15:38:14 +0530
Message-Id: <20261202100815.3144017-2-prashanth.k@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
References: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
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
X-Proofpoint-GUID: ujTlPZuER94Kr_FsPaZbmD3nKmUsOngY
X-Proofpoint-ORIG-GUID: ujTlPZuER94Kr_FsPaZbmD3nKmUsOngY
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fee35 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=vCST9SBtFqtK-UOPRAwA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX2jTQiCeFxy0J
 9Kokx8xAi7p39yDzRavckpUYiUHiwyiOHB9wq8+kat7c+Li4sQxH2ofR57Qjwcf22BydZ9BdXeq
 B8a19FphYHrChfZuy7K+qwEi17/9H6bnPAE76jHCuQoyb0hY2XyOyv8V26jmjUJ41ZVM3BZWuh7
 FvAFXZVkK1dTPQ2oWfSnHLU9U8glIybvfZeK95InOKayRHY31tq2pbH/L9FCYvVvGoqbbKX/EBE
 Mo+5gZFbvIVqKrZt8Ypz4UytlrlIdpiuON4ci7lc5nuDx7rilNSGEL8GAGxlk3wpAoRL7ODl/TS
 YibT7/DxzqpT0IiWCITmZnO+/w12m53hT2w/6/504kPEeqhUVhl4/au3GZrN4ksAKficVaBq/gh
 IEw+wtBISi8eK4FpA+UfifPfOonsiTSwfMw1drqaUHpghFZNsHU/XiV/LfRoQJ28+R/9h5+Yyan
 qr2ou6hOyUnup6Ll3Og==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX5xL14hIELooq
 nuYk77KnvA7isdXAJIKUjoYEKqFPZdeP4Mk0IAtF/SM8WdGsWLwWCYlKmc798t/0S/CTxkgQkRg
 xhm4dUg+pcFS7wOoy23FSuPkw9PBmyo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

Currently when we perform system suspend, the phy clocks aren't
turned off, this leads to power leakage. Prevent this by adding
PM suspend/resume callbacks for the qmp-usb phy which toggles
clocks on/off correspondingly.

Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
index 6348bb68d822..9e056956100b 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
@@ -2126,10 +2126,9 @@ static int __maybe_unused qmp_usb_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static const struct dev_pm_ops qmp_usb_pm_ops = {
-	SET_RUNTIME_PM_OPS(qmp_usb_runtime_suspend,
-			   qmp_usb_runtime_resume, NULL)
-};
+static DEFINE_RUNTIME_DEV_PM_OPS(qmp_usb_pm_ops,
+				 qmp_usb_runtime_suspend,
+				 qmp_usb_runtime_resume, NULL);
 
 static int qmp_usb_reset_init(struct qmp_usb *qmp,
 			      const char *const *reset_list,
@@ -2509,7 +2508,7 @@ static struct platform_driver qmp_usb_driver = {
 	.probe		= qmp_usb_probe,
 	.driver = {
 		.name	= "qcom-qmp-usb-phy",
-		.pm	= &qmp_usb_pm_ops,
+		.pm	= pm_ptr(&qmp_usb_pm_ops),
 		.of_match_table = qmp_usb_of_match_table,
 	},
 };
-- 
2.34.1

