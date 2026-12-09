Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855346;
	b=AAj8s8+WglN573xNvq70ONFz6wkTQL93smIaAhf0olJ3vb2cmqzvYQWvB5OhiVBvbSKZ
	 uHsUDbQuRMCnsd3b31h3BcpvkmDn+4CNJDwqiVh+/iMC2Y2j0fWtVPyPzS9T21FF1KQTC
	 CDhMegnGFor5I1LBfLLyWy4lsPrWjf5PUkK/7cRtVIcdHrgPzbILRhU0LUClaasGPP/x+
	 jUgLWhZE5wOnNeZHJQNyntT8JHwwd+K4yj3SMXCeQw2lYuI9O/2ktxuwh58pMyzOYs+A0
	 f94NccQXh4J3hfmL+VeT0VU8NHv68WUEF0gRCAjYzEwEclhRj4TdXwO2YsN0xDvCPpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Trk1XVivErdZk5O6UL0KdwTdHaEX3byNtCLNEonZF5o=;
	b=q4Omutp1T1ucJIErUmABuW4DQ8OpDethJRFdcNJ8nhqZVvAJt+ZTzurs5pRyePZM2xj3
	 rJ5AfGhcFIRqPC2AY0zoUyVRKjkAAAN7WPkqeUOMTVplKDGDJO1wypLJ8doowC5sIK5Qn
	 xQZpVBmg7rJKI3M8LanqHDrf2isfXpZ0/ZwWCvlwMGObyDvoZVOVI3vOdcsGORWXiTwZW
	 iwwsOqGVO+lsZvDQtu2GAA1EcofrZ8HjIp7JkW6VBXGdXhWoK6h3ykZym0EN/xhGoR2Yq
	 tjHgD7UEgAKR74o6Qmz6sApSVuKFp6GGTlVN/nO/KHLcoAHNHokbu78fk4rKhyS5nXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JospsfYF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkBSJZGE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1258606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1258606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JospsfYF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkBSJZGE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9VRF3135496
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 22:29:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Trk1XVivErdZk5O6UL0KdwTdHaEX3byNtCL
	NEonZF5o=; b=JospsfYFts+LHy2tjZIqM1ebWLgED0Izo1N58SLkAnkdWrc0tE8
	tWm075sdhTXVcuhcnv8Mpy/UDS1WrY7ozp6mMSeiXgslCvUc+QTAReC/Lc2F7tbH
	uD7DNfy4/U/UcLPulu8S4JkTqltWXiQBhbjy9SGOjIEMzK4sKwb/SpG7kekdCkVp
	GkrA1T9tc+I5YoAXyGROjaQraOPwKv9PJa/F+iw8o+4AKUXEw1iuyVL5OkOp8o5/
	fakE9Qj3eNlDmstT89ISxyTbTyS4vzBPY6huBzKoHO4BJUmtf5owQXovL6ltcbSV
	vw9BiMWO7a5wmZ+3r9g/9oIIPyB7Ak8IouA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb5219au-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:29:04 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1360363a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796855344; x=1797460144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Trk1XVivErdZk5O6UL0KdwTdHaEX3byNtCLNEonZF5o=;
        b=AkBSJZGEroROceU/SHYPO9XFXid1fUXz3zqEnudnDZ7L/tHjh1lx0Iqo3yVdQAtDyO
         ZdyqXtabXBAzXk1llERPzBDokYfFj+cnWIKsu4RIIHw+YR/fyee/E/6sQXHrVoIsH/lb
         oPoObn/UokVoO6874QStbkXruvAhQbSAz7EUOMBcM+dpXgKY6amTTx3kZmveP6dZ9tm5
         5SydLU1R5Zw3KSMxQeN9YMU4lGvy2gZHbMRHF1QlNH5050re/wKEmcfJIT3IFp1DM14u
         pVd/Mem8Xlqxn5rQXN6bcEWf39xbCyQU5YNhg6PVOxTXr+zViY1Mt9GE5Wtc9WYuB/OT
         9AbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855344; x=1797460144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Trk1XVivErdZk5O6UL0KdwTdHaEX3byNtCLNEonZF5o=;
        b=QimEP5NDAeNG9JK2GYYTr4EjblSBWIqA0flj7Zo1czp/3bWQCYSEyeTt0X5yY1YQ4p
         DJh84mkh+ItnWxSc9pIQadmk4xJCccXF1oOlzMVYQ1SgR+9sCily+y1Q8PEs0CpJ04QO
         avQ2C5nH2s+WO6Jvn7H+i6SOAqs3o2U5izmsUY1osrwoQv9R72w9qeEJsGmZFx8vOzsl
         sObG5x1/Gtg8EP8gHa5Bh5eSJV3o4AtQHE4Elj/tlUN2HrVSrZEpioI+q8Lg6brLvEmC
         CsfdoHusOMoiFaNIMzFTHhwhsx4OHHWmGsHHtoRDcpjOh7igFA2L0IMGccOXscoJO/qM
         EEPA==
