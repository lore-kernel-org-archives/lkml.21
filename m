Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458838;
	b=fpBU9ZNF50UoYZ43oJkYj9e/GP43tvXx+d/5kJHHFTS2ShtRC8HzEm1YJUy1ED1jET+4
	 A2itzdHCxQzrGrzfVeUfmfmgwDPY4K7bSuNMKmPLQbXAuXwGwBZCccqkEJENGvp0nwHWg
	 yj/MD+x9H5gy55wqS+Aqfm4o/uYLcGG3ZyznwWuIimKIGCXdZWFuBE07fmisnS9/0F8uE
	 hEwJMEDHXJQTK0ToIIWzHoccQ5uxPudS2vzwugI+3vE/lzPmkzPMVj7vbuHQTPX4YPNry
	 Eru70hzFjInriaFLd6gPsyQ2TxThPf7YG/gx6NgWYNJfdNIN5RIO1yixnyq0VgQDvOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
	b=CSS7QLOfxX3bRo99fJ8Kxe6dl21NF1Q04FwF65j8LVFWuA+8Q4mI2/CA9HQ/K2EchHc9
	 LkjVFNg4V/TtjWYT7tz+UVNPivGfHMFQqgu9rGyUpF9y7sotc1E39fzG7DMhoRQcoBrjV
	 a7XZl1JccnR9oYeZfx2NYn3DpVQbYNw/iD6AXGnxMkTqf1UFoZh8axv2r+lqtXqg2T0ES
	 S4CWMTbwatSmi/qAfyMWos+dvlcDd4PwbCPESZBPtSVKc3S2SG0CxTreBQwrLUuU3UfII
	 Mix49jL1SFxrcNTdL3SZcQIMPcsZPwhYX+XGm1vW4zZqyp+/SOarxnov9OOU1j+IoCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVUmoc47;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAXcxmPC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA13606A6B5
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA13606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVUmoc47;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAXcxmPC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6Vnd3467102
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AvZRlWdP8lE
	OVKYNb/e9748j5Krkymf+L3K/kjbe74I=; b=cVUmoc47HeXZYSTc7leor8VYP19
	QPkD0rRcgiXArQHAheBbjJEHvsXsEo4FXThbW4ZqtyYnly3QhdOAqV9tg1jpRZbw
	eC8w1vuOs4mu1T5g4yWmyg4aPnkLBcru5Z7otfVN8SFGq8u61sKTWvtJgzfxMEK4
	2n39qsmV2MNg1dlqm5LQ+O/sqvuXv6DBQH1wzLGJOnWl28mXTYBbYRiBF1hWrArL
	Q24/Ukg0evgDMlgKZ0EDWQUBJHdXYDz7ofCC1RO1hgqy9HuSVQua69AVK/9LJDIc
	Car9xiPeRyRY+UQe4wnyCGPbWgCOddzqRJdW2gg9He5GiR88flDuQ7jRY2A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9csyqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:17 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so1437845ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458837; x=1798063637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=dAXcxmPCBa9ig/Gh2dFJMC6LvvYuvNnErmDkvuBRSwy4s5g+zajdLIL9kksl5C3aVT
         hOo9BYMGj94gDK8bZyzCmysZyxgEI0yiRKfOQwy9/kaHLtJknt/qTPo7kzNZqum5c0ky
         nxKbaD2ma42zFLMPtmjI87C5+z5Rv0oKznVtQvHYd8ZQmw6fTtwa04bxmC0bhRVkemlm
         ZNazwzFlkTxu+W7W4R7M3jfFxdvVk5i4bB+L1LbgQZMhv1ZHgeo9ymIjJF+fjw0Gl6xT
         NFIEbmZtzAltKH+0a9yQw+SoMtZ9qaoyajxiEta0CjFQ6bk6PyhIynNntiMqtHpa8o9F
         PRoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458837; x=1798063637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=zzuy5GoGchpvOJsphATCKETnfGLLpF5Jka7S/fgq7bM4F2rRNRGLHRyFsqCoeSP8dZ
         oJMEmJq7ZNDfLdEBy+MRmJ4kIG6qt518bC0XCjnGfAx3MOCQ1czbSOAQ45fsrMGLrSxg
         bVUfFgMFkQHGOSNVY4/0YwXFkQQgX75Ok9c4GzCf2s6jgiTHP96vh4jsbFMBAYpyLBnn
         F0yI2Q9J+uyyl5wsd/psF3/ZLco0yesCfoSbKYIRgV0MWPnsphFabED94vd47PE1oReB
         S7YEvN+FEApVPFK8PSnp5NExfylW1mbvwNSm3X/rmedgufu4sGPB7xU1Rn8uf4y0hZAy
         Dbpw==
