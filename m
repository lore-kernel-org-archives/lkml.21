Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922478;
	b=OXcGESkUPmae9Yuc0yOHA9nUAL4M5WYlYOWswyDdBdPTDQdi5NWta0sQl3CJY+Z7PzPV
	 nSshP3ha2Fbf8LtuQAzGiDo4i9TrkS77dPNUjHJy4pCNlAZbuqh1Dazmk+qDZHJt/9oKC
	 Eab5b1aTkorWluGa4gd9sZAPgbwLQEo4epcorA84AjPJs+F5VHsy+GtbkwC+TPAKsn0pa
	 hj6fQkblfNafIytAkOyr6/MwXIa2syNP4r9cTriwIoz95JOrk5/J7OaHI4KipaTrhd5dx
	 pPaQcyGmXMlgGNFq1mgdaR7sArh2cIz9FzhArQIDCzNJG1/yKef4TcX3cbutvIQJEEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nGPoEcKbVcmExPRng6Sypkboc4lrXVSFReVBSNriQYU=;
	b=Yx12QrMKh5vWjmcC5iyhks+R5NXMlPZ8hHu3GAi6ZT9kjjoOxVMG34qRmzmeylsjc8dj
	 WnqpQTmtPNeLobglIc0ht0gfdCaNTkd5rp5qv9WfOQib3teS0vRJd8QgdzNw/c7qRUJfW
	 cDEJ8ge1VVLpkArQHAxB5A87kjC6wAMNhIWG9yNAohG6rIdJlh4k6lj2iTlpIOAppG1+r
	 Xa2kxYCZLnVshmOfoczJG7XUX4+JISEMObZSJLWDLgwHjahcolXHW3hZjaLPEsFeIKIk2
	 DIvkxSmf7bzaaUXLqGkuCOl1KmTS8Pyf9sGtolH87LfajcyGFMf+5PzbRHxdJMSyeHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jkf1IB3H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xo314Avn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDE1606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDE1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jkf1IB3H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xo314Avn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5Urct2516085
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nGPoEcKbVcmExPRng6Sypk
	boc4lrXVSFReVBSNriQYU=; b=jkf1IB3HMg7Es9ZHYqXFhzt8H7sbL/3YSv8WWr
	yLEFGWvO8XbVofaF/5A8f2E5eEj7nk4YxL5d6tMOP3dCxjHpXxVq334oVUcydSZP
	QYZ2Xwi3+2RA1QXl6YpDUujWJ9K1wc316r19zpX7N4OO9uLC8D41laGjnMvw5l6S
	toAg/nRzBu8LgrFuvf8M4dL6+8Q76msG8IWi7N84ynXY++HFGXZiMqgpMsJ4VoYa
	UeU33newP5CQam4zqooAH2EtaXxTazZ5YWDueL+J+FZHUDwbaYKBAHBIZdTLp6H0
	7IyfnvK/TW+YXbIqtZMa4mk39tig8kjX8fXzGd7j2wFUrjQg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj298ffw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:54:36 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7779e3249so2329705ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922476; x=1798527276; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nGPoEcKbVcmExPRng6Sypkboc4lrXVSFReVBSNriQYU=;
        b=Xo314AvnVHKKklXpiQUDLXWv8kb47WU7Ko+J7itzp8Z48WHXWOzwsAPnNLL5kf/4BV
         Mm/AcPuc7V2oxXCbdLae9uNPIOxxSwKwSMe/hGElTeq4wM9R7zEsfOYvbjqoYfIs6Zvv
         01vAl3yLTsfjEwSjb3r6pw2KSDna4nZ5H4tzpqkzp2TtSul7m+RSQWdASsY7SP0SVI8W
         vsVnoqfh8bF9Xb+SYG7Ed08hlGEFovw51M1PZEvZe2CZB0mP5f5UINLQnYublOi5R6op
         i4c1cUZAGZ8YjLadfUFaz7d/nJHPf+7lOo76OXlTYH3aHRNA3ARafKq+5DzBGMcPkzuJ
         NN4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922476; x=1798527276;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nGPoEcKbVcmExPRng6Sypkboc4lrXVSFReVBSNriQYU=;
        b=GrC403hSnPWvVfi9dsH91q2UaZOkdmelKxqxWQYP517R3TgU+hn89bbMIzSCijB+9h
         EGAXUG2cJVmPSZXnt4EC3h3nIyQbWgxlVNpS1wRoL649nv0BAYkPIqUMXuj3rSZnx47T
         3QHQgQ1maBp/ll/49x8qS7idVHyDP9AoW8A6cti2lVxy8cgxTUfM2W7VMJd7M02v5M3x
         2kk6xglMHd3+qwGEHD/FsEKHFb2n5iTA7LOQn56z0fDZGZvX1da/rA1iFeCV4XPD9sgU
         9uq0agbxsMJ32Yh/1DPcmJ/51WIW1qa6CFDGDG9GoCEzS4Gy6iulsmNKVvJgnvI0GxvA
         xBkg==
