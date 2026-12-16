Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437937;
	b=LGJxnV0hmc2hgbNRTVDDejnA0a8g41RvENde2d/X34Eg07v+SNmnnBhxpKNFimmQ1vGq
	 7WoR/Cm+yebO48QwZIDd+TqosEbNUxsDgL4j6+TcJIkXVYNj7EmAvoYrpephAPHijV/1X
	 i15OaUcI3k4NgvLjy6RTpU8dAYhwDCD34XaBRtRN8XOhuMI34L3n0QosTcXcCLuLVygSx
	 Zvi2log9vsjyu4F7EmOOlbuYMRbAtO6TPkuTsoJpeWYMpGJrzhWvwIiKuYLO54K+TRN8l
	 eO/vcGmDZ6AKlskAgTBMdST7L5Iwcjb5bMHEr0X252v/IeDmBCdt4T8S1auxBaCSf3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kyw5IBwVpU2ZtFyGzJEcAGiBBzcqZBzERuU3qzfJ+qc=;
	b=xIPRTWL5xDpkxcgBXbF7/zFbTRsAONKyUvQyoPh86W8Exge07GJ4xxgCAc33zZ5zFpwS
	 /zmEGyfb7zAuwJh9pNzRKkVQWgTFiybLgv7dheR23BtJ/GL/77lHLmdvo1V8vLaNw09AC
	 zazltj3DJwN2THxLQMcPi6bV4c17pzBobG1YurVzTQF9MHmB+APMGhPgaclY3g3en/aGe
	 fStTc9I8aYvHvGPvLEW23FWcliyVs0vBHgZXUEOkXoiWs1oFQAymAlFdhcVK4fkjCuqSS
	 LZN95PThGkgrRUrno/L5X2wMSciZub7WnCj33EgFh9T5Djzlz1MalWPaPjVSf8w1B6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UYRGzm4W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f1Nqw1yp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9080606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9080606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UYRGzm4W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f1Nqw1yp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpMs53501478
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:18:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=kyw5IBwVpU2ZtFyGzJEcAG
	iBBzcqZBzERuU3qzfJ+qc=; b=UYRGzm4W1ro+P/JqsLrx+iaN4d5JgdOrN2XyQ3
	vIRGaPN7VFn48nMr+xN4CxccSoCEu59atjSl8nm61XwS1qM4kHQ7NjSCBWvQqqgx
	glev9M6wE26usCTV8zooV0BL/xZFZ/aujRhj92z24kzU6TzipxFUbPA7gFyck0l6
	RRWVML58LWgCTQ3HTUug7+f6UoUZZK2Zv0A56zKk9/meZ3Bbvdir3U47ILz3clEx
	cHTF058T8XKxV4DmTvBDqKgJpAi+HWSsXRhsIU3jDxfn93iRRE6nSw9kwm1RRaTU
	IlGFfcaMTkMKa4T4/dNedhVRm8nXxkGcokx5zyK2kA/8n0UQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46ht5m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:18:55 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f017abc82eso656513e0c.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437935; x=1798042735; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kyw5IBwVpU2ZtFyGzJEcAGiBBzcqZBzERuU3qzfJ+qc=;
        b=f1Nqw1ypSPQWa+EQQXuFoczpWlUxnbsUGqehGmU11HrwWuUSnyful+wRW4+1hUk/nd
         /ukMziRY8J7h+LMx/JvSgzWATCpSyobT4NwjQs0IWIdIOcrvMp6rZvMiKbxAnoLfQC1R
         xblEQmziReAe4zA8r3wwBPBvnKtBH858HaJWYuA40Inss/uuEN9JeM3B1+KjameE1VxN
         e9P5GoVyFUWgYUSoZAk6XlpFhktax+rZy4xU9gAt7oruKY49q1t0F4rHwTpdfGBBVx2I
         1ttRSYhysdNuaPeGVnm2NETN0V2mfD0MHLyOco46ZZOBx6kYe2iKPblxI+L7gctEwZ/b
         hTYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437935; x=1798042735;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kyw5IBwVpU2ZtFyGzJEcAGiBBzcqZBzERuU3qzfJ+qc=;
        b=AUrQ7s7UzhIuSX0XI6i7Pz0jndyqJqH87LapDZ4MsNP4loEP2Tg5ULiQeU4CoPMfYM
         NOamSSkunuW07+JqPNQYgquZ8FZatSSf1Kt3f6nIiAure4FN3Mlhx/Oi6iAOhzn1pjvW
         HvotYhujzbNqAtFSFJlNfZ4vXX4f4wXCH+cV7NLw+N5OIf5GuCav+wBswFXyKT1PrhYe
         WQuGmf2fzOwV330nlShG9lKu1n1uFGV5Sm95GF8sy68albrQxpfF0ApR7h3rlS5atDIs
         HYvui44nahTsHl5DGu27/olnEK8zCSYdL/ojOp6FtJ9b8v3Rg9GAJKpGmU3ayClmXLik
         PMQg==
