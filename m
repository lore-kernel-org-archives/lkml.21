Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437943;
	b=BDyceiTQacZV/j15FnXo5tJPIhzVD0JMfwKL4MNmBunkQCfUTfan7KHpBzvLkYCvlE1y
	 H8nwWl96kNKEOOHJbzfXrJczdlXy46X6Mbfc813NZ1ayT+vz/I2Zm/sVm9AqG4w39Ef4T
	 waopXzwkqWmJejvdiJ1yf4m0UhWF0U23aSOm2dcus4oYgo6Vhn9OQIxAh5I1k3rxLQoCU
	 cbQDU+tByJ+fVNxe/kCCm/f+xEivn2wrjfW7nhCzbb0nktdwkYEUha0YBjs8m3HpuNIul
	 Zd5R5zxNJdx8w4trXFCH9VJPxxhOHSS9gKJgaHaGvKl2cw9XPF9WqvjVWI2kYOJ96TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=;
	b=rSvYbqx+/670jcOUd2em3fd+linW320kvXoU1eeZukTgsrrcjd8Vlvcx6kExo/YxRCUr
	 9OsipwImHWN9AmGreb2fUBR9ThkkISzRCx/w/ROD+7VOGuCq0uY28RVhhpmcNeiRSeHfd
	 vC/JdS1t78nTKEDAaHmPWEw7/iw27Imh0ehRn2m3a3FS58eeDM8Vr2Mw4qZwCg6cTSBbr
	 MatpeiLAHrQpPGXR8PYHk0HKr3PntAwpiLL1t6fOWw41SAq2klM486GYZCEDaPrSyqHXZ
	 fwQAAxLIhYEJmmgJ8BlZxEUDgC9y8p19+55hK7SGOihAk27HzE8j1QMXP9ZQv1+LMjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qig8XHQx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bot9OOOX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4C8606A6AB
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B4C8606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qig8XHQx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bot9OOOX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpDDL2019174
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:19:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=; b=Qig8XHQx6U9GrGbh
	50dEwxR1ABxzy3uZOxYCsmIfDQPLLhDndyFsvvE/sVzoMqtJolAXernVOfA1ZBCM
	BKurXgInYmRuS0L3vwV+ev/3S4AyoL9vN5B09C+WDGZ56cst1LrQZQiXvvIwuSOF
	Mx5NWMKU+5Mn11jCJ8d9EjhoTfkCo6ltBeiRyeXwoD9/oXeTPNTiKdjWP4IEp8NU
	vLayKY5gWSqUSIAP90RZ5PhK2ubjC0Vzdjc3qPNonb5sdbOpxD0z44774g9gBECu
	li6/6beYeHZfo044u7gXf7IFSjE8rPoQ4OAY+CewdkW5f8VKxi+0lHnNUNOE/4x5
	AoF85w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse71a5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:19:02 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso383484137.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437941; x=1798042741; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=;
        b=Bot9OOOXJKP0BRbM9QM8BanimD4HKDP3DJ59sUz1skbWlUah3Kv4rinMIoe+LFyjrE
         jmx93XIDHToPXve5GWJb2kMu4nzoRB5JnSUlw2Zzfp8CkWIcaHfsFk/ETz3+nPqaid9U
         Jbp19xqm1ItTTLPjdwoU+UQfA+G5Vd0P5/0MaKYFKKALAe5a19VjX5ageGAAYi1pksy0
         FOp5snGTYACiemV8qBrYnxscEGz6nRAQhoeEGZK21qdhr5nrEcqkpOfR9M+RtH4Cx9bi
         9Ve3yzkMy/T8owgi9iGc62axrQbJO7KYccFye9OsrfBG3ClPfB+EojtT563gtZ/NHLxj
         PvEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437941; x=1798042741;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=;
        b=BgXtDCRiHfGAINnaQn5NGZ+Wl6Yq2ipTZ6zc1iOAgGiYYY/BRxEDQBBfcfYiLs8671
         IBgB2w6OkLJ8OSge8dZQshCBOnSbD6bT6Ff2SJRRoFYbjVyX/2HyCAj0qXBMJ0lpmmU0
         DNZj9kgcknfFM8W4ImNa5skPcWbm2VIF6sAyJYiWbFgtOLtzvGh5emdfPrWFPUjQCAeF
         qV+TIC8jCfUTr82liPSFaknP1s6SgjJHTFXVPn60EryeEn6xGhmL3auaDgK399XzWo7t
         V6JVIpsvH3WL6FzLiVaojLyI/PtlqHFucqjCjIo+2As9Z6o0AMn4IKMKOQzHZsBPn1ug
         TB1Q==
