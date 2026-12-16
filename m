Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463157;
	b=0BhwdBLxKKgA8lZaoUdgAa4m9EjxxrF2lMbN3u7w6n0vZqpnypSB1pslzhSGzLzNLFnv
	 jjme7yF7I8d2xSYhjBMgg4hnpEoIp/rxFvA1KpbQMeCVg+jMPHrQCGwXKcGk/aElgikcz
	 53xhyx/5rNbSh7ChX+brey2AUilMtrvM9VP7mtuCTGRIQmj4JDAf5efUERCyMo077pgBF
	 +WeyMZJ0O4e6I7naRHbPio8EcInec5WDw8RWZz5tBIVjGhx5FcvQSldxyxY0X6aYe23Wl
	 uuGIHyuU9qaTh6yFiTKM6EHtpG1/3EkD0XVDpowJohXXw7ZhACI+megeP44mFCSeO9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
	b=W7gMaxbhkI/yRE1uI0ZelQoGV8uwY5gsKEPi1qwoEEDZfCC0YneBZWa4TGFOIz/hckYG
	 DL4UwV93lko3CR95e6yjT4Tsunk6aeucLINxnbe1zBQFewhw+p8DVwfxZFWVfndLGNSRK
	 VPsrnabM7WSLGbvLF54uRyFeCHbYsP621h61fwzvnLxSHYyeeyFKbtOLwuHAdgOrvcLEO
	 jUz3jkUMlyh3Emeaev729AHCSqrCIysoEMevFG940Sdn3NDTxksTkY+AaU+iclHyHzPIf
	 8htRYiXkC8NEeYuno/GG9c+suxs5ZkDwApo4ibgW3hqmN6GjXi6YszBorm/QFXvsztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1NdoOw2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnILkoTW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5659F606A336
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5659F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1NdoOw2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnILkoTW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6dJr854867
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=b6kV5a2Qu1L
	Qen0hVdT64F70urqjMjP0Q+1AOCQfbmc=; b=S1NdoOw2UUh6R5e5DmP5D2LFIpM
	XNZ0temBywGsTu1vjkezRrkW1A0/2L12+FZ1FMDIuODd01ind303YVD40trIr9AW
	X3fjLAQC2/tF+5+xRfsMFahAm0eR+yHgKMoiek2x16quugQN4Dd/qpt8cG3uDguO
	iOEachQv7Qc6r5GtuKx2+HX8ZA/4GEEvMU0HfMGnLdumqklfHUz4CidHithPQyS7
	hazg5s5IwegKvfS4dWTEFDMUQSclpBjJq2jbEGgjyjidrDqmwtlVFVlo2KWYMkV/
	lJ5nTAMUUtXVBdBJpfhzgOotPrcK6X7c/yLgmLvG6SulaPi/hzESS4VrVjw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhehm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:16 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so93255b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463156; x=1798067956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=DnILkoTW7BuLL98iH9Ctk7AsjI3PvZvT2rb81Qt9DOZH9YWZg8aPJF4rHH5Te3gPue
         5A12vQlsFP5VHbQkQP4O+NZeBGHWguxRcpQFlaLQYLSPCpmfuguEcGlAvB+cg4MU89j3
         HlZ1i/8U9TY8ZVHiJ5Lbxqs/xP/l5p/MFbZ7jMHsUQEHlCib+L1lUGOMglYflu8500oS
         ahxXab/s1oJ983Zy9QAWav/47Yv8bpTkK4ywwXOiGqZFi+H/QLsqakHCsMVRSA0IFeGV
         MAdg98ksF+HVH1IeL4vRgHbesCd3DAZzIpx/cw2GjLbdM+2Uw+HUc0zkLfh9DqZZNZpg
         D3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463156; x=1798067956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=kwdUp/H7liwSj4hpq0xkwKvWkHUS4/yNu4F5VXxTO7X/E1TEMYKaMHUsJqJ6mNiHwu
         vtGGEjccenPYNMve5f+24oXXeV3t2uU8cpXUPpnMSs3oSpLxwUA/8Hm2bIt3T1WjTvGQ
         PY3B7Zwoh9ooC3BZrdrCPNv9u8/WUAJkxQ3pbfVJfjvFvs9wHhbm6IQic8xucu5c5rFY
         Fae6p5wH7izIO82ZRrlyDo0LH/MCtMutFltIIxbDqd0GCp9X37dLaoxOa/QOLH3Yx/Xb
         b526WfPKrOqYHARGK4kaLwS8dbLSYh63EQhx/pwfrOARdOEsfA+39Yd2WOINT+8wd2sV
         /B1g==
X-Forwarded-Encrypted: i=1; AL+hErGikvgbW3sNxEQeBoSKm7Zd2xj4/xN4R2150hA4djH0+gpJm1s17ysQJf+H8oGAmxOAt3tPVXItNak/1f4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBRdl8ei/jlD2VAVMFJsCL0RI39FtdoDgkc21E5zei7Giq/1Vh
	CFspTGdVSrSBRbr3lF86yWikOfg4BDXC+bLn+nmBP8XlheNYRYTG+LaRIIvLFt7HPAdVMAltkv3
	KGIh1/fSCXaqzJiTPTmvcQLHG2zC8dOZ2zKWc1chCDefHBXk+Zwj/k0Jhub6gWZ9HC3s=
