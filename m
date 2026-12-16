Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437946;
	b=LlbyNGidsc3a+ejEVyopang6m28HeK6VxFupXYX/clEeEOUBuxiBBUl0AwFQQuBIfuoS
	 d55tk7MkXXkaL6bkVhzuWdjTuM77slB9tiM8ceiZgAAdo92fGsL4YmlA8Sw2+zpGe7tDv
	 W19WP4vjvJt4X8jmcKCcmUFiz2yjm55yLjn9iGalhXhXRU7Fazze98Dma5E0d8jRKItkK
	 tzw/0tn9VzgliQld0cmEB6gVNLjaHdQB5YMsank7sd8SeiDjBbQXCyrYAd7+5+r3OAZSF
	 KglWpmztRFt2wNCkMFJkAbwtW8zgkSBPAf7/jIDEXGEv0CKPwXc49T+Uvl5UD+7KduA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HQha7yzCyMiT1wZWAqziVab3i+1TN5/5l5ig94oqazk=;
	b=V4nwkxCQ2MajBVM6exdD2FEj6FLUdGNJPy+aqOs7CJFl/ixOF59NOUK9uIwiCH7WGiuy
	 27dCJ6qgCmEJgXi8m5xZHaCrOpjVCW7920Uvq4+pCQBeB3yFFRAeVFxbLReg1lrwRxtb8
	 pdq+0yf1nY4y15b8/Cmh7oQj/vPDU907iBvEDQOUaAjBylHGbClDNnVRZcsChoLiO338y
	 gaZ09PZ8wtePvtsc0IpNAoYLY8LY9X1tb8abMz8xLFG826dw93HecE96m9Ishpdz17CF7
	 TOoYsTPFpz9ZJ3FhjmPShi9fionBLNvVeSZbGODGmZmRkNCLujlmlxInp5Gg4310X/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq7f8aqD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fCGG9ji1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3BC606A333
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB3BC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq7f8aqD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fCGG9ji1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFoqKo2893398
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:19:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HQha7yzCyMiT1wZWAqziVab3i+1TN5/5l5ig94oqazk=; b=pq7f8aqD4B8IeFgQ
	SBcGcX9LVjpbwN3Vcz+pTkLQFemt28VKb6GBPK+dgSNt9ZQ/Q6JOhY4+CgIyXP4i
	sms7K2dcpW5tBlB+4ds2Sg0XhuvEpI2kF+tQ8k1ixx2uXnzNWuZoKyld7H01TaBt
	oWrqczUBanT+vDgVoyFAP0MhadHB4wm0D/CONfbYhJ3HATts44fRFiDB5bsRV4ef
	ikCj9hYJxRuHCBxTtt79211W306rHjDgouiSDV/15rF1Nk+KvN+NQb7m2PAzmye6
	IFkFGDf3+VNZmgb+falVNLzBIQp9YvNAksR+U4NUH/f/qTsgecg/FCMmNaxqQfbQ
	VrNI5A==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9crgjq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:19:04 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db29d66e9eso399585137.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437944; x=1798042744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HQha7yzCyMiT1wZWAqziVab3i+1TN5/5l5ig94oqazk=;
        b=fCGG9ji1becBkxNr0DjUWE5wqvdneVXcsxB/IsYpvuxh+oWmrkO0rpkZtVwUUrQ67o
         oDjdiMGLesCDn3ncFi8mUKxIKz+pH522TPCPKRyyfEQNRk7mpyqbPbOw0kQZoz2WSuPG
         Ir+YqeLMQ37b+5P/i9DizwAedbMlql8ukm9MMrRrHMkNf/0zmV5PlxtHxdaaf+iZuSd1
         HOcbaUyoavmQ93gV6kcc8p5CHF6bFD/hG7koh3N2ESU4QEzaj/+t+aR9gZ4Jgz1xfyj3
         ehZzdVdqZtYNRTe33+K1s+CZXoUzQz14ePClIsgwluFxJxF6UFN6Gi3gOI+itsUdFvMt
         qS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437944; x=1798042744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQha7yzCyMiT1wZWAqziVab3i+1TN5/5l5ig94oqazk=;
        b=wLaugG1+j8S9KuHei50XCTQLQAYCxrHFusmFiCHGmD2e3IPv9z+N8G8iAV+ZBSzm09
         AJ4iRnf/q73qEScsLCZ8VTe3FDJ61Vcm2r/oFfk6BY1m3Mc1v3FnQscm9DJYuyOmewVR
         NAv37IYukmfNZTcxA6pVok5HfHq60uqZoiOJ1RPDtUI7BfG0cGSUs/ovzBEkCFhWydgl
         eHRz5zLJzfeB7y+7cvDSsxj2jmzGCKNSFJGItyd8XECcbYiV/3lZvYnFB+/jpzu/gM4D
         hrd0NP7NXhAwEoWCtOwY9zbNujLftjUsiHF/VGixc+IGQPn7mH9B7TeCV/M/PkMhm5Z+
         /1Eg==
