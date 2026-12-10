Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902476;
	b=RzYtiUFBslTzH8AeVwbBzjG39dQFP/FNdJPk0/kkuzzA7IGDxwLWNXfNSJFRN+8hmG5F
	 eMNZSRb9GKcR/O55r6e1j5HFqjv55afYLDVIhdb9olHNTuOHbJwl7trwVB/Mz+wRtkqzF
	 OldSiqORuCVfHtMY6e/E1fpnDne3esHSS5IYWOvrlSgodYXkqPFmYDklD+iXqVQOOek9h
	 tDBt8BP/qx6YHNYJu25bHvw2BdZT7x7IKZUmFKgUEtW7pLtJ/+1Oi4yyRyUBq/e2O7p6T
	 aPjQzi4y9mYvIv6qbVECZ3K/G9cw8re8djeqgXBe2Y0AVDPe5GrVoQMU9yoNKSAHyBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=;
	b=O9KZjwPRSPfcFtzvv6CmNdfIKExQv7f5dYx1cViC7R4ThUaJeVrrmaMnMiTiEKcnAlHX
	 xfIUJiwd7HfiDzboH6ilpYhzKdpqOtthy+ebG9gnGOrnxg0pZoj8xWFau7Gn5pg74FiPq
	 AwdEdSQnAPTheQxXnI3PrYRW5HNt3Z1JPdshR8FGZ1OGzr6HeSfC52ib/20+9pQ7Dhcpj
	 xI4HFKYcXUH5nQnDQNlZ4dMGHFpmDccRMahio8rAAdsy6GKCsnaxK/70R5AuiF+xNgKHc
	 J4EmzODthjrK/V0JneH39EzHmA8nEUWSEw3pch6UELoyyweYExzgbJQYYGa2zeRlS/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq757h0Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nwe2n6dx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9D6606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9D6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq757h0Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nwe2n6dx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SC9T3900565
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5PB2a7reMLa
	xMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=; b=pq757h0ZYM6Q+1ek2QCo0W0mCtb
	XJ3ba0RCadMrrmMakO6id0yUWTHcpZ31tjas77G65S/Kqadjbm5kAbbqdi3x7wAN
	1qEWpoELq3STJctxGsBkNYRSsZ80yMw81I+BR5QkKrFUn20vr8tSHKoZh/Dy9qxy
	OoKlKugkO3AT4FW1+uiTGMVHhiGH0/yslSzGNI6D6LjL8uJwpJfESKLtuVXMMoSM
	ZGdynQP2Yb9lNbpv6hwlqf9YHz726OjgwSZOucIWJSReMm123DJ6LLeOfjSmTVpV
	FnIY8C4JNWuOM0ngoSMYx1eKtMSlGMzFqFxf8hyTBEpt8/osltawJihatYQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgw73-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:34 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so27186975ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902474; x=1797507274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=;
        b=Nwe2n6dx6+20T9KiJ4AfJUYq2xDU+2zitZVcDENsmE5ZRNSRYQicaT1luSamA5yqf8
         up8JAt0bu4eS5BmLX+6uKNDygkmgn/RbIZ6zz27FkiPWi+XsMj7R66ybAcoYTUXQiKb5
         i1yuMbwGmsjhFF923mNTZ+g1eb9fHOwyBWETTViSTBebGrGadGgDQkFquTlh+E7cMBkO
         sDnTQmQ28PHAv8zgr+dLs73YkUMQaQEQmoW/eLJq2UKnMih/BtS843UcDhB/v+XVdRlV
         Mh99RjvV+eCLNGMesiGXCZ+zSAAb/bPe3nIBIww3jcSlcefdFrJqR+NYJKPTCs6KzlcV
         4pvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902474; x=1797507274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=;
        b=WBCKccWpKOSFobMFMyjV5upxknx7g9eV1VbnrvQekEOlf5CZpeDv9uMAaM4cZQbd6P
         d4vd6ctnCS2ukjm4BsH8/TUJEY+a/npZmdo9Cg6/HxfCicSOvwDKD6bp7lJEb/UwcWOS
         JoK0EQqeJWRGcIBDB+OLaVDy3vd1P0eO+LXF7fPx+U3XawHq7haRLY5jFoNX6IVaYdu4
         FpVZhm5Tg+R59KpIWnWh5Q3ZSIlsPuTJ265cDF8XyVWYUcGs0sHFdrCoO9Y4zYALpXvb
         G3I8jqSH0GL/kro7DA9dqWQ3FJMDV3zAfxlRXzK9uCdTUWkXDcf+ntogSBgma6T/T0CZ
         3l9w==
