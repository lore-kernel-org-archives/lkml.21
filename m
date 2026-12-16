Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437941;
	b=sNUoNy5yQIBtDqMrlI984yKQkIGCCykc2y+YoqCElFwSLKKUbwBwDDzSvRDhzoi6YLRM
	 HDFcfkZ0GUAfEjKqfiBz1XazCfFsR6XvL2RRf9bMgHN/TrQGbVtLLMj3c4W1Rc3CHm2pU
	 t3E9N6WAcmguRA4sT3ApV/liwTeWjvCOIYQyK48p/xAOG1VYaGRYRdcTmueBOkzM0LgD/
	 14XhqmhIKmAbxQtOeWNfUrcLFWPkOhGfYvDQn9JI1mnuTq+UbKLYCf0VzgujO/FeJed+w
	 2Qln5YjaTix+pAo/W/1vpDF/MkoNolUDNSMBkVR5zMfmla7ZQ+wN7M8/NpCcFs2OnRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437941;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=;
	b=kDQkirAG5NDsglwDInrzTgJysHoDNW/wGLBe4PYpEGvvtu80v3hnvigy6U4CFHmGUMOl
	 CQPBqVV/DWonZqo3Jk7NlU5Ikpe5VOUjQOC9lZayNlzIq6+B42OXILgOgMeLw1zN0CVcG
	 AewZVtNQ0V9ow6YIMj5fR7Xd4r6fTZTv0rqGJuwaRyKFTCd/hgWzAtTMdtSwF/4xJMM54
	 pgyvSR0E+joMkvz2Y8ae4HTypkz0KesBzMGtVy0sX5XUQc2QsRS+VgB7YqZEahyieCbod
	 prAnqXqXdsG2GkARt781C++Pz6wru0fzy7YdyIiCMaD3siyaawyygEFMiWTPkA30DjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oge+dVmj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c3zn4I8J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025DF606A685
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 025DF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oge+dVmj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c3zn4I8J
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpnRG1467458
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:18:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=; b=Oge+dVmj/fxMn0t/
	0qB1QTlsQs9N0hs87e9qBFBxP+9eIPXuM4yoGS2KX04/BqmUXeecQ4IMDEWKh8eJ
	s956wUZ75lP97YPo349ZaA2DjDmZPt1XjDz4LqIU5PAcB/wG8l54Ukqv9vElyOi2
	pPpbhKxjy8LGNeFJOuddvX1Ploe3KfU1AeZQiSP2z26Rz4p7bsBLtcT7b6jdzc4O
	apYeyMp3sNS6jzzoyKz2vI5JEE27dJqwkJf3WZgzqBmkuXcWW2JjbCautbSeodAQ
	7uFRtwhdeGRHVmPytnkpfFz/fEjkY+hHwSa8aOJErr2G7aINTzk863Xa9cLHp7U+
	fliniQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1tqrc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:18:59 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db29d66e9eso399570137.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437939; x=1798042739; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=;
        b=c3zn4I8JN7dlrSo34mdG/S/MV/kZJ/O+pMbS4IoCHHvK5QTElzbxiOweUaSq0CQjGm
         ikb0//ZlizIM3nUi5FYc/EscGTsAy2eFw1Oe2uzGOs33PdXIeDKqoY1ZaxBwKM7ztJ3t
         ENFYAQ2P4fL4azEMIEoAm4FsCzVXX/gB1MCxkRT15/i5dUCPTqAswusp9Jl+xvpxT+HT
         WK3DHv1AmAGpW+vS2qfBp4sgtR4otD0+AVEJ73JPwRij/5KpnawJI9iinLxn66khYGNB
         GBH9R3fzI+ViUkWIdbmU01I8O66KDCkbiTiPLE/0skXYoLi6Huxo26ZahDoUq9NP73rl
         zC3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437939; x=1798042739;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=;
        b=VnAniZkCKQLGKilTuKFhSDnH5rYzQPYRtErLhbBi6sPaI/Ev+6F/VeMpKHspkZewO4
         50AzqSoI1y0ERXYFTfT9Tfzpg5avyXLiK6vaAoZas8VIpdAC1CR4GMLjMovKwzEei0LW
         Ep3MfZhCN0snfCzomUUD4E5+Xh313I7MmY5ATbW2ueSdGAzBBWvUS5T3NewjP7f3dvRU
         84awtWm7EATTOnHNK6exDnuGdSAthMymTmBBph5NbxCIsLZpOXx7AV6RvZmXNG9Z6Rtc
         i2N+MjbhqNrAVvlcN2gUXffPXG7ocK20/RZ4F5aHAQkW+Lw+UjCAwNy4TF6F54D7+E6A
         mTpQ==
