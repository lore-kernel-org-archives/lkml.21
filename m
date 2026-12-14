Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279365;
	b=O4ZWGKs7p4rVncXZzdcMiSggv5wylBRXb79RSBfvQCr/ieeBg5ivUyHd4METwoXlWPax
	 hZ6fEhuodTH43A39IEYaEwruBrFj6jDBe6QmDjFRlQWCuLZz77ZlIl67/FTO8pylP274T
	 ClHVkD0ULBRF2jtLm8jF/b9ghda5/6MVKxDODx/Aesjz58II7/b9wCzXt5mLFsahYMYxf
	 jDBIPS3iOJDQPryd0RppQr88ubU/lX2WiQAKH2iuuRJwxw/idTX0uGUWneRgZ1j20EpO4
	 0vVWzrbgxavYrNmurMiFwHCmPtxyvujNYyY0PUmLWxoEoHEtazkWuzuhnsTZKfAXUiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
	b=Qx4BcbgMtjB5Si7RtoL2vjIFhSIwnAdeTmdVo+rVCp5t+6IywfFy7Op87W4dxVsC55Xz
	 GamMrQ5PludN7/OhKu7SssOikyW1yS7nY6ryYIEjXKl7lRFIq3QEcf9Xo2NxCjzcEJl4X
	 APQQSQSpkFYR/vxrAYk4cITD9xKDjEJToU2kLI5/rbFZUsjwiO5aVW7RwwphWdqhYs7fR
	 T5lcUcDNotsPJ3egZJRgMJMIdU3WeUQKzBoNe7QKZ0LoT8rVcYe/tNczxrO/XHdEG9bji
	 qUd7K7mdnlCFCzxwKfcXUqxGojjuKZk80EiVd62/jzB4WNAwk6/LHB/xwULYFOUzR3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzSXaRLn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XlW7t6DU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EB5606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EB5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzSXaRLn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XlW7t6DU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9ItU3988018
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:16:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4k9Pp+AVf8a
	NPNHcDqAWysA7QV6becgFNZQRl1+NGhc=; b=KzSXaRLnq3AEUMNMLKluYWinNXE
	3AlXLS137/2WonwSpC/XKMsrq9bFBXO9INXVLSxQlUxrqZsY7f6qJH43+w2oBvZk
	aH4XPSkvwEMerFxlMlrFb5hjynKp2a6iW1ARdjnAMEVmoThIEdUI0aMeSkJstUEQ
	QwR8dgFOw9xHrNEozbDZc/RaFIdwAe+cv8MMv/o33hpeJMcif79EKArDVy8V/Ezq
	/kmjNY1+0O7/lwEBTtqqaZCU6vhHI1wY0525DuwEM/8LeQLa1n6mwbQD8fjAtdT+
	+7Kfm0vtwO6AByLALT1zB40XJ/DFmVqFRq6D/etNekOBoBBaaDxBr3BsMvQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfhxda-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:16:03 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso3378562a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279363; x=1797884163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=XlW7t6DUd/rcfk6qfnIf5FBR6dfXjhStGtQIkWNwqhAUKTn3nbzvnPn5v47G/Dl0K9
         npfAd36hwq7Nz/RifRNLYfdYbvTGYunNLJaXGyhtlsUR/dzCn5Chf3t3U7Qg4wCRR4Ho
         dzDEDS159vQHlJWy6ep+o7ZkHbD1bwljfOnxcGpA4NA3aR7v9/9wCykRAGQJCMy3IAgv
         yvNpJt5iGViHvkiq7rdprXp5mIhy4jCw9kmZBzAB6eYml0mjwU8dMTeclLKUNumc4upi
         Cy3COxZjOCSuhwhEUyE6zA6aLEJHivqhIoCIyhM2mEpwH7ouO1iQfdbTElKkUt177aTR
         bM2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279363; x=1797884163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=xJ6B2bhcOo/F/blOvNdhkTXN0hwfUIszJ4nazErPP1gBVf0gNONenFv1JHlt5qX07h
         k07Gs7joPU9u52lDxd0XoBK5YOXTBoECX/X3LIyduZ5GRsn3a5Pi355ItHQu+d2VyhLs
         Zg08YaKtPcX4os1mSH/w1ZK9Dk4GElP0gYGJNCnmPiokVAwQ4d9Dhb06LiI9rNIFco6X
         VpZvwNi/5vX9OxBRbeyRqW/fulQ5v0EFpx5bXCxGDnDnFJzP0OiJT7aopjGWbgH99nuN
         AyVe7tZuKZsHLyEcYxSy/bNgnvTuIaXyoPv0J9PGLj7/dpMAVHeQge3gmWXzIjimPX+6
         dEyQ==
X-Forwarded-Encrypted: i=1; AL+hErH78RkgUYOFXp733FmQWdct7Hm3Ng/hvmHb6+KpdybAYiXKgrIM/Ve3DIoZm17ckOX/slSVdITuNjHimiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE7JDNMF1mohe/LNDaCgQfwoOfnm8X4rzL4nIVR39lUoie06E0
	bzaV7+QuM+oVW+tepPgZWysB8zjQFO1NXpYPEGldHfRQlc3ytiZ4ToH2ufQaFKByK3hpjyLDW3Y
	k5QI1pM8txvdbkWS8w/WPrFjeIEZQIX9Fidy0DS/qODcrO8p2zKUEUpeW+7eyjz9ay7w=