X-Forwarded-Encrypted: i=1; AL+hErEMGodQ/TyNcrCKA1yINsJRsxhtjk8CG4e9tjwB56i5DFySQkIvC84BaS95hmTEjSxOVa2+m/vl/llQl3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGHCxbz4Es+IF9xd3hVpbb43beSG8XbnUgAIpAjUeXt+YSRDdC
	8FBxIItmDSy2u6TIP9wG7AgNuFlp0PFjFBUxZ88X8bSb31iQ/ecCmSuq68EKMV8Ql4AdYTnqQby
	2YQHKiw4HfhW2N7bgANM0JtDm0jxbYnDDY67HZrLlmXZpBhS+BZlAAWhJO4CbmJArTjA=
X-Gm-Gg: AZFdTZemjnfDh9oYsiUlyD9idHpcZK4g9FzzYw4vL1vSRDDE20cct+ras4r3PqMhaab
	Wz6rLn6zrz+fsxzPneSxzmF5GejAzokngZAmCr6AeXJy/46O4Zzo5AqoxUZRTiNhGg9NTwFfKqp
	Lly16n0f6zrIsU6NFtq63hRiR+EPGbh6J156G7k1KgffPI5DRY68a0pi7UDcZtbm13zAnDU7xHh
	AZEtDpCDF5tBgGIm4kwNntFEdMl6RAZBAIQZLYBHuLVYWpp123q8pQgkavNl1YoOyWFtP1HnIyS
	dodabRn4WsMptPHQwQI472SrMkhRwcCqtv7VSPe3Mp84KTznv8j8DVy1LG0ugRJfWyqOMY7ly0U
	K5KbtzrCb/H51KV6cFJR9DNAB6uKby1fXKkKJxzwIcdkbxSDZ342EZMx7Yih1SRVLPrg5QXmLQi
	qHgxYZyw==
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr58543755ad.40.1796902473590;
        Thu, 10 Dec 2026 03:34:33 -0800 (PST)
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr58543495ad.40.1796902473095;
        Thu, 10 Dec 2026 03:34:33 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:32 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 1/4] dt-bindings: firmware: arm,scmi: Add MPAM protocol
Date: Thu, 10 Dec 2026 19:34:16 +0800
Message-ID: <20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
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
X-Proofpoint-GUID: E7G1Pys-N8eep-qjTe_jZTjlvFNSRGz7
X-Proofpoint-ORIG-GUID: E7G1Pys-N8eep-qjTe_jZTjlvFNSRGz7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX7TCI2wq9H+gp
 lmHK+mcyAmob8N1YYrLfcPYMP2Rv+QkKhsTMuTBGwgr2Qjf09GLSD/UejX1ZK/bjOEfmuIc2h1X
 o1gVxVOh+/8kA7QpuXTkc7JXp/hW+T4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX1JusHqCpVOdS
 hK1S1Hj5/Fa9LVSO1jWZEdtb2TSfUwB8WQ6xb4u7aCeh0FMHTiz0KFNcxUoACIPYd+Cdt4SbrwX
 E79cSacgdm6NYO70CWTmymuqUSW4X+zmv+r4ljupZM7W2AMIvR8Mpwq360dFfm5B+YRlIy1o5OT
 YP1f26kEipzQrJGAres6YC4BuEmNEFs+GdaY/yIeGRhXlsGREsxlndL2Icj8t/1cxxGIYYphXz7
 5U4CMCTInpuuEKoDNv//jO+rxZhCRAR6toz9gYrpBdRVSxLXlWXYa9usR29Qa6Nx5FZXVdi2x0P
 BDWBo9GSAGmIIKox/3lammZFksu87R35NgsEpDBpC61MvIogaDfMfc4bJ9l4rKd59BN4okZRiQq
 9eNb5TfylMBAg6+BQv/deFVlXLJgB9nBpRCPMWLzsEci8x44enYT89/bDdKaAY6V/57iWk8dWPm
 IPMrfO/mMY2Gavnghqg==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a8e4a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=4hTmCEPo4DQlP6uOs5QA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

The Arm MPAM Firmware-backed (Fb) profile (DEN0144) defines SCMI protocol
0x1a, which lets the OS access the registers of MPAM Memory System
Components (MSC) through firmware, for MSCs that are not directly
accessible from the OS.

Describe the protocol@1a node, so that MSCs can reference the SCMI
instance that implements the protocol.

Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
 .../devicetree/bindings/firmware/arm,scmi.yaml       | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
index 6fc44105f1c3..098ae3f74d3d 100644
--- a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
+++ b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
@@ -324,6 +324,18 @@ properties:
     required:
       - reg
 
+  protocol@1a:
+    $ref: '#/$defs/protocol-node'
+    unevaluatedProperties: false
+    description:
+      MPAM Firmware-backed (MPAM-Fb) protocol, used to access the registers
+      of MPAM MSCs that are not memory mapped. The MSCs reference this node
+      with their 'arm,mpam-fb' property.
+
+    properties:
+      reg:
+        const: 0x1a
+
 unevaluatedProperties: false
 
 $defs:
-- 
2.43.0

