Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861844;
	b=czjYnRu/USVe3+25peP6TS1RjE8fr4wF8wyQwdhJeGOujvr3C7XE8zF4PgvoDXkDoQLU
	 iSR/MFlwScRVbbs1Ce31ZEu/USNoz0yuEHZ5oLWwiFWI8bP+EQDe/X+NcazZRM7CA6Dfh
	 RcftWp3A1khOlFnrgjLHY7mDdlX+g3SFDynMvzJeuDzIRfhtXXGY6QXPtSMv751lFUjce
	 08pcFtfeNkAnRHilUxLClTY1T8SjwV6rRHgTE5oUOY61Gnpvb6+Lx8WiIoQRGlJaVRj2f
	 nyFilOHHRpIafJGNasax+1/C8PxLrQyMPr/bkxkFnnnt+qsBt9/xtEZexuWkm3VJfug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GgZPlkyiolIGq+Yvhau6ZMmS0f2xCt8D3UWmnUu2/eE=;
	b=Pgj4u7uez0fnNhr14QxZunZ57HNTXdfVK+XfQEmGNbolDd38yiEoeFvpyd9ixN5E+q4i
	 tr2cgAVYvPeJTKGvaI6XGO/I9qfN91vAGnxvx5mTviD2hzvATliZzSw6W7Kuga3UM66NJ
	 Hs+cV4EoHlM+P/A2XLDPL0Cq3Sw758KF6GMLcE50k6Pz2XzsSBWSfHuRoqWuGSlvlAY9o
	 0zgN+zqpRwJfFim+bD+xJxWiBObT25dJZdMjs4y9CzZIxtkPia0xmwOVab+8pWUecoMBa
	 YFJ4970/MW7/uqIqlR+56MLR0djwrii3UYGUmb7PpEILF4gcSICq5fSBn5Rd1cXs95g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViNVa1N+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=flR2+JxR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B48606A6B6
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B48606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViNVa1N+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=flR2+JxR
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUrAO2924237
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GgZPlkyiolIGq+Yvhau6ZMmS0f2xCt8D3UWmnUu2/eE=; b=ViNVa1N+8XYidPOV
	9bbv81Sdwtpy32bQVFPcMQqpkn4Xv+QYBzsaREJGoMpNwIetxZbhnfo+ZGB+902r
	Eg/avnkMpSQ7vUX1t4/ZZTglaGWToH7h+ulWJoAo60w2gjTyU7+Eea09fm3eTjv1
	BPSMvrL8dr8latX1bYejIyJ7qDQbp8OKGfLuHnyClYJeb6iLQga/0Mt99Wj8WAmC
	Lxlg81LzALPjFazs4gmPKzb8Hi4wbMHYz1WCi+E++Yn+jTG2a0DjbeiTKMMvh/Ib
	/cfCkvnjdEtFGn3kNcLGC4CWngNwkUbDgOzmeXX0y4GLBrR3POJyRvv0ph+8RAPo
	jhojyQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jsegr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:03 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd81fdcbc9so2444139137.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861842; x=1798466642; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GgZPlkyiolIGq+Yvhau6ZMmS0f2xCt8D3UWmnUu2/eE=;
        b=flR2+JxRpKhw03muvuxLEcIRfHDl8RV5aOslKbH9yG8iubuX/GIGUCahCdMy/r3zXQ
         kcNoi5TB/HbIefosXuGmBggYkF119nqcX/1GHivuYZqVDDHRsjs85vBrqD7YEB8Uh7NY
         1NjjlZkrxVbs1OfMpD+FyX9R8PKMBRI1+fmOo+cLvdQH/8S22Eb5frL7KGVlc2bgwpcz
         SmfxlDurMJTFqJOdWtm9Rm7YK2fJ1THSi1IVwKRoUAMQbjojDHmCA+JAY8mWehhDTqo9
         2C3tPgusdyVjdPRSPN2jpviOruyz8MWvSeIZ/QJPK5zPmVeDkcfUNuHKRX03dd49Z5gC
         +O7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861842; x=1798466642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GgZPlkyiolIGq+Yvhau6ZMmS0f2xCt8D3UWmnUu2/eE=;
        b=2aCszt7rmCwqnjxlCjWpWRxJyW3JESQOEDw9G+5p50OSnRRRJ7RfisyGJhLNNWFWWV
         Xt/EcPvk1LnBV3Zf5sScbpTr5lSThw7O3xyHJ7enEzc6mrQhTwYeRZgAKd+xqNmRfgsr
         pL0qwObxOi4k84xsI16E+9966OeYydAbYpezawzfQT8FvaFD37OlWAfAeU0K/1mWq+FP
         tcAgBCib1kjaogjqiNixuHgMzjbPJ9Fo/UwS/qfW4LTSs3fW/tXu5f1EYYVKNngO1W9B
         VfFWty/1XcS8Znc84fBxArvtAVvi0R6T9ofmuGlvWbWykCWyvfGnt5AT5MWbw9/K13sk
         XOTw==
