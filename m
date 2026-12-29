Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559380;
	b=CPGQmOGqG/eRNAw5Y4uJN19tmnTUUSK1raVMJXQ5/sopchT9IUN1lya4+yH1jAlTSOHU
	 0Egz/c/Vxw/m5EaDjQr3wrCWNy3mHCYf6Vd3kOkoagQpoJUHT/hgUOPeLui/a3rvkf1fl
	 U3KMW0Z40VgxnBo6R9SWl589fKT0PA3gjeYiBlt1a2fRr22SN2GE9YjU5a0qkRV7LJ7HQ
	 fWKm1/WBpXXDOSjT4+Ngm6yMEtnpFqtgV+Qt5LD0ncly/lun8fkgkNYI62J2B9Luwv+L3
	 wM1Cs/N4sdJp+UApn8Y0EnBcsUPlaibJbtcIIkuKx21PLWA9DLXZuhmCTns9J4hStVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fiyyy6A6rq1lugRYPPaeUzdC3n8u1tbUWKoiR9KOyrw=;
	b=3MNAO9O84hcDrS7yjIxXaAbsqdbWDqGL0sq9JLHEL/d1Nc2gfXb6bvqkqWONbexlm4wQ
	 lokFGebZWSDH0Nkd9aQJBee2UMMjJJy1Bkhr7Tg+cPXEammuewPYw6gDi1MpV6VNyfKRM
	 EhctK+vHgRgMR/XWybuUgL0wLgn1g6/vdgqg27KQFHC3fRkG17R93OONjcbcYTn3UO3zq
	 rf61PLaKvSAlWxc4IxPxm3cNpoF93h8Zvr4YTYBghCwgj/bYpG5b8VWof/EbN9sw/WZla
	 1L8vAoKnDR5f3b2sjhzUDQ+jfJve9BtN6MmI1oyDVOxF3J/XkVLkF92mdmLid07bNBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbOAwq4s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cmW7ewBX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF858606A687
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF858606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbOAwq4s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cmW7ewBX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFVJkd1333814
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fiyyy6A6rq1lugRYPPaeUz
	dC3n8u1tbUWKoiR9KOyrw=; b=XbOAwq4s3Uk3AQj34WWIIbIqSt2nUFeE69QHqP
	y+sOk3LI4KUJMIfPad9Y+eOvBXe91s5x4B1i0fBbSzszW+LdHISCDNayJQ2Vpb7T
	vysPdZ/n+Y7cRrrs/pD+Tg7c7flCJGop6GDWEh/uSRLCw+brkrsd8ApqIO0ltqS8
	26YzO3yugTWa22nfkicRQJYy1X0T1VFNyBWkcTXqt4t47+h0hZeYl1X4F0PfDfUx
	eQUBYrvgIa1gO3klEzDgMMVOEFJR1MFB85rCu2c9VfY+8C3t0JDVZVw/VHZJCWIr
	yj59WE94JzLUcg1fnWxrQHhgi0R2v2d/bQq8bv40ONVABpfg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs3kh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:39 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc3799ae1bso3091763a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559378; x=1799164178; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fiyyy6A6rq1lugRYPPaeUzdC3n8u1tbUWKoiR9KOyrw=;
        b=cmW7ewBXiqvi/VBLCs6AqKmUZ7fciiV0G3uNG4Yd3+ZLZiAaiy9bSNFU5ZZhH5r17R
         uX9H4/WckF6JyjZ+1e6Wz9NJ20AfEG4RNZPmZw7ekSLs3f7KOjxLXmfCEhqj7UggC7K7
         rekNw1DsdyIz4YW92Toeh8INnJWKtxK8mK0ziADhb2tdgBeSAEaC4FMKxWOxI3z+jOOR
         L2sJX4MIcT2Y+sqrQ0ngKJkCyRTQulX1pwVZJuKWk3l8aD8ZAO02kSSHvHYiikxzm1cf
         RJKq4yiu8M8q5ubXONCJjz3G/nPGidrApzLDWtyBuVRbJHIAxJcabDhgumYcnp1pPjbQ
         KG8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559378; x=1799164178;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fiyyy6A6rq1lugRYPPaeUzdC3n8u1tbUWKoiR9KOyrw=;
        b=DCQI+4z/AWBeRWY1KUCy2Drzu+L42h5324WG8Vz117+lAxFFA6/1CQhPgQ5z7PWnr+
         UUeOzavDpLdtQeTUjH62+Tu3NY2six03DlkSVa3wIKLQXoqDE7u1ERr0s64NQIFWaqzD
         Us9ztAbfK34uLW/bRiph+4aGS70/DDZa20a8S0hQdlJtorSts+R4Y062yQfi6ei/Agda
         Qh8Yu3pPllWxspcpodoS13JhjHlm/5Od1gE0zm3RFIg8v6h5qyXH2pP3zs2K57AZtvm7
         EqLHq9KwxrwzitfObA6kSN7wNs66fObwkcTPTQLtWOfQ0lvk7fznDDIARxbVYPbea/ex
         cFwQ==
