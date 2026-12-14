Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260278;
	b=HQLHDgEemnQiSwgzUK71igjGgls+q9lc1WOR0TP3wopK90MIfa3E/DwsWihezjlCNACp
	 4LQnS5o1+IpRBY4Fv7EvGEwmo6UcyIRMF5fof1IVFvGCTDAKSHU+BWUBtfxCFkz9P0F6s
	 ZjZ83U2uLFAWVxuRxB9ULYx7/qN45jhKUBf+6PIpvdtIOpK5tjQ9/2szUkPJAKF8T018n
	 nbwAIa1kDCM39QU/nCoZivH5Rc7HmxWQXh+O1lHyIPtR/PHDMbVOwpn/lG7EeNhuGqUsA
	 tQe9PmsVdLIdFlHyRL5JOSAxMjAFmwfRkA1gS6JbuuW2bS4SoK54TWKvQBXVbBujoNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
	b=HSnKUhnhYWariJuME5SPHLT9XjhF8mTG+fnII1rKNESzJC+8mlaviUN83k9cJ4ILdoYD
	 qF7bjDYyEKUzvKwfucqdgjUt/9tSPX4F29pFsS+uX+ICfrpmCPQPMlWgvVVi7vwcCBRyH
	 eSmIQkK+i96+TEaSa8shUxHNHkBdFj6wWJ6W1esn2zRYi3E3RjUBuF8GGe/5gX9SK/5UE
	 qZ+pTFGPmMSz1mQ+vQdCcbTQ5tvndoXggsRBxrjMLRaS2iZjLnNEhqOFLgue1Z8tiLN9E
	 pelB59P7ggPr2nDxRjSVOp9KS78A6CNkRIIKRK0TLhEoLD1dqwBzsLBq/tcF+OwmeLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ebH7X/C6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GAmfr/31";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE450606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE450606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ebH7X/C6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GAmfr/31
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkBaK3114190
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:57:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=; b=ebH7X/C6LPTqJ0v1
	CCW4lBw8PGPsfodWvssI/UuL7nXIn4ep+WWMDDddo1qZvVxZXP6dd5wwYY/1fjTF
	/2ctYmudPmSFwmKYRz9UoFAfurJmuO2ZKQ83/IDEukXW9TMW1eDiOp7tAAKJ6CAZ
	031Vj/p56uVqZHnYMh6xwwao5qr0VdVxfHsD78h34AWWsttwknzk/PGelc/lqZ/a
	6nIBoSH0432QIZOHXkdJxZs3Fops/d5C+q2V8V8yotG2gXFwNUTgduCTYeS0XeZI
	at1I5HQCg6Eq0kxQUY/kvVT0j9qmh0yM+qz6sLKevXSlGu+5vwiRE7eH2okgUFbX
	Q3ljFQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgf18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:57:56 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b45655b428so4237499a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260276; x=1797865076; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
        b=GAmfr/312OGSJwaxa9oz6T93Fl/kpULxPO01ATbpTJe/unI52Cig1wiz30xfPBBLQV
         eV94nK7tVxa+MHKzW/mB9FbcnE5cqTwB+3oVQtGUg8Z924zbolAQYCUL9/p5au0vXmQE
         jYb58LeZWzxJyCQLFUNS6Q7OYwHVgxLk24SpAJ1UGU77oGN8FqIcH384DoV6c+NgowQM
         we7ugVaFIQTILquoJ+bENe1Rtm9/VpEnNl+FaYXXT1alNFYaLZv9ywyxWGnP9k9AVrYa
         2acjlcJlXy5XnN5RmeBYIpdntf918fhUF4lpKPQ88lBTyPhP6Ic6L+tGkZOgvLcBXsn4
         R3Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260276; x=1797865076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
        b=w2YTNt1y08bOAEaRen18lCodE2suvc2/Jf7yiaZPOaRbFuaja/y2ustUCqzVPvby9C
         Wx+9ZRm8JfNYb8YhQDfKLTSXsYY5wtoLls8NFOAIHW2I48rn5dAG5zCG5SQFZPbw0ZL0
         cKJGC95EmlPfDwy6MfjGfWwnVKrpe7ftvmQ3z0Ng+okfz/63o8NaeC+VbyGSw5fGIehW
         SuXLaYwOdzVkHuTInzbdmWSBYgo1lBkwO8Q+ANRtZ+s5H+IYf34sIB/MTTjTt/YWra45
         hfQp8GWaKqLg3Q1T/YfIDMWxOLW32JUGDkgAd9UIxNatbCc0YwHTjD0LZF4cVGhRFMJO
         3UUg==
