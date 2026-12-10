Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868972;
	b=fY179U9SavQSWCZ2x8a35ShHhxas4Sw8UMv8tZR3Gf1I0SfMfuJAhMh/JrosdWypVmqM
	 hk+cN+5YZ6+ifB+06vN/wE1swmm9r2Eg5KatdbBNWPPl77LPl9IM0oYZrMvbrRy73HByf
	 bJbu1zAKHJRIGzREbwK7c1fJmgvolcdQ5+43K5wN8LFsrBhfMSw1d4uLve9tUXLNXVYl3
	 YjZw+Fvwt8nLfksLmLOv9yX/Kr/Och8aeZdJE+cFsq6GU1lkkgy8e3+bD/SMWPatSSZD7
	 634+EdiUKlVQp6rVfoiu7wSFhw/ADdDFtXyqiR2J0TIyftBemmVU1d8z2g0MP7PFrPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pI/wrlRqmggGKDiqqs1VttZ45TAkB0E+phxHu+HJg9o=;
	b=ehXUxOuwlmw1ebjHZdfAGzD2g5Me7rTrKBAvVXmh0fNEVG3i2+DM1qQuGX4lqLpe+DZX
	 oKBBKInFKbCUB2NTXRJdaTEVCTCwX8WQSXMwlqaTjOs3uRH2uBw8Q2WtsJN0FxSfkNESp
	 O5rPJyUlO7cTH5LQvdOubVgCTbuyDajj2N4Xp95heFx+If+e4Tq7c9uUEOS4w54uOF08s
	 7lXSEh+U9Z1JmYpZap1XJWz8v/FfEY6pKV/mi2bkHMNvjBAVp+KlA48W4gQqlArTbNZtR
	 31y7fkzHRnrNA2NoOxzO6zXR6+rF1psU259kb3sdSQH1ltwlOI8jg8wC+MaNUbfZKDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lo6JNLsR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvDMmtgO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1E0606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lo6JNLsR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvDMmtgO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9InBgJ1658280
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:16:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pI/wrlRqmggGKDiqqs1VttZ45TAkB0E+phx
	Hu+HJg9o=; b=Lo6JNLsRIU3s2U4RhF4kW2vR1qFora8UveEJocJwHu4h29vhjiu
	PuNcvFSFXncfvCHr7/VMQFeDbNHIwhOH5ZIk0Lrll3+SLZJn+Jkp4NDlOZ2TG3Ok
	x3W2d81cjUcYre/dVeqHhf2dEF7UPl0vvG5Wzh+T3+E7AAAZscAK94Lohe9ETHBr
	GySstFwUytJV5y49cWkiIjHfzfHIzFSJBBUUOVfGWOCDd1o4EOmtcjKKhbIev9tm
	ch/V+wndYkGjTGjpj7E/nPT4YJ4g3MtrXFyXB9p5FAmUikmvGHpefJqj/P0n1LKm
	2mm9NVlXxpGHrPAqUjja+KU9906S49zXQSg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xvarup-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:16:11 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040c6e0ceso14480795ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796868970; x=1797473770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pI/wrlRqmggGKDiqqs1VttZ45TAkB0E+phxHu+HJg9o=;
        b=KvDMmtgOxQUH7QWDKlhHJ7Ts1SaIFDdCxithEo1huHYBQwoGWSI5/Epk+7KkUK7OCm
         /An20ZzENTlFXIkmqpuNdLkhshMlTEhZNFvEbjXIHdxF7ERafdabKfBNJcyTz9L0jGic
         xtfHsd+Z6irN2H0p5jcWJLgXWCsC1ztik3MyUbl445zWOcrqKnoILhbKIWNyxQL23mXj
         6vPSrI1UaCvDBDBEC5VkV3DN2qKwl8LZy8CjC+RvrAbaJMOfolF564FTQNCTV2sitaUQ
         GoohzQX5VxKRlO15kCGEPa9e+UlDjV3A16ElST0ON5peqfsEJxRLi4cIiw6rHsE7bFPX
         nyTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868970; x=1797473770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pI/wrlRqmggGKDiqqs1VttZ45TAkB0E+phxHu+HJg9o=;
        b=BDEXHUNUz26FRfJ+wQ9sk/LXoOI3OlY0VzgVjXYurhtYfcOCr4Tj2fp9x55MJ3QI+c
         r/cvPFcE2qS47L27P2oJDcuf75PxuxfYhaX5Ik3A+xfS70XA0/++5Ap8KKUFA4mryIpU
         UO1r/ArKrd83jbArcbcFslfCtEwtghzHAy34htB/1VAopyWnw5/XLvva8AS3Us8frz1T
         RkXbv+wr8nD1zUlPabSOu02yqvdqnWG4m1RZvEmCkAm1j36AbgCix9HtgJXH7NS3aCiv
         U6sjJVrui7SRluF/iZ5AO6zdv9qTR9+47zpeGftoHWufHnJoSSoMgKBzZkpHGVnwklE7
         v20Q==
