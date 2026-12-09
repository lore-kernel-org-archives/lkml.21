Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848983;
	b=rg7H41xUz4UAewzA6rmSmyGbmljmgqr2Tmk+5gVcyPU9DEsd563812RQLO0sKOO/ZYte
	 CI+8uqp7/FH9ORhLV0JMX26wkT8Xu2ZprwjpmgrpSVUrTxIUv/PDIEfs00RJfqB+Dq2TJ
	 MGHBXhQxNsRw/wvJD4HDdIuSvUlkNw7uaByDve1L/sF7mRiwE8+AubLMgvN88DhT14o/L
	 Gq3xS2jhgPhg6ENiOmmtTWhWenWAmTtXiP5n478nuINUUlyMcWQaBJEF1UdxTOxnSEmvd
	 CSmmm4Tb/cFjBU+bievCb7G1gjhqsEmHKBveQd4J5j1l6nqAyNwOm0xELkWpeall7hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZnmChGssFA=;
	b=irxAHkcl7L46aha83wZUJ6GnVBKyXpiPMDt1xXY64qNftGBGYA/8ULifbWhjX2AEEWl6
	 SBN84pmfExOwqgcI18LbYDSeiE97eyXB0XR2zLSspFoUwZVU9jyJywOmD8dkBtFn1RG9c
	 U5QRsHnBDwjHuz+e/iPww0j2jYrItxhwdZUq4Q0qLfNfvdAxxhsu8ywZHPwynScms63/M
	 wL1IG4k/vpY57Aft0+nC6NmybcKfxksBNojM7ZmMtVrk0H1FtSuJ24zNp1hGM1C5NkH7z
	 xeZh6SkJtQfHmJhzCS5c4Lsfq3/mpxuts5hFZ/5UaQYCdi87V5OF31WNDnmh/1gqeAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I2dXLhuL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=daYxm4lX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A6D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I2dXLhuL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=daYxm4lX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8F6v513334
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 20:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZn
	mChGssFA=; b=I2dXLhuLVynUzG3JR197oDMqcUAxLvjlx4D9xYRAn6sVs2Yrr4L
	9edNx16mhSnPj9fmrx3EZXvNArDHC0YFCA3V6b4yCtXLIvKZhadKpL8uTDzaDzyo
	g39JUtawJuD9KA/bn0aX856t/hx+WJQbb3QNa9aCxhTN2LW6U6gnoZOX+FX9wxqy
	bODnMS/KsfpZHnAf+35POr74ltNUdQ/rrSIGkFgF+jUEE2Jy3EKfbnrY1IjUgOUG
	HBqwxticG5q+zS+r11GmTc5BEef4GHozYPX0DIeQ2jZNnukgMbfsrWXZOJVlaTWj
	Ry/9P+pWs1pBmSabxN0f1cr1SZRrQCCjUWg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0k5p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:43:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b45655b428so1522150a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796848980; x=1797453780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZnmChGssFA=;
        b=daYxm4lX0nP7JxIly4gL1vu9inq6LnuAHsAvslFTp+VzAd0ZijMHzcik3S/Zyb6aG1
         oJFcofkS1psy9z92t0nLpE1bngRipWPfbGV92lqt4P3MGWDMufhatoziXmgi5K92Q89G
         Wlc9anYtkws3GD9wSgH0dmm+FG9HxDVATkXzAsMKr2ma4kUf78JfeVkd4tADgDbOlwVp
         00IPxrQerkSJNAlsyNgdbIMb8mKdMF6Br5PkMjYszvMDoaDbnX1yZ1hT/zzj1VbMog1v
         CRU2cYX4UjEbO5XrFq7v0qVjL8BBasCeGdC91RUto14Mh3DpKZfW0X4lLXEnxZr/r+2N
         WI0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848980; x=1797453780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZnmChGssFA=;
        b=2zGmWsm3H9sEHJhqzfGlHPrLbfYj+HfdEtzDKMSFTMtGzXRzSdwAd7S9/8nP7IPo21
         6WqqFUwkBfUIQH1kx2j1C8yB6ShjLQFEh+GYKvz9iseyrKE7ffvRXBuGAVDn5SmUOR/+
         RGJ8F6MjNPSnFMv3nI43JBnRaLLKh/kg9otzxoFD+phsPAJ+pwTxJ8YnZxZQA7jVsLNv
         fGOW4EFPT+SHr9yvmWcf6uWu5iVc02D1dFsZdJU3mHnx1xDwdC8hE0QvuZYN5QKCkp/L
         5OMJBHGNlxSRckSxxu5Iu65jObL8VQlJnF2yDAbGCk3E8U2Ykx4YhHRMdZ9n11FS+keu
         eHyw==