X-Forwarded-Encrypted: i=1; AL+hErHq94zn0tWel4T7a6bqS1BFhyT1PKAgrtFAIX2GbqVnBANcGr98S8TcgaTDPLs5OQ3emN6nSdvkb+OhpwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uENet1Oa9qqZ6N1N0DJekhwmdRFto0CyQwDqgQo75W9Hj9+4MIH
	hI9PRJwp2cyUFmW3QdR2Gjx8gtjnXe+7+jGtvbZjRYmDdwrMRZBNxyP20m+x4SxCRsBVsKPHRPS
	8xFRQ0hGjH9/q/oaAD9JKW4ws/jlrfW8MRjdk2CcYiR3478PAvUTp+0fU0YQ+ti8Vu/o=
X-Gm-Gg: AZFdTZfxaFH80GxrfRSAHQC8dXQ6VFuxkEeHDKOx80mLG88wYVvn1Sj9d4x6D/k6OvG
	NxkUsObSs5t1FSAJWfoy+/Tov7MPYvQRMc3JedGUBkv4e6201JLSgtQdftguUgf2iUxmhdVToBK
	a1Q7lQH7KxvePL4fj1TBcNty4p966j8HGIM7HW7EFc2GddZFaIkniuMEuDU+QjiZUUyFM7f9ZZu
	m9YLchHRcQcfPlYpppRGKoNX4juIUhXibMw2mXNOq0WRYsFpjlyLoSJGg0whznNPoeHokO/HUMt
	w9yCXDngG+hIsQwUtYCPxgysYMzwhI1eBFQIT99ZyCu7++2HvvKLfI6EalingWoE5PLbKtM1cmy
	dDCdEqfgPSOVF6yDTMZrYMgWjkbA9isSuWB/nHWJlORpvOSRdZrxs63UF2p/isbfdh7Bk5T3RUn
	GOjoLM9lDy6ro9RAiPY1NeLnyEsOiAtCUaD+38sp8mz4JfuYJ7SjPeS4+n+zvfPCtey+jYvCV4m
	g==
X-Received: by 2002:a05:6102:2d0e:b0:7db:7ff1:e2df with SMTP id ada2fe7eead31-7dbd24969b0mr879902137.8.1797437943728;
        Wed, 16 Dec 2026 08:19:03 -0800 (PST)
X-Received: by 2002:a05:6102:2d0e:b0:7db:7ff1:e2df with SMTP id ada2fe7eead31-7dbd24969b0mr879877137.8.1797437943165;
        Wed, 16 Dec 2026 08:19:03 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:19:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:18:49 +0100