X-Forwarded-Encrypted: i=1; AL+hErEkLzTv8hSX05Mnwp9TxxrDNrTk9NNsPDu3rcLDb/E3t4MvDxrrHYwhK5RN3ybxokd75wxSTh99abqbMeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiImruahGhNi/hJhb2w3sWIxxLTCW0sJU1oL5e6GVODjs65+/A
	YVn2ZyxmiJCJLYZ+3S3NNJLP9pfYwaZcDpE2J1SxNnzOs98Wz+tKiJOJ6eq2fv3OpA2SwSSJuKT
	zW138q0c8vkkDCatfumElg4ki0lW/9H5SPbo3SfSV3PC4G78ARTzRnFNP7wmm7Cy/z+0=
X-Gm-Gg: AZFdTZe8yuWWqckVHgnsGwMjErJm3G4Jn75BjhAlcybrkufw3AN9WwkJXJZ8fPxlTkf
	Fk/2MOsHqcRJwcaASqEtJL/hiErsyAK6Fi46pV1D3f5UmRC2ivIzZAm4OnVAKGVYTQ6fV9Z76iL
	MR6UnT5g5AjL+2uLI/qqGL3GWl/I9MDUPA+ROIhPtUFOf+8m303g7Wi5nZ+hkGLgaGM0fxNPA/+
	I/7XqA0j8Q+OcRQpSZo1b3mKmFt06dBdyM65fpE/0oQrHX230OsxJP1kYL6EkSQ+N/U6wVd18HQ
	TkrWCQtbMpfBzqFXg5X03zOGF0aEXETEayZ/Ygq+9GdpGr4XnDAiwtXHBrcIjC/LgRts5TiojyS
	+lEGkNDW0zzUVNVRcSw+RZHf8HiErwcXt725wF5tZ/xA5LE207ReMLZLCa2MRZXBo8qr2wHeLbM
	4Sw+nGekYOJ9H50Mk9nxKRCjZkawf2pl0YO0QsKkC5btyrZwub6ND2+30ZJ/FcXKGR/L8RLlQEK
	A==
X-Received: by 2002:a67:e218:0:b0:7db:b8f0:ea80 with SMTP id ada2fe7eead31-7dbd03024f2mr1301221137.25.1797437941465;
        Wed, 16 Dec 2026 08:19:01 -0800 (PST)
X-Received: by 2002:a67:e218:0:b0:7db:b8f0:ea80 with SMTP id ada2fe7eead31-7dbd03024f2mr1301205137.25.1797437940973;
        Wed, 16 Dec 2026 08:19:00 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:59 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:18:48 +0100
