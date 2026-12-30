Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611437;
	b=k9lu9AqI0lPxRirBO+E/RwzyvdmaVHm55NaT/7n1s0ajjgb9YEr/yw37ShSmFIR/lBZK
	 X9jeN8W1VIqfu7BkYzc9JF5UrB1ENcjGg4+LMsdjINYkKADblhDGzVTZPTDGATZSztF+Y
	 rb3v0SBc2F4Rdq1qQAYs/CIVXwEENRT/QU2CpG/G4HsaCviO9s9MVdVHOg8800oi5XFph
	 yvafplDuX+CGi/o7Dlulg5lB/0YhgFK3fg/6qbdjC6etwqMFqgxq1h6rg1N4iqMkDeTi+
	 0sYR6B+uQ2LwwZUe+eQsUowbEesAd2/YGVkE7EnKzN5GeDi/VU6LIGff+DjOTkcKIqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
	b=Q3JyCVbqsHCPFttohQE2JRovV9/rHQ7vEqfGKQOgemBtG3SP+5q201FRPirwurw21tm1
	 gVkQEEa65P1RsOPiqaxdnsShPd3Cr7yW3MGkic6ZUFjO7oLfoTNOc+x9LqfZazOjkyzV3
	 kXYgu0NAOgpTK0NzWZ3mFs23dCANJVuSmDKbQ+IvSNAPtcgZbfm9r7BWQOmYzb+bfnvxz
	 A9gAamEEMEKW3A4/Yr1jD4Rl+PyG5SgFH5w++eqGIl5fMfW1xzALMsAL+zaopiUvZps0y
	 JQKfuWdPAaAr7Fz/nqwP5DuwJ8BChmDLE5u97adlJiUuCKtBtF7n/mEiJMirZ9EJ2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enMNTUWt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07FE606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07FE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enMNTUWt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU2Z1Pd925539
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:17:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=AIlmLPqxvUPfRHxy
	rZJTvr8xqiPzGd6+EgBEBhG/wyVioRBaXNUldqzfzYay9c55abiiO8q25/SwYGn+
	v2m2hWHktmkP3RAbiFHksr/SdpJfTm3Rq3l+01Hi90t0URq3AWWSnpicbmAfTFFH
	vCZqRmfUHXizaTIuXQwTaN7L4NcxhSygt0sDQGkD1B+OfO3zm2pMUU/8Ts47A9CY
	vS51Hp7h0rBKXtP82FcoyfukCng322qoC5RVXFHMagrOnt8xhRK0MRGKd7iaBjpJ
	oY52vjy/soU1aErdDYlAOsi5YCRzbDT3M6brZDpvoquz5YohSpJ8JLuw5NUoGS3i
	CePRVw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa40kw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:17:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so5022222a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611435; x=1799216235; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=enMNTUWtEC6hfiL/NXqJi8FZVLh+ClNToc6dKYrdGLs8LR+yA3hwie6oPxQtUREkkV
         ib0sCI8YacoaI40f2Iim6GTNJn4Nt2JUndnZ6iR0rleCL7XvZKj77/PS2e//to+ABVnW
         GQpw1tVK+O0MBiuiksHQxxJjPFkvwtEVUGiYAOdyHZJHYA1skEirCBTzObVW5XDOUM4C
         2IGU5Xpk0tN6REhkBmpYJBhfiMK9zZ9bVAn0RCYhxBSsVMZacploFRtIh/vBeDIiYVoj
         yxN4PV5pP0mioPaOlDdUonSxeONxuqEikGEIwWlTarzxu0bAvk3STCJNomYPfzHp8YCb
         UsMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611435; x=1799216235;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=DKv/joD7jbj4zFMZKjUudURcH4wajH+j3T8yv6HpnxcBcxh7wMUsF/LLxU9gorv68s
         TIILhkolM8yMpFMcytWsXnUIGU+6j/QuqiwW58IMNjmulmHhRBq8dxFsvXcu9Wi/VF2n
         qMOd3UTlcbWJ8L0iLZNKa8YIwzdWHLhn4fkrj3/az23VoK7+LPm4I3nUPi7mxYv1EojF
         05Wj7/mBnTnRoIWiWqzl6MeDwQTnTdfX9DMgsZlsp9l5kIFockpRg/Zw+pCOzRaLoqEL
         EClCy/mlUs0PgfT9KLsN84c+yFRpkLf8QXDJeJVPKq0xZaeGKnzRw+/cItpaWn3OAFl/
         4VFw==
