Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530404;
	b=JdjhJK1WTrAzdcEilSx/FvFbe1HPTgsBBtOD+4S0BO6/Hr0uehf+4I0wdxdORoBqaUjh
	 +J06OLm8rlTdIT8a+tB4FFXiblYA4YqSf/j0A6gWUQGeFTLZzEg8+WKlhfbg6mrwAzcrn
	 Zg99OExVLVLzSYGjhpfFu7jJz4Zg2Ht/uz9t1O4Lyi9H89xVMrz3qrzEZ5Y/oU9HE7XkE
	 QdShUMIPpP5kd46dDxXMzGXICo2EFZAOpn2iYB9ZJUZrcSQnXf7ywj5O79XtldpbpXPV0
	 cVQ9GlnD2VV+FTUKX7EX9clI2PKMbMFNx6VWTXD+5Oc9gv7k8lV6nUbLDbhQd4MY9EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
	b=sctWUZeXchPSU7lqykZl1r3QHN8P/nRfW3rOBvdiybKHW43TqlTRFAAWnNvUvo9PlG4c
	 +cOF5l9zmjenRiOrP2plU77ry56/G0tUgXMWm28NGZ0ZmaT+ANJNe9vneKhHVWWthew6l
	 7EzwrVYg3FIG0/BZwzyFD4P75cvRHOa+M8/zGbm9ePfl9f/XY+oT307ksMxat0kuBmqes
	 x+EIRU2JbdcM0s5rvX87LnHjlsQ3EIBqzKZCGzXX7QcR77TtxBn+EtZESYjM9pc+cMnV6
	 v81fziriiLLOQ5E8RWhwpU8tmWwNQoH6YEGEgFYJfcltSDjK4eDYWedK8Am1G7URZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQSmcVWU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JnO6YWkg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64736606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64736606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQSmcVWU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JnO6YWkg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHMEoT1264202
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AvZRlWdP8lE
	OVKYNb/e9748j5Krkymf+L3K/kjbe74I=; b=HQSmcVWUfrCRngGDwSqcgamp6lp
	nZfhwy2+Os9UXKBDNmsi4EBXaFwTYEIsxLWLkMquFPePu3z2x3m840PBskahONGw
	/gOKJExyPn4XVqzrltNkFX+jW1i54i7wLsYiaaTVdJXKCNovb5L9nDwkes/8hOKA
	87AUa1hmJAbhdNHgzAS7Rzqs2QUt7RC68FG5EJFNK5Nx5Eli6TGR+Nrox2s1S+To
	uPOg2rk3hRf94qrmWP9oJkkuHPQMJY0p0pOB5t0S8Wyuzw8U6CwQNzVlppAuREKl
	n3UL0+xChvKeor/WA45GLgDPDWpvgihNgCyS/D/ttYSTf/j7XUOtCokPV1g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3104nk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2edd25534afso11259705ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530402; x=1798135202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=JnO6YWkgzYLvcnTRoCFAd8il8ljzRWl+zByJzr98XoaippOQ9QrYsnndJ4aXiFCzb9
         yj8xKetAOPC96gyqkDiIIK33Ha4cigR5SBXSs8rXZ/q3l+PzV5LL8+ckdcnRY0jusPho
         pGd0f4sm+Zq2UjImFY/4zJ2W4EW5E35asyZ5YM6mNTF88HG+rRT61TSNaekxtbVliyZw
         YX+e2cefbLwDnPNEM10I9etDslDcBAqAkjflrUoWtvdSe3Upl3SpVh65W8Li3pXtMn/B
         C7QCR74CYiibtnV9ScqaD4/xr6wEj+GVpjgH1vjmxV8EhpAw6qEFYJv1x+PscbLF01Yy
         kL4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530402; x=1798135202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=e/97ggA7bvqLmQXxXJV9mFmMmh/DicEDWr6VwOy2Q7NEH8VzgAW+duJwmtNohVZl9N
         zjlgm75stIWlB39sohbdCCTtsueUjxQvvcoXOdw+UzbYKjYY1+PaAcosOrBn7nhbBhus
         sD2DRmUkogcQnYFpGlEcjB93UCnSDY7p3v2iySTrsseOEpqjySqtQqRmkyLzkUGk+x+C
         mH6fnMyN5AlR/xPbbtO2tewN+epLg/g5euugSs4+2eqBlbEb2D3pS/gTlDGz2igSXJDW
         xbeTJM6qerkB5nnGRILX2t185lHKhzP3OpWOd/udZHOgQuUgzavsr54SFfa3uAsGghhF
         c9kA==
