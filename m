Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476749;
	b=AroqVBzRr2x1UlbRY/V4N3osajehbtsHoCf6TQAnAST815FD5jRlwonvuqKNgSkbC1p1
	 TqOuhIJa1fMXwsX0ES9qn9yE7izSUjjyeuGqfO/B0rswkCoD3g5WYOOpU4uPzfV/qaSKp
	 mVXli2DtoKHfpl3Uo2CL80HqC9fCegyzqy/dQJGNWmjpi0UTo7zzbWeY0HOY0HN6mIUvp
	 3J5m6je4QJPjUKUKbTTk3/06W9kwbaqBGY0tI7CAdIuA4qRGHCHdidIb3YEwZvpGcOODF
	 MmLK6RwYRCLNflYI2auhItwVlwoMfYmwsnhG4vTvMTRfskEwADcYVRw4/rnddLXMvQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9LTYGi7cGA=;
	b=k9bS78+aGqx6uAwi3V0iDot9hwyqov/UoaI0ZQOcIy9+LaFsPJf9e1kZ2Mp1yhShWngl
	 zPoIJkd0JoWst5x6aNjUDACkDgQ7ZHyFWbu37ylmnMpAwY5wSHAhnsJ9cdibeoeMYtH/j
	 XIJJNCjwmG1AzrlDRX9iPn7M3KKykhR7XDH5+GGmOrbgo0zUJnJ4ERwxX504hSgBg8a2V
	 YAsYrwoZKbo7JjPOFmQbV0kzu9yV+W5QoUwp92CEnAVTTwc3JsRIgI0wVF/YC7QYvRZqq
	 LlBb2GIITZSUEeeM3rGaT0gsJoPmXhKDJshLh9sNBRgR02WWVxjn+kGa0ISghKsCBrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FkuczdZU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A2r5IZKl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB3E606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB3E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FkuczdZU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A2r5IZKl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuREe3101755
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9L
	TYGi7cGA=; b=FkuczdZUXv2HPuPDf43a6F21JlYXdFNHV6c7hYKzpQ9ffA+yEGG
	T4BtXBAarDBwhRcuXV9GsBUdT3TRTyE6sm1Tah3qn3d0C/JmjsHh/bY52C3KEhoc
	Wi68x1ixi8IOQ0vq9A7MSi4n6N00ehZAb4UsmpxOVza9lnZL6SxeL7DrtTps2dwJ
	LzbtUuYkcOtC7R8ls+7+iFWPwloAEgfokoti/SgAGJl7TGEhcOO9EumaEwwGEyJA
	uEDTo6W68Vgh7a2Khb0+fgjSRpnpAEuW4suHjeVB7g5yPQCD7hUpvdi9Icgl5NR2
	s/C33O2HMXuXN2cqSRh/uPFvGo2d1WqqT7g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse73m5m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:05:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so353494a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797476746; x=1798081546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9LTYGi7cGA=;
        b=A2r5IZKljixEAnRweLzEKD/HpJ4jeDColPpb9wEYfTFNMRqBePcMBer1sZW0x4GdPt
         YHTxf76wgtd4UulvFg7GBJkd2Z/bzySgxQh/cB9tNqsqqXSmia283vjWZ5FuaZWoE3An
         y/rOhWrI6pcwT22lGEPHACI8exQoTADQbC0VpXB3qnmL2cdVJvsemsbi0/qRo7R1OUCf
         r0j/Q7fqo7fG/ZZ9bLeDfAXG3d8hnZLIR6mZTsFrVejWjvStQaN8UA5IhzZ/AIRHZ26I
         qDIgCHjB1rHKWejFkncDtqY8YpRFaJZGnzD+hslzbkyVB0RyJ6pdsH0qIOCmWjouQeWI
         4ITQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476746; x=1798081546;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9LTYGi7cGA=;
        b=bxEKWcb+y37o6X4GdpcaXH1ILtausPm5ZOQmGYQ2MjagcRrvUB28dMbSHDILMjWmyJ
         YHmxFhiDQtrD46MNaXolhmsy9PMM35Ml9DZAATN36nH4La/e46crWdzOepRz2rik7y/p
         Y2PVaN8VT5yvYUSGurXi3KYd2mhnySh88uajgFJXWuZcneMSZgz/7oPSagU4/gS1Wb0W
         5Gy2aw6DA8VX2wGSasCrE23Zsy37eZ0epodyhJsXlo0qLIfjzvX37vCFbKKtSUo34Qhk
         ErxCMl8Ukph9O23OKAL5v6BwM9TRgIe6SEbm+vhHeJr62cwtDpSWzXJRK5DVf2zwzSOQ
         AwRA==
X-Forwarded-Encrypted: i=1; AL+hErF+CCZw8QDzJf/x/VlT0/zZUPQ382olecySL9zFaVHfmOtVKH+xJVbs5jwwgIzJ8PI0Fecyiyu7E3xzphU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaoB/6wr7jDukbUak1tev38ncc5/x3Z529Y9Avs9GTqfrvNcDQ
	GORSFkOsq57gnsSarBjJ73s2V6CgzFZKaV+cL8cFLBhvJ8duyHzvTDJoe04PCeizuAwyw6aAvi7
	jf4omn2p5G67k4wLizDNKVoVtfb4gimUx9BaSdEdvKEH+4Mq5o6Z1ZRFk2ZPjB9AOkPQ=
