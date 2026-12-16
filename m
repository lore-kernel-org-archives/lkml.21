Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437939;
	b=fkrEVwDB54i2sv+NONpi6dTJPsMNLrgH1dB6NNrFIE8i7pkzHvwndmRe+k4GxLP+fYBR
	 uOxPho04csB3APNI4SS2eIkCtIyz5K9tuFc7TYHZarWvV8PXlDZ1vElaD7gmobArzStbV
	 5ibe/qxZ3cxsff4V7+0/JNBzlYM0GPdXYZaZXfRPvr6xjxUn33IqUq34GZ99z9a0ORBQ5
	 OYAop83OEuptXU6nqYvPD6196T89yyhxm19av7wxvnwQn7+beIMZdIAFV2zyzgRJL0RdT
	 FW6dkBwQb5nRNp4v7xZClYDk9Bk6bdBmIUnHyRHqLC3FgOat5BzYgRi6QWnv5yEnI3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=;
	b=jXX/U6paFawt3tZe3W7TZLP3A5VA5vXpyiQJVj4F7Fo/Oacg5x+gcEJGfTuZLUwfgS5s
	 KcC1ySepuxC1HKP31taGEeWL9w/nJ3zT4sgcXl7gDG18wSU0Wu71ijcss6V0Gx/oga1tg
	 mw81kq0xQP5RgNfCsR3waPfDXAE8+B5JnnS4eVWFuCPkWqgwZ7vnL06Yq9sz4ZmZxj0Fv
	 fmc4wryunAaV901ezVdb8SBaDFM9tFP0I8lgbhry5Ils5S5E9cthXCdLqpk4b0cKm5GN1
	 jHJEcXAD1rUCOCKURQIOtwpL/6hlaaFRzgGFRyqtNBYv/KYrvlqZKgMyK15HHMe81QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ8FnBoQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Q/yujST+";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83EF606A32F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83EF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ8FnBoQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q/yujST+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpMs63501478
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:18:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=; b=GQ8FnBoQSckA/oUG
	qwsK6FZyYXAIfuOFRKT4OQLpvWfJ/5YSpkzNDIZlSNHCS5g9TqGkxNxY069wTESq
	+WwsD6kZj2GhOigJAdiJ7cPP6N7Y5pjehNWYeUIOXnsFTUY5QnQz7GPjkx1IFb3e
	/gb1R8eNFqvRwUolGBstkZ1W+DMpzLqa7OVnj0oBomRBxbJ31q6mewPmsYU1DAbW
	/L14tWSsTqT/wj0xFN2vxbw8yMjpPcGi9g1agP2bNCaAH+MWIKjOwQER1zBllHHs
	80leFiNqRIljwjcCBc++i8vyFcgA7LzRLJUXQ6EIfAtdlhXHZrOQ/DcciI5D9cBk
	OuECPw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46ht5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:18:57 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db10ddf63fso382538137.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437937; x=1798042737; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=;
        b=Q/yujST+Fyl7v0SV1lVd47LJ+IkP5k3SdR2PmSO3C19YIyorHThafY0SMpiUI5J6qC
         yi0PJXb1bTpTrlrosLlUHWRJceSmMyLTexicqOJgsk314C7Is7cHafe8S4NVADTLKskg
         NAz92YMkTItkaQBpfvDwWnnb1naXcUIeesdkZRGCQoinWrNYA1gbAK0oJ3u11NE8E1Vd
         BzJcMpI0X+YahettBr28r57W1Pzpw+1n4NrnAtnnf5YedNH+jbkLbeJewx4IGW9iO9fG
         8n98Va6q4756Ru05+mm9RLeDOjMWZLeXfXqJT1qp+WmkB3E5RNLn4/K+C6Ew/FO+6mbu
         LryQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437937; x=1798042737;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=;
        b=Vl8G+8xr9RdVbkdPsz6Fnwc5CTvEQE9adf/t72nqzfB1R0qcK364Wu8z6eRGyUfCJV
         vF61JTikPe8z5eEFB1vH6iotxF4G6MFb1yWgnEVzvIVumdomp9/IGI81wJem1Secuv6p
         Ii/OyUWWwRRsJ4xX2mIbNfEkY6hWviqjtjlyXttSy3WEeJwm4ifITr7K7Hx66Z5WAiTS
         XEh7w56vvUrM0jD2vXtntQ9UJlx3r+bW5Oew/Y34qm3e6gwGHyRqqe2cH+Ux/D81AdpC
         XKfXiHwmlUVbkGbERwRBakHm33vxO3caTHS5SpztsZXeNCWyB1uQENzkJ3BjFJBOpR+T
         IjsA==
