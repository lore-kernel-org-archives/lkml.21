Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279357;
	b=aSYOGZ2LerhuphPHmSNPhtvgAV8Gd09suHDL7qx1ljkNisKHpIymYaNTvuucIPIDYMRe
	 6SVK3Cii750aTSqtVfE24q+9Mj1tiW41W+kJeXtYr4tYh+SHdS0wqZaAqXoZ2HPimmyP6
	 9S9HodEyNAvNdYldft8JFCDRdeWBHNxzjA/Sk/nk+eAsi11N4KwQCjqivbp72dsNwZGn8
	 +ycXQ04WvEWJrxayDf6r9Z4zi8FTtO37txFhlGgntNMRUVFy7zwTlaZkYilYjnFAXxR6v
	 f8RXHdBIwC3pGQxUa+A1sHfDUs/NLf39tKE1Lb3DKI0i3bjEeNRPvjPzJ/z3MImhuNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279357;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
	b=2ISSHdwChKidOAKRDdB2G3kbn19QRPbNzIywaKCLafeoXAVUu+ytegyKCJIemqE7ufBy
	 RjWV7wEIogUMxsi9PqSUTOUH16A9s9aiOYdRhwuJg/fbD+bJWkGKcSdXO8VDr6QjGKPd+
	 0BgFmuIo7VNxi+9tAUYgLN99P/rVwKDad7JThhLjJbpvaDirRjsWiL+Fv9u9zkrX/9y+L
	 Srr7FhAu6H8v0yn+SwUFr4m9Y7dVyCMKVx5NJkLDgk43sauPSKmyNiDZxYYbvz145SYs6
	 DahDp7/WO2ieSFqPGDD6MFPFbfHpr6UPBa5y3QSoJIN1x9Qub1icOL6A3nXnzVvgKCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mCb4X0NB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiLAo0HR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0547606A337
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0547606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mCb4X0NB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiLAo0HR
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9FkH2792888
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:15:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AvZRlWdP8lE
	OVKYNb/e9748j5Krkymf+L3K/kjbe74I=; b=mCb4X0NB4EWYu8714iYRTA82pS8
	Z6GbnlVb+ugOgCEMbahAzMouv0eyA0dY0H6awAsF63egl8W8S2ZTY3sMgnK5BpjY
	7BgDW19tvfLhNTqfXijZIBtyhXbZvJN88i3uML8fk84z1QNOUc7/F769/C9iI0hi
	MEe/izb22n622g09w6+ijeFBDn8UX+91Ajwo9AYneJqkuvh5+7blT6hw4KPCa7+M
	dqekEnRrf5AFTBSZ5F4+3GPvNhNfdqJQTEnNBSo6M7ddZ/ZmM7xsT52uLCtNck7d
	SODH4AQ9dlq7QiFnJow30hsg//1+W1idaGXEEvnE6Q5I27EdSjpg8gfcxdg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98ag8e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:15:56 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f9631cso471685ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279355; x=1797884155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=EiLAo0HR8Lm6fXb8LjBrp8A6HNu7D/Xpe0o7LrdKU/GL01JRou6L4Cx8xp7Fc1o0aj
         ef1K5ZyHIa112uEZuT16ixELVACaCPr24P+JJWGzNiZjnAPahujSKUit9LkQC7cJXT0x
         KarrOq63AIXqIB9lWPkzlcEb/lMlgUrRmGYiHdouW4+/AdDTXC/+3bbFinCZZJYQC4ko
         PYa0/M56VzX6fUbjtgs5vyBMdwTY/WHyIb6RKhsQdcgTlxIdfdMZq9FmAV+1NJ64kVGt
         ACa1TiWnLe0hNkcgEMru+HRBYrpV5dDxKxlXm7YymFIUb+7lROpUS40HtaW0hPJGYJxL
         HCAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279355; x=1797884155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
        b=lhaZMnuwANkQFsdSpfby4uUWtZ5AMo+p3AYtYRoK/Chnz63xh9NKFAN48qc2xL4wQa
         o2MG0kLIYq3Dpfu5yDZQYSqb6H38pSZT32j+KJC7CqyfpfA5rbKoinLJoXbuBtA0vxIQ
         kFDFEj/Pm/NP+egVuqVX/6b1Se6IqAKTkyFlUNIe0GSlCP5a1kt0xntFGgQ1AtkVPiqI
         XPx45xvwV2zKsupI3KI9syPcZjQNiMElnGJwURK01rKF/53J9EQtopeb6laC4Qk7h2wA
         q7duVxSNzgpK7mZ2bPHQ8p9YCtKMesiadfidckks8BctPzFddnyc9QbcP0GiI7E0Arhi
         DHEA==