X-Forwarded-Encrypted: i=1; AL+hErG3edgG5BTWPyy9aX/t8/HAOUYFl2wr3JfBM6A6lwJJ/EiPCQWK01zjUV7Cj1155VjX4nDA6q/MwiFSZbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmI22BnJ802ZQAnQO+E6XKhB4sRv8gIJYsD3gIYRKff7X9Wp8A
	33sgPGNNHzxQ3Bt8LGw7M596yKXxC03uf/UWKK8JDztIGaGzRrvhk/O1WRpM4OyFUfEwXM1gnuo
	GTVc2qHnfAmGGsP780+HKcMWbk3t89eKBXiNmLM8aiQnu0EXdpfi7eCaZCcPbhDvBovw=
X-Gm-Gg: AZFdTZdFztzYqxUzGCRvuKJ5zAQMTy2WfswrmpgdgDr3FbvZHdfCHc6cv7gInpIWPWl
	U5AzdCKdUSMaLssdtT8SbRNpCXikOskBPDN2I1WFJHqNZYIdJEpDKO1AZSgLpcb9ufCldzG/p1Q
	mfbtWygIs01HCGYJGsp7zKYbsc4UxJAztfzGsf9h/lIjKgs1vbBkoP0OwuEH6iNldd5AvWkZ/hu
	3JavZPc/bft8ChN9W+/udTMJrR4ccRZCtLkRRDh76khGFw37Mh/2zWyKND61PGu0le2u2r0fJ8M
	AHIBIrjJwDwDkvEF/BrU+9G1XwQ1LVUN/V+ehxiIyoTOQr/fmP6UvCzPN4QhT49yUnWDPGC5WSt
	elamTVs9gj862dF8EBRFqDG2RfLTyTVHYwNt9LXMP0oCmE2ZddppRz4t35IXUZyYUFiJ5x5AEGB
	7Ol/VDOialpNuiRLrqazGzCRr/VATkhDrzPj0871IYzPRdml3+dV4X9GoUistvfg==
X-Received: by 2002:a17:90b:180b:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b86f101fb7mr4534654a91.3.1796848980211;
        Wed, 09 Dec 2026 12:43:00 -0800 (PST)
X-Received: by 2002:a17:90b:180b:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b86f101fb7mr4534624a91.3.1796848979726;
        Wed, 09 Dec 2026 12:42:59 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm115577a91.6.2026.12.09.12.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:42:59 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Simona Vetter <simona@ffwll.ch>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH RFC] drm/msm: Add MSM_INFO_SET_CACHED_COHERENT
Date: Wed,  9 Dec 2026 12:42:53 -0800
Message-ID: <20261209204253.1158898-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-GUID: cwFdjA3P9QKNy6lrQlGgPTyoDyX7mmQl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3OCBTYWx0ZWRfXwfDdEDbp4uu7
 Cs9XYcQjFf+SBfXzpg8m4cp+jodhkQYAuHAisR7qM6yOVxjLKsBenNPAqWjn+om5tGGH8AexBpN
 fO8K+9fefXe4PHtbLg8dzJiTP8odr1k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3OCBTYWx0ZWRfXw4jfULoelTYu
 Joztxz39Cj1vJfvMvsau+q0c9+OOoTswPZcGtCRZ0fk2QiiMwAe4WL1GW42hStBXzdWBFAWmbXX
 hLI0i6US7JwGYuQX8c8n+pRZKToYerAQ7YVW12rfMKzSCJZ/mVmel8KHbR3jaoXVT2TJdCvuYUU
 /NUe1i+ufFwXNHvaXaQN+7umZsjGXGwDR7/dkSEeIVQguy5Px27ho1ULW3fkJAreLckJLMQyRKv
 DdbyntQPrypp/rnrdYDOBi7Uv6iTtQR+Lz5wVifK+UJWIk4X2Oaz4zJk6AWCaYQM/JoaZCfXuby
 25t1e8PCd9iTJ+UFE13+IkcSCJxvyhys8ou/ofE49lAhAiLN0T85GG23JCiVPJniLTm/eT7YHWl
 fDFn6KhPBvkHqcY6Jp9PlFILbcb+F52R77zMSM4cb8RBn1p+eI1KX6HYPq3zDzLXwBKZrDPfhQ2
 yO6QiT68gnbQhb0LzMw==
