Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808569;
	b=Q7Jik2laJr+FPntkTM6GzXve9ms0gedGXJWhgupsOJxjLzqnl8nSvTA+GebXKwHKlMRz
	 9LI5U/wZY3a2urmCeokAZqKkiH4SqgAQwqy4PDlK7DwjJsLWprRHxo43QBlkmw1Ue8DSt
	 w/aZWdj/PQUkzEp9pjbsLZnanaNGmuTxW2Z173zjlHUM+pxUobH3utyiUn2L2+u1ZQxAV
	 6o32j6O9EHgGF4vfz2Vd1pC2LbA6yI0MjO44hizjH4wszIUP463xnTzStfbeKubWKVWXl
	 zeKCNEknlQf0kkW0FRJQwI0Rr7ACE1CzXbNmsYK8P9M0rtniWqUFenN9fwg79pdpgrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=;
	b=4HqEU1dirmmrDo3HiFufrLxteLuf9hRjkXPpyH/HPFZ8cQ8kwCmgdMNThAjAm0li+yfr
	 6fmP2DSz9t7hiyTeZNUDh/P/CLAXDJ+aMFnpgw4whcvv0LYpiStcg4fKct9jlbjotnSzK
	 oNva3MkDeSnqEAphzbbPNEtN/l+1LXVd64hGiDW80WutrYXG5xAWEsO15fTaOmhcU0C9B
	 Gc60ctd4ebyJg0hpWYUBSwSi1Rl2PKb+53P9oRAxUc4AMjsDbi4/MiB0S+vgTcFSRengN
	 xdAs1Uu76d4L9K1DhiCglNwDww87+15R1Y4+AFg6XYln2qNlvJCMQ4nnUvzWRA9+CWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ofVr/DIL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIsyc16M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886F3606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ofVr/DIL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIsyc16M
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aqAN2697841
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=; b=ofVr/DIL/ZJsA6SD
	Al73dw0T2IJkyD7GbNhRzaP1jr22xbOPrb8CoAQloBPZC0e9oNQNpMuabdcYvlnm
	HCNmPpPcLW+4IdGaYQrj9W/vUvcEF76XgITcV8XdHVXmBa4gTCm45wNNL455wIxD
	ggTFvrHc+Sv+e3tfC5SHmx6Wj5XtUpKLO8L5nloHzpYmUkrx7NSUG9wm1LgS0VK9
	lhZ5d58fCF2HnEoVCxiTHusmdWuJRI+VjosQYqNvOTuiEgax4BncMBDjPDFDl2Qf
	LMIjJT+6GEGvpGgwd6DnMqVs/kNhH/+CzNr3YsTwSC3hiVgA4Jy5bL4HGnemlciG
	5SDU4g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rs0m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:29:27 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0329e57eeso7727195ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808567; x=1797413367; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=;
        b=NIsyc16Mq3uWJJ8tNqL2expN9h6Ff5yjCl6y3t65iLh+bby9scC2vOO2PE+azpm4vF
         dfDlwxXX7mP/fHWTK7lXfXVWjDhTchmpYDLEuzbFY4C9OQpNWwlBw8RWLST/ZlM7zI2z
         3SOhmKrKm46LqdDAxBmtxAubrNfm8MhlP4AAsPUbQHJLD5UNvmQ+v5Z1w5qAqK703bvG
         7ObdJ56TFvzjljBl6PCPQR0pIjpYJmBnhIA2AEKpFtJTisZ8bgSf4pjgc2eV+ElPAhoJ
         t2BW10fTqflaYCbCL+0BFyQqVPUEcTBRhhjdiWuAJVCGCUmoLHyI0RUkeTzwOqesjrdc
         C5hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808567; x=1797413367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=;
        b=NJ5auQ3azAZtz7kZ65TQPwoWEObOMac89iMNCsnnNvMBA19T9kt78zIFXptykSIeD0
         hKr0kzawn4Q48bG1fNaT1ahnhgDA4sx6MClbEOPoeHmDEvEqN9n2Cv5DS/MVC/a1aMQW
         TrEoq5B+cuS4qdaUmgbTOcBc4YQoxemkxt3yPPTBhlR4YesFIFT1F41d2zywE1SRPRyI
         +Fz5IN8tsUjRD2cZ1z9ZIRMbnCAnNogGzK/HHRUOdZF92c6MDhTZtfqAawrh2GjqaiFl
         xLPabPmZay0CzIH3gQe/rwByCDJtfLRFqFa579ak6PeqAcSpSEeUEZcRzmunPHVGZFXV
         xOMg==
