Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728060;
	b=G/JH6xHvDaU39INvvmfzYpXafQizPnguv9eK0lyZgmMk5NaZ9Ac38fY5f0w6JbIZTZe3
	 uqKuFuSUjGSHFjek3m0fBLhOrpMjiW3qAA8GIHbx7k/9iWwSayBsScwooR9zHi/oC/ztr
	 jEuSHm0jatnWCiM7oWYZ0hBEXWYBIyW7L2dPH2aMyNAREuMcBUuCxsy+PfO4oOrqpKb/L
	 z7emy/z+Dl8JeXkYlVHS4Y5QpBzmVnsHvLglt3Z67H8uMT2dY1UADs/lpD75jjpIivavs
	 CdhDfTvLinHFA+OrCqtMYy6sjjduYxsmD/PLu1Ico2JPYfIMi4u1JxLsAZu9k8rl67Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728060;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RLpxalVIVTRuML6V8L3AR8+jf1m3NusB0wIsMsvTkpI=;
	b=u+mod/I8k1l0Jqkryw5/byBzZsIJCdUqES5SAWssJv8m1ncsSjuokLEi5GwKTOR+QPwz
	 QLEd1gHmSHGBpB73FfXH6BvBlKTjDC23DXokvnoFS9Ajo1HO7ojZEBkdl2EX7g5NxtcBg
	 wPcZlFUo2qlB21Nz2uTvUK7F0NojaI41dhMejqmruHvHBVeUP5YKy52bypF4qc4FmUpil
	 MLSNE2PkGS3hEeiHVVNRBa79lWCh3IY/FTXhUMCt+URAWrPN2FKnW+LBXrC7/T+1wPqin
	 y6i9DwkuK8BPpEbJsYv9aFzEy3OVNTdzvkSD6JiHCBtIDILqxq0p+9M5WGF6TdYiChg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TNicTHoG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpG+cjJt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A2F606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A2F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TNicTHoG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpG+cjJt
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Qxqc2100377
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:07:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RLpxalVIVTRuML6V8L3AR8+jf1m3NusB0wIsMsvTkpI=; b=TNicTHoGIqMEiYMP
	jtLsaYA33tTXah6vzN8UQwqxwdkCiITR+GV98285spQCegobxPiYQKTJAb/ZlEbK
	D+YDESuQmkhtRqcuwTm4STypnsqEmcz06IN8z3uBWS2Hp2dQxWe9XM1rnQTow/TY
	wC+9+wfJ81srLmUpTUmS6T709Iib5i0n2GAtWJqGN7GgL0Axq3OI454eN+K6u6p0
	V8yP2C+nVJ3z0VqHioxfPLF1+1K1OjzsLAnjjcwav+P8xR6r0CLqp/0640etf35V
	ktKqlaRVsaWe+fylWrspvfLfr2W3SFgJ+YaaStVhV/u109Row/lHbw23WbchcT0L
	KhsL+Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gj5d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so825626985a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728058; x=1797332858; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLpxalVIVTRuML6V8L3AR8+jf1m3NusB0wIsMsvTkpI=;
        b=SpG+cjJtt1t3k8mGAiuTObjAElrAr98j7ZU7hbv1KEhI+BVMAX6Vfme6jq4+HKjHlE
         IpIz7A7D3MAEh3bF6KpatwpS5h2Kt4dZOawtFZFXxNJx+9o8iNr9cxxcmoxa54JcQJNU
         cD0W2sLLq087c0yW5Ah8chtyqzYrUDS9qESNLHPT9+8CsLDISrQwynOhs/tm2wZybrhH
         I/z4ZqLOrsZ5GraB6ZOdC0VLpJL/Om6RGbeREYkCyaop45Qh/CXBxJZ+u/N2eyuULjpt
         gibyBGc/UAW50/Oxk/7vFg7lAkd5Id8bV5pP++ChPg6tRT9eMputPpiFb4u3XwaDbQdp
         2rxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728058; x=1797332858;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RLpxalVIVTRuML6V8L3AR8+jf1m3NusB0wIsMsvTkpI=;
        b=xQhZSmVoYZbGctFGtMRuPiTKt/ZQbYWY30bhextQsyvllTxUzXVRKrSGLM5GAaQn6P
         wJlB7IDCHbMQwre6HBz31ZfS2suqykd6hpm+AdV3f1YTAa5fYAVyIAaR2plr1UQwlErN
         /fgb24PZt5WAe7NZtW5nKo5IDFGZ0UVoNtTKcZQukLc1HvIa3ZHMq5YVfwzsX+6De0QH
         F0871rGW/Ub7s91gyvD3wAPzTU0dkrZSDNtJpwWPJ2uF/Hcai44hLGAMMi5dCbgnUeW6
         jxEhDSijgO2WTBJt63elR+XKq1XcYMHTB7f+F/ixEUYJjPoLdlCbSf72cK/EBTb2kXET
         VcaA==
