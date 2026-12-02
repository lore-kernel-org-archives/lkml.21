Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206130;
	b=S/Mfbl/dvU5FUFBjx6oBW/AFrpy9zRJ7fAvfXXAdzvMIQP8Raut5umU8qF1yGN2GEJCj
	 C/FPvzvqNNZulxBLZTrRFKZsZbAwHLzpt4Qjpv3B9w/vk+m+LyLKS7d3PNDpEQDlhtYwi
	 9LE0KowQVjfiD3bzrxRl4hqXMyBAK8v1umy5q+jBk2ybKLBz7l1327OgXaNdcS2vjbWYJ
	 Us6c2PKK1cAbwGCDtRwTDsbtuCpnZ3RltO5KeTj6tFlm0vvl7ZLMd6it5U5oIHzwBxIe0
	 Oj3+tsKLP9v0gIRUrHDjhhFOt/1Zj68gHDzdvN2JHOuB9qbkhCoxXpaHJZrMdvMfWKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206130;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rtr4PetyPZdTICybIRUuuk4TUTg8n0ZT8awwhRXIEMs=;
	b=xy/nBHl2BEaXWvg7zhyN5lLG+2lVMD8aeAWckKAlbzeQWggoMTWEaD6Gxz1ZvjE3HKZE
	 4rcXivTxD1oZShVuLP19v3T8hQedPAxGQvwtdKjhu26sUdpiTCeyIzl+H+WFOwtaxhYEx
	 +LZ1Y32VXYn+1Q25TLnkqdzo1R/l+amnXY5y0dLHfk31xRIGyz2XDXzDeSZwmHHmDeUfU
	 opxn/543NmXhvf6I8IkYB2D++KgTjbgzFL6vUcHohw2t7Z6iPnEEArKZOoShXbYsjbzzg
	 FUKqOdxvA3Kzh/HZ8RogWkSatp8/zfDF50OS0pHn0FXAJdS5rx0wp2jrmh7K9wUCznQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nuQo2F66;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmktlwni;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5358D606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5358D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nuQo2F66;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmktlwni
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p7g82382969
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:08:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Rtr4PetyPZdTICybIRUuuk4TUTg8n0ZT8aw
	whRXIEMs=; b=nuQo2F66u9Z/yQuU82P6DqIRJzWSDNUMqk2zzgChIp/scpzI704
	b1e+oWvrn23VcpQnqwYEgDk3a16LShUSy70HQZNJKm/poF4IJHEWBg4qK0u18XOB
	w5PnstJmBpisYaE3yOUaXV/peeRgeN9YR32c1Mb8bYWaZdxBQ+oxgjpktw7Out1s
	Egx03jrwXRL8doRW7eT0JiOsppqwEhcgySCowcZ9ma8KQ3gk6zr07yigPa1343dZ
	SrHjQB38vFhjv1NKk3nRL2vS42Ox3B5miudQBZe4wgp34YLS1dSFebBmCL6n1/IK
	wtfM+UYYADUxRlRwZJRPB0ktC44YuJAHSEQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jsg0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:08:49 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0291cc0f2so165470765ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206129; x=1796810929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rtr4PetyPZdTICybIRUuuk4TUTg8n0ZT8awwhRXIEMs=;
        b=dmktlwnin0QnDtCVHPvOZnzPQfA0wtXYWF0al3MCcUIBK37h045LfhpIPqdhRJVBkd
         eWdiSFXXvKIrv4B8Ou1fNBGJVT8YCdXAe5Zr/WK2NlHMXwey0mvQ0WKT+/YuyHJ4fqiC
         oJ+OhUapmsk1yHb7fM0SgwBFcI0mxzCFq73wVPpbg/MKt4MScnaubu9EjMAeLwxUfXJh
         vdlMBDk9WcmBFSzSoOaKPf0qylZ+DgKVzyR3Z5NJT4DuQnYUupMKXiszaTuaIXWVBhee
         up8E/3Zc9xb9+xkR5u2GW1vaviGF3iRIlOHa7JK9T8Z78XDjhHBwr14chwh6Kgdm66MP
         UR/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206129; x=1796810929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rtr4PetyPZdTICybIRUuuk4TUTg8n0ZT8awwhRXIEMs=;
        b=SiV2Lh0zHuUNCJ1aEvSZgbNdj4rZpUVF7LDvwzbF50HgmwvlTgbX6ZCS5CHzNOpkbq
         HtrGZeQ5BsKYGII+VBuzRrgoNbynl8zNAr1Qs5ZPTBcMVQrEC7j0eDeeoAa+2EWYnzl4
         gXNGs8kx+Pc6wYXN/myFRQSDM3niuZMlpsyzbwwtDVSrWa5xFFeUTwa9U5CM+e+GD9z0
         zYlJKRBDQJ5wzfFyOqC2BgI8H7/P+3LCNS7fIRJou0twv7lp8+pWvY28WbTYwgXCSdr0
         fUq2tT21kLYD3CJn/+BatciaGhuVwwQMVsrv8VfoyiUnLCx2H3k0+Ult8h+3qhHqTQMa
         vZ3A==
