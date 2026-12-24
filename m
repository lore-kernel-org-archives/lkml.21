Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122571;
	b=IGrEL+erkz0wrF0ssJc6CviY8vwFVQkahaO9uo0e/xTmzIDpK2Dw22dA8KPaIw3ThYuS
	 1E/AktLrbPohyAW+ZStdwZjZuOEFBw1LJpYeUOWjc8M2/P3nQ5eLHaPDelsCKkqPcN7QB
	 p5CPuOTPwPqPrhcyFEjmph4iy0MuKfI1Ah1ZgMfOb3jxK+WSNmF0Q2WEnr5bDt7WYtfD/
	 bkiPlCvRlfxcqz/XOAvJccqwkM64Jw/2TnG+hmTO4W5zXqftITOsES6dXcaiOoDvBHa66
	 WyqCnRNcrD5hUSBBTQ9AM+Ky5u1/2RW96t5DS6jFBZ3VrnWoLuqPrWWVdyjrTbfA/qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s+NpQp6Zwt6+nRCP5Z4Qhsmo2FtkDI9aVzn1W/epu1A=;
	b=F0YawcegRvlHBmhvNEyQN5XQaQsJMc0s1ZUopRhYWgmD3JwsxSQN1ZeDeQU5PGBEQgml
	 ZuR2KSNaP14rdkUIqMn1WmBn6VlndJ0a+EJqdZj9BRigXbnXLQchATHQ2pNDGSPCapU/V
	 tdJwADpHtl8B++IgFXWt4u136W0E45Bd9H/zSEwAKIgRKbrxf+90qOyQnSQULr834wqJd
	 b1w+0e6QNVWRYQA6szjByFFZ4V6Ed9QEmEx0RXPQyszRYTZXA6prtCRlnRhzcFNshTRk9
	 qOqa2Z0mNSIw/Yyq1BAgweJs35SfH5VImwE8OyO2bykxcIsFaGOPKORgMkT2mmbUTOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pbPKZAr/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahtPX0++;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1984606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1984606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pbPKZAr/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahtPX0++
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3WDB1528173
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:29:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=s+NpQp6Zwt6+nRCP5Z4Qhsmo2FtkDI9aVzn1W/epu1A=; b=pb
	PKZAr/zuu518cIN37JeiPB75i6LYuIjJCWFZvqI3ikfL/qfccZUCPp1DyT5lVz6J
	/B62azZjKzgN92yBBLpP7LJxdLHKpcIvUim1LE6OYChb+CxZARRtbqzbHInlkikv
	4IC9JlDPhNXTpSoRt6tY0/wAx57aZ52k+WiwxRD77Tq5S/TgX2tJSwWFVK9MQTPw
	sROQRA2DqVpBMjT826NR6pTTfBMj7nQHiym34HcJsOEpUE6kn6UoJN/4yvONrXVo
	sP4BQLL3n26MhygZ/Ojox07oDM5sVHyTZ4o0PK1bVfAldETWgtzt9Wge6I5i06il
	pBD2XyQbmI7mL4Q9vRiA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamu1p5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:29:29 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7ebe3b548so11682657b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798122569; x=1798727369; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=s+NpQp6Zwt6+nRCP5Z4Qhsmo2FtkDI9aVzn1W/epu1A=;
        b=ahtPX0++RhmO/aibbk99NHj1QBO+7MTfdf5Gg+q3hs8SAl85PSPtyc9nS+y1NorQzr
         M0ouUW/ZQAQCvCRlQaOsFv2uZRGCwVtxxDWbxQg4wVn26ncVFdGBOuaqIA8uzprp/574
         jDlsoH8Lzg7mabMRywDL4cifNgESFEWNibGmfgeF7eNM9BBTXJZ8zZFrxSOLGkb6CZWT
         9KbZgIrItTFE2KJsnxympg11fNIGaOJ2dSTO4DJJ3+udNt8dyj6rNsb+aJ8k8evrebyu
         TiZUXEMgfYoUt6iZtbTcX0teiqThQ6dWxye0ieYOucnEnYyMJrBNt3Q2/En5wDHKP9Rs
         akVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122569; x=1798727369;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+NpQp6Zwt6+nRCP5Z4Qhsmo2FtkDI9aVzn1W/epu1A=;
        b=rAHcp4iV0sDGJ/cgGdbTO88bq4u9HEMyofxB1uIfdYmCWZpab6vUtCFQwT8diu8kZz
         Xk6g5GzblyvrcqcUyN6T0tjbMEZhasNtp08+5OKNV0mHNEosTpgO+9p0g2z1660QgGCH
         WqIFX6j5g6lJAdquj8KJ/aAQgo8mUA0oQdTwdZHAAlCpBISlXbJrCLwhr/63DRnfYryh
         vZz/aZdumStYp7MRcyRkBSPVVndM+CnrCcZRxepVa8wp9JYdpqSJJg9V1wfrx6E/LRcs
         E/SZdlwjgpWYTEywzZJKRkonq944cmAZhARgrBaSGjt7VB/xJITnO/yyJDCFBw7Nw1NH
         2OeQ==