X-Gm-Gg: AZFdTZd3g5qLjYAYenMk70L8tKRJ2/d99abb0diOtjI6dO2ceMJb5+a9p0398eciksw
	6XkXYI4sUaWP6J8+3PTjgaUSkl2D72iuUg3vS5bS25CYgwuxvPlNJZPbm15mU7fN0Kt4l80/Rxl
	WUwLy7cte14FZOvmd07pVmZUFCC2LYCMOL3H7VXJFJ9EclKejOYgz03S55Jd63QHGYGy6lkzLIl
	9G7YoDDGeGW1fAj4ZoFdfd2+4D1SULIvIw7T/JCT+uhNGsefarSu+DNExa4rH6e2ajgQZL/m97j
	j3vVCTsUFi7giCtvhkRGDsh76JM2dncGau2GKM836UqdXuu2RTBmWg56DNNAyVBdOnUFH/wgKBx
	1vtd1F9WTR7jbFL5k7QOE6waRTuTTf/+d9I8gty5M7ls5GPn7ckfcTZ8oFBUu4TjSC7bdrZmxH0
	zMAro54++Zq4o=
X-Received: by 2002:a17:90a:ec83:b0:3b9:48d9:45d7 with SMTP id 98e67ed59e1d1-3b97029efd6mr293577a91.57.1797476745863;
        Wed, 16 Dec 2026 19:05:45 -0800 (PST)
X-Received: by 2002:a17:90a:ec83:b0:3b9:48d9:45d7 with SMTP id 98e67ed59e1d1-3b97029efd6mr293547a91.57.1797476745390;
        Wed, 16 Dec 2026 19:05:45 -0800 (PST)
Received: from sdciot-sh02-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm13429969a91.11.2026.12.16.19.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:05:45 -0800 (PST)
From: Wei Zhang <wei.zhang@oss.qualcomm.com>
To: jeff.johnson@oss.qualcomm.com
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org, wei.zhang@oss.qualcomm.com
Subject: [PATCH ath-current 0/2] wifi: ath11k: fix firmware crash recovery when WoW resume fails
Date: Thu, 17 Dec 2026 11:05:36 +0800
Message-ID: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX7Y9uT65QAc/K
 zlBZlvpcK1SlfDaov7HP6AcJDG2beZhxXnOFkT+5IOeGiPUtcC5DeVJ167UVEmHebkMbFFmxOqF
 ieeTVpxlC7KuDoki1lTdtZCXl6z0ciY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX2fHl6z8CrH2g
 sRPRC63GqU9vTZWdMYfH/5tlSTkzJNp4g6Zgg2ypPMpzSsWGAzxagfyYmCAwfp4kDejIHHJYnNn
 k77u0MzJQAkt6kBL0Z8SN2Vt2f8GfU2wx/SJG9dSGQ9/mRSLLZl20YWwzeq/3EZGRPkzjfH0Vp4
 oBrw9aMp6w3UENygrteH4+Do2/ztqxPRY6z85IkIqDG6ng52OxTmYjmUAE5LQKjBlVXCOtUii0I
 5UmGN666xybmGcyV1/E2pVd7cpMBAQLdKKTs+dOC4peThtEzWv8Eq/2eu4dZsot2J2wmjrgBIG3
 nO6A73qa8yOcAAzauxR/dE1Kvqt378sZoO3OiKrXYjAwWxLNfTkz6T8w1ukvmOjI5PCGyUn7xKZ
 F4KODZJ1aObUzRwHEb2OCUDargRjRpI1DwHENbuRGgYJfEAkWppqQ+LmXd1+puzSVZieNfSSVfQ
 vebM3krUJKkfQmkV9xA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b23518a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=wV2vJDRBvtx1sA61hdoA:9
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: UZDsz_q0XHgJEHO2s_Ng1Q7bP986DvPt
X-Proofpoint-GUID: UZDsz_q0XHgJEHO2s_Ng1Q7bP986DvPt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1011 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170011

If the firmware goes into error state while the device is suspended
with WoW, the WoW resume fails. ath11k_wow_op_resume() then returns 1
so that mac80211 restarts the hardware, while the firmware is reloaded
by the reset work queued on the RDDM notification. This series fixes
two kernel crashes on this path:

 - The IRQs are not enabled again when the resume fails. When the
   firmware is reloaded they are still disabled, the HTT connection
   times out, and the next suspend crashes with a NULL pointer
   dereference in ath11k_hal_srng_access_begin() (patch 2).

 - The radio is not halted before the restart, so the old arvifs stay on
   ar->arvifs. Bringing the interface up again after the firmware is
   reloaded then corrupts the list, which caused a "list_add
   corruption" panic (patch 1).

On this device, the panic fixed by patch 1 is only reached once the IRQ
problem fixed by patch 2 is gone, so patch 1 has to be applied first.

The IRQ problem was found during suspend/resume stress testing on
QCA6698AQ hw2.1 PCI, without any special test code. The list
corruption was reproduced by forcing a firmware hang during WoW suspend
(test-only code, not part of this series), with patch 2 applied but not
patch 1. With both patches the HTT service is ready again after the
restart and the interface can be brought up without a panic. Five clean
WoW suspend/resume cycles show no regression.

This series only addresses these two crashes. It does not change any
other part of the recovery flow.

Wei Zhang (2):
  wifi: ath11k: halt the radio when WoW resume fails
  wifi: ath11k: fix IRQ imbalance when WoW resume fails

 drivers/net/wireless/ath/ath11k/wow.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)


base-commit: 79916aecb9f36c8213f7ef1024a59fb930a11839
-- 
2.43.0

