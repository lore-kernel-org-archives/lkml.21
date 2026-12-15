Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374279;
	b=gkVkZWSK8wK6mc0RxQW3w0+Hb4WQqTXZe2mm3MSmFc3D2/11IzkrJwaYJf0EDADowW0s
	 BEHhBopE5qijTPbakq2UbO3I8dQwZqrq1ZSYVDXoYsOTTzCdJLrGTVOnyeN+RX5WdaD9S
	 xDq5mW57N6eQIfop5KQLrISqHRgVcVjYvoIaQm4Kwzbj5RQSzJB7Jvs2UQYEpKz7vMw0y
	 jQpABfmj6XTAlfTocjaJHwkXROcTHfVKn2f2cC8SYie86zhcUXZ97Gp7K8n9OaYTxUmNL
	 Os2+j1O/unsksfhAw3Fo+PgFyqXDlZMuD84rP2s4w3XoHGOqBvwS1ZPKsygLXrwOnxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
	b=It0r+jQlmKh7q9vvfUJHlNKOPnf1yT1bjir2FVb0Ep1B2w19fyOuESTvytHMvhqncaLw
	 rb2KoELQVysEAHXAw5YHkEbOy5+kIvpkFHYIQLzoXq3s/X8huma8d+SvlB1E2hM1ELjyn
	 SyulZJ65QAsX6YvYtUXHspilKJHa5pj8eyG5fHjdm3cQH+HTJzYG4USIjNNDy0jQ60NjL
	 L+s6am4gAIcsnoK7tRqPYQf1sPZHCuvCM4bDNsUJb3p4Qfu7j57hI9zXbrPp2u7kGXdP0
	 6fqlAw0XS0zLktKkfHvtSXRyq8DySd3xRM90h0DGL71kZ6cXl7bNYxoS395/CRykiCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MX0Y8VRV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gY/pzJlD";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB8C606A681
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB8C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MX0Y8VRV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gY/pzJlD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGhYG1982971
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=b6kV5a2Qu1L
	Qen0hVdT64F70urqjMjP0Q+1AOCQfbmc=; b=MX0Y8VRVcwlbp25fDr9gp/bEgPf
	Z2AYdngePGyHOKQuQsrsYAajJuSW5+dXbPvxZ6Cse7UkOTPBK8YAkTPRktp+s4hL
	mtJgn9OJsa2pSlanMVGfwEixlPqxblfUl57qZ6ibi8dxE4ubRBnaozkdhi3XLJHV
	H7g/TzR/eFjrgUvcIuxNFFpONC/6oHBARkAhYW9KNi8vnohETTewuP/xlJdkyo6N
	RUN6ghBAghmzcRujUNlzZfhihRCU8JhO7zd5uxzQGlq0BgXXfUXs2BX1ydGDz7bn
	y1BmDfa6jnDAXFZ48zvpHi3jHKPW0BK3RK/VgiUuwmmAIu+IJfkeizOAMGw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0c645-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:58 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso753359a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374277; x=1797979077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=gY/pzJlD3G9cJb/ZJyEOiwOjtG4hEZUzF8PEbLIpDtW0sQ7nMYQlFVaNC2eGQ7bVX1
         Np4CRRUBnYID/5T+pGhNhGjG27WwbPtsxsDTApj9ZFbcmwZ8Xge+zS/FwEOBcPsno5Fk
         uPAeE0AJLXgd4w51HTrvvZPR8RaVz7cXNNvUOR3go6mxTVyi/ERDkzl4frn3RBWDmjjY
         IsMrOvSI+N4siU6umc9TIad2Yujnq9ZJcVA+/jDMhgAgM8Lih+Q6Tvuhv6G384XaSFyM
         aWee1ktIfjQTedl1CfeZMehvPnCP/rFTyEgWugnOXNKrcuS4hqigBAbzOzP0i+Bmh/2P
         Q1ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374277; x=1797979077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=rNwy4A+2NEmC1U50rdMTPAu9bf2YClJojQ2E0QfbSmBbGf3+fhOknCMJIANIYXV85n
         arIssD+TVBqJwhseHeFBB+0MS2NpH/V23L6bFWTBLvqZnJTgmYy/Vy5/OF58tN/sFaLo
         o/C/vXCfjuPGUNwxSx29CHRWZKLrXXZTTiE+YUAuS7cYuO1P9yLDhV86S/9OY8iJbvKB
         Xfn92ZziUBECHkbjZJNaHEb0ikgM+S5RUxnJMnK6W/OrYNP/ntqldUSNB10FCxaVemfC
         h90a1PsY0PZaR1U3crWgqoOslBt7O2tILju/xb34ARJWKQhLDus7XONO23EKanZPCFQS
         cI2A==