X-Forwarded-Encrypted: i=1; AL+hErEXtDchIX9k5EBlo1/n4i3d7VYJf/t1Lk0G9ik1V20lGwD+M0XBvx6rjgayaBhqYdKq7JA31DkyxF0lCBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5PVHIbGnPNT+hygPNPrVKZYCd1l4vWXRIcQag3FKqUO9Za/5O
	pJaQb0Ik/304v1MdnxzZSZcmo3u01bZaxzK8cf0UXSsd4kKwxZW9BizBb+63aoOnIv2G69UInot
	oNLjAz3w4UGrX53dO9xnaFZlW79RlyfF4PAigMuvRBa1IQD/xX2K4AhULIVsWc5kRhyA=
X-Gm-Gg: AZFdTZcvVpDWflzUbAUcXnrepnWP0bLjcUIxN0lc8Hiyz5NexbuYfiquhIwc62coN7k
	4MVxx8ZdUv7QqpvqUPeUEJQdR5qjKO056dt63ZQZj1KL1rALI2oKXYL8CZAT2uQr6cfVveBtmK1
	pjdgEF8DAVbUgVd0Xj8PTLt3QnM8je8L8thMOhYf1aEE3o8XdABtyJwZpmG/20kXLW4vVpIi7kj
	5zG15iHmrMvAy8ePSyxQl6H/uHQylZrDKgYsYD9vVwYsVUqelbSsm8J2FIHPS/r+lJWq82pSnAG
	sU+MSo44A5D59LCKIJzfcxkv5iTxNUxAeHBJyzV4crzwPRUxwHUN1dEzgj8ntmiKZQVENUNpEhd
	1gpUeSn73t+pZmhcqkCfg6xOf5qrBlVSf2grJxse2a9c+QiMdSA0U685C/730124jBak4cR8nCJ
	nqcB/UTlmHTBhDtd/soNgxbksMglcHSDmd228OsXjRMOxhlxFfSSWOPmE=
X-Received: by 2002:a05:690c:f88:b0:8b4:cab7:9b72 with SMTP id 00721157ae682-8b91936a827mr27214067b3.61.1798122568798;
        Thu, 24 Dec 2026 06:29:28 -0800 (PST)
X-Received: by 2002:a05:690c:f88:b0:8b4:cab7:9b72 with SMTP id 00721157ae682-8b91936a827mr27213867b3.61.1798122568166;
        Thu, 24 Dec 2026 06:29:28 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecb6f3sm77097897b3.29.2026.12.24.06.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:29:27 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Beat M. Liechti <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Federico Amedeo Izzo <federico@izzo.pro>,
        Zhongyuan Zhang <zhongyuan026@gmail.com>,
        Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] drm/msm/dpu: clear stale mixer state when reassigning CRTC resources
In-Reply-To: <20261219154003.33024-1-beat@softbase.tech>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech> <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech> <sashiko-outbox-279606@kernel.org> <20261219154003.33024-1-beat@softbase.tech>
Date: Thu, 24 Dec 2026 09:29:24 -0500
Message-ID: <179812256487.2039800.15463528572196046351@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NyBTYWx0ZWRfX7luzsc5J+vyE
 xnsh0CukiRIAGqIfMVYDZ/3jyszEDf7XXJM76LK3e3oVYKFWVC3f8UldksXc4t2QBG+43hquoMO
 AMz/BIlB/C4xap7TMhOYRjWHY37O+3A=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2d2c49 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=6jbKIeu7AAAA:8
 a=ce_DQm_W7C9VyS0JJfcA:9 a=kA6IBgd4cpdPkAWqgNAz:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-GUID: x5TMI_A7S08hT34TahZi6ggwMUUtjcEw
