Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198356;
	b=XX41wNm2GkaORc3jBZ/YZXDe6sscOuwnaY6wsQtKne/lsZ5yIBZuhwRqYcLeVj69FPHp
	 oZmK+ZkwA94BLQti3+96cpXmU0ClRn1AQ1xpuVtcf2KHSvTO7ejQK1dSNvwFvKbeYDA88
	 53Ic3RmSH+EG8vJB2EmwOtMhCATm7hU3Z03JAQubN/g8NLIvwCo6VBk5Hz7kntGnpZAtM
	 nj0i6Uctdh48pxKJwy6TWOZtLXQ1x5FPATM30171N2EGOh88DZxq0FxLd4svaimQi1EqE
	 xR/nE0ZPzU/LGBgAdK+aWtbFFS04ww+gs10fg2RrrmnCuUBRLygi4p2IEf0SX3Wz3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6C0ZWxNGl+HQ0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=;
	b=Wky1V3qfPRkQ95zkd3jYuoh6Py8dkLj70vC8hTbas9LuHajnaTDVbU6nHrwgbKPDJlBZ
	 SwdI/5gtyajv5bdcu6HtKdscG0LZe531HhXv724G4QHq2hoG+DV9YUkvbMaUuosckAbLG
	 q0z3LBolBe1bB1BnuQDe+swaMU3C8YEznR4HliStn7JaYGisEKabq9Zc8cNl6r71fTYGS
	 aebdCOP33r4LDv/8SV+EIkJDdq1XXOy5WWA+I+IbWpJzLy2WqEer9GawaKUjsQxtDqWxL
	 Cb6pI5KotRpT5v9OUKi3PVr13Q7ydTleLkpDqQtcQ2pq8tpksLYAN7dDuma/gMlUXsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CRpwVTHM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Q2iud/iL";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A0F606A68A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A0F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CRpwVTHM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q2iud/iL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2jI2201403
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 07:59:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6C0ZWxNGl+H
	Q0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=; b=CRpwVTHM5LZQl8v2uOhL37IiUNG
	jTbmLUOSfr63jagZH9u7QP2UykLYPj5PsMCEwmpvOaWfNOZpQV1SXtfmr+t9W3tl
	p2VAaCJ2DuY/goxaK13z7qcKgBMl7VjapUQrXmleTk9QeYI1wVySI5AC9p86gj8J
	NPbZgRMbs0MEgGSuKUyeLQwYNsXHG5x59PJMGETHvn1mE4infbRCSMvLCvz5Ah3+
	7hPwN6QXRvHX3LHoztIWiTZdLSl3gacGzVeD1C4rKkJid7BsjChf8OPqHyMocLEK
	2XAdsrAnue7c5iNHdRqDMnVY7s+xYNVJ3rZrtbFHYEKLWwNK/eZq4m8xy4A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3hq05-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:59:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso10974668a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198354; x=1796803154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6C0ZWxNGl+HQ0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=;
        b=Q2iud/iLX/QWEpkt4OzonNJUKEqz4Va1D8vnRNSMzWTT3e9yOK3cnVyMGhFEctljCH
         toG4jdzzvRqNLuEsaLCweC03ewW0HivAgWqkAOa8dHg3yvOnlIk1qeoADCl1wnK0MmCQ
         tKUK4Mh9SG2VzvpuIcX2mv3hvGJNEy6UWP0hcLo9udWTu9uqy2K9McxmcIioR7rLp4LW
         3OTeTD2UhpOPlUwnb+K702h7+FeN6K0kR1icxVuQ3WJaZv+tagJeI1lAYgatjwUa902e
         X50KteYa+hX6pleS8Q1TZa5ROLrm+Q0cC/vOnFGxgfVAIj2WOEt/c7sqwi8IFBIyr4/m
         5niw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198354; x=1796803154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6C0ZWxNGl+HQ0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=;
        b=XPb659VfJ8NXkg7Vss1iTIwxZbvqfpR+LS8wecsCuUJ5RS8yNv/Sx0JGFa2MWC/4TZ
         Y6dCLrPV6QqnGYsLxycC6xCGpfDK/8XkKlEBfSrxlwjmEGzbiBIboZT+LByclTU+da3k
         mttOkhiskGqU3+b2DaUoIwxrrEGBbpBGadfN8+fmnR1V7poPXdJPzKcolicpeMtxXCnk
         SE4hIwdKC6ipVExh5pGlwIf54Jx2fhcA0M2LpRjBsv0QrCZO6uGLknn3v7EOceEEUvOd
         varfeJZi1y/LwhgZ+TLYDnXy3TXyA5aMvUgCFzxiWcGFLnfTsyOBFqMgD2lQ3oDUDkNL
         Nvzw==
X-Forwarded-Encrypted: i=1; AL+hErEL0vUKEXirquGYi5s6o2LC/fkXHh1sTKaXR0XCa78StfKx/IeVYydSNc3sZ2rEbs3HhFTYdmr9XXCGn0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B/eqqJJ/ukGPUZulDI1b9rSV8TGAtRcY0sqPy9nayTJbDTapm
	6EqINIpN1bNOSlMYEmh6rnU6zsAkH/y0kaT5t3n/27QX8zB6PHXmO+NAOkU0IlP5Bm8XdENwjDe
	IwhNRLqQOwOivGo9fFpKhafhf190JIrj+GxwRz6JS8AH0PF2aiiUDQZQGhLbWgDkU4wM=
