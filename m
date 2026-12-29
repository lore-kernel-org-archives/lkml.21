Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559402;
	b=uq+XDJ0cWLv1ANVv9ttkOxkVkT3xz9cZGn/XzTJyyn1h58x7JJOyPyMNU0Qvd12wu/tG
	 MWbY7A0tcc88tedWaJxX0xJr0XDaKACfHtvHJ8H7BDMrS9FLcXSDt9L7mUP1A2+SDnPHH
	 8hryqPzjiJvN2PBDUEaTrmK6GU9m1FB2Up16sA3kksS/IDWCAm1W1NcltBCwljX3XFbKa
	 LxZAHAn9x30v0DQ0+hcg58QfueH3TNBQ9CCTyHJCudaZLS2DJEg2U6W6q3ifJnrl8DEbw
	 UmIXFWqToBg9N8Epw+ZJ/El20biNE/baIDoKfUHv41aRsS6NNDLz6Q+VmEPOmT8NbYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oIBnX106Implvo0Uf1V2aSF45hp0+ehQgiAGSl04vH0=;
	b=GjIt7X/ZEFR5zBygK/kuYfM7P6c8pYIZIZ+2mBAg4v5kgqCaIXQna6zH8DP87tjiiqro
	 F61zEBZY2vmlScXSqGELfwWaUGhKCDN4H0uneHpJz4lv81uNF/Uzo/tUfIUmg++vl11eC
	 cDduyVKy3BtI8NXtqhhpAheAwfq32toIz9Wvb9FzEOtD20H+vjxjFobY8hDUHG8Z0ql3h
	 dt7sTh0gbYyELlXRTk+JgMrDKDqohHqM7Ff1+bS710aSZlhG5cNN1AVaIwFE6wMHLUdz5
	 wfkwvVfvI9G1n/FbnueZt5PWEDl4PSa321sw+GA1hM9TL7beawMgv9SV2tHG2MiM1EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=po0C2Y8C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XwQvZsgF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B2D606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B2D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=po0C2Y8C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XwQvZsgF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFVUne3691711
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:50:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oIBnX106Implvo0Uf1V2aSF45hp0+ehQgiAGSl04vH0=; b=po0C2Y8CO3MZdwFL
	dSji4q/KoNHzjL4toc6DJ0Xpn9KxKZW7tDrQl/PAWetnq1jCxpGGw/k3j/lp7k3N
	GfxO1Jdor84DSkBRud5wAgSlP6azXHiMJNYrFtnVhrqAhjXB33nW/BZfyB6Nu3zB
	Lshyr/5uQWNA5u7y2awRZ4GiZz4n1CwmNpX1s4ga9Eb9OF+ToPHf3r3uGRUiSb1d
	EGl/G1x8X7coZOr18W45fFMmIlxMEJHbi18r5WYtp5znmG3exE8sYaa+GJ3sjwIG
	ELd1Ug7pN7SB6ezBxQYTQ70v3EOb0OZYC1mA7y3uTWaSmn1u9cIFIR+cmzOYBcw4
	Usu/PQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7kfv1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:50:00 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f75b246980so47287495ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559399; x=1799164199; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oIBnX106Implvo0Uf1V2aSF45hp0+ehQgiAGSl04vH0=;
        b=XwQvZsgFRr8o2ZnbBNaI040HUkAP0R/5GDNkhL5ISXWcEw5O/5aV1W3tugi61hCuC2
         71Iv0FPnJ4rcTPTRFZM044UiuWfs+++gVSW1RJ3ZGBYHsfLH9IVScwZ11fqe/pia0hrs
         YHcjS57V68KW2XJBVi9QV07OCIEZMk9a6ReW3aWvNkCpcbcXEetvyPGGUByHjzYiNYCR
         abPOck5AloA6OLO6sTd03I5alZd/08wXaw0flsagLqXJCBY/ROQcHWyLziCVs3irPM5o
         9nyNcgGvSlkBjbPNuuKrKvy9XZi9h5X21Uw7C6c8ggDwMcnk1toqq0Rd0YIFRPEKGh3o
         eJvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559399; x=1799164199;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oIBnX106Implvo0Uf1V2aSF45hp0+ehQgiAGSl04vH0=;
        b=aKYuMGOsA6XROdCeEPbcJNcMolGONqtAdDDhTmm4/vauE5S7BzD7M1oE3aZRrxKTI0
         J3zu4RbWMydgDjDyeeYFnc4yWHcy2qsHWaM6FQWXjYE2bg2fMa6DA/2P5cc0IIxZMFGD
         6PaayTxkdY7F1gibY0k44yt395jx9QN06afCoDJtOjjbKz3NHKQFqP4nD8m+BXPgIJ7X
         +BwD/qM/Sf0Pb+jkOKhA9/Lz4BANZPW2GUx2HbjJPFFFJ9Cx3v8Jw4qJA/uBoFEZSWHN
         O4Y5IGbuB5qfvjIicIadI3hwPucsFx8ls0TkIYvNHvILUTjwtIR91N7u6sS0LFla9ZJf
         r51Q==