X-Forwarded-Encrypted: i=1; AL+hErG/Yh26Ubkc0TdWP+tI2+5J874zTbsM4hgUVE17/nLoCmXVj6fKs5ZxMjTN22lO7U3VbWaBihBxYiPIF/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrIoDdrXLzGmRIJwQB5RilAiqPbUcF1ZbfpXfqrPHiyj6QnAM5
	jhMuViBYFyGjUGU+ZkVKjrATftZpA3VdVne4fdzHiL93EUQrdo322hqBwhDwm53YOoJTsiUlsYD
	/wnvdbQjWqVgrpsbAGpyEdk7al2d4A/yFA3Wc8zqcQ8KRmknMgIUolcSm/1lz170n7b0=
X-Gm-Gg: AZFdTZee5wx/505eBMTqycC5ehqG6F/JRNomDbc7XJ1//pBYz/+AmmFFu70sfecNZsy
	3v395VXKladPYNv44aCzWkFnBwzlaSqywVDgS3WvgDJBdRS1luKOIrnPLUg/1moZnGWLxwy0Ofp
	etDVONqZblSRwL0oxiRGRtDo6bXGyN0dNoSA5qbG31AV+miHTyHhL8PkcSJmXxQPS0kXqLnQFY8
	my8aDSGxWh+LJoNVNC4CN0k1eBCNNNEXprDVGiiAuXRJaWNuRcn6RND64BEveN/F76nAbrnPld4
	U5wyEkB9sr4jVd8y99GhP9aF3KUS6xZVt4DcXLKcVRGqMN0m4skzQ97Az87kP1+mlyq24YA2Tq/
	9Y15FH4ua1VIC+tF3hppcgmE/GrJpE3dmdOfQ8+w2j/r/z6WozjTnCngM/Z1qoj1F5Hm1ddv0ii
	7OSqsziRia2RBubOEx2S5L1wp+QCLQLjcoNIJ8domwVnoFZ6Cp3Hxm9D3j/dmAS3UyRr0dY24A
X-Received: by 2002:a17:902:ef52:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f548cab2afmr25243165ad.55.1797530402503;
        Thu, 17 Dec 2026 10:00:02 -0800 (PST)
X-Received: by 2002:a17:902:ef52:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f548cab2afmr25242895ad.55.1797530402044;
        Thu, 17 Dec 2026 10:00:02 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm80221225ad.39.2026.12.17.10.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:01 -0800 (PST)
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
Subject: [PATCH v6 1/7] drm/gem: Add some cleanup
Date: Thu, 17 Dec 2026 09:59:47 -0800
Message-ID: <20261217175957.31567-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX3m9bG/e9prev
 LSJrxER4o875RdsclyzxZ3RAZXcNxynjayiENo6V+I8ZE5r5l2qOBp4soclwhFbu4l2DDLKK9pX
 sn7YT2CS5CuZegaPYZ94GN8k+lJhtqc=
X-Proofpoint-GUID: 1zGlYcBD516qCf_M04-BaJeZjR6flYKo
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b242323 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=2Zyq88snInoEopLxAhUA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX72LYI/celWiJ
 B58QWQFXlbYf7qcK/1ssSqA4oQNIVcnT7DsdybmJ7nR38hv07zf5B8FQpqsu7smu4yr6g6ibsur
 gjgya+crdDZ+0b81HJuVtVXr0zHqIlmnnPMA4/dmiCMjowMCs84Sc024XSNzydRCBZe13/yJaW3
 Zdx2gp9OTOrpSLKhb/KrtXIv6HMcRZTnfVolQKl+VahEkNRX05rza6O0cuP+7gpNNHk4YzdChOY
 ejnIegigIUxAsYiFT5ekdm2jGG9bps6FB3q+PkjGdQHPOJy9ckKCLCX7tc9AKO8s8QyOiu1pmHv
 CoWPFBJEHivenWjxLr+bW4XVaIpWk81tu5NSAOiGtv4o4RGRRsIfatsOJ6xjJZHCFmVGX3hIhrb
 U4ib5t0rgcXvsgN6cD8mqpMoNRIQ0KhJ1DkIlctq5EvluLPGUuFEyPPPXReD4qByPI8lKDzIVnx
 fQD/Lk7u5DZuk/GjXzw==
X-Proofpoint-ORIG-GUID: 1zGlYcBD516qCf_M04-BaJeZjR6flYKo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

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

