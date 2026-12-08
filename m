Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728075;
	b=ph4/QO1ejIVGcspAMC2v6yp68gJadSnxMEr1Om7AUO53uLXcOifgCtZOK9BN3eIB0kgJ
	 SkD4SFUYS3VKDLBebcA8p3yn0mKY80pKTjwkn3VREGJP+m2vgyavHI7NPkCcl89+HBE4V
	 2XdXagvVSmsG1gasg0WcKsbaf8hxEB8ODQHKiGAtDlR/JUurH9waGVl0AD8wZUfUI++2s
	 udZPE7IL3Lva8uqLtpEJB6Q1aLfdRZWo3rjHPXSKVMO+eBmyvxPrkfYpU1CoZeu2lCVzK
	 ffI53aeYC8LtPGDfQxG4JkzSw9OIFw8DOjPHD6AeJmoxmvuUe+Uy60GxXElHuGowEFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ht9i5rm/WLQmkrOShCEBRP09tfGOw66Lr+Mr3F1D33M=;
	b=XTK09LcZLMwWum4rUaSQIEdNH2qdqadTFLQ3QadSWtBtaMRaKqNo+GV4jpgEgdNiQYXq
	 egnImSwGMY3bDMZPqszoY4u4gUd15gFSsa/xX/IQ9zFykoMbGj3nDzPQpuIQdozd48JRm
	 YPyWBB43ca1Q4URXpfZNgfONCX4W4pfZLFsnMRjf9UQ1bsWNrBhfurVK8JBFNEzOgESP9
	 CowM2jiiREdABtcemZV1wZvW3JEZHDk72vlFpZV5FQu5gaKhnubJnS+16oV4lo7lnrbaK
	 0IaMayihfiLh2/J4bOCbf4no/eh+U1CFCZpzqIMBYnshNUMImCu3xoPHoHEbuwvhxIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE8sQjhB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RHAofEfk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D54606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D54606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE8sQjhB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RHAofEfk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88QxEc2100376
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ht9i5rm/WLQmkrOShCEBRP09tfGOw66Lr+Mr3F1D33M=; b=eE8sQjhBWmUTmphl
	SZUCrlvkMLi+b46oCYtuLtOICdg1Dylw1HQjVXnB7lMrS/TitUx4n7GsSr3tazOy
	IIxu4a7CTtr8Npe2BPhquNJkJv7uNOPU2XiqR0E95dc3HobHai2VDCRt+mZjnXVg
	MZI9/YUYp5j6KX2UlwGOHAaYpTuh2Vi5xrASoFXC5hSQEh3Z2ScDXXvZH3BB3tMV
	xX8Y+q1UTgIz+rjRrGrHwXvavrk+gRa64vxPS9h4blk4CwnPA4V8LVovOLsYS86D
	1FHPOxTOdlIp8jFwtOQnTpBzFauZhTFxRwLH9QBaXV01ACIuv78Go8ar4ounFj7q
	a5OynQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gj6r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:54 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so1014795885a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728073; x=1797332873; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ht9i5rm/WLQmkrOShCEBRP09tfGOw66Lr+Mr3F1D33M=;
        b=RHAofEfkBv3h085UY5ujsdV/g4GfvJ8E+ER4iw4sfrsovsiIQ62WxG4daoEmINRloW
         8uXUV5+4Ls0e0p5RheuN23P3SeimE2zCFQ9NX/sppTv6UsEzI2m+6P4O6W1IahRaSB8e
         BaXEl15qJ9ZWaysO86xCyYV3B5tYCzqW05b8ak0aKStmiFuIwXL/K3igB8s5XNpPS3kV
         aNtYg0GnnPngd3U6pXVmclff7Z/fPtXDJeg2ZY2cIDMcdiphfuIola/VV3qg3HE18ppj
         xC7OUxhHn2CSMdSf4WOpueGFIxxfFvQsoNbQ2zYFoMWvgWx2d5XoKT7XWNq6/EEwKuFE
         CFcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728073; x=1797332873;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ht9i5rm/WLQmkrOShCEBRP09tfGOw66Lr+Mr3F1D33M=;
        b=nZuBvt7c3GA7jqu4SfXFi4kl47Q2hpIZ4quX+Yc9F6gTCW/7gALToDJG8GPr8e6Fel
         F07MOtTR+U8pOfkm3FMf4vMacVYpdr0sJKnCa4WluHgl8Hb41dc8VlyG2wkSGFFKfZ5n
         BX+yhlVoKyoxf6QI0g8i2tbc6cxO5wJCseLwmGwUB1SurOzpaB9XEcD4AljGKEX952Id
         4JwlXdGougEYGoGHc9jQm4qMz/zIUL2A0k3Y1JWYDSgmigYdd1B5/mIaRrCbavfU5Fyx
         /lRqCwtczvwczYltqFDcZv3xg0Y5wUNjvRqfuidQ+e+/6WD1xmfckEfcSyQlnQwRIXiL
         YZ1A==
X-Forwarded-Encrypted: i=1; AL+hErFBZfRIUCQEDIf5zBLnuUmoOm8UrlReQgNBrBxMH9eYymZzfZ2kYzt6RLhzc6hhQ1KYwF65oTZcJLpoZis=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Rxc4iMy7owLgCRIRX979HrZyXovRN333QGg1YDeMcikjFcs9t
	YVOPPDDMx/tmyPgNd+16BENXhYOCHKEW0Al7gasxf/ie2nQs+aCgUapXgAPba6y0AQc/NepyYpa
	ThBWsYZlpWU5SiecyUFxA4+NTUd8jTTN5uad4yDQfcGEV7Fz/FZIDH8jFVP0tfMeVfuiE5sDkQy
	I=