X-Forwarded-Encrypted: i=1; AL+hErERwpdtmx8dcH8CQw88JKmF72MIE+bWl5mJitEH2KqIUpv0fjVGUbK8ihZiNKefNknXglig8IlVa3LG298=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw6cQT0MlpglB0QnuVah7VCNyE1/RtTdb2EoeqaebjtYuYxLEe
	FK5458i6FZnZRApet557hdZCKDeG1wm8UrMyk+oCn4Twav01sy6EJPu+v5BLTacy/3dAQma/rUX
	WhBitY6Tj2EdXgtbBoe2k2Udbxj7M/CHY515syhxAwVCSYD9+RJs5Ut77dazOAv1bMJDImCeGnU
	0=
X-Gm-Gg: AZFdTZck7c/1kBbW5dRPYtqV1kJrSTglrvDX/pEajL9YicZokZaZnRyTz1LrdneY9Rq
	YZa4dsONfHW1t3cxuhufVqiptbeio2QydP6vN+swYzT4MtaaKnLLRX6o7P9frcQJeg4rM0WcEyN
	HGKdQUe/y/P80Ed9E5xBQe0IEyOQI+9yWyu5ASfVA/V7Cr/Rcik7rni1Wx65ZaE6PjOgZrNoBmP
	7VgkX+ipIEza/YZZgU2OfUkNDyOr6luXOmvQ5M8wkeL5YfuRMKnuah0IZevS9XmRgb34DlnNH+a
	JPiNiaJDnnNqPdJuHXUbhnISPIVBZKKpw8+ZQCMBYGUR5581bUC4reLslNvvEkSVUdnH57cFt22
	7lJCxDkfRpLPbdRqkMuOAcKgXVe47psEX/znAx7GSi+ZpKJmPg32DHUN69Lvl4Lfj6L6BSTEz2N
	l9IbrhEEhwocJxcMM=
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr8392485ad.16.1797922475707;
        Mon, 21 Dec 2026 22:54:35 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr8392205ad.16.1797922475208;
        Mon, 21 Dec 2026 22:54:35 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:34 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Subject: [PATCH v2 0/5] media: iris: Fix core init failure recovery and
 iris_open error handling
Date: Tue, 22 Dec 2026 12:24:18 +0530
Message-Id: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJoeKmsC/32NQQ6CMBBFr0K6dkg7TTC48h6GRS2D1AjFGSAaw
 t0tsHczycv8/9+ihDiQqEu2KKY5SIh9AjxlyreufxCEOrFCjYUxVkPgIOAjE8SBeiDmyNCEDwk
 0hbdYl+gcokoDA9P+SP1bdbBM9yf5cVvcEm2QMfJ3t89myx0i1PafaDagwZdJVnuis3XXKJK/J
 /fysevydFS1rusP3CcStt0AAAA=