X-Forwarded-Encrypted: i=1; AL+hErFTuaENoMAGtKuVgr5hhSV8rOksliPu9zHifxKFsP6kXrv9bW8KV+hPbveejFHgpK6BF07au548cj3wCuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbF6ptrWKvWwGL6vm0572LVsgk39mOfCExjzwAGFsns8zuleoA
	FK4a3aVu9dC6srMGYjzYoUfVFkBzPFhOyRZPNImrK0/van13n/xCHC0Bk6eZBHZI7/pYQyrKYCR
	G6rAkxJhkh9Z+PZiY54FG83RsfDzHJa+1wYiZFG09tgvMB7L+CihG+hG3CG4qeMwhWCE=
X-Gm-Gg: AZFdTZeyvXgo4QDUbZgyraFV0e5gjpun8cHtdH09q9FIzAYxnadHTMvXIF3FexhZjN8
	WrAAtch2u9+UDAyJiUAgAhlJ63EnfBZ24KEifFc88mpgaSoi+ROQDPgVmUtQ/GXAZJCbIzk/GjQ
	FK3U7T0wNuBA4YOcdmQD4s9n1YrsEnJfDU2GVsW5snKqXAEjAhyvOrwY/pKyxSHrCe0Or8QXmgT
	ch3TLVJssLUxwR44lFF7Y9U3rIl2VidPImdcdLPDnr/gn7ZSLYcdvGnMjAhfy1xjWamYRU1dOUK
	1ZxR+LHVpDw/OgB7xfLddqG1eLRtZENSjSFoUxFKeaXNHJyl5HMW5dPfhQ7O5zSG5JiNONNsXqG
	e5sQz0HSXaWzNYh5crg+KJCgW3WwHRD6/zSlxjG/BfiCQsYd9rbaS/J0cEgB2be4mjl2XxYxQ4G
	ZMCDWifcT6yTUW69CPDEJgjzItQ6rpWakl
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4478192a91.19.1797260275751;
        Mon, 14 Dec 2026 06:57:55 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4478144a91.19.1797260275106;
        Mon, 14 Dec 2026 06:57:55 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:54 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:30 +0800