X-Forwarded-Encrypted: i=1; AL+hErEJmKCpEspW84P6PHEN4htjfLwxyiBgmk3P5CKk/dLb4YBQlUGDqeQjvdXbnuNuWM13cRG4SvtUJOm8lCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvsQZ6yFih81uJEnAh27MTqIBU9ijtzIlrRf1SGYRRqC8mjtM3
	zIGEQbYa8NjkX0X2OHaUuG9q0mfOSKXsNYmTPyily/PD0aJQUlb6etrO8ZbkuIL78wXLESPKD83
	m2pir94GDfJe5rrlzsY1GJEHNh2zooGIn4M3vZ8VXrp1auwwDJla71kpTNljLy5sv+Ws=
X-Gm-Gg: AZFdTZfMdKEOWkvLqolEFbXRbhv0RmtuXn4HTZneiq7uxYCHzZvawkLj25eWnig0uki
	4bbSyHOb3mZ4ouqLZ1ta+RY7zUlzq5Ly91vPj9ywVRI5YoUubzyyuGZrNAV9uSVjklAcOE7orVF
	5UQENm5Tv/arEv3xdWb0BhWVlgDvMbHgnUSmVioI3lD3NAx8Uhx1kflX8DZjP7Cme7/7S1ApzXp
	RmcxS1iS7vHiJQEAe5DZfBMt+3DCol4xnGrzTZRIm/Rv1xZlpd2DrWQVKNceIaCOxtl6fQtBQ4f
	Rnphaw6stkHwXfoUO/zuXzhuYYeggfjrABJ6BPShp4/BSsti2vADP3xP4bpPPgph+3Hvfgv3BYn
	kGRXL5HbIcYdJcV2FyN7SbqhzxTldtetI/9L7GnkVLXWcW13PAOq2DbAfIEcPM5VnBV1egUVbj0
	fwRbmYPhlv2wM8voHDgfo/n46TBMopzxj1/BZ/rCB8eJ8udmufVhMnJknCIcGzvayx8M8c93p7Q
	w==
X-Received: by 2002:a05:6102:15a4:b0:7db:177e:8279 with SMTP id ada2fe7eead31-7dbd257e6f6mr1249377137.16.1797437936787;
        Wed, 16 Dec 2026 08:18:56 -0800 (PST)
X-Received: by 2002:a05:6102:15a4:b0:7db:177e:8279 with SMTP id ada2fe7eead31-7dbd257e6f6mr1249349137.16.1797437936067;
        Wed, 16 Dec 2026 08:18:56 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:18:46 +0100
