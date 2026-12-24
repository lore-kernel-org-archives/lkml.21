Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108800;
	b=aFNNR0Z7dMrVmi75UGfdNX6o1apv0a9RJMy20izjaixENLlP5tFL6KK2b3NxMqhFl0iC
	 joZgAOY70O6K2MemqMTGY06Q8x/POTp124QRWh1RDUJHNgH/X92D2lkVq4PeIA40n5dgq
	 6L3dakJvUAzWLO9aWHaI14NTjLZ/ahS1CmGY3bXFI155oG9Ur+P2UKsw1H4E2s/SN75a+
	 7IcAl2PviyJVTPOPNAlZ3fE8EkOlWZ20fhI1zYnM6TBa093kzBHQY0X0oXt3IQXhIIcwL
	 i7Vr2/wsydggbSYMJ5X0KvLVv5bOpnI3+H5Gz9Kq2E5RHAUvupMo74n5h93SmKNic/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3hOXdLruWYNXFZL+UBWNLwEsf0bEljr3+8oCXNNFHAk=;
	b=ZisnqFAuUO7q9DCp9G6rk56sWC32XiqHWK9chIV0HSczMSK2+D1SPr9KAA+uf14BQVlq
	 sI31qfvm9eX0DUI2svpddlUPJbGose7sYRVzkIKx5sn5SxYuJGipMoAo9/rb6VbdpeQtT
	 grV6LEmGiG3+I7OWqHzdcWwBNDT3RxZh1/OKr6ahm7GV8WSMFPKbobRufaLoxn0PAhgOi
	 /S3hCpoHDXdojKMwB+eTgBQZpT6YPqL781UYJaYtvdFqx7ffKr6/uxtCOA/V+18+dOe9i
	 YY0E6ly4Oi++DHgBu3wNav7lcgVGZOXSmLXMZ3JNcTXkKMPabFCG3IllQkyxWjheBDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjs9REkz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EaTB4d1G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4C5606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A4C5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjs9REkz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EaTB4d1G
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93nvt2756762
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:39:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3hOXdLruWYNXFZL+UBWNLw
	Esf0bEljr3+8oCXNNFHAk=; b=mjs9REkzMCpK+Ozh7OAsibbSO1pe6R/rUPsrUm
	CQpkzNwsYbXjd0nWKKGs3kd7THjV2wL2xhEPehhOY2pTtHMkMlAEnoQuP6zTf0Gk
	UTwIEJ2I7LReRB6B30rZ7aZAHcSzHO++3yZCwIGS5Dzuqg1jssRIGNJRQOnySbGr
	3ke7jeCTmvIZMCXSQIzOC6PdkSRegfV6xXGTRzIYFs2Kudvxs9aqmSWOYyfQsb/M
	IyNnF9K5+UrHWG6DS3cUzLDGY83+HP1UMwc9EAH2WJk96TXZYJsb0YBZPOk2ATDV
	DYldynUjQXjGojf5JSzeibiLy/HdeEA7ZAv3txAzMPPMealQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw725ky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:39:59 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so39941095ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798108798; x=1798713598; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3hOXdLruWYNXFZL+UBWNLwEsf0bEljr3+8oCXNNFHAk=;
        b=EaTB4d1GKHrhzwt+aduWiPZiUrfZOLiKYjkaDUaI4XDx5quYIndl295wwXUFidUc6y
         TxxWdQyB9USZ3wl0w7LeN1bUliCu+ZKVquz3tCprsf8ho51KCucJQaOFn0R596Q97m18
         e1dTKeaw2DI7SP+TvKM55wzrcEw8KYzPqC0I9Pk9kVwz16qKp7O4w/Tn61hjPblzNOIe
         EdzO6fEsk9sm49+ZDdCPWZH4GSX8U1eSCda0H2QzOhUqgy0U+QtMHIBRz38gYmDZ55lo
         V0nb3TDNmfBPodxgDeHxNvoatNXxiwLKODEre+EfCHqUKoKiN0FI96iTag2uVQvZqs6g
         mgdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108798; x=1798713598;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3hOXdLruWYNXFZL+UBWNLwEsf0bEljr3+8oCXNNFHAk=;
        b=2j8OQxcZLILClqwdTfmJ3q7wuCUZ60I0paQhOwtKcPQCWE/0tttA0UQZNuOi9p3zT/
         KsXlzPyQTusgqyWjNChv1bsobZPVrkkNkENwitVaDflYYwfU/Kur4cqsmKtOXbzGEgS9
         TaIk5vBRbntFNfyAXi6q2gmwczckjaZz0RWlbe4be6Xc30+9RXXj5xVJM6b1p09QD/fx
         vfXD7U0lOADZks4G+VXaYkxkXVWryMW2ixvf31UJNc1YU5xu2R+VLDksjCBzHD+NgnoR
         8Mg1pm1N4FOLuvcB1oXZPDzyWWymbaONyijzNj89EqURz2DWaRO6haCpwbLun5QGfeRF
         uviA==