X-Forwarded-Encrypted: i=1; AL+hErEtmQ1FHAcF9ZGz/3efoBiEgjbAhAdf8aK6qznMS93ZJamCw7GC2/FEB+CivPmBMouVpHs7MJqZjDW4E+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQPFhgatBGswXLUyWJSQZvR1o0m18aABSxEE+uzf7tTNuAhXGi
	Vj3Hn0I0DOXF/ywU6wNysRzMMCz8M3z0buSaMvZoHS9IKkxenBUNeChxLzzl0hgbV0a3vqrEqbz
	JY5rcmR4h0TWQE8yWdL+QNwr3AHpGmIaDF0kObKTHs8CiMlSbdjUUAl/J9G0nt7pILkw=
X-Gm-Gg: AZFdTZessxNeOK0QBquzylWeH7p4V10fCR4rJ83Cpr7qJLW9yfLCw1itBtP8ae0YtV1
	iFOk9Vu93bkvTQ1aAvKMCybN33cv6r8Lmo3QdpqiSXAalQSS8y1GctZOmckwBrfE7tqBYWHipZT
	lStB8aoOikGXf39kke2dsFHa2i3l+EzmlqjEPKYm9iuaxKFKGWJTP9JLZRczanF75NBtBK3+rH/
	TQAVFM6S8GSPwJ9P2n23bk0Nkqj+0U1NHDRINIrr5uKQqeXWjXz/FBrUs6HPmSO4HCS5tj6+A8Z
	AM875aqaD7VAUpyEFayAwbdvzSHXXVvK6Ue1fLbCnnRZswvYrvtV1bhqd7ih7H1DO3vQC1MUUMr
	atGb1u+nmM1oDNEUw61Xqxmm2ncFuwntJMGJCY7g8wWjhJGsMKqZcl/tcKYIhjlMLIQGwP0avw8
	rJOeKn30oycQ==
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3bbbb7c6b85mr17605376a91.63.1798559378276;
        Tue, 29 Dec 2026 07:49:38 -0800 (PST)
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3bbbb7c6b85mr17605354a91.63.1798559377783;
        Tue, 29 Dec 2026 07:49:37 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:49:37 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Subject: [PATCH v5 0/6] drm/msm/dpu: rework layer mixer allocation and mode
 limits
Date: Tue, 29 Dec 2026 21:19:19 +0530
Message-Id: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIDWM2sC/22Oyw6CMBBFf4V07ZA+AFtX/ocxprZFmlCqLVYM4
 d8tLFyxucmZmXsyM4omWBPRqZhRMMlG64cM9aFAqpPDw4DVmRHFtCEYc+jdrbWTiTkH2YO4C8k
 11oKzGuXSM5htnTuXa+bOxtGH7+ZPbJ1uKkwIBScncPk4wMfqsYPEAEMrOG6YkZS09dnHWL7es
 lfeuTIHWpWp+mv2PkrVapGCN/hIFFNkx7Isyw9pFffs+gAAAA==
X-Change-ID: 20261008-lm_fixes_final-9b9a8d0d9835
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=5149;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=UkwgTwObrwovSzrR2B7kL3pvvsRwbBmJtP6gwvdDa3M=;
 b=9TAHRZuksNz3izPCKYCnCFj8gHjzIl4iC84Vw25VwVYNPty0CgmHAQMt+e1FwLS/vkoBvdkCa
 m6pqT0Wy8OFBeIY90ViPgaZlo7XVxv8m9ZmDQLMf3RfZRG8GHxH5bGc
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX/CdoLcitc5Re
 7GS6TkGrfCJ23vZ7zSTWZXLiV9BBCfZQpE7acW3KTjSjkdpXbY3BgCPg/jKtdcsG8tFbYOEs4ut
 hgPWUa+9wAdtD07FK5rsIORL99LrmBI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXzRxCewMtUoi/
 m0i0njtcsBI2KbQ7IHg7It+k7Apzk4sQBZ7gWPBTzNuwZ0weXLRcwcW1XUxEpyWsPWthmH3VIaZ
 uEy625+Dh/TCpD6ErDhMJfpZu+/gk5z5KPXW07C3aFssK67ukdJN5VbRfGUzDNrbeEuVep8e7Tk
 g+LI23knxduVjI+FuPwggf91T72FzURDQWAAQsTFSl9OPfhCwNThtyFGoTWBNmWid1iWCpGh8sh
 8YQJGM3hJRlZDCNFQWZySVX4n8THgvQHIluA6AjdExwBwdT7fJY4+KAfjstHBTheIA19KFoeZjW
 KBsuzGejo5XSBvb9++KTQQehVUet5Ktz8//b+NufWFKXoZveaqEkEBRkP5KUF+5YyWXLdWilkMt
 EaTMpqprkQPx2EYumCMFxqVoUnpaB+EGqn7fFc/AhDbhEhCfDZMFYHV/DNhNa6/3hm3GCn0Rtb+
 pThUjdlJNO9iTwbsusw==
