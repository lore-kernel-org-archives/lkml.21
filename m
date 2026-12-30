Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611392;
	b=gkKQUUOmn4qi6q90j50lvRchMp5Z9ysNxbQYpdwzoedCQxElsF11Y/FesSTsavpWGIuH
	 JBwXCjz3SdR/yrgOwXhYuQ1HcXE4OVkdniy0BCzD0YfWnB8zoEo7HX5FHCZXhDSomkH9z
	 bf6mhGwj9uGPrMRHgq9OnE4MMGlja3zR1n43b7cMXC2l3cbhUysmLCWr+1GU9XCDgf4Cg
	 Pprfd7m0xzQ9+7X953CuoH3L+0d7KbgSvNBwcLQhfOZoVCFV/zTUiboG3TogX7dcKBN+H
	 O83/KOFnHSFQgsKwVuh0AF0D48BGVFVStXxkzuLCHwC2lb9Tj0NU2jP3a42Y0oC+c6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
	b=ZkVRLg2euyiPU2YQK+tTjvVoWTe8CXJDmOuJag6vF2gSZwLsdzDM/UlFWSBoeaPvKqZa
	 GYG9uHPvJB95obTfuL7IAcSSVVkIvrMdMGrui1r46oje1uvTvhokcLtPfipR7leWwNMb7
	 GQty+31fZiTsmPgYZnnbZOr8KB9zdoDE+y+3puZCFQ4CXx3v9IzMsp9MsbYPAMSaje/Ye
	 JdAHy6UrUvVpjPjzGAA7uP2M4mvbAJh6z36inlX80YYdTguViiwuODOWRFFqiVkQDMdA8
	 wFJ2/LdDh3H3FakPc9o7xxD3vjhcs8aNMsFSfmHeYzlCokwkdj1a7/H5HWSZu+1T77Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgzHE+go;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4157606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4157606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgzHE+go
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbCvH275428
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=; b=MSzp5auQq/nSCDqC
	VBxFZIpFbX5CZE6MieCkiqkTfTFAE6NZ4HLufUNix85aRRtTfTvXfHsd+J5q9FzJ
	5zDvZtQ1t9UeSNZIEtv+vCd93tZS0YVh/axxAlHlzvWeROktAPfWwi+0/m3gAT2j
	Bl9Tfa4c8lfKqYO/aqjShG3/SqQ/hCPH+Ec2k8dkNo56RbJouxFI08bpDEsveLiQ
	lysSllcXcoYzYN2GZN8t5jur+vafAK5mbAIP9R3+3OLh1lfF4k11c0HdfBR38naz
	09ykUJ8hUTj+HkTC2SuD+5Jy9F8sRzKLO4T3GqjSNotE9dQ9cZ+CEI1ebYjIasS4
	mQJ/Ng==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn89n0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:16:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9b67a813aso7653879a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611391; x=1799216191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=AgzHE+go9i31xnr0/+pE8/fuyAApgDylyO/RWBKJ9bmwPjkqC3ix6QoVrcx3fs9jlo
         fAv4pD5uPD9x3S+t0uzgNIyvhJcIAN+WalH2PeRLmoyJyVHNBosWmm0ht19UhC9LBZyW
         eqkoU8uXm+Cs50DYxbTEW7f2thnbTzE6UC6b8sNF2I5wMRZsSBr6Tce5GfiJ9x80Qqy5
         y9OSHZmpZICaz1aQphERnJKp2rGKZj58aakCmU3fuWHHUZft44iBJpykuscV1lBGAYxz
         Ft8e1pmEMDX/AP7S952y4hOGo85cYbQd5/gmPLUyDOhkt1qekCEWfp1PwBHuMNYfTrCh
         H0Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611391; x=1799216191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=qE2YPLQeBhZvV45EgHNaJny298e0BIA7myhcLumC+XDvpXQEvs6d1lDQ7eS8H0SBDg
         1BVgeinz7gNGqaPjt7dDl/6mt2zPL4Yy1VeWtae9M2jDF4LQa/fZExlOI2o2JPNm1ba0
         3U/OrnwlgHQfLBFm7jVtChclKvhasqxlECBNFSddf2HulbvnR9kofyiKGSgWvNDXFweO
         De/y/aF9/bF4EWRjGAK8o79YNU73J0nv8SPfZv0MynhTLTNS0RwLsZNDdALjxs+z3mNG
         BD8Z6H2s+A63PivKUQ+Uh0URIPuyuRxWuaYrK2vO4a0u3urBuIoHJhC8/PNP1eYZ1zGp
         2ukQ==
X-Forwarded-Encrypted: i=1; AL+hErGCyGoVa1MOthKk6lvWf9XPavBRNLmAHCs6Md4tVQPjK2WxPhVf4sNeB2Q0DBddUQaHbVcC7NXgHm8DLy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGClU7CqR5sh8y9+mkdWBVkDmfMM2d8PW9H158PMAh8Tycjwz5W
	0QfRE36idcwFQjEoW+bMovD1INkNuuConZ7Q5kQKcTYqtaGjbvfY39Ra2EAJGWKmmwhety0iqGM
	ikjQ3G/zHhgYpIeJZDseSmpe/5K7bph/3D4wzrLPdnvcjJ8cVLJfiRE/ZwOqsFzWFbOE=