X-Forwarded-Encrypted: i=1; AL+hErEZJJX/V5I4AX2jDdNNA3zUqAMH+dPDxlT0nfv5coKyB7Y3B2oWGEuWNgmOOw5NrfFcHtVOTFw+XbAtfLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWfwPpOkmFVsYy+Z51VB0EP3i1rnI1Xjmt0DJXvVdUXAF8UaVe
	Xfm1FFzcYw9LByoGREnS0bXqQo+XbRrERo0UhZ4qdWoSAU8L4SizN76HvIFQuhtiqjFtuZt3f39
	8gMSi9q0Ne6L3BtTbVSBJwU9h31cYQI8kUWWSjJ/LDeuEIZZRRDe4lEmBIMKfUKKcIDU=
X-Gm-Gg: AZFdTZdaf8FDSdqqycEAVS65dCdaCwT1Gq42StNF7y6UiqBDBrGpz9Pujd3IKm78Kts
	h1q4Tb2M5DH7HO7pPEy7S8NDhonZqAHZSM3SXxSpG/PdLYx1lApQdUW6IDAet5mtEfJ1YgSf8QA
	lJlk5ZJuqD4+nFuBwsnJd9lDi9g6efzqeRMoHnpkRYi/SMMJobnNitCV8v+SbPdnMGNtpUTZYro
	iXtrfS2RaKqaj7Hz3m6EtspgVgyTDmivt2tcxSZ3wfShSpUEObZNyZoxShAWYfXj0VxBOoFs2w3
	LbuVmBUOGUQShnSiUYaP0SoxCz+/+nJNGkIaJ000GVgJFq/xChPDZ0Ek9meC0WJt/6spVxUbE59
	g245YKV2acQD7xlUKfJyzILcfPGTgJi4wX2lxQX2kDvCH/9NBZ8mziTbcr9gm4RL2yM7kUJQM35
	8EadWr2Ejo+SB/WwelDaZYy5dEEieAe8n8H+SnqPU88TuM/CpjvTCvOVo3Ci6ygSLVhlAGzsaJC
	A==
X-Received: by 2002:a05:6102:32cf:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7dbd256f5d3mr935982137.30.1797437938710;
        Wed, 16 Dec 2026 08:18:58 -0800 (PST)
X-Received: by 2002:a05:6102:32cf:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7dbd256f5d3mr935978137.30.1797437938263;
        Wed, 16 Dec 2026 08:18:58 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:57 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:18:47 +0100
Subject: [PATCH RFC v2 2/4] devres: use __krealloc_node_track_caller() in
 devm_krealloc()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-2-a0d88554d3ef@oss.qualcomm.com>
