Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307676;
	b=bjis58zeYhceSW+30nv2/GSgwcPxjcRghn8es/HRkvWcl/g9C0SCvy5Fj5M84V0wbMa/
	 zFVCz8z5HvQIdaKMQZdYQZe+HE1u/QpQaYcj1qVZmq8KS+gc+Idk2GhJbW5jvQ1QTKCqd
	 Fhrlc9bpEkEsnfEX4tPIUiWYig9+WLi8qUU+gA4+QRvKCgLOPUbFeCLBiwFq2W/7+YcEE
	 jwgYS2CGKjQ+6MJV3Xf2Xgls0MfIIQBaEDlLBR5kfnvH+eUy/53ksgX6cFObDVyw2uNli
	 Oq+UuU6MqshFufWaXSIyKTR66CK0LMgWPNqHYCNckoot3/YG09KIFz1Bn8llo2lV1/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=;
	b=j+f8dIW0CuEN7ThXAZJFyiEwvyvH9JTtFTYpuzT2N8jFuHJ1fPhZt9+H3L5+CzVXIlMD
	 gd70QDzHJ5a2goicW4GK7s+nJ5iSMCjXfpw5giyWQ763Y73s6eXwpUaIeAkger48bLHml
	 TrYMWbT/LcQ+wFLgqp75Yb/A7juixia3uk9kikeRSvJXNbpqB6h7lDbMnLI7Exuh8pnZV
	 sID9ELtrtwJjMM/cDb3qpfr+HE+oUvhatPOiLIv1nYmNDzTRNzJ1ca0QoN30ccAWPIEYw
	 2bSlltSVDW90ZxDerNln/H21c0zVRHI7eVtckcR1agDuboMabjyb4EROjE6TJgbbq2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/VTP1rD";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B707606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B707606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/VTP1rD
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38abd922fc3so6376649eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307674; x=1798912474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=;
        b=D/VTP1rDU3TdDr3l+5407v5j+8lNOsuWmym6jUpJv5fTZHzH+cGzzsrsU8hxdF27yR
         MngQFEQvfVV/CCuxkb6IzMOV5D0bUSPxfi0/KEU/Dsc95qXnF0unP2vGsETwB1Eg6eD9
         /ZOpU7G5wVK7UmjU4f5PWrWOJbyxhP41TMfQ+NUMX5QNCpFB0LEE7pbIdAAsXRQw+i9u
         dZL3hcs/WScKeuT26nvnbTdo6Hp1HwsrlrgS6xPoGf/sDQAverPmvvrsKwIdCv8bn1g1
         FBvBLEt+4bjEpIfON965oDgUPfRDkPyw2VnhNlKhbI1lgi7o8+92YQ7tJrDMbGEcwOng
         buhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307674; x=1798912474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=;
        b=zTR6F+mQAcg+dEd9s6h9+bOIxvnOmevFBvJYXjE0XQA07WxQfsN7fyE6M7oGpmR0B5
         pIc3uM9P0xV52fDVmtHHT2NseQTQmhnNN3MpZXl8NIZ4lJAx0SMTMCJJVhG+GCGQbgQw
         +PFxZK5R3UziEI+WeKIcJG3RXgxr6eaqerjOt4ykIqMmyh6leknhGyVj68qF9tfJpBp+
         uGsTbBDPxMFvtzu4SVjMk20dGjiQX4WH+wnJ3VggUU8ArjoTwVHToK8VSm/iBb57m2m0
         ZLUynidsva89S7Wm9NcXzzsUm50U6LvVi607IjI5CrNu+7gD2+mg0HtvShhbiCTUYxrP
         flNg==
X-Forwarded-Encrypted: i=1; AL+hErFhkaxVY0/FO7Xua8FwcQsVdcxiRGGhwic1J/ziUUUKUfHEVpdjifBdIpOw9HBzQr7mmsWqkJ4UB45BF/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHubtj3H0sxsbCHjlfTlHX2OP14AXJsm3LXYsVkyDIyhx8iZrCS
	TKfEVQosGFc1SBT7bo+MTU1SxDqFb4J4aTUrwkp8YjwRpRjlSb5QNayi