X-Forwarded-Encrypted: i=1; AL+hErGkT5GS1+pYju0a95054x17UQRllxwAwacVi0uUmd9LlOzczFlajlf5raserNn8wc9zI7vxm6Wk3eapLy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYeyYkKi6Hur1BOvdFgG6dj0aEGymRSqOtuLcF6VVKBhKRVC7O
	gEuntGj3aXWReyOiG+opknEeFhaG989wlE9sG8wEsOzNNgIxTs942xtcf9Qduj45teXPJI5cQEb
	CXQCN2cCdmm2NQPaxvct7jItg11KLC41a2uR6kTVkDVeUDffpl7yqEofcjcj9A9Dns3g=
X-Gm-Gg: AZFdTZfkhO3pMTM+2nFA1xkk2hc1p5pU4duORnVjOaiIhnv9v+2h9Li+k8H0xGL8HGl
	QVWStn37ENIJcmMf7iIRROD49Dwbi4kqoBu1WCNwbIXCE4CdCSXaWrY+NfKkUqpVKtlAn88ibWk
	bl2QG/idTDly81L9XMdlpSw/IgsdF+ct8OMx1wya5tjYxCAHrXTvp5JqAVUchVtg4NkJauERNc8
	H9Im5nMlCp4tXpULpYXapAYvtnLGVBGoeO0idbTEMHsspbOdKIpAiLyxQxEIOj3kUIMOtxIvk41
	Xs06sXJRyOVfX1eodgttdQuwTBWBcRzTsftHigKMbTtlCim37dSH3flR/nxqsyhgvRDA8Gi5rWI
	zhqy3nAl31Uq+so1qU+faZrZ2bPX5ARsE49KLRVJeOESnJ3zrzUpaDKTMOYitn55okqPBZsCYor
	DwE0cXhNTSAA0WoJjCgXIGrmPa3o4U2rCqHqOLtk5ausFjygB+fkRZ+Bu/p5Ce5w==
X-Received: by 2002:a05:6a20:3d10:b0:41c:d7d9:fd6a with SMTP id adf61e73a8af0-428613b912amr239042637.64.1797374277379;
        Tue, 15 Dec 2026 14:37:57 -0800 (PST)
X-Received: by 2002:a05:6a20:3d10:b0:41c:d7d9:fd6a with SMTP id adf61e73a8af0-428613b912amr239032637.64.1797374276918;
        Tue, 15 Dec 2026 14:37:56 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8c3e9sm418506a12.24.2026.12.15.14.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:56 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 4/7] drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other VMs
Date: Tue, 15 Dec 2026 14:37:35 -0800
Message-ID: <20261215223743.233144-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX40nKkqpY5hyd
 TdTyAVTPdLAB8LqDIdMXENaHehTOCXczGwwoCnPNkWa/OAiRaqztwgx1Vd1p1vx80Y1TFBwGUWc
 gQHX4JKYbSwx9Dv0bp3GbXVDQ5ngci7kuNaW7Yzc0Qx+JeD/9draa0yMzVXmVijkyPsFvAffWl2
 ggsHEsbrTJAAW9Lij4ZcvoZ53ydkAqSF/DEbH0HjOWr0ZNNKifpwdqQEUQoqpkj5/Eswix0ocuL
 9XK4vEHBHkArJzVVSaUptz5wT2Y+4ROk3Q0ETTSR+R6uEOUoIC2bp/CKEQumtxbpTqUSB1A4rxs
 a5jg41n7WLYdTncbhzw9jQ2teaygtNwr7uk+9B06m6MLByyQRoa7mBve7jImU298Y4XCI47Dnuy
 4eZhJWgqc1RNt1o1Cy/xQU/E6l7j6uj9kyhb0VAP5mKaGuemfgDXfHJ6HHS800+9pvNLrHhtLu1
 F82YxMVvlQh6Eg6A1vg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21c146 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=dcu7mqQG04rUZ0y91VgA:9
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX06hGX+IRuAmM
 XbbFAqtO3rAZ5ATYI3HhY/ewGPtSZkhW3xWxkeFLP7Fg+s3kJKUAJLmIhOd6bDD7a/QoXjUVx0H
 wdk6+VYeCbG83dhjxt9c+8arpbVOd3Y=
X-Proofpoint-ORIG-GUID: MI0Bpzqrs7ze29o-8cftP44p9M-Kv3px
X-Proofpoint-GUID: MI0Bpzqrs7ze29o-8cftP44p9M-Kv3px
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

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