References: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
In-Reply-To: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Johan Hovold <johan@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
        David Rientjes <rientjes@google.com>,
        Roman Gushchin <roman.gushchin@linux.dev>, driver-core@lists.linux.dev,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5158;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Peur/1gJpNKK4TDSIcUpCw9FT7ASBdpKjC1bsZP7jZw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIrnsVRE6RTZ9E5H7ugOdXok8TgxM1wds+DoBj
 lcFMa3AydGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayK57AAKCRAFnS7L/zaE
 wz33EACso1aNkkUzNhSNmmwn2Y7Z9LXVBy9Bm6hqaCRl3PD9840gi8JMrl38HxCbhXaUBFem6mB
 yV9fnTi5H6rGAzwKsCZjAIN6ZXxSw2ayRylwYnfHLstXMtEj2fUHmUXLDgKXecp585adh0JRK8P
 iy1/G7TpRBRK2m9jpXMSCPDUToUkUs4e77BlenDTb5tdIfClysdQ3GZ801X14zBB7IDCxQIZTmK
 e3robZZnVEe3HsPzNCb01zJbaVvTVZYkpowQ3YzAsp/tq3xbvu4xlSTmBYTtIagr6lfFahRAPuq
 XMNUBHu2z/8JhuJqLC6S2eAZ7BD7AV1Tfc7yzpnFTgTeSchIG+lHlVt9OkvAia5OexljoAT7PMj
 s839WagsDkB+s76woAFOQQRvnOjpVKcSEQC8+9w8TlfLae92d0KAJi9seWtOSPA+u0W82/efarj
 SzYn5DQsTkZMws2sNNaYuSD/1kZkA5xzHbAHQoGpNEmbRByk322etBTmKkDmi7we9tgn7TGmjln
 iAYcZ8HmOLms126yHqxwvIy/hqx+1UH+a4j3fxHY5Jgcj6CvfjDCIlg+FgDte3XoaXf2E/DDItY
 pAcP0jdnjrsZEGyW0FfKJS0d2yHM/DleTmNnaYY9eM79sRSYqqebI/aK3sdAGAiWCNyWuQDBzCf
 +3kscld4Z0q2q9w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX6YV2MIMX7LNI
 E41YQiVVJm1rG9qeQhENGn5U2ayNy6F8klqCUqhAn6eRft/HtqajzrQghyYLIFXVGmWxzPxU4Zc
 mJNbJtZGKa3SuizN8cU1usFROnu1MLic7N0SeyCJlkJTVcwSwli8GZLoQ6YYWJ8sjqZOoSG506J
 qeQRDm1pD00IyjxHgWdmXTEgP/45HsTfG5WtxSbAfVTyhmRjY+AfZ9JG10Y/q5AtRpq12ccwnJO
 4Xsq8pCgyVz2iLFCKMYudw1Bu0Cj9pRIAU+h7jedMpm5Pfxo9WL0KCH3sN/6KX6voLeOSeiBUBf
 7SOGGZc+XfexLTVukzwUbPU7yP43HT4++Fab/nW7OSmsIn9Lw8KLyUYxWJgiDsGJsIIjz+65gGb
 z7cqMD35Xr+Nd3dV1PobbW4lTWOXZMWMFvMogZq2fXpJV47gHBWHtvXopDtfaEVNrgXbs3Dlnq9
 4naPnbX+MBb2YQlw7cg==
X-Proofpoint-ORIG-GUID: XSue6R_MmvYwmslkvBJVrldbT-v3vROb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX6dTYQJSYrAXE
 /Wa768kG0zeNAayVDZYlAMy5YgNqhpaBNgGUlQWBNLO2Xh7lkza6im1Tp0N+Mt+kIB/FryCBHCq
 2JpwW9MOOcCJQXY1FgMrPzJLJm/fWXk=
X-Proofpoint-GUID: XSue6R_MmvYwmslkvBJVrldbT-v3vROb
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22b9f3 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=zitRP-D0AAAA:8 a=EUspDBNiAAAA:8 a=F3Vn2yPRvGj57mEZOM4A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160064

When the new requested size fits in the existing allocation,
devm_krealloc() returns the old pointer as is: it doesn't honor
__GFP_ZERO and doesn't update the KASAN and slub_debug bookkeeping, so
accesses beyond the new size go undetected. It also uses ksize() which
unpoisons the whole kmalloc bucket.

Reimplement devm_krealloc() on top of __krealloc_node_track_caller(),
replacing the devres node and freeing the old chunk only if it was moved.

Fixes: f82485722e5d ("devres: provide devm_krealloc()")
Reported-by: Johan Hovold <johan@kernel.org>
Closes: https://lore.kernel.org/all/axK3MOd2_xpJeyMt@hovoldconsulting.com/
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/base/devres.c | 73 +++++++++++++++++++++++----------------------------
 1 file changed, 33 insertions(+), 40 deletions(-)

diff --git a/drivers/base/devres.c b/drivers/base/devres.c
index 9d9842fc5a19f97a30571d229629129d25b6d0be..7568a8c97fe897d6a929fae8e9cd2b91e930dca2 100644
--- a/drivers/base/devres.c
+++ b/drivers/base/devres.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/device.h>
+#include <linux/kasan.h>
 #include <linux/module.h>
 #include <linux/slab.h>
 #include <linux/percpu.h>