X-Proofpoint-ORIG-GUID: x5TMI_A7S08hT34TahZi6ggwMUUtjcEw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NyBTYWx0ZWRfX7qIdqPqgtSqh
 58kQZy+dhW1bgiSaXJkmEqK/PSsTXJcvMKHPECfhOGatpjadjzAoKAs7mvUYg+pUCXmNZ6UihwJ
 F27QpFHWw8/Ftn3wxpM6UDDfyby/6Pbo/WsIJr9vINvOXQ7cR3SDM/DfS0mju12R26Wivfil3oT
 jA0lJxcDNbJpiWwUbGdHWG+OgL9bKF3CkfCj0/6bn0C5GLG6jFPLoCvZU584766gDlS+AgaV9bJ
 QT7WCiCN6foKd7oBAu+Itjdgzi3+fy6PrdbmmbK7y5KoZx6TYRb8K86Q/wAnywwL5GHfq3NM1dw
 Q0IfJhl6mohp8GA6RrrxPopoGOa/LIU9znMWMVQORmqXz7jR/5RNulCADCuX1bdIebhBP6grhAx
 JySC7kfel8GTAbXlQpS2uwo94fBVxICyRdf/1S4JjALzf6Gc2BYaw/7DsJGMQiGv/0jyl7+7FiQ
 YYVM7DPcxnz48YTQZIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240057
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Sat, Dec 19, 2026 at 04:40:03PM +0100, Beat M. Liechti wrote:
> [...]
> The Sashiko report is valid: with patch 1, a modeset that also clears CTM
> and GAMMA_LUT can leave PCC/GC enabled in the DSPP behind the reused
> mixer. I will fix this in v5.

I reproduced this with v4 on the Eliza EVK. A writeback session with an
inverting GAMMA_LUT followed by one without, on the same or another
CRTC, reads 0x204060 back as 0xdfbf9f.

v4: https://lava.infra.foundries.io/scheduler/job/748480#L3901
v4 + fix: https://lava.infra.foundries.io/scheduler/job/748480#L5880

Since a DSPP is wired to its mixer, reserving it whenever the mixer has
one lets modesets disable unused PCC and GC. Here are the main dpu_rm.c
hunks on top of v4:

@@ -332,13 +332,11 @@ static bool _dpu_rm_check_lm_and_get_connected_blks(struct dpu_rm *rm,
 	}
 	*pp_idx = idx;
 
-	if (!topology->num_dspp)
-		return true;
-
+	/* The DSPP is wired to the mixer, so it always goes along with it */
 	idx = lm_cfg->dspp - DSPP_0;
 	if (idx < 0 || idx >= ARRAY_SIZE(rm->dspp_blks) || !rm->dspp_blks[idx]) {
-		DPU_ERROR("LM_%d, invalid DSPP_%d\n", lm_idx, idx);
-		return false;
+		*dspp_idx = -1;
+		return !topology->num_dspp;
 	}
 
 	if (reserved_by_other(global_state->dspp_to_crtc_id, idx, crtc_id)) {
@@ -358,7 +356,7 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
 {
 	int lm_idx[MAX_BLOCKS];
 	int pp_idx[MAX_BLOCKS];
-	int dspp_idx[MAX_BLOCKS] = {0};
+	int dspp_idx[MAX_BLOCKS];
 	int i, lm_count = 0;
 
 	if (!topology->num_lm) {
@@ -418,8 +416,8 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
 	for (i = 0; i < lm_count; i++) {
 		global_state->mixer_to_crtc_id[lm_idx[i]] = crtc_id;
 		global_state->pingpong_to_crtc_id[pp_idx[i]] = crtc_id;
-		global_state->dspp_to_crtc_id[dspp_idx[i]] =
-			topology->num_dspp ? crtc_id : 0;
+		if (dspp_idx[i] >= 0)
+			global_state->dspp_to_crtc_id[dspp_idx[i]] = crtc_id;
 
 		trace_dpu_rm_reserve_lms(lm_idx[i] + LM_0, crtc_id,
 					 pp_idx[i] + PINGPONG_0);

The rest is in dpu_crtc_check_mode_changed: check that num_mixers > 0
and every mixer has a DSPP, not just the first. Feel free to fold this
into v5, or I can send the full patch on top. Happy to test v5 here.

Tyler