Subject: [PATCH RFC v2 1/4] mm/slab: provide a krealloc() variant that
 doesn't free the old object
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
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-1-a0d88554d3ef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3900;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=qIpAw9TcUW+3etIcV66zJMNXdPAtRo7M20MUXtaaVik=;
 b=kA0DAAoBBZ0uy/82hMMByyZiAGsiueyiP1R1rUOa0iQ/1lJBxHshU3PjvVsKzaVtcNJl08AIr
 4kCMwQAAQoAHRYhBJHlEy3ltUYde6Jl/AWdLsv/NoTDBQJrIrnsAAoJEAWdLsv/NoTD49QP/0Rq
 dHHLicotu+X21+SqdpxBiUiuhL4YIGGdKkMz2B3rMje/HJyhLeBYaQENUKCrAm60s+uiMtFGO1R
 FHS0EXQ+BZ7RIdjHfWyrjjU8gG9HO/B4e9NAJQm+2TN1/AO7+gQZpTzIoZs0tXohP5n4ZZvfAZT
 eR0cXrg9ZqzrUN49JYZWMRlVcdTkEg8vp+JT0ZdKUgDC0vXrAS2FJtAPZHPpGUy5X1d61amJBAu
 pXi8g0B66Dc8jDUmOv+MFZZ+sZF39jPzr2sX5+snRHbzcWrqX6KeBUfhP/8kZXM6r8bkyVfYi6C
 Tay/3VzcttS/VifU94Qcl2ww94vLsnKHjWJiZoMXHj8UdoDv+3DYUFXbus72D8D3WTX+yUk9QPG
 7VQS2FWtPlmytDmBtmTPm+rwEva+LA4sJpw0ysPqG69ibgruHI11xDUkxhkci9Ou22RFoDxY+o+
 nRHdOq/1Chk5FxK0lGOXH4Iqj+nYxwyXYLnjmskvi+q2j7/m+rrJvu4H4IA8KX9clImI8RPTWuF
 B+HAqVTXDVftZjzuMD6qivSgsHKaX7dBNdQaO9NThzL8lhBZUwNjKCxwX0IduVuj59x30MdOIJU
 2/wpB34UEJ8AGPQ8wGjNt0jKfcoP96q4ueYNUfCDDqBHwNUORnz7vXYF9EXecYhu3QojOGxYDjE
 Uv7B4
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22b9f1 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=KgPjOkLxddvCJDb3lZwA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: TMmkvn9Ge7oBhAI_LEOAGCSk8NXyf-5F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX3pOGx7YBEnNy
 lF0T9R23o3jTXwka2z3M0F1AOOw35R4IgDwq/BkmyoBbL/0fijZs7n74QstdFH3iBNwAQ1w+X+l
 Jv+Z1JdC7s8x2fBRFE80sei6nIytQqQ=
X-Proofpoint-ORIG-GUID: TMmkvn9Ge7oBhAI_LEOAGCSk8NXyf-5F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfXzlWIsAiPKrq/
 fLxDcgSN45BZ9iUP7mqi2q+lui/w1chEbee8bX4zOZNQhHnyyNX7+SYKm2G0Zl4R5TBv2CHEsG1
 HfdNYxQ2SFXDp5pblaxprr9kiNF3d67rulBzBxrZV/M2QMSVb83pYayMsEv41aFEFz4G9exeSuN
 5rDJdtIL+Vf2FtevByMRgjjIKkegSS0fKEE0XNPcOXxH9+PiCa2SkRclZjl8XBftCkTveH4k9CR
 GyNy2WJWgtEY1G3yaVKNUm5TF6ekJrZQYIMAzUxPmuhvCluiJP7+BUnWi2K6noWXQpVgP79U4sZ
 1Mzx5d0qe3f//KCGP5p33vp+h3Do9MzomBGUK6r9SUR/nor8SUP4zDNBPukrGSzL0+3F0X3m9bp
 u3fC8LO4m+4bNWlztVpIycfEdn2lKa4XsaOhYtReRbwUClHRZTif2hUkDC9/PaTh5Kw+AOapN0w
 rFK3VTvPGw20atlTlng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160064

devm_krealloc() embeds the devres list node in the same allocation as the
payload. If krealloc() moves the object, it frees the old one while it's
still linked into the device's devres list, so devres can't use it and
open-codes the reallocation instead, getting __GFP_ZERO, KASAN and
slub_debug handling wrong.