X-Forwarded-Encrypted: i=1; AL+hErGeyaNCseVUQq8YkYAX7Vq67+r7SFuqP3HrbLqLAaAocI9uI2rEDCt+3mpWnPP+nQXwMQm17ksqsxh9zXM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tT5VT8dNdyTRJluIYbRn4ZwubQdWwjQ+BWWUSIR4lZRY8XVED
	AbSzUEdpXhYl3ZIRhh99EN9jvXeLCeGth0iyoog6CrLl8EATW3kwkc/VqpMVB4Trn2vP2QwSd5n
	hadVQf+sJRGoed+2H+fFAg0JrbpgDCNy9PoBPckHhES2f71WOoSQNNQjsBRM9ALPTqXQkvbn2pA
	0=
X-Gm-Gg: AZFdTZeg8poW2LWjuWE85CkLHPKu6q7OGjOYSSnZAuK6Vv03iYdsM3krzGI9pG0ONIt
	osW/UJ5Z2beJuco0tXiRTNjCsriUi0OO+mhRLf4nYpZNzmjVtzTl39jiwj5ryndBFZTpUIAiffY
	1bHgFrYUS9kDnxHhnfxtXV8Li1K+f8cWxi9fThozjUA9JzqY42IAZBWULP8FjrcQgVJr1oKmjsF
	GgAHhtQbnzNAfhSilCFwzEfKoTnGYe/ac7ssVKUKR2Ccgka0rNRebVbnKS5lBy4h8mpro5tJB5u
	Xa8LaJ19bZlUbKdTK1eirNgaBBgU7cQkLG8vdQeSxkds4jjY96bt9SltG1neOwwIkLqKGwY2OLF
	V4lesE0VYUvwMBwjT8gD0vILoQsIMe2Ir08Ywpx/zCbVdc25sHBZ9tTdunWJVAyZIkmqzLqSa2C
	Q/EPj7zVSEC0cxyNOhqfLC8MP1mEpIbSQoY07X
X-Received: by 2002:a05:620a:2681:b0:93e:c12c:f11e with SMTP id af79cd13be357-94a82f298b3mr2108861085a.74.1796728057712;
        Tue, 08 Dec 2026 03:07:37 -0800 (PST)
X-Received: by 2002:a05:620a:2681:b0:93e:c12c:f11e with SMTP id af79cd13be357-94a82f298b3mr2108855685a.74.1796728057018;
        Tue, 08 Dec 2026 03:07:37 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:36 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:46 +0800
Subject: [PATCH v10 22/31] drm/msm/dp: wire MST helpers into atomic check
 and commit paths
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
Message-Id: <20261208-msm-dp-mst-v10-22-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=6619;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=Eie9p4KY//n8b3AC12bpOWpTpA9gUYxbIS2fdr5HUXQ=;
 b=EyglWIMudRRYPd9OBZe0WhZ5m7fYHDvOjbe9I5w3JEFlVK1pBFex7qbpW3wz7s46da0LF+a9Q
 oOnZR7EPYqiDj+hUTNd/fqJZFmi4P3UH26pYb8GXfT060ajvEq9dUyZ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/kcQo1IcFsRC
 Rpgg+bTWA8mQISiPuYYgIMMVJ9mtpni9XX+6DgvDhyCue9AfW0FFza3gBGgp28OmoNLsg1x3bAi
 qAXxW+/cEPg83wsaNR0nXxI9SIGdnWk=