Subject: [PATCH RFC v2 4/4] devres: add kunit tests for devm_krealloc()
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
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-4-a0d88554d3ef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7164;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=bAVwh0dcqFiNt6ohdw/kqZFfUpKXBKkkY2Fe+Bmp2Tw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIrns5bgRmS8El/X2TrhgOHMr+P15NKakiIqui
 rWrjmp+9ZSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayK57AAKCRAFnS7L/zaE
 w4iNEAC5Rvvl637UIonQz91adm0x/4J/BQbM6rBtYXCfpu4xn+AmvHCK9ypa0uhMfRZsr0+kNa1
 d7gZclC30WJ/unHQlarFudyMxx0bBc2NXIJZNCm651IhryLehs8OpVhBlSSCHxYI/L8JmIVIiyp
 QIF2l+JHt2qQkl6600Rzc2vt72Mx7hfIIFr6osc67HRNrQkyrb6HZA9qvzSX9NMMWjHiFAL0mUY
 3LMZBotuvFy36SHu/fZrK/BKslW7uLwtMpY5DpfQRqNlyParV7RtlW9B4x4A7yWhk9MU+HF+AQv
 AylAYh4I2cFEbocykAZo/bKIid7Ge8Ze9B3bXgM8IrFFrEk9i/sRxer78rZLmi1JP/xW0+lO6XJ
 X9wP6oRRSlhxLSRXqKvJ0E9yk9c70bOirluwg6RjMz6+BAkvsmeNOui9dLWLi8W+0XIallFSMUz
 saGKE1KjwTqRuB6LLl64O9y2UYtfkB9Cm7Q2aB84o0HsCvQgTc086AFCsQE8YT8sWkjOu6sbMMH
 p3uLWauGafoDi9o9bNQ2AbjNPJZkASbxqXQ68pWuEZYtGUSoYHF2WuJH5CvEganhb8YKtifzk0E
 roytkeUJMcFyCW/mgS8vpl+kIr33n9g02G8auyDGOvFKNpPrDw0vBuMVCsXNk23bGrsGB/Y25GW
 NHXfVQY8HvOaQqA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22b9f8 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=oi_sPE5UH4MUlQd7PLkA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX48B9hqUMWpmr
 jkwRvOKdej0v5GzCQNiatwI3czQfmvF/qWzLeE21LBOz/E8VM8+MiprGBCNq4Dk0F4xLhEK9ScK
 e+ccgtvwhdHQ4b5k8STmZLDucSe/6+I=
X-Proofpoint-ORIG-GUID: MXL6kKyCYtakxP3IOddV327vhiT04xBu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX2nqYirzP0dn+
 Me9F6+E7KlOf+/wAXIwYeVGesUO4deCuutIDbsoIIQAQMJjlucAe8bfW1l7IdF8lP0crg001xHF
 NJGsYnoYMS4KhwHWLG553bRougTCcFxgtucV+CiJTXXpYNcqy87OXH3l5sSyFPS4oVZzU33p0O9
 wVOEvq2k4abPny9L7SEzq3C6crVVrCfv69koMkTwGCOzI4rMioET8R/bSzj5Po5oxur2n0Um8io
 0gNFE0vKvZahGksT1buycZQFatRHzqvOX3TIZxi+mStjrJzLPDI84C3xsS2SFVvzm6R1/c/eRtl
 qlNcRBcigZJ7tlR2TdT4iSWRBwMY/BPJXP7tWUJ4GBMQcEjNjZQHuE0ebd0sIwd2hP8kVqBkBuD
 8CU6RyYQxTpm+RvlyODCFkpGDt0mPNA7X7WcU/CBKkp6OpYg+RzwykI7ZGSs2uo0o7gS6hNVnWT
 +8TTyp9IOp7/Pv9EFtA==
X-Proofpoint-GUID: MXL6kKyCYtakxP3IOddV327vhiT04xBu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160064

Add test cases covering in-place shrinking and growing with __GFP_ZERO,
moving the chunk, NULL and zero-size arguments, and rejecting chunks that
are unmanaged or managed by a different device.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/base/test/Makefile      |   1 +
 drivers/base/test/devres-test.c | 199 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 200 insertions(+)