X-Forwarded-Encrypted: i=1; AL+hErECtOJDOgx8un25J+kDeKoJtMP1UCI7VhDoYKyG299oGo1NNNI25INh4IzJO321u76/wLD+I0CmJE8LHSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvVHpJHAd97Sz7afeJezXsOPgqKSvfxNidRvZKdE1oiP+UZMA4
	jfRqYMCdrZsd4/LEEdqD1WNlFX637DeO1hLzg4o5R7dht0KNFI6Fw0e+vaM5LQNsBFWuFdX6FLr
	CqnOEYJcN09V5a1AMI1qONUxUbCmUZpZYStUt0dT4cvNhCn8/d6cjwClD9KB0UaJHl8c=
X-Gm-Gg: AZFdTZcLHgL0hJ9Kc0VeZhXmiskm25I+/BUlCDD4LJBIrF1cHAbEYexWWXaw9x1tbHi
	K2eNdAi5zgsh3Vji1zFDRC1zn2JWFCCf/ytUXgMKVrYnVIscg2K3hFuECME9i1UJxyYlub0pGmE
	YJEEPfJeIMZEf8jECwrTXJEaG3/ENAi3d+A9gr3/qY7NRuMzgu115+5rZw1pK3jhw0EHF4dI3oJ
	brAfcfqOTo0RvX+NTdGTN85AO7W96RyEZmVIv88X/xXiiOvuFvz7C0+zelljVmk56r16K/+vBAV
	pqGH3lBaLKXB6AMBWdKWVgfQLrv1XjGIlR4vj3FdC35Z0XT6N2j8ytNq5Xp05Ko9tlKGfMfwVo9
	w5Jiv6u9d7ziLj6DOXoeRGMvWOPcZR9AptdHXv9jCg5F85lpbFFm7OkntoPbOtd1zk+8BaVt0bd
	2nmQE=
X-Received: by 2002:a17:902:d2c1:b0:2f1:639d:99d1 with SMTP id d9443c01a7336-2f42c579cbamr21909425ad.57.1796808566401;
        Wed, 09 Dec 2026 01:29:26 -0800 (PST)
X-Received: by 2002:a17:902:d2c1:b0:2f1:639d:99d1 with SMTP id d9443c01a7336-2f42c579cbamr21909235ad.57.1796808565973;
        Wed, 09 Dec 2026 01:29:25 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:25 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:30 +0530
Subject: [PATCH v4 1/6] dt-bindings: thermal: thermal-zones: add
 hardware-binning trip properties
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
Message-Id: <20261209-thermal_bin-v4-1-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
In-Reply-To: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808552; l=4916;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=MRBVxmyDFMFreujRKraWX3gYc8OOcWZuuejB+X7XRHI=;
 b=wz8Iz3sOuVwWc2+n0jOV39FlC6TMGkSIufxb7Ggykju8kGeV9tV8L6xg54iCVfoZVK/FW4lN3
 ljrChjIorKAAoN3ZfCPKmoJ2QvNR7cIRCvBNY3L/QWHF0a2Xrux6B0D
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: r9Vv5T5BQopxynIpH6a_eXDlMu3tj7cT
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b191f77 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=j3Ouay22MIlEJhTpI7oA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXysEeUv9HBjE6
 +GxAmZpiGqtpytjfdoSpHh+dwoh/xjKDDWFCdoO3S/e8sc2LZV4YhZ/5SOWtX2cJS8uVvxU1mHu
 6I1vqm7p9F2uVZ+vBrbbBZ1NSUlg3Dk=