Subject: [PATCH v6 2/6] cacheinfo: Expose the code to generate a cache-id
 from a device_node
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-2-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260233; l=2378;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=cuphFizeBCUAPOmTA5mjgloZDLbPkPyZqyfKN0YBZdI=;
 b=qvXn/BMx2UKVrQWhfXVHeVK0438RHCXj1hSqTNBQmPoL1NSOuHbz+uS+4tqhzi2HEeq030u0Q
 lynF3vV51oRAG4Ez4Kwzfom1F8ncxJiAVgY0WogqXy+9zp/ydNRMS5e
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-GUID: HSWRaU4DKud6LhoqO2Ukx4kO0OBzdIeA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX6chp1FIOlewv
 hrI55v1XlYRU1z69HryD7OUlNF+dmjEZ6x0qmTrxM617fkVOkV/wk5fF2R3aCE5PxYWOvkTiGgX
 j4zjD/KR6/lEhuY8NtXEm7+6HxcefvSKm6uTHv1BfyjF4Aepwdv3hFLqeA21/rwYSJ9kYiqupzj
 La0nzjHdBh7RNv3zhmh8t00UOcHxjd9C8vCHzS8sOY4xmS+WXqd/5eKOTO21x8icjWWOEKZPUIk
 bKP0jGvHHpFJQdI/NeVtRJpI4iEwYWbP9DFKwKZXpSzN6XO8Nclmvu+UdTXs7VSy/0A0V0zmw3h
 5SXqoImBOilYPl7IxH6TtT2bGKJ63NC/4sU9q1n121nhsg8p7mG+Y9ebqSDv9bQdfb07DacLHYv
 LY4apgX8jbgWBQ/BYJoET/rMcaLa7b24Bjq5er5ev6WaJ5CsTanXFcU1z1Cu75G3QghiSt8FNMN
 eXaO2c6L7r/a6GZNjVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXxzxAJdSjh2JU
 e8DXF4tNLue3y5avyFwZXM1URj97q1twCP4OKxnhdNjfhUUYKv1W5z4i+hVs3r/qqhNQMHOqx+3
 8JtJ31k/kBqRohA9DVrsyvQtevI/2tY=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b2003f4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=NSEGM1D4AEf8_kYA:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=2UMQdz91M6SPgPM9X00A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: HSWRaU4DKud6LhoqO2Ukx4kO0OBzdIeA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

From: James Morse <james.morse@arm.com>

The MPAM driver identifies caches by id for use with resctrl. It
needs to know the cache-id when probe-ing, but the value isn't set
in cacheinfo until device_initcall(). Even after device_initcall(),
the cache-id is only available if at least one CPU associated with
the cache is online.

Instead of making the driver wait, expose the code that generates the
cache-id. The parts of the MPAM driver that run early can use this to
set up the resctrl structures before cacheinfo is ready in
device_initcall().

Signed-off-by: James Morse <james.morse@arm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 drivers/base/cacheinfo.c  | 17 ++++++++++++-----
 include/linux/cacheinfo.h |  1 +
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index eb8a907f6d50..a4b10f3a9007 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -243,8 +243,7 @@ static bool match_cache_node(struct device_node *cpu,
 #define arch_compact_of_hwid(_x)	(_x)
 #endif
 
-static void cache_of_set_id(struct cacheinfo *this_leaf,
-			    struct device_node *cache_node)
+u32 cache_of_calculate_id(struct device_node *cache_node)
 {
 	struct device_node *cpu;
 	u32 min_id = ~0;
@@ -255,15 +254,23 @@ static void cache_of_set_id(struct cacheinfo *this_leaf,
 		id = arch_compact_of_hwid(id);
 		if (FIELD_GET(GENMASK_ULL(63, 32), id)) {
 			of_node_put(cpu);
-			return;
+			return ~0;
 		}
 
 		if (match_cache_node(cpu, cache_node))
 			min_id = min(min_id, id);
 	}
 
-	if (min_id != ~0) {
-		this_leaf->id = min_id;
+	return min_id;
+}
+
+static void cache_of_set_id(struct cacheinfo *this_leaf,
+			    struct device_node *cache_node)
+{
+	u32 id = cache_of_calculate_id(cache_node);
+
+	if (id != ~0) {
+		this_leaf->id = id;
 		this_leaf->attributes |= CACHE_ID;
 	}
 }
diff --git a/include/linux/cacheinfo.h b/include/linux/cacheinfo.h
index 56fa646df0d1..469d490968ac 100644
--- a/include/linux/cacheinfo.h
+++ b/include/linux/cacheinfo.h
@@ -114,6 +114,7 @@ int acpi_get_cache_info(unsigned int cpu,
 #endif
 
 const struct attribute_group *cache_get_priv_group(struct cacheinfo *this_leaf);
+u32 cache_of_calculate_id(struct device_node *np);
 
 /*
  * Get the cacheinfo structure for the cache associated with @cpu at

-- 
2.34.1