X-Forwarded-Encrypted: i=1; AL+hErF99HIgI33Zmx6yPnKTT8GzwbggxWUy4wQ7gYUuFn7hPLajSz2i5TA5La46VuPJpqfoWfMCu+Q1oaBwoJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVdGVytwVxlTQEOIjnRsZTH8QaI1Bwo6iHUlA8S61jp1FWgi7c
	4kmMGgX+nBGh3pzRV5+vZXZEowBk3Xd+Z2M9+ZIw1TMUx3BVi5V3H0NVG6huQHk1iYv/LgCkBag
	TIgRvzegbxYGxKLWH/e3n3ZqoCdZe1SCwLo7PCo7NwWGs7n2mJlxjBiwUfG/5x0rWBRM=
X-Gm-Gg: AZFdTZetj+4VXd8ykETkFa8+pZCKaH0N5Mkw9koI7SjZBzgXBzvTuoT68vJuG5yt63N
	EqIJb/l30lHUIXCLV4kNsavt04CyCb4344zLpxzZWXDImMVg07UYoljX1Q7KZkuxoFnj2pJiR5V
	kYPrA8UahpM1tBaEc9Dw24iHs0J70Ai1zEd87HkkwRb8JZSodS4bcbUKsW0TFkdCaPlIKrw7QdL
	svoF/nTylXh3rhzHx0+vP/H2cgQCAhNF0VDz/V7YycBCBdSTy+JYcwTCaWj0pBonZtdMgZKF3aW
	3IzrDeS2kjsG1QrJy8hA1gjwy0vU2aGKJARKm2j4Uwcq8clT7NNtnfNeNM82nmb0gNmZcdDvCmu
	nqI2xwcWqeerB2EKzA1hcjN/u1NFPOj+6gaVsVuZ81A5HreFp6wbxH0vGj0drXKl9a2qm+o0mL3
	3Jg7pi1Q==
X-Received: by 2002:a05:6102:390c:b0:7db:2e75:9dbf with SMTP id ada2fe7eead31-7dd908b9090mr2318144137.17.1797861842045;
        Mon, 21 Dec 2026 06:04:02 -0800 (PST)
X-Received: by 2002:a05:6102:390c:b0:7db:2e75:9dbf with SMTP id ada2fe7eead31-7dd908b9090mr2318081137.17.1797861841482;
        Mon, 21 Dec 2026 06:04:01 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf86e05b8fsm1341269a12.0.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:59 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:28 +0100