X-Proofpoint-ORIG-GUID: r9Vv5T5BQopxynIpH6a_eXDlMu3tj7cT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXwdwv8ZoYAlqY
 qyyhyHu7G0hwqfh+5YLpv274N3QZrKfg6cF1P5vOKEMjHBR8vM+PM/BGvjP1sDZ+8IKaJHAl72l
 7AwBD78OWfT7JojPpFYW8MTUoNqp5uiwjx2MEoMuqp+QYlJLwElCMW5QVUG+lx8Tt8ixNALBSWT
 suI4UHFLRu5KXjA9UUEp7eSrywnMUR1X8T2X4pilqXi1gf0q98Kgj761csbDoEd6eluHdqEHqpi
 pAIXHIZtJjHzKYhQfNNTnkc1RO28gyumQ1RB0XGby5QgSOAz8i6P5bddM5/SrCTDBHksqaihzfd
 rZeu+7ejIMZG5GutMvJW897rQ5lmri8lC9rxr/M/5rgtWfri2MijsIZtdWdzy6cc8iUHXsqkWgK
 pZItwoIch0Qzg2zML4TOLLYykakXvjkri9nkRi97RyLFMn2w/5QDBU2+R49jUqxRK/tKLTMaUFe
 GXXkbSwR4S8zzre571A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

Differences in SoC packaging can be used to provide multiple SoC SKUs at
different thermal and performance characteristics. The underlying SoC
remains the same except for how much heat the packaging can dissipate,
thereby influencing the critical trip point at which an SoC SKU needs to
be throttled. This SKU-specific data is typically burned into fuses
during manufacturing and can be read back at runtime.

Add two optional trip-point properties to describe this:

  - 'temperature-bin-millicelsius': per-bin trip temperatures, used
    instead of 'temperature' when the trip depends on the hardware
    revision encoded in fuses.

  - 'thermal-hw-bin': one or more bitmask groups describing the hardware
    revisions for which a trip point is valid, modeled on the
    'opp-supported-hw' property of the OPP framework.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 .../devicetree/bindings/thermal/thermal-zones.yaml | 62 +++++++++++++++++++++-
 1 file changed, 61 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
index 72e419124f98..f98e40a19c56 100644
--- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
+++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
@@ -152,6 +152,60 @@ patternProperties:
                 situation where the trip gets constantly triggered soon after
                 cooling action is removed.
 
+            temperature-bin-millicelsius:
+              minItems: 2
+              maxItems: 32
+              items:
+                minimum: -273000
+                maximum: 200000
+              description: |
+                An array of integers expressing trip temperatures in
+                millicelsius, one entry per hardware bin sub-group defined
+                in the thermal-hw-bin property.  Each value is the trip
+                temperature for the corresponding hardware bin.
+
+                Use this property instead of 'temperature' when the trip
+                temperature depends on the SoC hardware revision as encoded
+                in fuse values.  The platform driver reads the fuse and
+                registers the hardware-version bitfields with the thermal
+                zone; the framework then selects the matching entry.
+
+                Exactly one of 'temperature' or
+                'temperature-bin-millicelsius' must be present in each trip
+                node.
+
+            thermal-hw-bin:
+              $ref: /schemas/types.yaml#/definitions/uint32-matrix
+              minItems: 1
+              maxItems: 32
+              description: |
+                Optional bitmask(s) describing the hardware revisions for
+                which this trip point is valid.
+
+                Uses the same format and semantics as the opp-supported-hw
+                property in the OPP framework.  The platform thermal driver
+                provides N 32-bit values describing the hardware it is
+                running on, in a platform-specific format.
+                Each trip node may provide one or more groups of N 32-bit
+                mask values.
+
+                The total number of 32-bit cells must be a multiple of N.
+                Each contiguous group of N cells forms a sub-group.  A
+                sub-group matches if, for all i in [0 .. N-1], the bitwise
+                AND of the i-th mask and the i-th platform hardware value
+                is non-zero.  The trip point is enabled if any sub-group
+                matches.  If multiple sub-groups match, the first matching
+                sub-group selects the corresponding temperature-bin-millicelsius entry.
+
+                When used together with 'temperature-bin-millicelsius', the number of
+                sub-groups must equal the number of entries in
+                'temperature-bin-millicelsius'.
+
+                If absent, the trip point is valid for all hardware.
+              items:
+                minItems: 1
+                maxItems: 4
+
             type:
               $ref: /schemas/types.yaml#/definitions/string
               enum:
@@ -179,8 +233,14 @@ patternProperties:
                 The active trip type can be used to control other HW to
                 help in cooling e.g. fans can be sped up or slowed down
 
+          oneOf:
+            - required:
+                - temperature
+            - required:
+                - temperature-bin-millicelsius
+          dependentRequired:
+            temperature-bin-millicelsius: [thermal-hw-bin]
           required:
-            - temperature
             - hysteresis
             - type
 

-- 
2.34.1