X-Forwarded-Encrypted: i=1; AL+hErHbYJG2yMP82Tys8YeVg6lX5okFMs/Wud4o4Sfas+bv/0qC/LuHb44QrAeiq3GBF4hksTcHRJpd2AZYf88=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8Ts+H0h2szGlcx2qgtgpCrhtgzvRQye+BeUGbrtD32KnvED0u
	khql1hpK7qPVhpsZ+7+1GmAjJgqfoJ61hTN4+0Kok3lrUgeONNkape0UJo2+sTSBDiVhZS6UTz5
	USO6ix7m8r7fW7c3aMZzGaz2SxJiHzz+oPF/HzQrhfHW5iIbT44YrOK2PAJTmNrzkQhNED/uZmw
	U=
X-Gm-Gg: AZFdTZe2oZgue/g+er/lFHGO2r2Z+BozME38/hVKsIdm75ZyCnjHXEgeBw1B2Z0KcxB
	WmYx45AOpHznbrHGK1sCShwezbm/5r2m6sNbMuvQfzZbvF04AJtQkNfNTdMwsJzZ+WEF8fbmk9E
	x9zLmUy1KFQ7KSApkWyXXAaiMlPRJIKvzL+P2dZQDtaLLw6IQzHS1k4VEPSlW9iZbDTPN/Mewwn
	hUVU0KqDAp7VdF/e4HUyt5/tsG6Nzqm2ft5iuklUriyRlQ5hTLtMDBa/WFWiIDW+kMrFIwN6MBr
	yuufqxupFQJRgxR6mYfmlTM7kF+c9La0mwV7hLU7XLHRmy7sY2C/IAZF3f12kxRg22AZ3J481OE
	WMYGzNwvO8saTE6Pav7vycPqt6lMLC7F3rh4mmixquyFym2uQoK/6AQplFB+ATZupiTLFttB9i6
	T8vVtxm6UpLKJAaFhLY92HR//iNi+8XR+2EJi6vX53xWqy1T3vIcOyThca5JWk
X-Received: by 2002:a17:90b:5546:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b86f308b28mr4312583a91.17.1796855343709;
        Wed, 09 Dec 2026 14:29:03 -0800 (PST)
X-Received: by 2002:a17:90b:5546:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b86f308b28mr4312565a91.17.1796855343220;
        Wed, 09 Dec 2026 14:29:03 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0200cb6sm410355a91.1.2026.12.09.14.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:29:02 -0800 (PST)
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
Subject: [PATCH] drm/gem: Add some cleanup
Date: Wed,  9 Dec 2026 14:28:50 -0800
Message-ID: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: yJ8AycAbAstfh56EPEayNh_E3FNRvMdg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NSBTYWx0ZWRfXy0cEPY9zq+F4
 svUl28x9nLbOFqxD2slemQmE9QBSkDPFxjaBbD0nSSzmB8u41ldPhzXz0tTsIBpfMaB7ghkv61A
 hK3CqTVEoL2vaaHmPASVALMrkotFojMqe8QpME67fjTEapkpQRpEHrytbxKUIE1NQYUoMBQnKtA
 MexrFhloUnjLOdPd5cBIeT9mvkdPf2owTpfmOBk9nsIBZBTuikLzEaMW8+9Rv7165fDQ6EDbVaV
 kr8cGxWvN7kJeIFJhOw8gN+jaX4213HOITapBEV9y9tRWefs+oLkh1SZJdJlra70rpMdQeSYuSH
 PPSozkGnhy5ENerokl+bS/oKq7SIwioaHmw4TzPlYFgL9nGoNM7bRzi6NNa+qlMm3D8hciteh0E
 UThisR46wWqje9HkTvZDfwOjxM/6cfkmSyMCwM8VzBS665COzVOJgpRPNXV0HTZYH4fYUgPlZUa
 zWYVjalosbJo9zG2b+Q==
X-Proofpoint-ORIG-GUID: yJ8AycAbAstfh56EPEayNh_E3FNRvMdg
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19d630 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=K3_YPpXzQf2qwYZgzNcA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NSBTYWx0ZWRfX7NxmxxHlwLg9
 U+bS9ljZukrO7fpL9ht0a/7xcafiH2EL8rnIkShki2e6H+xHOEiQo9PRt/VB4ncTFs9UfdMgbNZ
 AyF0J4URC+eEcbMMZOgGQkWW26/qaNs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090085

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
index ed329408acbe..93da7144d158 100644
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
 
+DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object_put(_T))
+DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get(_T->lock), drm_gem_object_put(_T->lock))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