X-Forwarded-Encrypted: i=1; AL+hErG+FMJdoNDDXP5CCq/DVFy9fYAzMMydvbR8kjulAFOtGou7ML1CRn4Nwv30fbGzfZksHpaNcCw1UpvRNI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsfaXzkedNrFRYrwEi5gKvDEBBRreVQLwZouZ4hX6R6R+8IKOs
	oP4aMpmrqCroN4P2FtlkfDWkHzNC27aLxeECy5qeT7TExyM7Qrfesyn++XGk7hCejofjBipUEQD
	tRwCiSoSrVikpX4YGpXhUHxTqTuSTxuzyQ2+AywooLwzu7qdL21a3KJL8zy78CyE8smY=
X-Gm-Gg: AZFdTZdUrScaB1ULOEvXKWQQMYX1HlnawhZgPC0dO1MT0TsdF1KWMeE9xlBwMpj1Krm
	jVFtT61LzGdCDnWoBvfVATbtRKXPuUky97vHxENWg8iwh7cFaqNP5xWWLKb5T/FYqHCNv2S1Ilt
	TQbjBwIqxE+Gt4Ixb9CwASSj8IWig+i5wqMbMxhmPOZK2dMRGjzMSfT0LUwxS4C0Zw00aB9YSiq
	iDKIQkfup5ag/YK68PuKQhpuXhgr49nfbo1f2hct9MRg4COmy6s/8vOOKsEnPEH2b6nvCcyaOSw
	25pbXScYNvpqyDNWFOCLFO4MxWtIGDcKkXXNSkw2os5L/sb9KNSCrdAPvNvBIcqa5zIcXIA60Qe
	Ab/nvWYPo9WyAJo/3SNXC5dV9sb3Jz52BCfctTVpfi9ZRYQPz3cqkXINVQYSAY5d+A7XyWImJYB
	MSxadegBipWg==
X-Received: by 2002:a17:90b:2f87:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3bbbb481990mr13704068a91.17.1798559399121;
        Tue, 29 Dec 2026 07:49:59 -0800 (PST)
X-Received: by 2002:a17:90b:2f87:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3bbbb481990mr13704050a91.17.1798559398637;
        Tue, 29 Dec 2026 07:49:58 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:49:58 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:23 +0530
Subject: [PATCH v5 4/6] drm/msm/dpu: check mode against PINGPONG or DSC max
 width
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
Message-Id: <20261229-lm_fixes_final-v5-4-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
In-Reply-To: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=8472;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=I/V6T7Q6rbuLVjMdDD+VT9j+hpSlTY1ZkOxMeRfshCo=;
 b=uHHth95aLNQJp+AjghtlxEO/dtQV7gfCrK//lBu3RW4uyOAWsgOumUp11igTg1BWORz6Isnes
 6DkL9bPePq9De7GAwsTlSA4gNGabX/If6tiwnBZKJ50mi/Y1W+znHMv
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX8sphyUSEG7tm
 +A3RJnUkj15ybhyj9d8QiOSvtmNpOr0eOBZWHFwq/ss/ATai1nh5ZxbbeQF9i6L9ONjcNCFoD65
 RHzA/+Ihji/5W7gWREiUC69AjfkU9jo=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b33d6a8 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Q3raJ5aPsQHMuaouVC4A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: dOhxc-s_Ak9CFX68rTWiK1HRvCKZdFyZ