Subject: [PATCH v3 3/9] drm/msm/dpu: Add INTF9-11 for Eliza SoC and other
 variants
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-3-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2320;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=wGzpA/84Q/Q+8C/WoPpwNjBcH/N48wd/Ejh1aA6DIRs=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTG/f0YbuqvXOVnnKWg4/W2qSM0rzs+KuffNE
 3hHgeVJY4eJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxvwAKCRDBN2bmhouD
 17J4D/0fY25WutYKoMpMJkSazlTb/FoemJsvyE/ChOBC+D2Pu+CFP9nuSLeYzCEKhOn4V1ZkliL
 gIVvJpXiWKZzc5yM87iG99wTAnhWL8IaS/P6S34hYfL5T83XbONbtSTP0bWAQqc9rtY7cYRCfda
 iZ4XP9tU7Pu7RCe+XbNlqNeNvwqJkpTf3WZngk+c2VCvIE5G0iVVHbPLhiB53ZHYFuV2EvUT3LK
 bJfROINEsfv+XO4IPvM5jI6s094beUlZVzolpuMLDVWBOCQdLvLOJHcBLFaSv5gJRnAb/Xd/zkc
 AHoE9uxggpbBwP2no1gniVJZa7vECTnicvwzolsmvofaP5pGt2VFYAks5SNlpNDHoiJXl5j8vee
 0wiY6hUku1NWKgoQo7bKO6RdyXUCMPryptr0mqHeIE/k5Kd6HE58H0h31WHkBxIoNx/odi9Antb
 hVSTcZpVSESZ/EVO8F3WXyJZsFx3RET2s3Dn/6w4l7ikB9BdMFFrAfTUB0VG2+Qb9xec1UwyNF8
 3jy8srlOR/QLJtc/O1i6zsqWUCY4Y3D5qbUHG78FtLLqKb3mWFf0xVcDvRDkBqLYqA4b4qNcaNO
 0+zd0Ru58S294eu/I5HMqPPDVEC6RwpdUycBtoUDE3JLXFMK9Ftgy/uVbaOfqa/5MNpyWlvuwHl
 7ogOdBzXaHdLQ1A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: 3DOWlb09U58KihyrS6wjeT6eyrtOAk9z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX2nz440/hMO4+
 5mqQzzi7TdapjdG/o424KIVBZXRPAZovoSZbOtXs26bxGOdIcJlLwoBWBPMnHn1i9iD88Pa4pjK
 KSY1bpAKhxYRYIAMeRwZGDT9CF1zE3g=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b2931d3 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=NQTCnAHhZfjL7tFg0p8A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 3DOWlb09U58KihyrS6wjeT6eyrtOAk9z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX9RTdnmDgGppL
 Z8iF+nwFZP6u49jFnVPXHFdzr/wMZoEUqgPQgcEHTAnLUOXDcuH38oaTSG/UDoptEKoa7jOvN+l
 /CcngDTdBCoHVDxLIkdJfOUMOsQf5ovMvWqbRyPHwFkbhuimtXY9UuhldxZgmJREI8aAaigrYna
 0GC2pfGO4RShqqd4of3HsoSTrvOqrIh9nkKViOwdMlKS31o22Rm/7qCho6vg3yR7G0zB0Y3Yet4
 CCM0szBsXaHwm+GfB5VRsLC/YetI9uZOLe61CuQyN5TZahPCNy2hPoz7BrRo8fYBp+AxYCBvLN0
 htVGAjKXb4f01KGNZS9GEzP3jlflfsNrWGDnYWaaSDde++b4IiKbqRwbgrRCpCRIzpszvQ39Yw+
 gHbZ6+aK0aTsLZXLgkHzsjSYStgwX180cquMlHcghe5uVhJjk2PuCpi59a1oE5uc/KXwW0TRJch
 YztKyb8phqKBHRTuSlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

Eliza SoC has INTF9-11 interrupts, Nord SoC 9 and 10.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

---

Changes in v3:
1. Split patch. This was part of my v1 of HDMI set, sent first time in
   August 2026.

https://patch.msgid.link/20260828-drm-msm-hdmi-eliza-v1-0-67843277de17@oss.qualcomm.com
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 15 +++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  3 +++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  3 +++
 3 files changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
index 5b7cd5241f45..f6d1f944f4ba 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
@@ -206,6 +206,21 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
 		MDP_INTF_REV_7xxx_INTR_EN(8),
 		MDP_INTF_REV_7xxx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
+		MDP_INTF_REV_7xxx_INTR_EN(9),
+		MDP_INTF_REV_7xxx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
+		MDP_INTF_REV_7xxx_INTR_EN(10),
+		MDP_INTF_REV_7xxx_INTR_STATUS(10)
+	},
+	[MDP_INTF11_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(11),
+		MDP_INTF_REV_7xxx_INTR_EN(11),
+		MDP_INTF_REV_7xxx_INTR_STATUS(11)
+	},
 };
 
 /*
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
index 142358a105c5..231809607be1 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
@@ -27,6 +27,9 @@ enum dpu_hw_intr_reg {
 	MDP_INTF6_INTR,
 	MDP_INTF7_INTR,
 	MDP_INTF8_INTR,
+	MDP_INTF9_INTR,
+	MDP_INTF10_INTR,
+	MDP_INTF11_INTR,
 	MDP_INTF1_TEAR_INTR,
 	MDP_INTF2_TEAR_INTR,
 	MDP_AD4_0_INTR,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
index 0e65bf5ddc4a..bdcc0caa4e4f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
@@ -226,6 +226,9 @@ enum dpu_intf {
 	INTF_6,
 	INTF_7,
 	INTF_8,
+	INTF_9,
+	INTF_10,
+	INTF_11,
 	INTF_MAX
 };
 

-- 
2.53.0