X-Forwarded-Encrypted: i=1; AL+hErEsGRqj8R+sTgJVXNyHsK106r7ODQgKgFzvrawF91mih5HHZIjbYRFrlwRPdhISHOw/tUYeRZzCULVe0yU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdFkSQX+8ddOXptVQIyhmDwLRHHV/U1+88a3Dv8pPTTe9LUmlL
	6a28ZtuUwN6pulE+ZDQ2Iqjt+Vmc7FtQI1NMVRuJg7uQqh+TmBci3k7hCCMNeEmSN9RY9Ayyvps
	/fQLkDGJ2gzXovpH5NNNuoXMm3dg7XEaSUIoXEfpVtweGDid0gBAUdO3kOmduHr0IXFY=
X-Gm-Gg: AZFdTZd6pQfG3No/cEPoZvSVyjj/Wt1vKU8JfhYeqyKB5E661Rg+N770/LyCHcUfct8
	wQFlxNiD40HEtZGQrnDuh4crtHa9qiil1Gfsis4FM0oYNK8tHwlKOayCHBBQoetytDIPwOZjm+h
	rms1BHOSf3Pv9ufRM8C0zsR+x2GdFujRCyaQIeNJhzVLVXigAa24rIeuqK9tJ8pMg4xNih9yKU4
	ODjQE1FyTd8oiKi+PFL+An9ZqjsnJ4xjhk5gzxd2e9nY/lXCRgdByErYl76u/5otgw3rm4KzeYg
	pyv5iwE8yB/wrQFFUB/6YTsGiV08FopYvfmLUXuoqt9ey9S4Si+DcK8ZyMssHAO3NZNhf90xzYR
	EHeby0iBYF22eBDFuRZfaeGhXiChyy9knqZB+gBdJI9vy4pBojLut7oT/FLPfAHCmHUgg+3mzdX
	rfQynHaYONUXSnYqPSigVFNbkAXsFo89kYaZHDHLyr3PpVmEp1mzP24SULbpsgGElXTarB18iDN
	g==
X-Received: by 2002:a05:6122:d27:b0:5f0:2081:696a with SMTP id 71dfb90a1353d-5f1ab6c01d5mr1909913e0c.17.1797437934817;
        Wed, 16 Dec 2026 08:18:54 -0800 (PST)
X-Received: by 2002:a05:6122:d27:b0:5f0:2081:696a with SMTP id 71dfb90a1353d-5f1ab6c01d5mr1909890e0c.17.1797437934262;
        Wed, 16 Dec 2026 08:18:54 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:53 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH RFC v2 0/4] devres: fix devm_krealloc() by reusing the slab
 krealloc() logic
Date: Wed, 16 Dec 2026 17:18:45 +0100
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOW5ImsC/4WNQQqDMBREryJ/3S8mJRK7Kgg9QLfFRYg/GqrGJ
 m1oK7l7gxfoZuDNMDMbBPKWApyKDTxFG6xbMvBDAXpUy0Bo+8zAK14zXjXYU5zx7klNk9M4mBW
 /5B2SllIZwYU0HHJ59WTsex++wfXSQpfN0Yan85/9LLI9+rcbGTI0QhtRS6WbY392IZSPl5q0m
 +cyC3QppR+EbIZoyAAAAA==
