Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309385;
	b=CBVeYgTqWiWyszK9xQnrVwkyGEWK004dFRIZ7u8nVM8w9bMinWP88+PDlJmsXKhR9EKw
	 +/ukQsey5MNmn681AHMeRGMrRk8ZFE/YA9/E68jmLKSm91fuQztO4tAH7OL2Ks8s4Rm35
	 VIW6rielNkrJ5uQs0dZQSoLYEDHE9qT3QlCe1SwcJ9hvHxb/o+UsGV5woRlTvZe3qUR/H
	 s67AytZnnD+z1lYdSAWh1f5q6DpCzsAVQAlBTU5U6KQzPOH4fO5Qctg5nhUhMMlPBd5wi
	 ZjRhdDejnHfDYP44OBJ0LWRpQB0R7YoeMphPIbnGh4Omjst6HaRxyy/nexPBI6WYEyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=;
	b=uMpBBp/wmfxIfFnk/fcvHyhw7JUcS9EnXGBy/IsvNIEdDluRV9E2ZLZlOCFQX/YAcJ0p
	 CtZkXM2MiRVTmIc3m78mhOCUC13G56nxClp/qjMPn/ZQPyv5+5JQMAf8YNPI+gTlQXWRR
	 /6N7ooIV128xgShCBzRxf974RJejTQrR9rVJlV0BJFpATGAOLmxXYA2x5u3Jj/lYc+k5E
	 7CI4dRSRY1zrQ+KE2dvlWN3Yq6FKe2sRHoD6kL+boXFLLjFgVBvZk6q65wyl/cBFIP4cb
	 TbDIDOF00Mr1wlFL9saK8eFICcA3kg8xjaw/80ggRDoVMAj1lWZlH7md6qSLmYh5dQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKJGzW8E;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF4B606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKJGzW8E
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so9773097eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309383; x=1798914183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=;
        b=PKJGzW8Ejr2vLbdnnQjWj7nOM2fj1iHmdYZeijoKhVBXAWJVk7h7neG0viMla9VU5U
         g3OiXoxamTbuusJ4YBKPP1weyQ+AUmu0InGQF3etQ9CclFMFFEgxCemXo6poCBI82LOL
         LCpLglElk7TrQJvC4blDEJFT7kAFKOKSAjKzvThp+dSNZK1G7MkihMdQjOTBUQg1NXN7
         O4mTqk0eKIORyosXFGDgboYx0NuMpl/Yf29BFL+yxqOiktaGmkyL68ZfRbCx8uk+AwXP
         /bhHkQtnWz9+Yv4QyhgHeVI33Ok+tVdwYfY+PFNwkEjDqYedhXHRvWg7E69WTM3tNhev
         xAAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309383; x=1798914183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=;
        b=MyehTx4ONfz2KxoygzKLw2BsNMbpTDK8RdQRq2jvNGSBxgr42BjyjsaXCnKLT3C/oL
         FdpVPYu/3fx/46jlgn4Ia4kFadsoFsJPYFXtb9RYoo1uu1G5rL0AbMWF5xAlV+7C8p9K
         TbZFwnoPhF1gtso8Mo/riddqTkF9+ZH2YkZkq11vuzcbjopBw23oyecTYGbAhDYCqwRZ
         Up1ePbPkK0HrARoEBtCJaqYC2FcRZUzPrMXBeY4Y9TSD1ILH8yP4jtZpnfn29yKSqrq2
         xGXWerBbP4azlN6X0ygCWdjDlvzGlkPKtTBGgxd6PxaGJ+EF0DVgVXG71q0UdYz6/hoB
         AKqg==
X-Forwarded-Encrypted: i=1; AL+hErHul9ao9Ilg+YaPrxUtD0C0nMFCuergRLMikXX2ghN6w+eEB487eALQHfbB7JUFatYaXs1Yben8jlF2rbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw4GnSTuv/KotMMU4CE+PsibBqf0MPYrJPOPWD9XZrTJtV9qpj
	JbYWlTdFBNDfg4Hvtk7npLLu9BcGw6OXiA9/jLTzaZVYIv3JnkYKf175
X-Gm-Gg: AZFdTZeKajRt0dQu0YkiWbKQVAAvIDZE6TA0bBhDKCFwZiEPnI+XFJTQMQrWXh4AIVR
	E6TVquIAv97fIuDv0bmY8FE3kQpQ6GzGXMCrJrmbv8AhawzP6t8D72Kn/trEoyASE/gN2VlnluR
	4de8T5foJggXPdKxTAiSwOxnL8F2kbUwtcdg5tPl+fFi+SRBij03lBz5ykPCGfY6B4EhpmiIui6
	4YbLivQX0lrftqOnQnt945CXuzxCWbREnMfQfY+UiiSL5SzixvyhOblv3ZKSbPQCuSfIynRN456
	tutE1IR9x4hZQh7PCZghhwvyvd4u6ca+w/75OJUaUJfqWBBi7W25tlwXL400M51ih5ShlSTvpba
	1xbjZDVDc7bEk3EcXBucV/v4h6oH1aDcAcSj/ovbj6eom5Lac82M0T0+JCa/bbpVEmnEEmO8BpX
	epUFpqsvPFYEbPWxXY7FpNV4nc0dRyAlhDyAgtCp1k751MjGVa93ct8bN44RSGxXbYDtNRjupGw
	DK1b0IMetN3AGM52sP4cNilznO69jFkDLI0sKDDpVbZ6QjtUxBHWlPXKIK4z5jAjwIYSx5KrB7J
	EZFxmqU4CTa6ug5PKG0Ep5fxz7QUMyOMoTeVOshnriAoSChyLnc7NcLdcHqjj5qHcT3npTirn0i
	WgvAiL3iFUKC0CWmKVst8KsP4wVofogDCdZa8UfU8qFeTH2d7ZA==
