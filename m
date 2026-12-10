Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946154;
	b=Cz0aK+zHmnC8yJQFKIoWhje3Lf2u+x2pFO9u9Ppxw8EcLreNJPT2FeTgWFiRparZcN+c
	 /uJuOfn7vLHKrS113VSpOhJspKH3C5WdNXnA55VePC19/KxThNcFQ2FZypAUSr7P59smM
	 Gmqn8swxe5rD4fy+YcZol4KuyNQvArDzVLBLXqnLII1XVRQneCVYJJGWnaq0asDDSGx/Q
	 Tp3xdSKQGTQAguH5oYGTVIreZ5asHw1cAgsUHUj37P20B/WMjI+qYcpUSojv0mXEaHbuK
	 wjK8eL3lG/W2jHUz4huMXwbx+y0rAIW8es23oC8sXDwHuHkOtW0WjPItsmynQ0mBUgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bnA5SqhBu5kokyY1IPzwKREigIbo5fXAFbHMCLhH71Y=;
	b=0It3zQbvCRL1GEl516HDuhmlML9VVyAaghbaqxvaBEpgzwEhA37IpdOtN+sZYF4gx0Au
	 uf/2WB9dLVvKO+a10FIqi9gUtppQt4VX0MtoGhFXvQ1Wnkucvp+xh8BPdzU8DwRKl4JC5
	 XFLdS6z7Cn5lQvGLo6fJtis/vje9Dm4BaO+sZXJ6ODb7GyqzGQyzNxoZXFSa4+yEg2FIs
	 MGjhsziAUPc7jx+CBWhAV9l5sOxQOsGGnwSoV5vGJSXTJdmx89KBUOaFkOED5iBwjGppj
	 Cv9tD+Dc72FYWjawYZJE88t2mOISZBVwtVjqc56YsxdbrMIunPHwP2ObYjwxwzmNczg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WA/xp6lV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="P68/gTnI";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48435606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48435606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WA/xp6lV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P68/gTnI
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKtPWs1376113
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bnA5SqhBu5k
	okyY1IPzwKREigIbo5fXAFbHMCLhH71Y=; b=WA/xp6lVCPhkZH6PSFCK4+Ew4fm
	/ehEQZO6KDPHDih08Ht3c4fihUVslVJVZtSQAj6iXMYRkkjESs3DKvy0kLCGyfWT
	t+6pQ/V/FA5uIA2f3HMwKFk5Uu55nbqofcEchAzFTph7E1Q9bC/wb82W7Nnrg50P
	6mTJuyD8/LnLZE4+TAEkLqj1i5mcC0eTYjQoI154xlUepePjQbz6LDzHYij52SrW
	KHTmLkkPyVsHO+0IRsdTlpz19MwK2P12dSSPEU7dnnVk5JzLI5+3BYZ0FvDq75xR
	FC9eds+OAHxCBUJUJiOvDso6bnB8uenUBBYNaiXg73X65UAyrkXnY1N1QgQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw0gf0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f022026e60so758475ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946152; x=1797550952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bnA5SqhBu5kokyY1IPzwKREigIbo5fXAFbHMCLhH71Y=;
        b=P68/gTnIwjuFPGJZAD2I0uJX8RQ9Fpbj/6BcGpBdsqJH+w7oA2UelfAqfu8CR8awwB
         XQlLw23BhC4IPYhf2YVRDjA9Gm8l68YkdlxV1EpiQz19hL7CwaVGnci1c8VueOA8mOJE
         /ar03lbYeZkx+hUeh/Lw9ozvJYtqQvZGK/AQHVsuoLclZZutSqUP/TZ054NjwDJFyN8i
         eWyP74eHDIu668WnSr6aVlr4yH51hH6wT5vCEk73r9CHKMN+N01KaWWAydylKnx4JMUy
         KAFQNlyZLY/UjaatbNmZI96q+MYjI3gSgcr9kExLYXVnjLsgrIeHWFVUPtYzut7cp9aG
         NTxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946152; x=1797550952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bnA5SqhBu5kokyY1IPzwKREigIbo5fXAFbHMCLhH71Y=;
        b=0vbw2UYzxRHSrh3Kk9H6RZSx32qTYghJs6GqyhFhYfr5tO58XUwkcev50nSaigP/op
         XUx2rVh5qF37V8R49hHJKEYpt6nflrKy6ZtH5xV16chaZf+WwL6v4Fn/rphZ6TuByREY
         dEF+GAmKUIfYkzMIZ6vFpie3uKTZ7Qmg7nC+ONg4owDAssQ3WQCYpR0Z8PTOFzQRM87d
         eeWTserVq3Bv4fYdiwLA0vVzIXqTEHx/FC7nvfEztlv8NvGHFfVkLO3Y6ViZPevq0qUp
         xN+YdKopsK8V2tf9AEVlSQe6ZPNAJpBWm3dtuIgu/Kq601IY3zyo4VNLakQstyBCNbda
         GRkQ==