X-Gm-Gg: AZFdTZdYLHGZVSXwYGJ/VZykeh85fhMpUs4J/cLL4HPzgWK/ZPkeJjBQFZHpDpfHX6a
	LFKqhfcgqkzeedKkYuW6vajsiUl83biqE8DKKk2ynj/QjAK3pFwe6tHXMdQshXsTd3E3VPWtS1k
	JyXOstv6F9Luq2V2/RBFhivBnuNvDJCQ1BmxVdN+MAIIUoxhzoTExGGTqWE/Y6v2NSkmFgv4eJM
	EZ8UR+yu++uVy+2tKOFLNb50vTRBT9eSyvVeTxH6zaYDvGPweMClI2/Nd6FZ1+ppNGH8h/sfTZ5
	YffF/ZzDkXxerdJJTo7YHzpJzKK/JAWlRfXjleSQmc1P5yBIYoOIqmjhB03V5gNKsO3gD9JLMvO
	aP0l3UZT3j91shUjEOEU7j3vn3J9dMd5hKdgjdTdPi1/af+w25zLbAf608mx3oNWtXBUkIp8iHe
	mLjzAkRQcJVek4E0elBVN8+x8Yrk6YVQDD2A1amMIujaaz1LQroWH7p7WS0cdVgqy8iMrN+XA3N
	2WUeNy7kPfI15fZMpvHbCSD113rZYfNusrhzjtMx0h/f8pGYIrpNjgwUIzw1iC+OCt6Om4FKRko
	5eW2jWoPlRKWa0mGVQjZCW3EdoLuVSHScrt/tKvh9LjjTDzw5h9wlSbWuNXmK6sgbwOTqJz6khA
	uC5cNkzVZ+Rhg9zSWC9NmZJTdgRGsumRxX+YChAH2HVszKUb+
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr22689040eec.18.1798307674388;
        Sat, 26 Dec 2026 09:54:34 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:34 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	maz@kernel.org,
	oupton@kernel.org
Cc: fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	michael.reeves077@gmail.com,
	myrialsarvay@gmail.com,
	yureka@cyberchaos.dev,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH RFT 1/2] arm64: Add CPU part numbers for Apple M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:58 +0530
Message-ID: <d565eddfca839e4859a4af9fa8042a920ba2a2eb.1798307360.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798307360.git.sinha.aryan03@gmail.com>
References: <cover.1798307360.git.sinha.aryan03@gmail.com>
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

Add the part numbers and MIDR definitions of these CPUs, so that the CPU
workarounds can identify them.

The numbers are from cpuid.h of xnu, where M4 Pro is called Brava S, M4
Max is Brava C and M5 is Hidra. m1n1 is also having the same numbers.

Link: https://github.com/apple-oss-distributions/xnu/blob/xnu-12377.121.6/osfmk/arm/cpuid.h
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 arch/arm64/include/asm/cputype.h | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index 0cfa7b640..ce5ea439e 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -164,8 +164,14 @@
 #define APPLE_CPU_PART_M3_EVEREST_MAX	0x049
 #define APPLE_CPU_PART_M4_DONAN_ECORE	0x052
 #define APPLE_CPU_PART_M4_DONAN_PCORE	0x053
+#define APPLE_CPU_PART_M4_PRO_BRAVA_ECORE	0x054
+#define APPLE_CPU_PART_M4_PRO_BRAVA_PCORE	0x055
+#define APPLE_CPU_PART_M4_MAX_BRAVA_ECORE	0x058
+#define APPLE_CPU_PART_M4_MAX_BRAVA_PCORE	0x059
 #define APPLE_CPU_PART_A18_PRO_TAHITI_ECORE	0x060
 #define APPLE_CPU_PART_A18_PRO_TAHITI_PCORE	0x061
+#define APPLE_CPU_PART_M5_HIDRA_ECORE	0x062
+#define APPLE_CPU_PART_M5_HIDRA_PCORE	0x063
 #define APPLE_CPU_PART_M5_PRO_SOTRA_MCORE	0x064
 #define APPLE_CPU_PART_M5_PRO_SOTRA_PCORE	0x065
 
@@ -272,10 +278,20 @@
 #define MIDR_APPLE_M3_EVEREST_MAX MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M3_EVEREST_MAX)
 #define MIDR_APPLE_M4_DONAN_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_DONAN_ECORE)
 #define MIDR_APPLE_M4_DONAN_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_DONAN_PCORE)
+#define MIDR_APPLE_M4_PRO_BRAVA_ECORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_PRO_BRAVA_ECORE)
+#define MIDR_APPLE_M4_PRO_BRAVA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_PRO_BRAVA_PCORE)
+#define MIDR_APPLE_M4_MAX_BRAVA_ECORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_MAX_BRAVA_ECORE)
+#define MIDR_APPLE_M4_MAX_BRAVA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_MAX_BRAVA_PCORE)
 #define MIDR_APPLE_A18_PRO_TAHITI_ECORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_A18_PRO_TAHITI_ECORE)
 #define MIDR_APPLE_A18_PRO_TAHITI_PCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_A18_PRO_TAHITI_PCORE)
+#define MIDR_APPLE_M5_HIDRA_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_HIDRA_ECORE)
+#define MIDR_APPLE_M5_HIDRA_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_HIDRA_PCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_MCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_MCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_PCORE \
-- 
2.46.0