X-Proofpoint-GUID: dOhxc-s_Ak9CFX68rTWiK1HRvCKZdFyZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX9Drf4JQex/T6
 /avwTYhZR1FtGkBcAlVY1GT924680LfNniJPVFMeUAx3aR3ePP5wveYkJpvHiENhlrisHgLuR2h
 i8omo6n9ZpNZNSfq72PJnIxu+QP19hjsidLv/giwnEosrX+EnIfxlCwOS+iEdbr+DJCnDC3zQxa
 HfBtqmOTtvS7r0F1Y0hgpAEh8wIpj4kMbk3zMUjriHmja3PH+c0ROlDIFZ43pLhSZLP+nefwh02
 IlU7MOriJHgz6bADpdlFIU4PZuYhLwl3x3jxekbV3bYfk6qnQ4T13uE84d6dSS3pcYmgnCABt9f
 A4OxjWl3YnTdo72PJGLOYHGvdW7vv20FoyxReI7mo06N50pJQfv+pNyhicEry9Tvfm+GYMHBo7b
 PjplaoROi9J9m2lnimq6YwWb/QgSo6sEsmSgwuNSJfuiRdfN6SF6RSRqLOyYVRLjN4S0DbmP/Ym
 esYJLY9pW8HQWYZ46cQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

From: Jessica Zhang <jesszhan0024@gmail.com>

LM block doesn't have a hardware buffer (unlike PINGPONG and DSC
encoders). As such, don't use ephemeral max_mixer_width and
MAX_HDISPLAY_SPLIT to validate requested modes. Instead use PP and DSC
buffer widths.

While on the DPU 8.x+ supports a max linewidth of 8960 for PINGPONG_0,
there is some additional logic that needs to be added to the resource
manager to specifically try and reserve PINGPONG_0 for modes that are
greater than 5k.

The layer-mixer count for a merge-capable, non-DSC mode is chosen by
dpu_crtc_num_lm_for_mode(); feed the PINGPONG/DSC derived width to it as
the split threshold in place of the removed MAX_HDISPLAY_SPLIT, so the
pixel-rate floor added earlier keeps high-refresh modes that now fit
within a single PINGPONG buffer split across two mixers.

Signed-off-by: Jessica Zhang <jessica.zhang@oss.qualcomm.com>
[DB: reworked to drop catalog changes, updated commit message]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
[MP: rebased on msm-next; fed PINGPONG/DSC width into
 dpu_crtc_num_lm_for_mode() instead of open-coding the width test]
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c       | 68 ++++++++++++++++++++++----
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h |  7 +++
 2 files changed, 65 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index fd0905cb0a10..d694fb2366d8 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -759,6 +759,22 @@ void dpu_crtc_complete_commit(struct drm_crtc *crtc)
 	_dpu_crtc_complete_flip(crtc);
 }
 