X-Proofpoint-ORIG-GUID: 2XigNcSSiYd7LF1SiH9o7U2aXLsxtYwG
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e4fa cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=ix0K3YoO-GwBBfwcAkgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: 2XigNcSSiYd7LF1SiH9o7U2aXLsxtYwG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX3yQcAjRAD514
 yQNlJSk7lIOxD9anWdPYdIq+nbt5xy0ciV9mwy8zN+7vZ63Q5r/FSqb5hDb9E1+iUMx365zK1zq
 lu1a0F+gAjbl2WfwP1kBGO1MgH4AYRDEHF4gdotSkoZb91tyDUz6HHzjtbLoBPPa5BnO46IrVEX
 mipFGHHSxHiJF7aBuTQCq+UaaV2G1sC6+jQuS+rpgYAKKLET9g8p1ITTw3o5TjS3DZRdau4OJ1V
 vnx0ZOqSiTvBEXCkyn210akqDYWmQFbOyoIrmPhz0oLBoE9q+UxFwPm+nM/D2ZjQzpbGhQMA2yC
 Wmu+41XP4cQmXZxOo3DoUBgnLLDyDSUQ5+xyW8zN+BxJ19+Xx8fS0W6q620pWIQMAhj/ZvGjXj8
 ykm605T/R+aX91abMnogoqszsTNqc1JAS349Lc5sI8P6SoYVJQRW5TM0DbbFBwTQU0AZ7cu9CsH
 W2W2kOiawcWLgTHNRWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

Call drm_dp_mst_atomic_check() from msm_atomic_check() so MST-specific
state, such as connector and topology changes, is validated as part of
the atomic check.

Hook the MST helpers into atomic_commit_setup() and
atomic_commit_tail() to support non-blocking atomic commits for
DisplayPort MST, and ensure MST commits properly wait for dependencies.

For SST, non-blocking commits are already handled via commit_tail(),
which waits for dependencies in the DRM core.

MST uses fake encoders for its virtual connectors, so the atomic
helpers cannot serialize a modeset on the physical DP connector against
pending commits on its MST topology, e.g. an SST sink being enabled on
a connector whose previous MST streams are still being torn down.
drm_dp_mst_root_conn_atomic_check() pulls the topology state into such
a commit so that drm_dp_mst_atomic_wait_for_dependencies() waits for
the prior MST commit. Its documentation asks for it to be called from
the atomic_check hook of the physical connector, but that connector is
created by drm_bridge_connector_init() and offers no such hook to the
DP bridge. Call it from msm_dp_mst_atomic_check() instead, before
drm_dp_mst_atomic_check(), for each DP controller with an MST manager
whose physical connector is part of the commit. This covers the
connector both gaining and losing its CRTC.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 37 +++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/msm_atomic.c    | 13 ++++++++++++-
 drivers/gpu/drm/msm/msm_drv.h       | 18 ++++++++++++++++++
 drivers/gpu/drm/msm/msm_kms.c       |  1 +
 4 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 7e96339f95879..d0cb9f9434080 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -9,6 +9,7 @@
 #include <drm/display/drm_dp_mst_helper.h>
 #include <linux/pm_runtime.h>
 
+#include "msm_kms.h"
 #include "dp_mst_drm.h"
 #include "dp_panel.h"
 
@@ -631,3 +632,39 @@ unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display)
 
 	return mst ? mst->max_streams : 1;
 }