X-Proofpoint-GUID: Cn-va42IB48uqOuuB2-uf63H2yUWrT7o
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33d693 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=EPWHmCs9L0cBIwG9as8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: Cn-va42IB48uqOuuB2-uf63H2yUWrT7o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

Currently, the DPU driver bases LM reservation off of the maximum
supported width for the layer mixer and an arbitrary MAX_HDISPLAY_SPLIT.
However, these limits are not hardware limits meaning that a single LM
can support higher resolutions.

Switch to basing LM reservation off of PINGPONG and DSC encoder hardware
limits.

This revision also adds clock-based mixer selection and a source-pipe
width guard for mixers without source split.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
Changes in v5:
- Drop Xilin Wu's Tested-by from the reworked PINGPONG/DSC width patch;
- Use div_u64() for the mode clock division by the mixer count to
  avoid unsupported 64-bit division helpers on ARM32 (Sashiko, Dmitry).
- Reorder the source-pipe width guard from v4 patch 6 to v5 patch 3,
  before the PINGPONG/DSC width-limit changes (Dmitry).
- Check the width per selected DSC encoder before resource reservation
  and remove the unused DSC split threshold (Sashiko, Dmitry).
- Rename the non-DSC threshold to single_lm_width and name the 2560-pixel
  DSC limit for DPU 6.x, matching the hardware generation it covers.
- Remove max_mixer_width from the newly added SM7250 catalog as well.
- Link to v4: https://lore.kernel.org/r/20261008-lm_fixes_final-v4-0-fa986071c3c1@oss.qualcomm.com

Changes in v4:
- Rebased on msm-next, resolving conflicts.
- Added clock-based mixer selection and reused the helper in mode
  validation.
- Added a source-pipe width guard for mixers without source split.
- Extended the catalog cleanup to newer platforms.
- Link to v3: https://lore.kernel.org/r/20260112-max-mixer-width-v3-0-f98063ea21f5@oss.qualcomm.com

Changes in v3:
- Rebased on msm-next, fixing conflicts
- Updated commit messages to describe the actual issue.
- Link to v2: https://lore.kernel.org/r/20260103-max-mixer-width-v2-0-ef5d3d246709@oss.qualcomm.com

Changes in v2:
- Dropped PP and DSC encoder width drop the catalog, they are now
  determined in the code by using the DPU programming
- Corrected DSC encoder width for DPUs < 8.x (2048 vs 2560)
- Link to v1: https://lore.kernel.org/r/20250514-max-mixer-width-v1-0-c8ba0d9bb858@oss.qualcomm.com

---
Jessica Zhang (3):
      drm/msm/dpu: check mode against PINGPONG or DSC max width
      drm/msm/dpu: filter writeback modes using writeback maxlinewidth
      drm/msm/dpu: remove max_mixer_width from catalog

Mahadevan P (3):
      drm/msm/dpu: split modes a single layer mixer cannot clock
      drm/msm/dpu: do not assume a merged datapath when validating mode clock
      drm/msm/dpu: limit the mode width to a pipe if the LM has no source split

 .../drm/msm/disp/dpu1/catalog/dpu_10_0_sm8650.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_10_2_milos.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h    |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_13_0_kaanapali.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_1_14_msm8937.h   |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_1_15_msm8917.h   |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_1_16_msm8953.h   |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_1_7_msm8996.h    |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_3_0_msm8998.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_2_sdm660.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_3_sdm630.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_4_0_sdm845.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_0_sm8150.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_5_1_sc8180x.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_2_sm7150.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_3_sm6150.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_4_sm6125.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_0_sm8250.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_1_sm7250.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_2_sc7180.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_3_sm6115.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_4_sm6350.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_6_5_qcm2290.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_9_sm6375.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_0_sm8350.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_2_sc7280.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_8_0_sc8280xp.h   |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_8_1_sm8450.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_8_4_sa8775p.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_9_0_sm8550.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_9_1_sar2130p.h   |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_9_2_x1e80100.h   |  1 -
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c           | 98 +++++++++++++++++++---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |  9 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c      |  9 +-
 37 files changed, 95 insertions(+), 55 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261008-lm_fixes_final-9b9a8d0d9835

Best regards,
-- 
Mahadevan P <mahadevan.p@oss.qualcomm.com>