+static int msm_display_get_max_pingpong_width(struct dpu_kms *dpu_kms)
+{
+	/*
+	 * Note: While, for DPU 8.x+, PINGPONG_0 can technically support up to
+	 * 8k resolutions, this requires reworking the RM to try to reserve
+	 * PINGPONG_0 for modes greater than 5k.
+	 *
+	 * Once this additional logic is implemented, we can probably drop this
+	 * helper and use the reserved PINGPONG's max_linewidth
+	 */
+	if (dpu_kms->catalog->mdss_ver->core_major_ver < 6)
+		return DPU_1_x_MAX_PINGPONG_WIDTH;
+	else
+		return DPU_6_x_MAX_PINGPONG_WIDTH;
+}
+
 static int _dpu_crtc_check_and_setup_lm_bounds(struct drm_crtc *crtc,
 		struct drm_crtc_state *state)
 {
@@ -766,13 +782,14 @@ static int _dpu_crtc_check_and_setup_lm_bounds(struct drm_crtc *crtc,
 	struct drm_display_mode *adj_mode = &state->adjusted_mode;
 	u32 crtc_split_width = adj_mode->hdisplay / cstate->num_mixers;
 	struct dpu_kms *dpu_kms = _dpu_crtc_get_kms(crtc);
+	int max_pingpong_width = msm_display_get_max_pingpong_width(dpu_kms);
 	int i;
 
 	/* if we cannot merge 2 LMs (no 3d mux) better to fail earlier
 	 * before even checking the width after the split
 	 */
 	if (!dpu_kms->catalog->caps->has_3d_merge &&
-	    adj_mode->hdisplay > dpu_kms->catalog->caps->max_mixer_width)
+	    adj_mode->hdisplay > max_pingpong_width)
 		return -E2BIG;
 
 	if (!test_bit(DPU_MIXER_SOURCESPLIT, &dpu_kms->catalog->mixer[0].features) &&
@@ -788,7 +805,7 @@ static int _dpu_crtc_check_and_setup_lm_bounds(struct drm_crtc *crtc,
 
 		trace_dpu_crtc_setup_lm_bounds(DRMID(crtc), i, r);
 
-		if (drm_rect_width(r) > dpu_kms->catalog->caps->max_mixer_width)
+		if (drm_rect_width(r) > max_pingpong_width)
 			return -E2BIG;
 	}
 
@@ -1390,17 +1407,17 @@ static int dpu_crtc_reassign_planes(struct drm_crtc *crtc, struct drm_crtc_state
 }
 
 #define MAX_CHANNELS_PER_CRTC PIPES_PER_PLANE
-#define MAX_HDISPLAY_SPLIT 1080
 
 static u32 dpu_crtc_num_lm_for_mode(struct dpu_kms *dpu_kms,
-				    const struct drm_display_mode *mode)
+				    const struct drm_display_mode *mode,
+				    u32 single_lm_width)
 {
 	u64 mode_clk;
 
 	if (!dpu_kms->catalog->caps->has_3d_merge)
 		return 1;
 
-	if (mode->hdisplay > MAX_HDISPLAY_SPLIT)
+	if (mode->hdisplay > single_lm_width)
 		return 2;
 
 	mode_clk = dpu_core_perf_adjusted_mode_clk(mode->clock,
@@ -1419,6 +1436,7 @@ static struct msm_display_topology dpu_crtc_get_topology(
 	struct drm_display_mode *mode = &crtc_state->adjusted_mode;
 	struct msm_display_topology topology = {0};
 	struct drm_encoder *drm_enc;
+	u32 single_lm_width;
 
 	drm_for_each_encoder_mask(drm_enc, crtc->dev, crtc_state->encoder_mask)
 		dpu_encoder_update_topology(drm_enc, &topology, crtc_state->state,
@@ -1426,6 +1444,8 @@ static struct msm_display_topology dpu_crtc_get_topology(
 
 	topology.cwb_enabled = drm_crtc_in_clone_mode(crtc_state);
 
+	single_lm_width = msm_display_get_max_pingpong_width(dpu_kms);
+
 	/*
 	 * Datapath topology selection
 	 *
@@ -1454,7 +1474,8 @@ static struct msm_display_topology dpu_crtc_get_topology(
 		topology.num_lm = 2;
 	else if (dpu_kms->catalog->caps->has_3d_merge &&
 		 topology.num_dsc == 0)
-		topology.num_lm = dpu_crtc_num_lm_for_mode(dpu_kms, mode);
+		topology.num_lm = dpu_crtc_num_lm_for_mode(dpu_kms, mode,
+							   single_lm_width);
 	else
 		topology.num_lm = 1;
 
@@ -1464,6 +1485,26 @@ static struct msm_display_topology dpu_crtc_get_topology(
 	return topology;
 }
 
+static int dpu_crtc_check_dsc_width(struct dpu_kms *dpu_kms,
+				    const struct drm_display_mode *mode,
+				    u32 num_dsc)
+{
+	u32 max_dsc_encoder_width;
+
+	if (!num_dsc)
+		return 0;
+
+	if (dpu_kms->catalog->mdss_ver->core_major_ver < 6)
+		max_dsc_encoder_width = DPU_1_x_MAX_DSC_ENCODER_WIDTH;
+	else
+		max_dsc_encoder_width = DPU_6_x_MAX_DSC_ENCODER_WIDTH;
+
+	if (DIV_ROUND_UP(mode->hdisplay, num_dsc) > max_dsc_encoder_width)
+		return -E2BIG;
+
+	return 0;
+}
+
 static int dpu_crtc_assign_resources(struct drm_crtc *crtc,
 				     struct drm_crtc_state *crtc_state)
 {
@@ -1490,6 +1531,11 @@ static int dpu_crtc_assign_resources(struct drm_crtc *crtc,
 		return 0;
 
 	topology = dpu_crtc_get_topology(crtc, dpu_kms, crtc_state);
+	ret = dpu_crtc_check_dsc_width(dpu_kms, &crtc_state->adjusted_mode,
+				       topology.num_dsc);
+	if (ret)
+		return ret;
+
 	ret = dpu_rm_reserve(&dpu_kms->rm, global_state,
 			     crtc_state->crtc, &topology);
 	if (ret)
@@ -1650,13 +1696,14 @@ static enum drm_mode_status dpu_crtc_mode_valid(struct drm_crtc *crtc,
 						const struct drm_display_mode *mode)
 {
 	struct dpu_kms *dpu_kms = _dpu_crtc_get_kms(crtc);
+	int max_pingpong_width = msm_display_get_max_pingpong_width(dpu_kms);
 	u64 adjusted_mode_clk;
 
 	/* if there is no 3d_mux block we cannot merge LMs so we cannot
 	 * split the large layer into 2 LMs, filter out such modes
 	 */
 	if (!dpu_kms->catalog->caps->has_3d_merge &&
-	    mode->hdisplay > dpu_kms->catalog->caps->max_mixer_width)
+	    mode->hdisplay > max_pingpong_width)
 		return MODE_BAD_HVALUE;
 
 	if (!test_bit(DPU_MIXER_SOURCESPLIT, &dpu_kms->catalog->mixer[0].features) &&
@@ -1667,7 +1714,8 @@ static enum drm_mode_status dpu_crtc_mode_valid(struct drm_crtc *crtc,
 							    dpu_kms->perf.perf_cfg);
 
 	adjusted_mode_clk = div_u64(adjusted_mode_clk,
-				    dpu_crtc_num_lm_for_mode(dpu_kms, mode));
+				    dpu_crtc_num_lm_for_mode(dpu_kms, mode,
+							     max_pingpong_width));
 
 	/*
 	 * The given mode, adjusted for the perf clock factor, should not exceed
@@ -1677,10 +1725,10 @@ static enum drm_mode_status dpu_crtc_mode_valid(struct drm_crtc *crtc,
 		return MODE_CLOCK_HIGH;
 
 	/*
-	 * max crtc width is equal to the max mixer width * 2 and max height is 4K
+	 * max crtc width is equal to the max pingpong width * 2 and max height is 4K
 	 */
 	return drm_mode_validate_size(mode,
-				      2 * dpu_kms->catalog->caps->max_mixer_width,
+				      2 * max_pingpong_width,
 				      4096);
 }
 
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
index 7e0dfed99c71..7cd09f743861 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
@@ -24,6 +24,13 @@
 #define DPU_MAX_IMG_WIDTH 0x3fff
 #define DPU_MAX_IMG_HEIGHT 0x3fff
 
+#define DPU_1_x_MAX_PINGPONG_WIDTH	4096
+#define DPU_6_x_MAX_PINGPONG_WIDTH	5120
+#define DPU_8_x_MAX_PINGPONG_0_WIDTH	8960
+
+#define DPU_1_x_MAX_DSC_ENCODER_WIDTH	2048
+#define DPU_6_x_MAX_DSC_ENCODER_WIDTH	2560
+
 #define CRTC_DUAL_MIXERS	2
 
 #define MAX_XIN_COUNT 16

-- 
2.34.1