X-Forwarded-Encrypted: i=1; AL+hErGeWHmMI17D/ujcvGW/kNi42hy8vu4h16Po2cupypOwq+OjheNIfGPnTzTr0E3MXPDn19HiILR1yW9C+6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7bAJgcbYKANOrtim/XxtvHPb8uqwkHCQOn+RHa5AsdvKbfPB2
	uRIKwN1t7VHlzyx64tLKVBSCs+pkVaEqbJ7JkKdwDzt4TTBSUOaFvKBCfAYpc5ZuxWrIZgUSmtQ
	iFJ17fEA39D/IlRm4U29e8aGE6A5lSYw4LRGppF79r5Ut8CjCWEEgTEzrq1+wXLakKZI=
X-Gm-Gg: AZFdTZffZ46RoXDHsefQ+yZ/BHO679xGHIPJumOf6HXgoVMcG3QOZ6GZ3KkDEqF8QZ0
	ymXim1QDJNoTtfRNjvKPsat9bFW2Xh0Vm/XnDHkSdNGGof0BRGmEe2QZW0wQzdAcEbPAYKwpPu7
	jbfCbvc7/T5Vwa7JZ4HjRciXlMU5Gh71mmQrdl7xk91LAWuDp6kY28MKXuZdAj8Gfx3cT+mD62O
	lMdoWXIcs7Th0RK+weA4tQfiQlKTdy6VM5uXRVVWE+05KvSzuEeG1+o+VWEcdlhVBQF7PiejjAl
	3Mhk6fxThYvi2Ehf7ty2kzuOAjQDOSNipmF2nJKldEHzoPAq5Cd6L/i3gOJlB1gMzT4XPzq9W7L
	ZKxKsP//9WZVSD/PYRhlK51EutiaNzVdxGHxP+EU+OaJG5sH2KQ9HsP4Rqb67hvDPRbBBKv+5gs
	8P3WFf8TY2KCmpQQ==
X-Received: by 2002:a17:902:d54a:b0:2f6:503f:9141 with SMTP id d9443c01a7336-2f7721486f6mr74300725ad.41.1798108798180;
        Thu, 24 Dec 2026 02:39:58 -0800 (PST)
X-Received: by 2002:a17:902:d54a:b0:2f6:503f:9141 with SMTP id d9443c01a7336-2f7721486f6mr74300525ad.41.1798108797726;
        Thu, 24 Dec 2026 02:39:57 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19e008sm115544605ad.4.2026.12.24.02.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:39:57 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:09:48 +0530
Subject: [PATCH v3] arm64: dts: qcom: shikra: Raise CPU critical trips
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
Message-Id: <20261224-shikra_crit_trip-v3-1-6942a4ad5234@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHP2LGsC/33NSw6CMBCA4auQri1py7OuvIcxpK1FJgrFDjYaw
 t0tLFwRN5P8k8w3M0HrwSI5JjPxNgCCG2Jkh4SYTg03S+EamwgmSiZFTrGDu1eN8TA1k4eRVop
 zrXVZ6oqTeDZ628J7I8+X2B3g5Pxn+xD4uv2DBU45rTJm8rpVUtb25BDT50s9jOv7NA6ymkH8H
 M5EseOI1ZE2F9JomRVsx1mW5Qvl9vJM/wAAAA==