X-Gm-Gg: AZFdTZdW1hAazK/gUZQQPKBs9z6zvlGNURKh/8PwjHMsAuwzrhNGik8I0mYkUE1OQFj
	emf/9sMBLagJ9cbC2iwXUtoKfk6jEDFnDR943sz9bRV20N7yxKBqhihKEz6kQY+Qw3TPRx3ZGRu
	GBtuH/k8eyv+QlatM+WX5nNytgXXTK7SH63E1XE2R3u2zAPRDz71Zw5VjYxWT2rnRgNDZIm7cKZ
	6pdA4rW45xyc1h3Liinit81uF+8Hldpp/VR86w/RP8BC11/01IQq3B6GfEZUHrixE8Qdx1QXe29
	3RP6hH+cP582xsOzS90TjUUAYhULlOnlz/KmdMBSrgqjdeDGG833z014FrG3VUeiujwicYQfNjA
	XsHHe4ctH83+x5elht93bcVkcNSRj0zIIWBrvMFOxFo3qg/it8U76H36iWNFq3as5rHrY5/Vw5P
	/+XXoNvrXJtu7IFjQ/omh1ywsm/GVBPDQhGc8hjyZhkj9m3hC9uilOvFtA+29TdlbP9bADJohh
X-Received: by 2002:a05:6a00:2381:b0:8df:d313:9f44 with SMTP id d2e1a72fcca58-8f188dcbdb3mr936718b3a.34.1797463156118;
        Wed, 16 Dec 2026 15:19:16 -0800 (PST)
X-Received: by 2002:a05:6a00:2381:b0:8df:d313:9f44 with SMTP id d2e1a72fcca58-8f188dcbdb3mr936698b3a.34.1797463155598;
        Wed, 16 Dec 2026 15:19:15 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm6220420b3a.33.2026.12.16.15.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:14 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 4/7] drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other VMs
Date: Wed, 16 Dec 2026 15:18:49 -0800
Message-ID: <20261216231856.42175-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: KuAu6LUKjSluKdjvK8ET_XX6WBGS5wXJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX/Mmzud6Q5VFF
 mPntohCKGXUNU2LqFyZrm/6E+WlR/FGDBuZrXbtgif9b6Hc3xM8S2h/OI6rwxYrDFh6sHjX7YdD
 WOcQb6DLAY1D5tR2IycZAZOejZ7qpr4=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231c74 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=dcu7mqQG04rUZ0y91VgA:9
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX12dQ3nE3G6EE
 /myZA1dtljw2QHv+nmfK57AfxxQstXZts8MRpNNnNbnvRqMXSHRnrs9v1Oqrip6PmibTHDljag3
 u97sYm83TDCuc4/2Mk1vEZhnPBZ+grGaX5wgYBm7INxb6BC9e1mPYbx9LCLOE3gCarpJ2I7bYgn
 mZ5tAbXVTA5qdkrrMlTF0Btmmbfq6c2VIWT+R30mNyVpqECC8AxcYKHYWSY1osWFkZB9t2/XJiF
 IHJ3X33Dbnm6AVamSOT4UHZRg8R4kq8ZvKaCAdQ3mkpwamXZTw18hepXWV35uiVIosrVY7eMDc5
 LP0cbXoiFaHWWkg12viYm1oqZrPhg8O3fEF93tdLcMoC4enZxaJTJ/hP/ZFesFKZYfre5R/jxJd
 t7U06FRYfd9CekZQXwo69wM6gJoERTMIjJcUXJKhlacaxpVD0vkHmFQeopize4EMCgdS5INU0wv
 5ARYo+OzjcaMx3etF1g==
X-Proofpoint-ORIG-GUID: KuAu6LUKjSluKdjvK8ET_XX6WBGS5wXJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

From: Jiwoo Kim <arpe1618@gmail.com>

A _NO_SHARE object shares the resv of the VM that it was created for,
and must not be mapped into another VM. It cannot be exported as a
dma-buf, but another file can still open it through a flink name. For
VM_BIND, the only check is the GEM_WARN_ON() in msm_gem_vma_new(), when
vm_bind_job_prepare() creates the VMA of the map. By then, the VMAs
that the map replaces have already been removed from the VM and their
unmaps queued on the job, so the ioctl fails with the pages of those
VMAs still mapped, and frees the job without applying the unmaps or
dropping the references to the unmapped objects. If the map was the
first op, the VM also stays usable.

Check this in vm_bind_job_lookup_ops(), along with the other checks of
the handles, before anything is changed.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
Message-ID: <20261213123131.1149-4-arpe1618@gmail.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 289c6f34d45a..7f937b37635e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1129,6 +1129,17 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 				   op->range, op->obj_offset, obj->size);
 			goto out_unlock;
 		}
+
+		/*
+		 * Check this before anything is changed, see msm_gem_vma_new().
+		 * Another file can open a _NO_SHARE object through its flink
+		 * name.
+		 */
+		if ((to_msm_bo(obj)->flags & MSM_BO_NO_SHARE) &&
+		    obj->resv != drm_gpuvm_resv(job->vm)) {
+			ret = UERR(EINVAL, dev, "_NO_SHARE object of another VM at index %u\n", i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.56.1