diff --git a/drivers/base/test/Makefile b/drivers/base/test/Makefile
index 9ced7bbd569fc49ba2719aa0cab57c7d8245dde1..95f96e0f6d7a093ab4e3585ae65db5c933c4715e 100644
--- a/drivers/base/test/Makefile
+++ b/drivers/base/test/Makefile
@@ -3,6 +3,7 @@ obj-$(CONFIG_TEST_ASYNC_DRIVER_PROBE)	+= test_async_driver_probe.o
 
 obj-$(CONFIG_DM_KUNIT_TEST)	+= root-device-test.o
 obj-$(CONFIG_DM_KUNIT_TEST)	+= platform-device-test.o
+obj-$(CONFIG_DM_KUNIT_TEST)	+= devres-test.o
 
 obj-$(CONFIG_DRIVER_PE_KUNIT_TEST) += property-entry-test.o
 CFLAGS_property-entry-test.o += $(DISABLE_STRUCTLEAK_PLUGIN)
diff --git a/drivers/base/test/devres-test.c b/drivers/base/test/devres-test.c
new file mode 100644
index 0000000000000000000000000000000000000000..6a5a4d68ca94c6eb4cf62767c426468d57deedde
--- /dev/null
+++ b/drivers/base/test/devres-test.c
@@ -0,0 +1,199 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) Qualcomm Technologies, Inc. and/or its subsidiaries
+ *
+ * KUnit tests for managed memory reallocation.
+ */
+
+#include <kunit/device.h>
+#include <kunit/test.h>
+
+#include <linux/device.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+static struct device *devres_test_device(struct kunit *test, const char *name)
+{
+	struct device *dev;
+
+	dev = kunit_device_register(test, name);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+
+	return dev;
+}
+
+/*
+ * Shrinking and growing back within the same allocation must zero the memory
+ * that was exposed again if __GFP_ZERO is passed.
+ */
+static void devm_krealloc_shrink_grow_zero_test(struct kunit *test)
+{
+	struct device *dev = devres_test_device(test, "devres-test");
+	u8 *p, *q;
+	int i;
+
+	p = devm_kzalloc(dev, 48, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	memset(p, 0xff, 48);
+
+	q = devm_krealloc(dev, p, 40, GFP_KERNEL | __GFP_ZERO);
+	KUNIT_ASSERT_PTR_EQ(test, q, p);
+	for (i = 0; i < 40; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+
+	q = devm_krealloc(dev, p, 48, GFP_KERNEL | __GFP_ZERO);
+	KUNIT_ASSERT_PTR_EQ(test, q, p);
+	for (i = 0; i < 40; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+	for (i = 40; i < 48; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0);
+}
+
+/*
+ * Growing beyond the current allocation must move the chunk, preserve its
+ * contents, zero the rest if requested and keep the new chunk managed.
+ */
+static void devm_krealloc_grow_move_test(struct kunit *test)
+{
+	struct device *dev = devres_test_device(test, "devres-test");
+	u8 *p, *q;
+	int i;
+
+	p = devm_kzalloc(dev, 16, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	for (i = 0; i < 16; i++)
+		p[i] = i;
+
+	q = devm_krealloc(dev, p, 2048, GFP_KERNEL | __GFP_ZERO);
+	KUNIT_ASSERT_NOT_NULL(test, q);
+	KUNIT_EXPECT_PTR_NE(test, q, p);
+	for (i = 0; i < 16; i++)
+		KUNIT_EXPECT_EQ(test, q[i], i);
+	for (i = 16; i < 2048; i++)
+		KUNIT_EXPECT_EQ(test, q[i], 0);
+
+	/* The new chunk must have replaced the old one in the devres list. */
+	kunit_warning_suppress(test) {
+		p = devm_krealloc(dev, q, 32, GFP_KERNEL | __GFP_ZERO);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_ASSERT_PTR_EQ(test, p, q);
+	for (i = 0; i < 16; i++)
+		KUNIT_EXPECT_EQ(test, p[i], i);
+
+	devm_kfree(dev, p);
+}
+
+/* NULL pointer: equivalent of devm_kmalloc(), the result must be managed. */
+static void devm_krealloc_null_test(struct kunit *test)
+{
+	struct device *dev = devres_test_device(test, "devres-test");
+	u8 *p, *q;
+	int i;
+
+	p = devm_krealloc(dev, NULL, 32, GFP_KERNEL | __GFP_ZERO);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	for (i = 0; i < 32; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0);
+
+	kunit_warning_suppress(test) {
+		q = devm_krealloc(dev, p, 16, GFP_KERNEL);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, q, p);
+}
+
+/* Zero size: the chunk is freed and ZERO_SIZE_PTR returned. */
+static void devm_krealloc_zero_size_test(struct kunit *test)
+{
+	struct device *dev = devres_test_device(test, "devres-test");
+	void *p, *q;
+
+	p = devm_kmalloc(dev, 32, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+
+	q = devm_krealloc(dev, p, 0, GFP_KERNEL);
+	KUNIT_EXPECT_PTR_EQ(test, q, ZERO_SIZE_PTR);
+}
+
+/*
+ * A chunk managed by a different device must be rejected and left untouched,
+ * even if it could be resized in place.
+ */
+static void devm_krealloc_wrong_device_test(struct kunit *test)
+{
+	struct device *dev1 = devres_test_device(test, "devres-test-1");
+	struct device *dev2 = devres_test_device(test, "devres-test-2");
+	u8 *p, *q;
+	int i;
+
+	p = devm_kmalloc(dev1, 48, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	memset(p, 0xff, 48);
+
+	kunit_warning_suppress(test) {
+		q = devm_krealloc(dev2, p, 40, GFP_KERNEL | __GFP_ZERO);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	KUNIT_EXPECT_NULL(test, q);
+
+	kunit_warning_suppress(test) {
+		q = devm_krealloc(dev2, p, 2048, GFP_KERNEL | __GFP_ZERO);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	KUNIT_EXPECT_NULL(test, q);
+
+	for (i = 0; i < 48; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+
+	/* Still managed by the original device. */
+	kunit_warning_suppress(test) {
+		q = devm_krealloc(dev1, p, 40, GFP_KERNEL);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, q, p);
+}
+
+/* A chunk not managed by devres at all must be rejected and left untouched. */
+static void devm_krealloc_unmanaged_test(struct kunit *test)
+{
+	struct device *dev = devres_test_device(test, "devres-test");
+	u8 *p, *q;
+	int i;
+
+	p = kmalloc(48, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	memset(p, 0xff, 48);
+
+	kunit_warning_suppress(test) {
+		q = devm_krealloc(dev, p, 40, GFP_KERNEL | __GFP_ZERO);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	KUNIT_EXPECT_NULL(test, q);
+
+	for (i = 0; i < 48; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+
+	kfree(p);
+}
+
+static struct kunit_case devm_krealloc_tests[] = {
+	KUNIT_CASE(devm_krealloc_shrink_grow_zero_test),
+	KUNIT_CASE(devm_krealloc_grow_move_test),
+	KUNIT_CASE(devm_krealloc_null_test),
+	KUNIT_CASE(devm_krealloc_zero_size_test),
+	KUNIT_CASE(devm_krealloc_wrong_device_test),
+	KUNIT_CASE(devm_krealloc_unmanaged_test),
+	{}
+};
+
+static struct kunit_suite devm_krealloc_test_suite = {
+	.name = "devm-krealloc",
+	.test_cases = devm_krealloc_tests,
+};
+
+kunit_test_suite(devm_krealloc_test_suite);
+
+MODULE_DESCRIPTION("Test module for devm_krealloc()");
+MODULE_AUTHOR("Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>");
+MODULE_LICENSE("GPL");

-- 
2.47.3