X-Proofpoint-ORIG-GUID: cwFdjA3P9QKNy6lrQlGgPTyoDyX7mmQl
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19bd55 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=0cSSGQJJhcA_ldMObm8A:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090078

Allows for mapping imported dma-bufs to the GPU as cached coherent.
Restrictions:

1) Only allowed on imported objs.  Otherwise, set the cache policy
   when the object is allocated.
2) Only allowed if the obj is not yet mapped to the GPU.  Otherwise
   it is too late.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
I don't exactly love this, but I'm also not seeing any better way.

This is to provide a way to implement cl_qcom_ext_host_ptr_iocoherent
in rusticl.  The scenario is a user/app allocates from the system
dma-heap (mmap's to CPU are cached), and wants to import it into the
GPU as coherent.  When the fd is imported into the cl driver, the
app sets CL_MEM_HOST_IOCOHERENT_QCOM for the host_cache_policy.

Ideally I'd like to know about an imported dma-buf, if it were to be
mmap'd, is it a cached mapping?  As-is, I don't see any good way to
determine this.  Ie. if it is a cached CPU mmap, use cached-coherent
gpu mapping.

Alternatively we could add something in dma_buf or dma_buf_ops.

Suggestions welcome.

 drivers/gpu/drm/msm/msm_drv.c | 18 ++++++++++++++++++
 include/uapi/drm/msm_drm.h    |  1 +
 2 files changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index f7a0d43cd06b..e9c533b7bf16 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -662,6 +662,7 @@ static int msm_ioctl_gem_info(struct drm_device *dev, void *data,
 	case MSM_INFO_GET_IOVA:
 	case MSM_INFO_SET_IOVA:
 	case MSM_INFO_GET_FLAGS:
+	case MSM_INFO_SET_CACHED_COHERENT:
 		/* value returned as immediate, not pointer, so len==0: */
 		if (args->len)
 			return -EINVAL;
@@ -742,6 +743,23 @@ static int msm_ioctl_gem_info(struct drm_device *dev, void *data,
 		ret = msm_ioctl_gem_info_get_metadata(
 			obj, u64_to_user_ptr(args->value), &args->len);
 		break;
+	case MSM_INFO_SET_CACHED_COHERENT:
+		if (!drm_gem_is_imported(obj)) {
+			ret = UERR(EINVAL, dev, "only allowed on imported buffers");
+			break;
+		}
+		// TODO scoped_cond_guard().. but kinda need cleanup for drm_gem_object_get/put()
+		// for that to work
+		scoped_guard (gem_lock, obj) {
+			if (!list_empty(&obj->gpuva.list)) {
+				ret = UERR(EBUSY, dev, "not allowed on mapped objects");
+				break;
+			}
+			struct msm_gem_object *msm_obj = to_msm_bo(obj);
+			msm_obj->flags = (msm_obj->flags & ~MSM_BO_CACHE_MASK) |
+					 MSM_BO_CACHED_COHERENT;
+		}
+		break;
 	}
 
 	drm_gem_object_put(obj);
diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
index 3d363f12f66a..9de5561d051b 100644
--- a/include/uapi/drm/msm_drm.h
+++ b/include/uapi/drm/msm_drm.h
@@ -187,6 +187,7 @@ struct drm_msm_gem_new {
 #define MSM_INFO_GET_FLAGS	0x05   /* get the MSM_BO_x flags */
 #define MSM_INFO_SET_METADATA	0x06   /* set userspace metadata */
 #define MSM_INFO_GET_METADATA	0x07   /* get userspace metadata */
+#define MSM_INFO_SET_CACHED_COHERENT 0x08  /* see commit msg */
 
 struct drm_msm_gem_info {
 	__u32 handle;         /* in */
-- 
2.56.1

