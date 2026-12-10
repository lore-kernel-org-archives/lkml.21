Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902480;
	b=HOcmVfCtnwcKSLhSzZBDkkBapBmd0CvGq7M6aW/i9inihKsWIt8NRcFcCunoHLHjzF9F
	 eVT77TzZHT3WnRVaU1ghCTRYg3sQ+IBWJa1ENkBIVTrgIK/TupIGSZKgi+o1u5mMCuqoY
	 9dN1ZecahlIfZuHPj3F/6Weo7Kpy7E6OiEVJAG9UdmdOb2JRRSoRw+rKVFE3SFBwhnRtY
	 /9AbkysPYQu43K/oKNXst4grPBzphSV5fbUDl4U718RCwpiSv3kXB7PYFnocS85n2GKUP
	 mPJ55Jj8a0wZITCsbgXkB8TwCJ3N4K0tczQRYTTGEEIe4f0/5TxrTIG52a1jp23QztA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=;
	b=W9FVtZdGrPjsqkCX6/RC450I0JQL37cqyyvVRaJ6sxobrUx4mTAkxMer30ypyIJvtKL+
	 hrkK/POKIrBqnU4vqhtVSPetguYC9Mp7V/G3JeCqaNKSSQldSniZg9bT+Z/KDsXJk92tl
	 kLEpUed6myh9fQy42CA8Gm3yPsCYX2BDs4NBOATrGBL76DzZ2Luj5uuFdab87Bi7EzRUp
	 raEL3RVWxXHihDq5+MGgqLK3OcgKeRDgSE4hrhbtXSfXoFeEMOoFqoKE5HihmL1abiN9f
	 l4ZenlTkEMdvb1PYo1gt3Y9IPEKvsUyNYvzqTpKsr3zBSPmyBfV/3+6RCdIbiVLbb8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PRGPCwWh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AJfhjsaN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3E8606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F3E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PRGPCwWh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AJfhjsaN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA694NB4012988
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VEO1uPmxqfQ
	x+DMm00odI66O2j+lj7AD7bSec8S91oU=; b=PRGPCwWhVZ7ah+o0HvhwKtyKXps
	1nGqzlUPNGKAGUbYSI+REgJue3A1V8tYWkwQUmpx3/cYBZwHNPdVxpDEs2+cRdje
	CAiCrm30ctqMP6rDp8RF+sVsoTC7DlcBGS6jz+OaMoYsuUNs+DHUy5OQY6yYx2nP
	mNzJZS2b910V2Er3q/BY8dWcnrQE9VZfmNfe/j5mqTi0G/5wTqd3aw6MTBF+stDF
	/5c71yWYxzB4trerpDn0I33aOPCyITpViHaq7bgtNq0j0gvGjJXZ+OC+/F1YV9pl
	3Qw+1DL+FkgasJi4K5YH+QkQ+5296AiFSfqx3W7ImneQ2asHmqCK4Em9Pbw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje960m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:39 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so27187675ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902479; x=1797507279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=;
        b=AJfhjsaN7KWbEBSN9Z7cbTJA4SPyNeeICegB5twfthSyQIW9nxhtvJw/bOHI74jbs5
         ugHPju9UYTF2XNsbs2aZldsYP9d/ufAtzSYLxaeIcFSD/bCaDBUxuzVy61md6t3cBeYM
         n+MXynXixC62fvF07V8UGa5GWCtJL8kKJx0Yy+BGSjVcN1RzBZ6tiosfZgSxlOZjLSeb
         CvNbeNTe7+VAcyvdwYL2SBNJ56sY7TW7gJVCb3ZOKWkFxP99bxypqNcCCJ2pag5g3iWu
         8244Utm2418Q6NZJ95aX13o9dyVT9vWamERQ4PWg46w6NJm2iFwiao2CsLe9vM4R3cp2
         93vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902479; x=1797507279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=;
        b=qZiuleQkwZNjX2PaH87YNkXAH4yVbrnTOuWyo1F4nK7x6Cj/o80mgp3rYOP/XUvULL
         wA7gTLxw2A4dmy7SR5cDyKfy2HKkX74560vOyhK1FOcf5UGjWjf+OFRtkfDFlYwnKdeR
         knLJO0NzS8VwTIQW14TpFaKtPh9LkVcOPwf7CsJdUJNmiAZut7KBQOfNsVmW+aArZHsf
         /9C+14xrToST60eCKcRfnbfIr1OikPrnTJVx3LyHlaW3hSzYLa0am31j65038bge0SCK
         MLdN6lb5fjsplfzmCpvxIUfcA37E2AZH+8kMoW1cghqqmAySJr37gZ82HKiycyoqRnuD
         OFGg==
X-Forwarded-Encrypted: i=1; AL+hErFAUl2/QMC2tNeHQcetq9hFbwrJwLimyTwftbCONYQJ/DHsjN3PE7TmYIs91PHfIIqRpjCPditCUCk/JMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn+JsYTh0cOhuLeRr3xVJmT8gqlBJiUDmSXvzi4bqmkIXHL5fc
	k9h+rmRD9r7TTfp8Wfi35trTzH11vdilUobWm7See4qWcWZH5kr87Z9I+oAVK6pwXdvzEXL+vMJ
	kgH1SMzmv+4H5kZI+suwVzxd+lRGSqvYitWt5xfDpycVDKq8KO6dc2faZvsU7yDm3YVQ=