X-Change-ID: 20261209-devm-krealloc-gfp-zero-ec88af5258f2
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2255;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=qMeZE2Jd/PGxQbnIIxaTDxjjdaIlxObUCgg168FdVf4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIrnrcqkC3rKKyDtrxV8jJOh1S8bTT8mD3qZEG
 XlVC66CViyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayK56wAKCRAFnS7L/zaE
 w/2/D/41KY8fSpTpB4vN7NFIg8lN7560Lj4XYxBfsvshikfAs/KI6Wsgg2v2t3PKtA3Q81z9t/x
 Am2WH/HV1oF41YA8KIhD8XgzQReqm07EzpL+PjV5ebmQLorp9MNHWQA31ezvlNBFT2HQDx72rpm
 tfcx2pWbgoeaoeGD4SlKZnEYSx40Q4yTKz/xt5Ky3ww+vsK5HMrVx1idNeFRw6Nx7kmmLZeMRrg
 6dqRWd9o7bx82wHSdDWJ/1CZKa+zGeRvFIqut4W5MUGLYecJ2pfNYsfO59cQJPULCCVLfh3rOY4
 eV6X++eGIVbH3icro7WDAAPBiUHHIcnQH9e63q/WpTjfEvKMr+MPreqT3LEMleLH1s8JsttIUUW
 trFapdeAfCu1zw/GUESKxFJB+iwD3aSAoJ8TQpycSlgZHrGv2S3EJsSJuZDkIU5rxkXnL75Hcol
 FYWm/MNqosaNl9IX4fA3HvDG0SJsvMXBs286D9+EulkANyQVt4u/gPHe1afoGkDggZ2UosSSyyi
 LYH7cWIw7JecU+lr7TRhwyL2GE/vNn50ttR2N6IpjNGeb6j/u3bJAoYX/J900ijr20Xh9StQOZn
 HCAkiLLZnUZ4A67MLRdy4qOMAKMvRzH57KaPQxMm1go9fskVLYbApe9ZGOg6Gdl/2n9aAaorbj3
 h8ftCuYj1cP/J/Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22b9ef cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=i3UO7hq-JeCp77CczxwA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: naSjwGNsPug6VVKNChiN5RT2et8D7ZZz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfXwtI5m6SuJO72
 UsOSPjR9u7P8INogSI6J2N2Duh0mX/DgtZN5TRtAVUfKS93RRc6zxNeP4VLhQw1gFS8QeQCyqss
 7SAzUGHXiUO2k+tGRJkFLeE21WXDhJM=
X-Proofpoint-ORIG-GUID: naSjwGNsPug6VVKNChiN5RT2et8D7ZZz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX0gqBiJH5jPD7
 Nuu54eLnopz8ENRvzuU+HEd1FqxKj1HuoL31yawPc9FhBhXeqpX0BlGkShgbRgGZIq0HXQk4oO6
 iY9kFPuZGBfMFhtEJ5eES0UAYOxB9dcjD8GnG09bYJP43fdDKZX34K4KglPWfEwFQ1WGwzTU27z
 YAWKTS4sf2gHwcYnnPYTEOWV/cV35REYuP+bOoiAJdK5zhl+ozubMNYdYLNYzg+Efw8hkHp/Dsy
 cUFHDSWA5p8cMyh1eZoXUiKMmvv8Pgphl45aQf6ssrjH+hjtFTn9apUmlm8wb4sGu5nZa/k9scc
 z4lMwJ2nZp2uhk2KCMdP6Hl8AAsn5gkkNtxRx6DqC1K2H5u8QRJK7p08zezgF/dvV+jzB8fFYAH
 8QRyABUK91lRbe8wnvIDcN6e5Zky4ZwHs91MSKZh6UIU2DuXyB2B2a+xB4javrDgQLJNYxxgyEY
 dQw7J4rBxU5RxkqjnbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160064

When shrinking, or growing within the same kmalloc bucket, devm_krealloc()
returns the old pointer untouched. It doesn't honor __GFP_ZERO and doesn't
update the KASAN and slub_debug bookkeeping. It also calls ksize(), which
unpoisons the whole bucket.

krealloc() got all of this right after several fixes, but devres can't
call it: the devres list node lives in the same allocation as the payload,
and krealloc() frees the old object while it's still on the device's list.

Patch 1 exposes __do_krealloc() as __krealloc_node_track_caller() that
never frees the old object. Patch 2 rebuilds devm_krealloc() using it: if
the chunk moved, swap the devres node and only then free the old chunk.

Remaining two patches add kunit test cases for the above.

I'm sending v2 as RFC as I'm not sure if this is the right approach.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Implement devm_krealloc() on top of the new krealloc() variant that
  doesn't free the old object, so that __GFP_ZERO, KASAN and slub_debug
  are handled the same as in krealloc()
- Stop using ksize() and pass the exact size to the slab allocator
- Verify that the chunk is managed by the device before it's resized in
  place
- Link to v1: https://patch.msgid.link/20261209-devm-krealloc-gfp-zero-v1-1-f5cf568ac93d@oss.qualcomm.com

---
Bartosz Golaszewski (4):
      mm/slab: provide a krealloc() variant that doesn't free the old object
      devres: use __krealloc_node_track_caller() in devm_krealloc()
      mm/slab: add a kunit test for __krealloc_node_track_caller()
      devres: add kunit tests for devm_krealloc()

 drivers/base/devres.c           |  73 +++++++--------
 drivers/base/test/Makefile      |   1 +
 drivers/base/test/devres-test.c | 199 ++++++++++++++++++++++++++++++++++++++++
 include/linux/slab.h            |   8 ++
 lib/tests/slub_kunit.c          |  75 +++++++++++++++
 mm/slub.c                       |  22 ++++-
 6 files changed, 335 insertions(+), 43 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261209-devm-krealloc-gfp-zero-ec88af5258f2

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