X-Forwarded-Encrypted: i=1; AL+hErHvC5ZTxZF/V0d+gb7CWTg+sNNDLMa6tpkKOp35VNJjCZRXL3iDi3LofCP2a1REd/f3WRqW+gD4YE598w8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKh1sF6TVwguZTBAtOVliL11EySgeao6Bu/JBSF1/42QyyfTjG
	vqNiBjA2XskULPa/ya+UAMH+aZdkLaKb+F0/dsCDo0ML3Ji7SDMR+mZWuIIDmd5DsrtWqr2ZS1/
	WXwd1keGX2KYGXz5WidMO8ZHJd+zejYzI+HcGZ18TXbPg0uhTB1JcuZEdhiJoWabRitg=
X-Gm-Gg: AZFdTZcNzQpswc9pOw5IMRLAODQueSP6/awNYXBsSV3HpfC5tSLQXyNPXLKZMlD4bVl
	4XZISGTDtqDnZ59EbYiTO37zrJzyJCcbN/dpP2bTTxcwk+/DyQdgUb92LpbEYiST/mkqKyee89x
	W358Gb6ebIY9NzD8VZQoNaZHCm3qtW0oDuEuGzdaI7GOD1z3rN1sL5eBR5FNzZBDp0O69VEdFJI
	BgbtNko/BKtyrdgVKR/X/wO11e+7tHZ5msw4GkDH6ZlBNhl6deW0ApkHAdRIPYpqbqSBAiawkL6
	cgcvGcpVQTzOm44xPaBv2cXfSW/h3SdKRxWOjU9YCezITM2a57/Q1AqYKNOI7Wt/7S24vMZIjn4
	FcxSlBQRndmesOaTvkbr1x1de9fSYVXUzttc+UhKgqSzqZdP6hl0bj/s4mKd+TJ74exNuTKJjj8
	99llSMWHBVuYNE1swRj4c=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283306a91.24.1798611434627;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283256a91.24.1798611434114;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:58 +0530
Subject: [PATCH v5 24/25] drm/msm: Register the DCP backend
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-24-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=O+PJrNQD8gOWZVL/UI8idSOxPzcoBUv+hthyGzA5yUR279dL7DAxfYzYPB9huetskK0WzENSq
 IiXIs0mNa8NCE+K3qnMbY2WVQ6uruRHgHg3bpo/vghrAJ1d3KZMSikD
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX/cwhfdz2Z1ek
 av3FCzIBRKhHM+u0xyCKjSCqyzApFW7g7roHNn5HVTC0SVdpRPnEEA27kt3qxJf3YheDjpT1sMl
 S4GjCZ/DEYSu6fZDEDi/d6zXW5/IOwE3EB/a1p+JpDk0VdsrHQIQn3KvzQp/AAb8EjX4RW5oXdj
 lojXMW2fQtPzOWjS3BgAw1Xqc4kyMOCIi9IniIYUDfS1HVQj1Kh1f9BIbTFrQZCqaK1/IeVXHYg
 lmcG9sYkNbOw9/yYxsQW/PGzOTAWT5BhDwY6yKdpBLGx2bBm4jOIX10FWY197P4p5Eb/gXGAyE4
 BpXTlO18H1xnBwHAtRLl4tH0TYrzrLtEpyrjUF3UTbqW3Hu7l8s5gcUbqdgRdMzIQVlMxiCHHBL
 75owhduLjzl0LLiuniqS3/oxByaT8wIBE3IlHbeTKknK0bei8mhIh1b33xh8wQFWYS1Ojlfpzx4
 tl2Uck1pYv04LXf3OSg==
X-Proofpoint-ORIG-GUID: zr1ElH5k5PmIU1A4GWfAdpM9jEnc7yCp
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34a1eb cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX3pjyJl4JuSNA
 /HhXDivDXk0TiUeadZz0Hn9T3koMHV0Tj727arGrl+fRdrkpIYxBsiJuKGWSBVBrreMY9IbVfgy
 04U/a4hKbtsmTjRJhdNPGfPAUGu/+L0=
X-Proofpoint-GUID: zr1ElH5k5PmIU1A4GWfAdpM9jEnc7yCp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

The DCP display device is discovered over VirtIO, so the MSM DRM core
must have the DCP backend registered for it to bind.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 20bf751fb360..3dc1fedf0650 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1222,6 +1222,7 @@ static int __init msm_drm_register(void)
 	DBG("init");
 	msm_mdp_register();
 	msm_dpu_register();
+	msm_dcp_register();
 	msm_dsi_register();
 	msm_hdmi_register();
 	msm_dp_register();
@@ -1243,6 +1244,7 @@ static void __exit msm_drm_unregister(void)
 	msm_dsi_unregister();
 	msm_mdp_unregister();
 	msm_dpu_unregister();
+	msm_dcp_unregister();
 }
 
 module_init(msm_drm_register);

-- 
2.43.0