X-Gm-Gg: AZFdTZdHjkrcx0FtwPpwmk5S6D5DIhcymXkDt4DAuBvQ0ulo7Pwj2+xfoUIzUczkx39
	XzvH+P2MznP9TVQdwkuUJoVz8I4OHiXM4lspIEofJM6ZUiFjRvVs6snpNF3viPE9d4SplYzu2HD
	Run9xjqimOpywPesoIHYaWT8vEnyFHfGxKitHJPHHgmVbfN5WjrbocgMjD1iZSD7pQdsUsCSrwx
	lLd3CIFnNQJ+dsb/F1JSvmL1sr5cV2Rz6fprXAYj99wmTmc+Ua/J9e6mhisS0c0b6nw7Qiixggg
	wxkxdIzilFBYnjvR6WcA7gZl62MgYS3Z6/ooPDZT6uw7vO0OkzDB1sihfcX9koJBbdSftQYNQYo
	V4gBltGvOQUzVmWv3RcVEsrXIwtXe/dnlZPw0rFBCcd4WTpg9gVlyJM6MieHyNRZXYtekgy0t32
	lfquPGdg==
X-Received: by 2002:a17:903:1b6f:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f42c3ebbafmr61969765ad.19.1796902478781;
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
X-Received: by 2002:a17:903:1b6f:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f42c3ebbafmr61969535ad.19.1796902478299;
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 2/4] dt-bindings: arm: mpam-msc: Add arm,mpam-fb property
Date: Thu, 10 Dec 2026 19:34:17 +0800
Message-ID: <20261210113420.128-3-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a8e4f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=xHqfYA4cmVth5nbKHggA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: 24ybaQDzl8RAIzx58JGbk8sBfgbO5HyO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX5or0L/JV2yej
 YX/OB6VjJJeNWHKR/0a8XUJce46uAHQoSTOKO4mmkoDhb/ie87LxiTu06UqDrfPsnsRWLYpvht9
 pWYthVsYySpIObw7SBY9XZvXfOmNakUdYOGwcoPAToC8+IXwj43/0PyWFwGnFmRMhtnzxIDbRU5
 dPc4Mn1XitOJUc+6ufOLQoZg9h0XR4XM71lCsh6328JNsarpg4rbkPC3d5Jy6h1MkHkm18rdQk5
 RIaTSYF19S8AcjI4c9/orViHoFW3I7QzLv8gYPrRtaNCcoyJRQYq7S+3PrfjDtvZCdSI7ntjskq
 qAQ457P2EC9j1yL0kwk/6Vm1W84+zzfW25+rJB+TdNWG67UbMnUXpSAN3hcfeFHUtcsys2KoUlJ
 D4TEv/OKVUjSck4I6TPfkf8dX/DDjzowXTmC7eGUpL04yVYq/jZLxqUTe0pu7feU7ljLYU0cr5n
 9Px2dtoH+AW5NphJyaQ==
X-Proofpoint-GUID: 24ybaQDzl8RAIzx58JGbk8sBfgbO5HyO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX/dTrj89K9ID1
 CuUNLz97ztaoT+I5U0Lc11qYtBSoIrUPT/y3RBJx/O3AIMQjqmIuXYjx/hwPSM3LDYxCtAb54/m
 vZJXRWJQd3RXycqHlnC1w+qiNON0W9k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

Add the 'arm,mpam-fb' property to describe an MSC whose registers are
accessed through the SCMI MPAM protocol. The property contains a phandle
to the SCMI MPAM protocol node and the MSC identifier used by firmware.

Allow MPAM MSC nodes to use 'arm,mpam-fb' in place of 'reg', and add an
example for a firmware-backed MSC.

Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/arm,mpam-msc.yaml | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
index b52599b47a1c..78ce166f6692 100644
--- a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
+++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
@@ -27,11 +27,28 @@ properties:
     description: A memory region containing registers as defined in the MPAM
       specification.
 
+  arm,mpam-fb:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to the SCMI MPAM protocol node
+          - description: MSC identifier used by the firmware
+    description:
+      The MSC registers are not memory mapped, but are accessed through
+      firmware using the MPAM Firmware-backed (Fb) profile over SCMI. For more
+      information, see the Arm MPAM-Fb specification (DEN0144).
+
   arm,not-ready-us:
     description: The maximum time in microseconds for monitoring data to be
       accurate after a settings change. For more information, see the
       Not-Ready (NRDY) bit description in the MPAM specification.
 
+oneOf:
+  - required:
+      - reg
+  - required:
+      - arm,mpam-fb
+
 additionalProperties: false
 
 examples:
@@ -59,4 +76,17 @@ examples:
         arm,not-ready-us = <10>;
     };
 
+    L2: cache-controller {
+        compatible = "foo,a-l2-cache", "cache";
+        cache-level = <2>;
+        cache-unified;
+
+        msc {
+            compatible = "arm,mpam-msc";
+            arm,mpam-fb = <&scmi_mpam 0>;
+            arm,not-ready-us = <100>;
+            /* CPU affinity implied by parent cache node  */
+        };
+    };
+
 ...
-- 
2.43.0