Subject: [PATCH RFC v2 3/4] mm/slab: add a kunit test for
 __krealloc_node_track_caller()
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
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-3-a0d88554d3ef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4370;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=EssKlV7F7Za6/Hm23S/IjAHniN0NAEh+jZXp+s788BA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIrnshMzGTMg8Nl8uLGNjO2vVS6bT/5/RtSvva
 uGODU/6e0eJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayK57AAKCRAFnS7L/zaE
 w7w6D/9ClQTMkpQM7O54LMMkDlTJya6SOjqSW90GvoPSjEz+IDfrHaxV740zIbx5KIu58KrulFk
 s3WgVUPqCNdVr2G+01vZNIcVvX7vNT+HJJQwdnlSlWAt7Wl3GTMymMS7uXqPuw+be3TTruH1lPI
 7XxNrwiu3o7Qlr5H6t9XXHKp4HoZQTcpBYkR1z0pe53b/WNmIYGhV9QSsgM9hA0+v8qqfxa4fQO
 BW0JcnrKTPbIUwufnltBrXhTpU8S820FxeGYSp804mjLTf89x/T8fcl4Rjn9NnZo38mRbjHUlG3
 qvXWbejITc6XtlV9Xu/4i+xgob9OHMJ4ACiRyzkp/TL6wLNv1y5QsM0qSldxsNtE/5N2yuo4olh
 m7X+wIPoN22CeuPrzlTBmTs57qU1yA20jShRxeCmsmemgGdMkP/kDfz771dvdtNzREl+ppzf538
 4BZgUmzf8aBylZ8I/fIw113Y/qqQs1UpC2XKbSva0ZhA1Md8qHHfY8SWBuym8DLHK/ohzgEftmo
 wnPCiJ9wx+2YkOoI8VpURBT2Nwgf8Tr3TJ+RVKxOEyQO0KAVyl9rhUjyWDTxz1dnpYYYrFf86FB
 +aK7U8srBnBnA30dxQdTaugS2g2lLY7+cM5pnmV8YBypYLK9pd8WR5lhzYwvlbuka9EOHacsx7+
 mWxTOulPvRnezFQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX92YIwNqiUHuC
 R74xLQ3G9xj6TpfgvklFepiG/laUQx+4viip7lkY8GkH9jOYu46m9QMpvmYxHsWJL3Yamr6rMko
 RiPVPc0N9D/r/7aX2OJEgKZSHCOUZkQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX5TGPBOJsz1fO
 ZIyTbu11uk2xPlT5lpMtAOoCR4afJgbU9NCutPI+HmWlLY0tEqDTGGR34TxGUpVZVcYhPNw22iE
 XoT4DhLj+Io5g/fjRzXpAabsxwa+C0IPwS23ix+Egdj1jGXtXSKspVTSWycZ0mBE066imjGpArv
 ZAtlXm4oab6ICy9gMdXuSUUMtKaj7wjGLt00W6+ByMpGTUQvfxShAnXlcQhI7R8cH7U4PsCNEQ+
 8bVbmCT7SzPZGxbpHouSUEUwWvS5vxjD1i2e2Z0xHVK7ud/Zcdt8t9jcL0xu1iQfCJExRngE5mx
 Qu4osmcZK29x1ARG4D2yR2qObv46ta+lf8vjM4t9BT9OjSIfEUkiPRmpP86vlhb13Iop/4507GB
 GiOOfPrTk1ng1vLPs0YHGKZnUKDrRbOlEsGpKyowXyiVlgZo+ZuGV7/TbKuKiW9es279B+VBEua
 32BPdKjpropCiHV+dGw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22b9f6 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=LlLb6eOFeSOHNm_2BWUA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: 9J629Dkd5ut_B6u7OuSYYG7DpfbmJd4_
X-Proofpoint-GUID: 9J629Dkd5ut_B6u7OuSYYG7DpfbmJd4_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160064

Export __krealloc_node_track_caller() (for kunit only) and test the
in-place and moving cases, checking that the old object is still
allocated and intact after the move.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 lib/tests/slub_kunit.c | 75 ++++++++++++++++++++++++++++++++++++++++++++++++++
 mm/slub.c              |  2 ++
 2 files changed, 77 insertions(+)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 40427f7edf4cc603854b48f28b885bac25a86b09..c0464fbf33f33e7df4d2b688e368fb784d1de614 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -324,6 +324,79 @@ static void test_krealloc_redzone_zeroing(struct kunit *test)
 	kmem_cache_destroy(s);
 }
 