X-Forwarded-Encrypted: i=1; AL+hErGIJdisLZaDqU5gmC9ta+Plz/DskHIu7KyZrdbuAWVkg2waeSTEnoCPPvYEIrobj7U9Ppx2+e0OJC7uxts=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdsARbSUZQyV9C0jCuNpmClR1lxQP/XTliZX+NqTNbIojmWUjg
	K/W2MNNV7uOFsZcee2Rff9Z5UYJ7wVHhU5OeV5GbWt4+/V+2uweJiHprvFRc56ZbUn1oEj/Cqu/
	q6sX/lNFFcoMsm26oukNdU/FTEBnSYPpPU7HduVDNJV2OSGBEfODgu49GAPw2IyvjoN4=
X-Gm-Gg: AZFdTZeWlCzmyJ5jwBQ71qZV4WJMRsDndGkVhEuBC0FMD4ZwPfj+4AITGZgDy69XFZc
	92JafHdC5/yfB/Vl5elbmikrLviGohaFwcCbAegBw2VxwrdMHGCMOh4ifbRe7l0oURwB82PAt62
	qU0/lAQB0L92m99zjNdZ59TcsoOJZFiPBbq08lxI1pz6Bsl7pvpYvQ4OLO61ucXbtor115ruofc
	b66moi4dw3YYe7SgErdQPPVWa7RtPkSBatpWkuQx3IqAM3wKWOfXClswADOF+baunRF0HHMpumN
	cONXr1K4w5iJL2dqdfv7mm9pZARtHGw+u9ed0dvGQAGhezwbrKof8V6zut20iBz3fW7fESk9Ruk
	MeiiJtlDFwil02VTHUwIi/F5ToUlkX5h00Y/0ewlRyKfQYgg1dmYRsSJnX4Kvb/uN9vW82WQ2EA
	9tJFC47o6l1B8PlUPYxczjsuBwqZ9AF9ENbLEUZABH2Xc+ojNhqRb4GJ2DEpCD36miJ4gCjO0=
X-Received: by 2002:a17:903:1b47:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f534d5567bmr18956785ad.36.1797458836647;
        Wed, 16 Dec 2026 14:07:16 -0800 (PST)
X-Received: by 2002:a17:903:1b47:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f534d5567bmr18956475ad.36.1797458836163;
        Wed, 16 Dec 2026 14:07:16 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a59c3esm55639875ad.35.2026.12.16.14.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:15 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 1/7] drm/gem: Add some cleanup
Date: Wed, 16 Dec 2026 14:06:51 -0800
Message-ID: <20261216220702.836602-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b230b95 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=2Zyq88snInoEopLxAhUA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXxBMaESidaYL5
 q7IH/tH7m2QAET81KivGgPSteWQ+oE3tAzbfepXi2Q17nS3EMOj+7WI4QCnq7Hdo5Od1kDLPyS9
 FnGDH2j2Jjl72SygYDNY6ZKN01o31R8=
X-Proofpoint-ORIG-GUID: 9oRp4-rNiJDcBcJA8OZEuxB-Sv4m6NtP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX7YjNhpd0qAPb
 GYqIKT4yaXslOi1loDn4Cpvg/gpP5SpKd/nXO1iOpK0AW7y8BDVSw30S+9Rv/PZGNNjz3OygctL
 2ZvX9+c0QW/mm3E3DacJ51AuI1iQI0NFKF/GE65U7JD7r04evPBA5myTPG954L77V8lqf9Aca6y
 WgG8BlDbwiKib+OmhjSjS/vzDdORyo1i5ZJLWg7drFCiUH7EyidfGqBrCYzpxFMZ+2DpMh571nt
 imL65iS7N1fwrnI6e33BQOUmbd6p0EbIAhQVmL9OaR+Eg2Xot/HFJjsLXNBEwMLF3RF6FZV2E2X
 +7nQVV0/2+75atACMG48P23XjPe3y0WsgBvmmU57N7BJP8/3vsufHhqxzUuPqUp6nDtkYmKkxm+
 XMDtzSjdn1dQOVj2BujzAMsQxIH09K+4SnB3wdqzt3zOOApqsNDdD5c9I94ilTO3+k6P7vpVYju
 wXGWoy037LheyLxV6Fw==
X-Proofpoint-GUID: 9oRp4-rNiJDcBcJA8OZEuxB-Sv4m6NtP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160088

This lets you do things like:

	struct drm_gem_object *obj __free(drm_gem_put) =
		drm_gem_object_lookup(file, handle);

And get automagic drm_gem_object_put()s, to simplify error unwinding.
and such.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 include/drm/drm_gem.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
index ed329408acbe..19d70ada5f6a 100644
--- a/include/drm/drm_gem.h
+++ b/include/drm/drm_gem.h
@@ -34,6 +34,7 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  */
 
+#include <linux/cleanup.h>
 #include <linux/kref.h>
 #include <linux/dma-buf.h>
 #include <linux/dma-resv.h>
@@ -586,6 +587,8 @@ drm_gem_object_put(struct drm_gem_object *obj)
 		__drm_gem_object_put(obj);
 }
 
+DEFINE_FREE(drm_gem_put, struct drm_gem_object *, if (!IS_ERR_OR_NULL(_T)) drm_gem_object_put(_T))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