X-Forwarded-Encrypted: i=1; AL+hErFCVB6Hb0uM7PtOokmMOAhH/tHoAu+21CdBQUyOlG/10hCDYh8UD/n2ursi9yMB1hBQKbx878fE8dwKkQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx6rG2ucp4STNab3FjA52u3RpzEQH7Rz4eesjtWkS0uPVfHwOM
	YkBhlhcLcYsRXnt7Di1LLxRI5AUgzOSBP3c1f8f0bD4Vyu4gQ85y/xu5zymCdMa1j8PQxPSaxL3
	Gc4S22u5eAFJ9hdYiPYzx3EBcvxHIjmuY3WotnsQEjr0UHj9Hew/k+lexMfBDmINemRw=
X-Gm-Gg: AZFdTZff/jqmw7oHBCTzGASNLg+BkhCpRYEC2trVEuGQA63LuSLf8fzB5T8RNkFJ1e9
	sELmCWfVuY2lhgnGT6rGKmyQxIXiOdKYKuaTcjpvsm0wt8I7d1Is1xi4JxLSEYC7Aa1IULtLSmN
	wsmhBxus4LH/4J08nlc6CDU69/xEZjypP4goIgkh6u+Qvv/JnjvThw735y3CEQfjOZufxpFi4I2
	s50Ap6xUhXqqguXsHacWjf115agfRWPkEcgeg1gcry3NicvRMQLtWbwAjaUrwypL8WF8yfccVaH
	+zt9TzLjEWpUnHsLG1sdum1YEe/pwkx1uhGHCtAEXMmEp2/o6rhjC3XavW4PHLYMtuzufT/syxU
	GXlz0N1KROyVWV1ccgIl97+qNOK2yeoSNMyWKKEtL6Km+3wnLA6v0jBfFubyXAawqdRhZltGdXo
	mTxENzcTzLQ03JA8W8hRzgqCKwylvAavgCEV4lsI/KRZ1ijnn4NxbZxS77dYd/
X-Received: by 2002:a17:903:8cc:b0:2f3:ca00:8b22 with SMTP id d9443c01a7336-2f42c5586a1mr41526915ad.65.1796868970176;
        Wed, 09 Dec 2026 18:16:10 -0800 (PST)
X-Received: by 2002:a17:903:8cc:b0:2f3:ca00:8b22 with SMTP id d9443c01a7336-2f42c5586a1mr41526715ad.65.1796868969713;
        Wed, 09 Dec 2026 18:16:09 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3e0a30sm27636365ad.53.2026.12.09.18.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:16:09 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Simona Vetter <simona@ffwll.ch>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2] drm/gem: Add some cleanup
Date: Wed,  9 Dec 2026 18:16:04 -0800
Message-ID: <20261210021604.1586988-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX4VLRG+Zgk/V7
 gfKMjyJMOtJGb2Dift2JFj4EeUDW5Sd8+7Wf/3DEtor10cLNLJ1Ac3zth8nURxV5hkomUDkWfbg
 4Du0jpSw11OEfUE+ErqShICN+Dfvjvw=
X-Proofpoint-ORIG-GUID: hd5hCrqz1bTKHetqjYtV4dwnc-X-KIlb
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b1a0b6b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=K3_YPpXzQf2qwYZgzNcA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: hd5hCrqz1bTKHetqjYtV4dwnc-X-KIlb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX2l2vCs+9DOYz
 hAuJ181KR1QzUGtf8rkZpHlwO9QzuEu4gDcvr5avR8tEnKgO0A/DHf0AwS21J4z/GGyb3Vmc0jX
 AAq7T7sO+2XioWIqOA1uPyTGSagHo/kA8CSRwd7XVled/YdYN853S99/WCDJJSf+dQLkiV5gdxH
 +n4jmtQCKBBGvPLHRgHFRG3wBwxmYg2Egku1dY8Tn26KuodgrwTSz/s7nyeoz39r/X+mtpqHroi
 S350foY0pNQJ2fXlfcsaf3NyBePOoor233Wn+vPYxxLwVpZHY3Xsyo0mTmT2hLJRw1TPlt79ysr
 iplQc7xErjj0gj/2wGNrX8DQyygabC50neihOu09AlvOMSlD1E83YjScpyQyNZtGe5mcqAydQUI
 mbiRPVK8ptzlTPBiowmvoNvPo3lQKBsFzFe0CbPwt5og9sZxmFvEjEKSd7DljjDNHinG1L3cPwP
 ypPLvtCCkT1sOeDr0Ig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100008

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
index ed329408acbe..f10a39c1b32b 100644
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
 
+DEFINE_FREE(gem_put, struct drm_gem_object *, if (!IS_ERR_OR_NULL(_T)) drm_gem_object_put(_T))
+DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get(_T->lock), drm_gem_object_put(_T->lock))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