X-Gm-Gg: AZFdTZeiGdWYAEglD3TXWmye1qk6J2YtGtA6dodjpVihg9ObSLEOXtNATukguq686UP
	X1XHE+rYEnZ/mfUGri9ffAScc4K74Sxy/HLoOOeZ+ibP3vjuLWRz6FAJtMrKVkV5wtIAMinRwma
	sCW10TcfhriB2nsYL01SJgmZS3Sqbvq5WWeH2WVU1AE4SSyDsMXgI+/DFwjB7vTuCzy7I0igAwo
	JOeZwyFnzz+urgEAeny9dSImGoZ3GwSrR/Q/OfZ+HtjHgskNP3CKVwWgs3HbkS14n+ntLtuemDr
	G5s3gAD8dkY/95qzqMT17SbWqBGYkAx9LrV2+z+vxz5z3NYqw0nLytu1YnT8olCY3bXTGjwXZYp
	k+WYtxUfXWXVCUTFaBxZ/bTxlvfpSpwnjKUrHiLELJwqLAR2YGiGqwzgGz5L2p+lLt7n9esEs5W
	x9Xr92MLVnwyeUiHlYN5M=
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319106a91.46.1798611390588;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319073a91.46.1798611390041;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:29 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:54 +0530
Subject: [PATCH v5 20/25] drm/msm: Factor DRM private data devres
 registration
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-20-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2370;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=0exBDwjkNFIXdd2pyxVHOxjjOsQ3T20EFLHnEwM9Rrg=;
 b=P0A6LKP6h1YKPmQ0vcLtZMqYAhHNSRyv/yWzHE8jV5YbDXo/l5G1gjy/rGkyee70Puim/WoyY
 E4P41TDqaCIDcBadUszv9VIxC9kRecRUCkPzLjFfzYwxjGM9Ie2scyH
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX0Bq2lVS9fRvA
 uL5V7aEsS6UdVj4Xt6aKgRh3h0G3HFC69P3OSguUgD1M4fK0oRInyBeAHgwMw+gA1gUZ7tLO64d
 x5s2VEq03Tu9/QzoCOvtNuWm4DcbbDcRPjbaLRdIbBsNkbtlqEMaFlpNeCn74uQuqAfirhITzKx
 tLafzr47cBmkMQ1XR+VunRp6dEwovB7LOOIu0TdRwE6vos7fa+WG/+zFvW0CfPPF/NvENjFh9M7
 tHdEoFxFs0ZEsorJUotAYq1zLUsgREbdajIQFEpVwdP9nm1gfKZE6uioDE4jMMBOMk96fuG8gbY
 bYijaXiTeD9t8N++CQPumxE9o9CMlpdWNZ63rcVE2InDWWdGmUr+YJczj4egwNTzNiaoicoPn7f
 isVRtxR+iX13V4PRzmOIk8jtc57UAfReqNESVb5BxCM0XJGOq9GEpZmdUFPoRAG42A8/lM+hzwp
 ilKp5ztfAt3MaU2BxbA==
X-Proofpoint-ORIG-GUID: N1OaMMF-MyC_AUKjI3VLOzB-rjK6fncG
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34a1bf cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Btq-CrBZ4dOK8GCVLg4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: N1OaMMF-MyC_AUKjI3VLOzB-rjK6fncG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX8EcXlwc/Cnh7
 TR+wEbC/J+d7q0gGrAvCaSW05gDxZSf/qQ7MThMFxfale1aQ3EuDGtZxduFcfoWCR5Zwn36FIxx
 pCrE/j5u4v6qX7bID3QOQd2SQLJw1IM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Move allocation and devres registration of struct msm_drm_private from
msm_drv_probe() into msm_drm_alloc_priv(). This keeps existing probe
behavior unchanged and provides a helper for DCP to register DRM private
data before component registration.

No functional change in this patch.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 18 +++++++++++++++---
 drivers/gpu/drm/msm/msm_drv.h |  1 +
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index be00e72bc624..20bf751fb360 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -143,6 +143,20 @@ static void msm_drm_priv_release(struct device *dev, void *res)
 	/* The devres core frees the allocation after this callback. */
 }
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev)
+{
+	struct msm_drm_private *priv;
+
+	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return NULL;
+
+	/* Register before component binding so priv survives unbind/rebind. */
+	devres_add(dev, priv);
+
+	return priv;
+}
+
 struct msm_drm_private *msm_drm_get_priv(struct device *dev)
 {
 	return devres_find(dev, msm_drm_priv_release, NULL, NULL);
@@ -1156,14 +1170,12 @@ int msm_drv_probe(struct device *master_dev,
 	struct component_match *match = NULL;
 	int ret;
 
-	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	priv = msm_drm_alloc_priv(master_dev);
 	if (!priv)
 		return -ENOMEM;
 
 	priv->kms = kms;
 	priv->kms_init = kms_init;
-	/* Register before component binding so priv survives unbind/rebind. */
-	devres_add(master_dev, priv);
 
 	/* Add mdp components if we have KMS. */
 	if (kms_init) {
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 102b855129cf..eb41b3d97bf2 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -530,6 +530,7 @@ int msm_add_gpu_components(struct device *dev,
 			   struct device_node *gpu_np,
 			   struct component_match **matchptr);
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev);
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 
 int msm_kms_pm_prepare(struct device *dev);

-- 
2.43.0