X-Change-ID: 20261130-iris-core-open-error-fixes-f6c32d92aa22
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=2372;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=aD0T4UEtd9Z4nxrv6s7AhEbIXevtsJU7WStaMQWHEWg=;
 b=g1HhaBvyJ9ZseO5GZBGefvS8kbSb+SkZ26VPHICVcxVl/qYMjOGcVb/s8AbZdPzanXEAGF4Ad
 h7H5exP8BJiBnMEcb3JUNsCOj/1RF+u9JvHU5mQkR+YEZxvEfqxSYR1
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXxDEGs0YoU6B8
 RMxlNSsW3EMy4wAaQSKjOsVdeP3HBUbW6Vurzkoib94mN1H2fjoqu390VbojfVqfBUAZrWPeEv2
 l6iv2w/Fm2FWFcAfPkyfioIYYgswSMc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX0U1B7n5S62YZ
 +p9OmWCixOLkG1+AXepqV3TC38nkMRisKadev/5e6D5oKd6jtnefXMPiT3YFtDnJzguZPB4Exbn
 +om2H0k4ayJ9E+TdqMkfSir7Azvxf8ciEivwKQoLQcHVo1dz1pC+KMW8KyxGqhJAuvfUuZBrCEd
 y+z4rZB9BXyAObVPt6hnN596Rvv7ePbir3vX2tAoFeItQk4mXyyuE9hiw5wROugOuLe/kqoYkJW
 LIoRdQaHu4BnLBvAPKgdOsfW2dqhp/qQgbobrIYkUc1tculB+iNDsG6UIWbYRt1Mnb+z46jri2A
 5eKqGpi8uxRCOsAWdbURC3+9M5ZPwTSSz0zrboRszZCHHR27K98ZA+QsI3/bFKhR6UCLVBcAcJq
 fN1poGXCkwll/3qbXDLdq1wBVCc5SYq/ZAVVJ650EiKapn8zixtAEzLrVtdMKUme2i6SC/TpFca
 CezmWtOGxoivDmkJGUA==
X-Proofpoint-ORIG-GUID: putSD9gA-C4l863FGNr_rz2KDzRG-tZM
X-Proofpoint-GUID: putSD9gA-C4l863FGNr_rz2KDzRG-tZM
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a1eac cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=N9JFaRB_VJjbkEemVxsA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

This series fixes a few issues in the iris driver when the core is
brought up and an instance is created in open.

 1. Tear the core down when the firmware does not become ready in time,
    so the next open starts from a clean state.
 2. Fix the leak of the formats on the iris_open error path.
 3. Fix a NULL dereference in the decoder instance init.
 4. Return the real error when the m2m setup in iris_open fails.
 5. Drop duplicate defines.

Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
Changes in v2:
- Split 2/4 into the formats leak fix and the NULL check (Bryan)
- Drop the control handler free, as the session limit check was reverted in master
- Reword the core teardown commit message (Bryan)
- Collect Reviewed-by tags
- Rebase on linux-next master
- Link to v1: https://patch.msgid.link/20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com

To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
To: Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Bryan O'Donoghue <bod@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Hans Verkuil <hverkuil@kernel.org>
To: Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: linux-media@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

---
Gourav Kumar (5):
      media: iris: Tear the core down when the firmware does not become ready
      media: iris: Fix leak of the formats in the iris_open error handling
      media: iris: Fix NULL dereference in the decoder instance init
      media: iris: Return the real error when the m2m setup in iris_open fails
      media: iris: Drop duplicate defines

 drivers/media/platform/qcom/iris/iris_buffer.c     |  3 ---
 drivers/media/platform/qcom/iris/iris_core.c       |  6 +++++-
 drivers/media/platform/qcom/iris/iris_vdec.c       |  2 ++
 drivers/media/platform/qcom/iris/iris_venc.c       |  5 +----
 drivers/media/platform/qcom/iris/iris_vidc.c       | 14 ++++++++------
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  6 ------
 6 files changed, 16 insertions(+), 20 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261130-iris-core-open-error-fixes-f6c32d92aa22

Best regards,
--  
Gourav Kumar <gourav.kumar@oss.qualcomm.com>