X-Change-ID: 20260924-shikra_crit_trip-7a11bbb66b71
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798108794; l=3010;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=rBE94OThzY78nwvgO3kKfhdoJHgi8pp+64s2k0xHARo=;
 b=x3Ap0I0KgZI+3PYDSHND6OfKXJvR/26ZN0t1Pz75in/D982xlrlGf5/wR+76RtUqq04TEoppI
 udiKzAqT4rACMd4ZWC2d6U340dxBrRzFSW1A7/3HSXY9SvebnVlXnc3
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: sCw21jLS0zlcT4-fTKyWZ77XVXZNG51E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MiBTYWx0ZWRfX41j0T+Quojbl
 9iHG/okvxXKg13pO59tSP3H6M41AsLpnWz9W1xK4W8yFwCtGuzaXWjj9tC/XRx+Ox66uArLV3sG
 Spyg1/h8mfS2VcLIExTWQ0Zk3AUJOQw3UKUylNT025kndwazWlOAV9ayZMPwaM5lPP7cvXhsleD
 tmWWpcRmcxiJj3xgbD24NO8Ri6eoaYqpakgkKXitb3MMnDneE+8oswHcReKRmB/SD8iz52xi+Bb
 GUjFyrBDfMiDu6JkY1dzl7k6ryp78ZNyENF0eB/llu9T0bMl2vYSfsO8uya61d2brWOfgHkxG9H
 JNT210dJaDfUqkiYYSuzFpqIqtGaP+ePrIROBOz0ubYPdF8Zy90V2GNJUe9THcbRuih/TIQkC79
 zTmJDB/8JWWXiGQBajomjPy9Qa+AiQPsA2iF9HrWBtmEDrkAX11mMuBNqd6u8KU6FXTRME2qlpM
 Z0Y90cKfQwris9pKIYQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MiBTYWx0ZWRfX8j0plMdAYiXl
 2NZbA0QP+6vTJrTplqKVjitZnrup8N3X7AQ5yIk8W6sCu7qDklwT4+l/dgVHzS6UJSm/kLY8EOf
 jG34daB+XHmnYjjR22NwmZKNlw2H7sk=
X-Proofpoint-ORIG-GUID: sCw21jLS0zlcT4-fTKyWZ77XVXZNG51E
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cf67f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=rJJ1z-KKLo-_5Ja96uoA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240042

Shikra CPU thermal protection is split across firmware, Linux and
hardware. Firmware owns the CPU and CPUSS mitigation steps at 115 C and
117 C, while hardware shutdown remains the last-resort cutoff at 120 C.

The platform thermal design leaves Linux as the graceful software shutdown
path at 118 C. Keeping the CPU and CPUSS critical trips at 115 C makes
Linux treat the first firmware mitigation point as fatal and can shut the
system down before firmware completes its mitigation sequence.

Move the CPU and CPUSS critical trips to the 118 C Linux shutdown
threshold so firmware mitigation can run first while Linux still shuts
down before the hardware cutoff.

Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
Changes in v3:
- Rework the commit message to describe the firmware, Linux and hardware
  thermal mitigation roles. (Bjorn)
- Link to v2: https://lore.kernel.org/r/20261025-shikra_crit_trip-v2-1-79e429cb9350@oss.qualcomm.com

Changes in v2:
- Move critical support at 118. (Abel)
- Link to v1: https://lore.kernel.org/r/20260924-shikra_crit_trip-v1-1-730c48fa998e@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..959ecee8f8a7 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -4479,7 +4479,7 @@ trip-point0 {
 				};
 
 				cpu00-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4497,7 +4497,7 @@ trip-point0 {
 				};
 
 				cpu01-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4515,7 +4515,7 @@ trip-point0 {
 				};
 
 				cpu10-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4533,7 +4533,7 @@ trip-point0 {
 				};
 
 				cpu11-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4551,7 +4551,7 @@ trip-point0 {
 				};
 
 				cpuss0-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4751,7 +4751,7 @@ trip-point0 {
 				};
 
 				cpu02-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};
@@ -4769,7 +4769,7 @@ trip-point0 {
 				};
 
 				cpuss1-critical {
-					temperature = <115000>;
+					temperature = <118000>;
 					hysteresis = <0>;
 					type = "critical";
 				};

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260924-shikra_crit_trip-7a11bbb66b71

Best regards,
-- 
Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>