X-Gm-Gg: AZFdTZcC2mONCIkZNiwmkN/nmXEDlIMQUj+xj0samvmv7vN7Jwwfv+4sBR8A8p9SAEZ
	kZCONZ/jqiUGPmgTGGGZiQaA1W7sqBUDpo83GhbK212SKm1+Y+fw3yGyHJlY1E8HORJ6DpHAV3n
	Lu6mfN9tzcEvX3XS6WvsZSmciLw6XX+EhbGhzzNsqhZs7VXQjaKHm/8B09omnbM8FTzfbH03VdI
	KivfwdWHykiY/WRYWi44QbzXH0y9Reg3D+WyaoViEc50yPo9ehekvNbK5gX32daCXYmfiL8FU7i
	VYlKeJl7WRpcuW6FV46YssOtff8cUnaqTkqJ2syJGObDRvYdyVwCEo8kIffOeZRpgQgV1WlcfHd
	w23+u920baD8D6W7oAqokJ33WGsbkUiigfjyieW4nJlqJa6NxdYxxmubxPQ0sd8hNrtBUc7Skx8
	cq4Ihrf5DHYa2xrcWYiqUrmZqafk0n/nud+mJG
X-Received: by 2002:a05:620a:258b:b0:944:14f9:8ef5 with SMTP id af79cd13be357-94a82dfefd2mr2124357185a.59.1796728073257;
        Tue, 08 Dec 2026 03:07:53 -0800 (PST)
X-Received: by 2002:a05:620a:258b:b0:944:14f9:8ef5 with SMTP id af79cd13be357-94a82dfefd2mr2124353285a.59.1796728072672;
        Tue, 08 Dec 2026 03:07:52 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:52 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:49 +0800
Subject: [PATCH v10 25/31] drm/msm/dp: mark the SST bridge disconnected
 when an MST-capable sink is present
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
Message-Id: <20261208-msm-dp-mst-v10-25-22c4606f51ac@oss.qualcomm.com>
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
        Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1399;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=gK7Nl7DTdekgV7r3qEgDv7BdfFsKIAK9jlanEGb296U=;
 b=jQ5ivO/zCR0lwDPiDjS1QL5Of3FZl33zwoVKEVgAqJq6fB2ZXYncPzzANB7s6Rvu0UyQeeJTL
 +stQQ+Hj9XVA5gdjnW1QvZtJeRMwgQVn/bSKD05KIs+E5VvbUo/Du2a
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXzoDjvgo0CreL
 pUHcq/4TDuaXbrRGsKm01hsxUyn5lsLx3ko98hSi98yyysQsy2yLtC4HH8ubEqMdOgo5n+ZnPyp
 AkRmMEEC+gUtnh4Pcd5vz8mCVCf+PIg=
X-Proofpoint-ORIG-GUID: _du8aTzNiS52jHv-LJfMCIvFM793MyGS
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e50a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=vdiRzivskHop3RB8oiEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: _du8aTzNiS52jHv-LJfMCIvFM793MyGS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXyBID2MOLYPsS
 E813GVQSw9RqpohEzx18KnIrOi67M4wh5TuqUa2WrREsl+Hvp03irEzh1JPJFuSs4VuVubFpfMG
 FUsQne4BN+c8PCOvA+3Lr7OJk6uO8Xf3MszwocGMp4g37zl2hDo+5saKOr7EcpOqkGuU4ZSbiE/
 +nyi5ftqg65Vdjh/99v4TUxc56dxuUyyxLKsBNAnowbMkwvrACqEAFiNHXW3xUx3QZu2gt6PUgH
 G/egMCkM8VtFQwH0Kq8lNveNbUqvJEPvQfE9biXn4qPNyAj2SSw77Hjm8OM9W97umaQ6zlHvNMo
 Sg4jhqAsBZOK8rlyshVtYOkP2T+Xsl3uOJRjGBzbcqHMlfvL0mCh0//kASyEEB2OKcZNoAxj7Vz
 ciOOqrn7ACl2P9KF3B2tjXrsA20f+xBSi1ZSFAtIB2amJo/N4rv0d2/SCRxMgskq+UeiJwriMwi
 MFLQDcafpeVN/oIwopg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

When a DP cable is already attached at boot, msm_dp_bridge_detect()
runs from the connector notify path before MST has been activated on
the sink. The DPCD capability read at that point already indicates
that the sink supports MST.

Return connector_status_disconnected from the SST bridge whenever the
MST manager of the controller has more than one stream and the sink
reports MST capability, so that connector detection is handled by MST
connectors instead of the SST bridge.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index e99d18ceff44..cb37ad968435 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1067,6 +1067,11 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 			status = connector_status_disconnected;
 	}
 
+	/* Mark SST connector as disconnected in DP boot-up case */
+	if (msm_dp_mst_get_max_streams(&priv->msm_dp_display) > 1 &&
+	    drm_dp_read_mst_cap(priv->aux, dpcd) == DRM_DP_MST)
+		status = connector_status_disconnected;
+
 end:
 	/*
 	 * If we detected the DPRX, leave the controller on so that it doesn't

-- 
2.43.0