X-Forwarded-Encrypted: i=1; AL+hErH8i6Z0MU2Y8NyEIv6+0XWMxc00iPVhxYn9+NHVNlNCGHJ8pWdyUm/X2aCUgUQ0T9iHYKt7EsRjle69n0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eloMPqLFuYjoK+H4/96Pg0X0Lx2brDbp8B2O3nMN18wOmWIfv
	wmvBIdHEdo99lpXHgSJBiSN95RwHKoRkDJ8QwZyqa3DwUmgwBIouT6hzpyvKBTWKd1tOA9RqOtE
	KvAh1HELIPNL285AcBTRKOx0hHMTsMjihHe5b2Vlyih4rI5NwW6TOjPhXE9y+5zPBL6I=
X-Gm-Gg: AZFdTZfB6ccWyYN4PgBjtPFV7H6OKjFtVMUW2qNkiLZxjJY8H0xDeVnJ+a8WL9sa5ys
	4qXMR4es1PDLtiqRtLoYN5LYyDda0TlUu6PNfTA3SRag/yTM4SENXD3zgqWZRDrrBxSn0R+ayA9
	xPPt9KVFM66Nk4Eq+yGOhSAzJ99T1ImBn9Dq8XqLPf45tdB6FRjPDKH/6FjzxY9kI+cIB4wwvQP
	dy9yUa3VGowMFuieM8QYsA5EOEHUJes55m8BLtZLF+OJn4N7sTfIt1MEVZv2cV12czeCtrIT9Pz
	nT4SK9H9rNlPcNAeZIFXxwZntIs9kIyoLbG7TSG2uMdDFlPU+d3CbDdmlH9R6cvT6ytv+i9dyxx
	Wq9KSQit+0EVIPriHKNP1HVTH4PNcGh1IRzqmFLCN09VLEX9jqqo0X15r2sMnujm3GPmM+S+uMw
	DKWA==
X-Received: by 2002:a17:903:2308:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f03f1cd81amr384323675ad.20.1796206128792;
        Wed, 02 Dec 2026 02:08:48 -0800 (PST)
X-Received: by 2002:a17:903:2308:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f03f1cd81amr384323425ad.20.1796206128331;
        Wed, 02 Dec 2026 02:08:48 -0800 (PST)
Received: from hu-prashk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm204391955ad.2.2026.12.02.02.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:47 -0800 (PST)
From: Prashanth K <prashanth.k@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Subject: [PATCH v3 0/2] Add the PM suspend/resume callbacks for qmp phys
Date: Wed,  2 Dec 2026 15:38:13 +0530
Message-Id: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fee31 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XTiyaUTlGyA9VQMz9osA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXyA8dpWSELyno
 OuVyyJb3uxpLAVriy3dZ7mBjNu15qdh4mTxWC95h4RTYPS9z/RhTDaBQ9Uul5FzqXrbEZlOd80P
 b4N29B9lEE06/lvf/FjsIXQaVXkf5EU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX6ZbLK5pKOgIX
 QaALvMCMiuQ6Ay03lYDcqWd4QmtTDXRzj1HYGOCVxLEI1oxykxYyrZhNtAJ5qHTO8dvDV/I393d
 PwDrAiVKt02ww/BbX5lIMwYPN1kgcURulcNOkLJRkQ+q6I/xg6yFG4wLrE+BQsurMFtKCCS245p
 8F7+NcKYQe1vfYDeuH3SYDRFQHl0IMojA7Y0/7TU0puUlzooov0xxMeZ8MB+5FB8HqeCsUjsxID
 0hELXg9Ee9oxIwh7eYhgCO4PKN4SLvflzASdiwzwgOMVPOosPpcD5waE9v3IhtR0okVBC8R1wJn
 s7o25r7JxROtBKf4dE6DKlbGEOxV/DamEecmX3t8OmZP9/WwSMNbfmbTwYGlHKv48ozCs5Gikk9
 eYfWShK+VQFbBZTcwOtPo1HQmcJiyp9gNrTx021vBPl7o4X1EI45aUMM6Ot+2jVX2P2hWWVV0Ov
 bWZem6MWfy4mAavwOCQ==
X-Proofpoint-ORIG-GUID: Jk5CjKFhE-c18gF3COd0A5wkMAkszMcZ
X-Proofpoint-GUID: Jk5CjKFhE-c18gF3COd0A5wkMAkszMcZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020040

Currently the phy clocks are left ON during system suspend, this leading to
power leakages. Prevent this by disabling the phy clocks during PM suspend.
Achieve this by reusing the RT suspend/resume callbacks for PM operations.

Changes in v3:
 - Use DEFINE_RUNTIME_DEV_PM_OPS macro for the dev_pm_ops.
 - Line to v2: https://lore.kernel.org/all/20261113103111.156476-1-prashanth.k@oss.qualcomm.com/

Changes in v2:
 - Added pm_runtime_force_suspend for pm callbacks.
 - Added mutex to prevent race between typec/mux callbacks with suspend/resume.
 - Link to v1: https://lore.kernel.org/all/20261022104321.306679-1-prashanth.k@oss.qualcomm.com/



Prashanth K (2):
  phy: qcom: qmp-usb: Add PM suspend/resume callbacks
  phy: qcom: qmp-combo: Add PM suspend/resume callbacks

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 13 ++++++++-----
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c   |  9 ++++-----
 2 files changed, 12 insertions(+), 10 deletions(-)

-- 
2.34.1