@@ -980,8 +981,8 @@ EXPORT_SYMBOL_GPL(devm_kmalloc);
  */
 void *devm_krealloc(struct device *dev, void *ptr, size_t new_size, gfp_t gfp)
 {
-	size_t total_new_size, total_old_size;
 	struct devres *old_dr, *new_dr;
+	size_t total_new_size;
 	unsigned long flags;
 
 	if (unlikely(!new_size)) {
@@ -999,64 +1000,56 @@ void *devm_krealloc(struct device *dev, void *ptr, size_t new_size, gfp_t gfp)
 		 */
 		return NULL;
 
-	if (!check_dr_size(new_size, &total_new_size))
-		return NULL;
-
-	total_old_size = ksize(container_of(ptr, struct devres, data));
-	if (total_old_size == 0) {
-		WARN(1, "Pointer doesn't point to dynamically allocated memory.");
+	/*
+	 * Don't round up to the kmalloc bucket size, let the slab allocator
+	 * know the exact size so that it can zero the spare memory and set up
+	 * the KASAN and slub_debug correctly.
+	 */
+	if (unlikely(check_add_overflow(sizeof(struct devres), new_size,
+					&total_new_size)))
 		return NULL;
-	}
 
 	/*
-	 * If new size is smaller or equal to the actual number of bytes
-	 * allocated previously - just return the same pointer.
+	 * Make sure the chunk is ours before letting the slab allocator touch
+	 * it, it may be modified in place.
 	 */
-	if (total_new_size <= total_old_size)
-		return ptr;
+	spin_lock_irqsave(&dev->devres_lock, flags);
+	old_dr = find_dr(dev, devm_kmalloc_release, devm_kmalloc_match, ptr);
+	spin_unlock_irqrestore(&dev->devres_lock, flags);
+	if (!old_dr) {
+		WARN(1, "Memory chunk not managed or managed by a different device.");
+		return NULL;
+	}
 
 	/*
-	 * Otherwise: allocate new, larger chunk. We need to allocate before
-	 * taking the lock as most probably the caller uses GFP_KERNEL.
-	 * alloc_dr() will call check_dr_size() to reserve extra memory
-	 * for struct devres automatically, so size @new_size user request
-	 * is delivered to it directly as devm_kmalloc() does.
+	 * This never frees the old chunk: if it needs to be moved, it's still
+	 * linked into the devres list and we must replace it first.
 	 */
-	new_dr = alloc_dr(devm_kmalloc_release,
-			  new_size, gfp, dev_to_node(dev));
+	new_dr = __krealloc_node_track_caller(old_dr, total_new_size, gfp,
+					      dev_to_node(dev));
 	if (!new_dr)
 		return NULL;
 
 	devres_set_node_dbginfo(&new_dr->node, "devm_krealloc_release", new_size);
 
+	/* Resized in place, the list links are still valid. */
+	if (kasan_reset_tag(new_dr) == kasan_reset_tag(old_dr))
+		return new_dr->data;
+
 	/*
-	 * The spinlock protects the linked list against concurrent
-	 * modifications but not the resource itself.
+	 * The chunk was moved and its contents copied, including the list
+	 * links, which are stale. Reinitialize them and replace the old node.
 	 */
-	spin_lock_irqsave(&dev->devres_lock, flags);
-
-	old_dr = find_dr(dev, devm_kmalloc_release, devm_kmalloc_match, ptr);
-	if (!old_dr) {
-		spin_unlock_irqrestore(&dev->devres_lock, flags);
-		free_dr(new_dr);
-		WARN(1, "Memory chunk not managed or managed by a different device.");
-		return NULL;
-	}
+	INIT_LIST_HEAD(&new_dr->node.entry);
 
+	spin_lock_irqsave(&dev->devres_lock, flags);
 	replace_dr(dev, &old_dr->node, &new_dr->node);
-
 	spin_unlock_irqrestore(&dev->devres_lock, flags);
 
 	/*
-	 * We can copy the memory contents after releasing the lock as we're
-	 * no longer modifying the list links.
-	 */
-	memcpy(new_dr->data, old_dr->data,
-	       total_old_size - offsetof(struct devres, data));
-	/*
-	 * Same for releasing the old devres - it's now been removed from the
-	 * list. This is also the reason why we must not use devm_kfree() - the
-	 * links are no longer valid.
+	 * The old devres has now been removed from the list. This is also the
+	 * reason why we must not use devm_kfree() - the links are no longer
+	 * valid.
 	 */
 	free_dr(old_dr);
 

-- 
2.47.3