X-Gm-Gg: AZFdTZc8CzIH7wGP5kRUzb5SinKtIgzkaSuoOee84XROWaYfw3aWBu+R3gdC3iosr7h
	3GFSi58Rtl6vRTSFWUNEsudWzUM6RYFSIVULrdeIL21ZphUSDa+Lz1rYvi1AkTnoxsa+wTG6/lU
	o0aAIo3/v5yB2Qxce/Qx9La5SlcX1JoahTnJNEI1Sr3AssKNkdYBvA5w9BWBMNlzIvszoaZjhPd
	zXzUXvtKnEKyaAYMlN7EnbQAaJdMbxYmj9N2Y8pzU8BRkYu+Y4a1DboE8lqSq+e+1IY43tXTG1Y
	mcqGeHDk2+jJHn4g/to1nVAFTt5EiDnRpejoxHvsiGy1Qmzz2097en2R+NJwCpXEhgvbabOAleD
	jeqByYMYHfsHt7dsYsxS618QWPAnQcNk+raZYFmLLddDmbBBF2g8ZMxDZJxVWvzJheYMwL+5Q6z
	1l3fA5AYXeOtwsHSJ++SWE+N2Kn2nnN6AlvryLCPp1OxP4lseHjhuFRI1Dr9tvTQ==
X-Received: by 2002:a17:90b:4ecc:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b8e9d2be53mr6309645a91.4.1797279362465;
        Mon, 14 Dec 2026 12:16:02 -0800 (PST)
X-Received: by 2002:a17:90b:4ecc:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b8e9d2be53mr6309625a91.4.1797279361937;
        Mon, 14 Dec 2026 12:16:01 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b58cf60sm1528096a91.14.2026.12.14.12.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:16:01 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Mon, 14 Dec 2026 12:15:40 -0800
Message-ID: <20261214201546.1569466-6-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: RZhwhW1ZpNX7VJATcdEUcswuHtFL5mso
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfXzfqRnk/2jXY3
 xTPEN0JRBuwhRY3Bt3IAuCRzhW8Q6RYghUqalexy4JMCmM8YjGWy9i8X7PWn/nDMc4ryPwWwzx8
 CXdgTXHD6jCq9Ik+WHRHXhlrXNmQ2NagZu913Kr5zEYL6PNjF3LG82tIUfOwCcGuahJbGYxdbPJ
 KJJ3tj/88hDVf3fEhYDcpGjEglRleIZy4NfEOHK+v0g5s+qZTSQLi20HPwdVLrCImSoIhD6pX+m
 /ORAHcX9VGLOjk8yQ9FYZWsv86VONraIj84YCQcNLKaURWJ41ujeKnzCX9uSdELAQIDYmDaGIRm
 pUROlOAITo2SK+y0VVZjIIjW9V1QMOENz3+yviZkGXBAy31snP+vIeqbOhtc6fBZj5bwvYlR4we
 tWk/x8WH4OWtqWQqIX+nbOjdKSvt+9rXSGq0D+NeNKHAty7soU1MlnOAZXPR7EA75S0tqo+2gJ4
 Uh20ev8rqQ4vaxUkzXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfXyQdmfQc/8Hy6
 noirgKdvOAaDHs3NxrTuRpPeZGGMNlfKtdhbZWlkWX9HIVjdQTGazHC8TGqootsoclDzFOyMkf5
 YmzpejuVOqXnjuq+3/UWipTtoIt1jJE=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b204e83 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KZq0gC5dHK7hmnFIGKQA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: RZhwhW1ZpNX7VJATcdEUcswuHtFL5mso
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080

Use __free(kfree) to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index fe3436d1235d..c1b7b0621807 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -760,8 +760,6 @@ EXPORT_SYMBOL(drm_gem_dmabuf_vunmap);
  */
 int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 {
-	struct drm_file *priv;
-	struct file *fil;
 	int ret;
 
 	/* Add the fake offset */
@@ -780,12 +778,10 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 		return 0;
 	}
 
-	priv = kzalloc_obj(*priv);
-	fil = kzalloc_obj(*fil);
-	if (!priv || !fil) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	struct drm_file *priv __free(kfree) = kzalloc_obj(*priv);
+	struct file *fil __free(kfree) = kzalloc_obj(*fil);
+	if (!priv || !fil)
+		return -ENOMEM;
 
 	/* Used by drm_gem_mmap() to lookup the GEM object */
 	priv->minor = obj->dev->primary;
@@ -793,14 +789,11 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 
 	ret = drm_vma_node_allow(&obj->vma_node, priv);
 	if (ret)
-		goto out;
+		return ret;
 
 	ret = obj->dev->driver->fops->mmap(fil, vma);
 
 	drm_vma_node_revoke(&obj->vma_node, priv);
-out:
-	kfree(priv);
-	kfree(fil);
 
 	return ret;
 }
-- 
2.56.1