X-Forwarded-Encrypted: i=1; AL+hErEenirf3GX4LKLbbbKCUZ0dg3qnvudiwXnbvrUDPS0YsfShcdR/kNPGzSGb6cnHqRDxekKSqnvJpgdphFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOiwislmca1AhyLBG3gf2p94+OwcpwZgwtKGgJDUl/FLhs13a0
	p8wDXSJDuAnd/AkUy4bA5/f9vFwAcVsvT8dFYORF2VscLjZ6rusTSkFUUCo3b9wgwIAu+lCiDNy
	qfirmMWvoSGyJLZPmk2d5T/gDEMdL2vMtdDBICwXMLeceg4auR/EofflrgOf+YNsSzSw=
X-Gm-Gg: AZFdTZfbgH/7PX57fCXcr59T/ql51BaOtjAVLPWcGJShJTEyVKXs/IjGkIqPfMwVDTI
	vEGZ8h4d9kQynf2Zf9KNtf6AEJrIoJ0VyBqKtikh8fj7JtvTBL9mwf2Y4fELWISLEm4yhkTkxxT
	gcEG2TTh9SmHT7OHYpreu9W97o+PMm5+U3iHsuuJnn/7f6xBeF1QIAO5bUOj44i42DSB6kDeqlZ
	JzurfsX0eD/k7D9zH1wNkglfQ8BfEah5DxvrY7lo0zS/IzK3+eU+JHzfRmqvtX2QVXvXxb5ABDF
	0hH9uLTLLDYFdrkqYejOP9QthL9Hf/K6YMUk2ai3EWEjr3jSd2H0KRPcJ5kRsbj40WrANc38Hfg
	ze4RsBBgQ17zZf0EPp8YjkUogHePY4yYtjAhhRc78urwUZmRb4aYJGwReh/HXqW6HoGmWbH0xQH
	7HaZatKDHPepbSLJJyI3hdK4SYDJeULPRxYJATILRdiAkr0eyy/Ga8HUOwE6RZ
X-Received: by 2002:a17:903:124a:b0:2ef:efae:e8e7 with SMTP id d9443c01a7336-2f4a8e5ff23mr68611985ad.0.1797279355387;
        Mon, 14 Dec 2026 12:15:55 -0800 (PST)
X-Received: by 2002:a17:903:124a:b0:2ef:efae:e8e7 with SMTP id d9443c01a7336-2f4a8e5ff23mr68611635ad.0.1797279354796;
        Mon, 14 Dec 2026 12:15:54 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm53862655ad.16.2026.12.14.12.15.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:15:54 -0800 (PST)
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
Subject: [PATCH v4 1/7] drm/gem: Add some cleanup
Date: Mon, 14 Dec 2026 12:15:36 -0800
Message-ID: <20261214201546.1569466-2-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b204e7c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=2Zyq88snInoEopLxAhUA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: h2G_vuQX5N0TyPncRQWInVWRI-S8cQwf
X-Proofpoint-ORIG-GUID: h2G_vuQX5N0TyPncRQWInVWRI-S8cQwf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX7mQPePeqbj8p
 kIi1ljEre9Na+wI+2tsBw2TgIKrBx3VVCoXKsiAB5U5pi1MMxWtvGzexBNDbh/L23UPUX4uy5iJ
 g27LkaenhEIGgH7z0lfmGO9zC9PlQr/SAz9yZr9ixMAM5AypXWXs+zwy1Zd8pvV2zPsCyDmV3Fo
 rBzemrRsSO+5ibstHPqNDgY6tekmcB2+luxnZRkFcHGPG5k+ZjakBhGAXDjovQAam1FqWsnyAR5
 mS0CxhamXWzRnJeQUcN4P5js4OmyKbV3hno+nuNqm0hB9j1oOIO/nC0o03vmDwnslxUi+txOG0X
 rog4vFDwn/1WIsrd9BRuiDp6zXnv1y5yIXSYXXHbbeq3xDn6CUlWU2tLIyvGezWMUDmIAmbTZlB
 PS/I/EVFJHqPnNeuy1YNeZdg1OYrjS9hRukPfIMM0d2CGI4yRnRWBNEcmS6JTtH3UMxXFyHc7X3
 yx/e8psKfBPxK82CkDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX16qet81CBJzk
 lSInm7v5XF4LWJ26Mlr60YUY0cwgeAcCC9ltvhhmbXmX+hqFXnhcTLEbu5LeiKE4q42Bydd+Tyf
 ybfLy7cfCdxXm8D2hGefT+Q6j8adhF4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140080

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