X-Forwarded-Encrypted: i=1; AL+hErFL0z4hcl+p7qLeyrt/OM9uuunpGA2rn5GxmCB5YJk+WGUDbSZTcxH+DkxtWD0JDq+qAzdc8LMFCMgcu0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/IFHi3APcYf0l/Akensg5DwKk71rIEijXK+2pixFsLb9r1sdJ
	Wtp3oyVgLwC+0E25OHYFAxoAa5w4JJb6C6FWh001xgbj5mDqvdFd8XQEZUqTHkqmfdAAu/5pO6L
	WknHwztiTspsbQecmuTajhqvraUrJ99qj09YO800yoIOu02t4JEjTxmFE5QS3RlzDn30=
X-Gm-Gg: AZFdTZdfIreGz2lr5CP/kYKMJE19HPLT1Xcxt1tHDAbxeSjW4UC6qoKf0NB90CUwSoc
	c40aVEhQyO2H1iKGFveBAE5SLFS6E/Oka46d93tVqJAkSKmVKnktFBTMZ5jyBbduhqbAQxUtUjE
	MXaf22R4ks8r2BuW+nTR1/FUp0IO/guaGhmsjFIUH4cOqssQNOVF9BOhgIkjYwqg11XQzdE3OcY
	hj64YZgQPDytJx5oTd06OVW5vk+f5AfaEJ8Rg90GLO+4tN8gDzCvU1wmbpxfYU3s0jQAw0kE40a
	KV2v6ZBYgefxR9TMYymeXtMdHdMqA06hPJEExjPvWy68SYuN/s87MgblwPtD41TOyasixJxkVHm
	ONQ9rZcqWFXVlzzJIErD4bSVU3r6WvvVrFq2jIdmaW6mMYvFlrn/+Bf4INp/ehZJEmPTU3+NW1s
	fPvp4zDZTO9Jp9lx3s+DNIcgkaIAYqBaIvvpappBb4716omiIXkDQbfnCgyZkw
X-Received: by 2002:a17:902:e850:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f47d3bd5e8mr4671365ad.42.1796946152255;
        Thu, 10 Dec 2026 15:42:32 -0800 (PST)
X-Received: by 2002:a17:902:e850:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f47d3bd5e8mr4671165ad.42.1796946151824;
        Thu, 10 Dec 2026 15:42:31 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm2950655ad.18.2026.12.10.15.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:31 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 1/7] drm/gem: Add some cleanup
Date: Thu, 10 Dec 2026 15:42:08 -0800
Message-ID: <20261210234218.19900-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX/RTKzhjFMVPM
 RmJdb3wU4Q70oDVEk3p9l59GmQ8HYoouitBF/oGpKRzFOXUavT5fhgpoFZT/jYdsVMsOUycg+jq
 hJ4QUvVYfL+o3wv/zYOoXhtjGkukPjGHpE9zBHXqN7VpTiAl3vGioWTQZqgpGmom6+Av9f76iqE
 aezDRaOvK3c8p6vjj0BrLdtB6ncs/iWRA6L2y21nq0VN08Zen9dwwTsqg5ZwHf/C9FAVv/Ba8GS
 IStgxEfRu6uVmhND7WUKxLziaGD5G9/fzzPuXotzlFkenr0Gp45TKSjmqMvRDL2H7v3BrfW3gAU
 TiVLunVx1XtL2D1oLHRqeSMONirKkmj6LX3q/XSM44Tk5+wpKDGegvNXW78XhVaDOSHUqyiCMKG
 OvGju5VW5ttSyQKXBGj16oxxkdkZ8hIgonsWhnaKd26auKynmXMVwbKY8cD6uqVSrm6rU1b2iab
 BwKGfmCICI1lKCNt0pw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b38e9 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=K3_YPpXzQf2qwYZgzNcA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: hx8PdF267YOkBwdCrU1FjKcq2QGb_qJ-
X-Proofpoint-GUID: hx8PdF267YOkBwdCrU1FjKcq2QGb_qJ-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXzggNMlMvX4To
 iUgG4rL4q1gQKlq45eRovUOVVb5QK2E5v2SoyTL5m2EFu7ZsqoF2Lss5ne0TbaDzjS8PMORdcYh
 BIWi18y2B2XmqOkh30l8hCB4rbgf/uY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

This lets you do things like:

	struct drm_gem_object *obj __free(gem_put) =
		drm_gem_object_lookup(file, handle);

or:

	guard(gem_ref)(obj);

And get automagic drm_gem_object_put()s, to simplify error unwinding,
and such.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 include/drm/drm_gem.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
index ed329408acbe..3f21a81f6f7c 100644
--- a/include/drm/drm_gem.h
+++ b/include/drm/drm_gem.h
@@ -34,6 +34,7 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  */
 
+#include <linux/cleanup.h>
 #include <linux/kref.h>
 #include <linux/dma-buf.h>
 #include <linux/dma-resv.h>
@@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
 		__drm_gem_object_put(obj);
 }
 
+DEFINE_FREE(drm_gem_put, struct drm_gem_object *, if (!IS_ERR_OR_NULL(_T)) drm_gem_object_put(_T))
+DEFINE_LOCK_GUARD_1(drm_gem_ref, struct drm_gem_object, drm_gem_object_get(_T->lock), drm_gem_object_put(_T->lock))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