Expose __do_krealloc() as __krealloc_node_track_caller() which returns
the new object without freeing the old one, leaving that to the caller,
and pass the caller address explicitly so that allocations are attributed
correctly.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/slab.h |  8 ++++++++
 mm/slub.c            | 20 +++++++++++++++++---
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/include/linux/slab.h b/include/linux/slab.h
index ad645967a3eea2121ef462a73de16fc45a9de1ca..bf8255ff1991ec33bf9e523ccff62518922da9a5 100644
--- a/include/linux/slab.h
+++ b/include/linux/slab.h
@@ -587,6 +587,14 @@ void *krealloc_node_align(const void *p, size_t new_size, unsigned long align, g
 #define krealloc_node_align(p, new_size, align, flags, nid) \
 	alloc_hooks(krealloc_node_align_noprof(p, PASS_TOKEN_PARAMS(new_size, __kmalloc_token(new_size)), align, flags, nid))
 #define krealloc_node(_o, _s, _f, _n)	krealloc_node_align(_o, _s, 1, _f, _n)
+
+void * __must_check __krealloc_node_track_caller_noprof(const void *p,
+				DECL_TOKEN_PARAMS(new_size, token), gfp_t flags,
+				int nid, unsigned long caller) __realloc_size(2);
+#define __krealloc_node_track_caller(_p, _size, _flags, _node)		\
+	alloc_hooks(__krealloc_node_track_caller_noprof(_p,		\
+		PASS_TOKEN_PARAMS(_size, __kmalloc_token(_size)),	\
+		_flags, _node, _RET_IP_))
 #define krealloc(...)			krealloc_node(__VA_ARGS__, NUMA_NO_NODE)
 
 void kfree(const void *objp);
diff --git a/mm/slub.c b/mm/slub.c
index b7ed6a8d172fc914ee43841752113959940cd899..3cb720e1b312bcef380ec345929a30a4a97dc78f 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7064,7 +7064,8 @@ void kfree_nolock(const void *object)
 EXPORT_SYMBOL_GPL(kfree_nolock);
 
 static __always_inline __realloc_size(2) void *
-__do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags, int nid, kmalloc_token_t token)
+__do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
+	      int nid, kmalloc_token_t token, unsigned long caller)
 {
 	void *ret;
 	size_t ks = 0;
@@ -7136,7 +7137,8 @@ __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
 	return (void *)p;
 
 alloc_new:
-	ret = __kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(new_size, NULL, token), flags, nid, _RET_IP_);
+	ret = __kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(new_size, NULL, token),
+						 flags, nid, caller);
 	if (ret && p) {
 		/* Disable KASAN checks as the object's redzone is accessed. */
 		kasan_disable_current();
@@ -7157,7 +7159,7 @@ void *krealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(new_size, toke
 		return ZERO_SIZE_PTR;
 	}
 
-	ret = __do_krealloc(p, new_size, align, flags, nid, PASS_TOKEN_PARAM(token));
+	ret = __do_krealloc(p, new_size, align, flags, nid, PASS_TOKEN_PARAM(token), _RET_IP_);
 	if (ret && kasan_reset_tag(p) != kasan_reset_tag(ret))
 		kfree(p);
 
@@ -7165,6 +7167,18 @@ void *krealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(new_size, toke
 }
 EXPORT_SYMBOL(krealloc_node_align_noprof);
 
+void *__krealloc_node_track_caller_noprof(const void *p,
+					  DECL_TOKEN_PARAMS(new_size, token),
+					  gfp_t flags, int nid,
+					  unsigned long caller)
+{
+	if (WARN_ON_ONCE(!new_size))
+		return NULL;
+
+	return __do_krealloc(p, new_size, 1, flags, nid,
+			     PASS_TOKEN_PARAM(token), caller);
+}
+
 static gfp_t kmalloc_gfp_adjust(gfp_t flags, size_t size)
 {
 	/*

-- 
2.47.3