X-Gm-Gg: AZFdTZfOCnf66spnpOpeML8p1UgV6MVxxQN6pi2jT8dWW35sOBjtznRhczcRx/eratH
	DnsLl2mHvbVYToTrXF9jFS0Mq2s94Nx0Prv8x6jOayAd+zHVNzbWxMXHVKDDs/ROwUDFMxN0Vsc
	PLTRV7IR4fwQhqFRGTrpExrGlWLLL6n37CnNufrGoGRpaaxF9q2zintZvAFNyy2P+BHO6FveRx2
	ksbrGYGmGvFS8wI8ynCKhK7qAdPtXlxSUWdcjSXUXEqhr7De5LEftzf+XUJlaLPRLBIAkfvPb9B
	xHTpwWbO/+yUpbXaKZkPNsb6jVSh91O4EPnYwwjdxPwo54nz5Yu5R4+zTtSv69hY5b3loiO0AFi
	Lv3G/F7/lbAPZIfARuV6kKy1F4F1nk1xtIulNeQF4NrFcFGl7Z1UB702vxlf5zDPJx4KT4AWSuO
	4Ayn+CwSHYzvEuS8ZOSsJRw5zROWMmkuQ=
X-Received: by 2002:a17:90b:4d86:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b41c93b0dfmr42770295a91.41.1796198354153;
        Tue, 01 Dec 2026 23:59:14 -0800 (PST)
X-Received: by 2002:a17:90b:4d86:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b41c93b0dfmr42770290a91.41.1796198353683;
        Tue, 01 Dec 2026 23:59:13 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:13 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 6/7] wifi: ath12k: use WMI_MLO_VDEV_BITMAP_SZ for vdev bitmap bounds check
Date: Wed,  2 Dec 2026 15:58:53 +0800
Message-Id: <20261202075854.709417-7-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fcfd3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=LZTIgfvDWzmdvsE2OGQA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: zlQ3VCuW3mltK8dNQpJMa8kDpkMseMvm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXzZIqboNy1dnn
 LgUfy+5ogsitQk2lOTgOQM36mSgSIb+YN2QmlrIYG2j0bjs7ydCiutHDrrXzlN3vlYRuC9zifu0
 3bd6Pl2edxI94jdZaOzdHFkQBrZy/58=
X-Proofpoint-ORIG-GUID: zlQ3VCuW3mltK8dNQpJMa8kDpkMseMvm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX+Oy7NEYiQxK8
 z5mMB/11q/4njUHcLK9t3iWcIpu0xoHHL5CSVj42Wvw2aCJPrNPZUpgyvjkvTJz5GaPhDofIizl
 2MXxn7nNxjmD6wcmzmuVUL/y2mpvbjSRe+FZdiI4G+4hMAjC1b+L/3iRF6DmECCA0v9RAMVvnqn
 QqKaQ8Xgxe1tRsQKiFP63LdxOnf3U/5ekryDK40ZbCW44eNhLvQt/mVuQjZrr/z5e8VOJdL/B2q
 IlGjozsDcJS9powM9EpWffXu/EDQZ2J3J+kucO/Qf3VIWlNeLi8SBk6XDcnY4s89KeAP5vJXF2K
 FRuAPHNRoJzHG+fpnwz4yJneODe8jgTVq95YwchShpgBCUhAQX2RGG1ZuLFz7b/PRZ7c9wPF3qL
 lsVxlWoEpAFKVKeXGvzJgXJOzkf31CnSKiMiBlHyIF6z4ovJbj+WOWsp4EJTb4obc988mZOrIH3
 wAxwmvIZzusKLQwBo5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031

ath12k_mac_mlo_sta_set_link_active() fills the vdev_bitmap and
inactive_vdev_bitmap arrays of struct wmi_mlo_link_set_active_arg, and
both arrays are sized by WMI_MLO_VDEV_BITMAP_SZ. The bounds checks on
entry_idx, however, compared against WMI_MLO_LINK_NUM_SZ, which is the
size of link_num[].

Both constants are 2 today, so nothing changes at runtime. The check
still has to match the array it guards: if the constants ever diverge,
the wrong bound either rejects valid vdev IDs or allows writes past the
end of the bitmap arrays.

Use WMI_MLO_VDEV_BITMAP_SZ in both the active and the inactive vdev
checks.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index e3189aa96c95..33495564cd4e 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7623,7 +7623,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 		vdev_id = mlo_vdev_id_lst[vdev_idx];
 		entry_idx = vdev_id / 32;
 		entry_offset = vdev_id % 32;
-		if (entry_idx >= WMI_MLO_LINK_NUM_SZ) {
+		if (entry_idx >= WMI_MLO_VDEV_BITMAP_SZ) {
 			ath12k_warn(ab, "Invalid entry_idx %d num_mlo_vdev %d vdev %d",
 				    entry_idx, num_mlo_vdev, vdev_id);
 			return -EINVAL;
@@ -7643,7 +7643,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 			vdev_id = mlo_inactive_vdev_lst[vdev_idx];
 			entry_idx = vdev_id / 32;
 			entry_offset = vdev_id % 32;
-			if (entry_idx >= WMI_MLO_LINK_NUM_SZ) {
+			if (entry_idx >= WMI_MLO_VDEV_BITMAP_SZ) {
 				ath12k_warn(ab, "Invalid entry_idx %d num_mlo_vdev %d vdev %d",
 					    entry_idx, num_mlo_inactive_vdev, vdev_id);
 				return -EINVAL;
-- 
2.34.1