+
+int msm_dp_mst_atomic_check(struct drm_atomic_commit *state)
+{
+	struct msm_drm_private *priv = state->dev->dev_private;
+	int i, ret;
+
+	for (i = 0; i < ARRAY_SIZE(priv->kms->dp); i++) {
+		struct msm_dp *dp = priv->kms->dp[i];
+		struct drm_connector_state *conn_state;
+		struct msm_dp_mst *mst;
+
+		if (!dp || !dp->msm_dp_mst)
+			continue;
+
+		conn_state = drm_atomic_get_new_connector_state(state, dp->connector);
+		if (!conn_state)
+			continue;
+
+		mst = dp->msm_dp_mst;
+		ret = drm_dp_mst_root_conn_atomic_check(conn_state, &mst->mst_mgr);
+		if (ret)
+			return ret;
+	}
+
+	return drm_dp_mst_atomic_check(state);
+}
+
+void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state)
+{
+	drm_dp_mst_atomic_wait_for_dependencies(state);
+}
+
+int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state)
+{
+	return drm_dp_mst_atomic_setup_commit(state);
+}
diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_atomic.c
index a8babf1dbe0d3..0a36927695089 100644
--- a/drivers/gpu/drm/msm/msm_atomic.c
+++ b/drivers/gpu/drm/msm/msm_atomic.c
@@ -207,7 +207,11 @@ int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state)
 	if (ret)
 		return ret;
 
-	return drm_atomic_helper_check(dev, state);
+	ret = drm_atomic_helper_check(dev, state);
+	if (ret)
+		return ret;
+
+	return msm_dp_mst_atomic_check(state);
 }
 
 void msm_atomic_commit_tail(struct drm_atomic_commit *state)
@@ -221,6 +225,8 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	trace_msm_atomic_commit_tail_start(async, crtc_mask);
 
+	msm_dp_mst_atomic_wait_for_dependencies(state);
+
 	kms->funcs->enable_commit(kms);
 
 	/*
@@ -322,3 +328,8 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	trace_msm_atomic_commit_tail_finish(async, crtc_mask);
 }
+
+int msm_atomic_commit_setup(struct drm_atomic_commit *state)
+{
+	return msm_dp_mst_atomic_setup_commit(state);
+}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 0c1a3c975c10c..f922fb3739eb3 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -211,6 +211,7 @@ int msm_atomic_init_pending_timer(struct msm_pending_timer *timer,
 		struct msm_kms *kms, int crtc_idx);
 void msm_atomic_destroy_pending_timer(struct msm_pending_timer *timer);
 void msm_atomic_commit_tail(struct drm_atomic_commit *state);
+int msm_atomic_commit_setup(struct drm_atomic_commit *state);
 int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state);
 struct drm_atomic_commit *msm_atomic_state_alloc(struct drm_device *dev);
 
@@ -368,6 +369,9 @@ void msm_dp_mst_stream_post_disable(struct drm_encoder *enc, struct drm_atomic_c
 int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
 				   struct drm_crtc_state *crtc_state,
 				   struct drm_connector_state *conn_state);
+int msm_dp_mst_atomic_check(struct drm_atomic_commit *state);
+void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state);
+int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state);
 
 #else
 static inline int __init msm_dp_register(void)
@@ -436,6 +440,20 @@ static inline int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
 	return -EINVAL;
 }
 
+static inline int msm_dp_mst_atomic_check(struct drm_atomic_commit *state)
+{
+	return 0;
+}
+
+static inline void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state)
+{
+}
+
+static inline int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state)
+{
+	return 0;
+}
+
 #endif
 
 #ifdef CONFIG_DRM_MSM_MDP4
diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 4c7d9a06cc221..0310af0e986b2 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -29,6 +29,7 @@ static const struct drm_mode_config_funcs mode_config_funcs = {
 
 static const struct drm_mode_config_helper_funcs mode_config_helper_funcs = {
 	.atomic_commit_tail = msm_atomic_commit_tail,
+	.atomic_commit_setup = msm_atomic_commit_setup,
 };
 
 static irqreturn_t msm_irq(int irq, void *arg)

-- 
2.43.0