+static void test_krealloc_track_caller_no_free(struct kunit *test)
+{
+	u8 *p, *q;
+	int i;
+	struct kmem_cache *s = test_kmem_cache_create("TestSlub_krealloc_nofree", 64,
+				SLAB_KMALLOC|SLAB_STORE_USER|SLAB_RED_ZONE|
+				SLAB_POISON|SLAB_CONSISTENCY_CHECKS);
+
+	p = alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL, 48));
+	memset(p, 0xff, 48);
+
+	kasan_disable_current();
+	OPTIMIZER_HIDE_VAR(p);
+
+	/* Shrink: must be done in place, same rules as krealloc(). */
+	q = __krealloc_node_track_caller(p, 40, GFP_KERNEL | __GFP_ZERO,
+					 NUMA_NO_NODE);
+	KUNIT_EXPECT_PTR_EQ(test, q, p);
+	for (i = 0; i < 40; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+	for (i = 40; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], SLUB_RED_ACTIVE);
+
+	/* Grow within the same 64B kmalloc object: also done in place. */
+	q = __krealloc_node_track_caller(p, 56, GFP_KERNEL | __GFP_ZERO,
+					 NUMA_NO_NODE);
+	KUNIT_EXPECT_PTR_EQ(test, q, p);
+	for (i = 40; i < 56; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0);
+	for (i = 56; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], SLUB_RED_ACTIVE);
+
+	validate_slab_cache(s);
+	KUNIT_EXPECT_EQ(test, 0, slab_errors);
+
+	memset(p, 0xff, 56);
+
+	/* Grow into a bigger 128B object: the object must be moved... */
+	q = __krealloc_node_track_caller(p, 112, GFP_KERNEL | __GFP_ZERO,
+					 NUMA_NO_NODE);
+	KUNIT_ASSERT_NOT_NULL(test, q);
+	KUNIT_EXPECT_PTR_NE(test, q, p);
+	for (i = 0; i < 56; i++)
+		KUNIT_EXPECT_EQ(test, q[i], 0xff);
+	for (i = 56; i < 112; i++)
+		KUNIT_EXPECT_EQ(test, q[i], 0);
+
+	/*
+	 * ... but the old one must still be allocated and left untouched (it
+	 * would have been poisoned if it had been freed).
+	 */
+	for (i = 0; i < 56; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+	for (i = 56; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], SLUB_RED_ACTIVE);
+
+	validate_slab_cache(s);
+	KUNIT_EXPECT_EQ(test, 0, slab_errors);
+
+	/*
+	 * Freeing the old object is the caller's job. If it's already been
+	 * freed, the consistency checks would report a double free.
+	 */
+	kfree(p);
+	kfree(q);
+
+	validate_slab_cache(s);
+	KUNIT_EXPECT_EQ(test, 0, slab_errors);
+
+	kasan_enable_current();
+	kmem_cache_destroy(s);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -517,6 +590,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_kfree_rcu_wq_destroy),
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
+	KUNIT_CASE(test_krealloc_track_caller_no_free),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
@@ -535,3 +609,4 @@ kunit_test_suite(test_suite);
 
 MODULE_DESCRIPTION("Kunit tests for slub allocator");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
diff --git a/mm/slub.c b/mm/slub.c
index 3cb720e1b312bcef380ec345929a30a4a97dc78f..cccb768f986634f36c4be2f5f10bd2628ffa35a0 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -38,6 +38,7 @@
 #include <linux/memory.h>
 #include <linux/math64.h>
 #include <linux/fault-inject.h>
+#include <kunit/visibility.h>
 #include <linux/kmemleak.h>
 #include <linux/stacktrace.h>
 #include <linux/prefetch.h>
@@ -7178,6 +7179,7 @@ void *__krealloc_node_track_caller_noprof(const void *p,
 	return __do_krealloc(p, new_size, 1, flags, nid,
 			     PASS_TOKEN_PARAM(token), caller);
 }
+EXPORT_SYMBOL_IF_KUNIT(__krealloc_node_track_caller_noprof);
 
 static gfp_t kmalloc_gfp_adjust(gfp_t flags, size_t size)
 {

-- 
2.47.3