X-Received: by 2002:a05:701a:6999:10b0:1c3:8010:ee2e with SMTP id a92af1059eb24-1c9b5de3a9fmr12376820c88.11.1798309383459;
        Sat, 26 Dec 2026 10:23:03 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm79050730c88.11.2026.12.26.10.22.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 10:23:03 -0800 (PST)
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
Subject: [PATCH RFT] arm64: Add Apple M5 Max and M6 CPU IDs for KVM
Date: Sat, 26 Dec 2026 23:52:23 +0530
Message-ID: <20261226182253.20231-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

M5 Max and M6 (T8152, Komodo) are not in the kernel yet, so KVM
cannot apply the workarounds which it needs on Apple CPUs. These are the
PMUv3 traps, the broken SEIS and the TDIR detection.

Add the part numbers and use them in both the lists, same as it is done
for M5. The M5 Max numbers are from cpuid.h of xnu, where it is called
Sotra C, and the M6 numbers are m6 mini.

Link: https://github.com/apple-oss-distributions/xnu/blob/xnu-12377.121.6/osfmk/arm/cpuid.h
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---

Notes:
    This is on top of my series "arm64: KVM support for Apple M4 Pro, M4 Max
    and M5" [1], as it is touching the same lines.
    
    In that series I left out M5 Max because its device tree is not there. But
    M5 Pro is already in the lists without a device tree, so I am adding M5 Max
    and M6 also in the same way.
    
    I do not have this hardware, so this is NOT tested and it needs a
    Tested-by.
    
    M6 is having three types of cores, but only two part numbers are known. If
    someone has this machine, please check the MIDR of all the cores.
    
    [1] https://lore.kernel.org/r/cover.1798307360.git.sinha.aryan03@gmail.com

 arch/arm64/include/asm/cputype.h | 10 ++++++++++
 arch/arm64/kernel/cpu_errata.c   |  4 ++++
 arch/arm64/kernel/cpufeature.c   |  4 ++++
 3 files changed, 18 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index ce5ea439e..2536f8817 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -174,6 +174,10 @@
 #define APPLE_CPU_PART_M5_HIDRA_PCORE	0x063
 #define APPLE_CPU_PART_M5_PRO_SOTRA_MCORE	0x064
 #define APPLE_CPU_PART_M5_PRO_SOTRA_PCORE	0x065
+#define APPLE_CPU_PART_M5_MAX_SOTRA_MCORE	0x068
+#define APPLE_CPU_PART_M5_MAX_SOTRA_PCORE	0x069
+#define APPLE_CPU_PART_M6_KOMODO_ECORE	0x072
+#define APPLE_CPU_PART_M6_KOMODO_PCORE	0x073
 
 #define AMPERE_CPU_PART_AMPERE1		0xAC3
 #define AMPERE_CPU_PART_AMPERE1A	0xAC4
@@ -296,6 +300,12 @@
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_MCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_PCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_PCORE)
+#define MIDR_APPLE_M5_MAX_SOTRA_MCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_MAX_SOTRA_MCORE)
+#define MIDR_APPLE_M5_MAX_SOTRA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_MAX_SOTRA_PCORE)
+#define MIDR_APPLE_M6_KOMODO_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M6_KOMODO_ECORE)
+#define MIDR_APPLE_M6_KOMODO_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M6_KOMODO_PCORE)
 #define MIDR_AMPERE1 MIDR_CPU_MODEL(ARM_CPU_IMP_AMPERE, AMPERE_CPU_PART_AMPERE1)
 #define MIDR_AMPERE1A MIDR_CPU_MODEL(ARM_CPU_IMP_AMPERE, AMPERE_CPU_PART_AMPERE1A)
 #define MIDR_MICROSOFT_AZURE_COBALT_100 MIDR_CPU_MODEL(ARM_CPU_IMP_MICROSOFT, MICROSOFT_CPU_PART_AZURE_COBALT_100)
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index c1837dc40..924d7b46c 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -335,6 +335,10 @@ static const struct midr_range apple_cpus[] = {
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_MCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_PCORE),
 	{},
 };
 
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index acadf08d8..51a0a4492 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2223,6 +2223,10 @@ static bool can_trap_icv_dir_el1(const struct arm64_cpu_capabilities *entry,
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_MCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_PCORE),
 		{},
 	};
 	struct arm_smccc_res res = {};

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
prerequisite-patch-id: 4c540a39077633f4805a7563adbaf00fd8a30048
prerequisite-patch-id: 3abac7e7a5083363dff0e436f3a304c046f16f2a
-- 
2.46.0

