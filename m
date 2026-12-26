Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307684;
	b=utzOnxoy7v2ivqCxhbr9sRHhkRVgxZvVbrZ2SHylC/4GBdtSdJejsuR6wFKZN9UtpbMh
	 4fI3lNiNcng6BlC5/4FPr02Qsaf4a04YUi+zuSB5p/qOKVGJsoFc5vy9TcMFP+1LlUCEb
	 12TX1RvY8HqyE8Mva4ziljuyuuneh4rPFjInp57ZCxfcXs5Ux6ZTUKE1KNEaIsYfF4nG7
	 +SkpuNuNTyrOrn9/xDI25/VXGMqV+tOVojnpiFwovQbDi5e7FrMcjDBDlEVAPiBAsUy83
	 xH32KZ834eI9ZD5N/cqzK7EEzrr/itik7OsOIfh7cGKwYzMQftYi26Q61nf7gUz3lrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=;
	b=NU7uOu0uljORI1FH1k1hAPdsK/IANA3bCgNfg/0w2L3q/FUyiQdCDNc5awpRO+DDsGum
	 Pm7XXLRfUjHY1zVHWkQKWwn6hF+2S+Kb4tvhrv2tPly2mHEHtw/p6lu0jKu5ujtMdYAcC
	 fORD4d90MXPpjuRrob3vda+SjbQcwGIeUh2gSvT7BHwoaGglHqc61vtjnwwvW1dRsyp6Q
	 arUprsytAKU4QZ3CQmzMpi07D0AEUMw9nq8U3300wMZA+str8v8tVhA4AkY1ZkMGW2CAQ
	 BBVdgNJ8DtbrETa9+wlLc9PLKtNL4F2GyyJAY3jchOH992Zqa00vCH61Sgkod1QMdcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAPFdG09;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF50606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF50606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAPFdG09
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2749119eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307683; x=1798912483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=;
        b=wAPFdG09S6TgBirscMm4Olo+gRozVBTzIoPNMtkXs0aRBtmcUvYcYBtp01fztZB1R5
         JaC3zMJmWoCD/Fo75vzmegyHlNLfmmNWYPKMKD+Ix+qh5cy3jGz+Xttd5fKzop8qK+EX
         rjSDKgnEs/sHjebs2efq0kR9+x669WtyNkcEtwC4g0xI3DtkxPfRk2poiQElVR7kPZg9
         U730uxG8v6o1ZWSTHyzDs+EYiYKhyZsgJs0caQ6naW75d0oMslyimTF7cX8GVP9LarwT
         Xi81FKSDIHgR/cPxAjG8llt7x3W4dCr8e6em/ajib9T9OdEDM/uwQKysN8wnqhY8javb
         Lp/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307683; x=1798912483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=;
        b=WZ0BKYZF+4miQRu9qgQjsWbNulk/BmxkcKnkLJJ+1wjwQ+jUXI1Vsu4A3TnPBust6i
         njd0l2MUQyw+e/PZbFNasq68EDKo8s2duiUfCWLUpqtTstAcbBShA0VxrF5m1NQ5BWoF
         yDBJ/nFMWa/sVvg/yZakrr5opkISGLho/nbmUOuzXs7r6Mer2nlbTYfsYEejb62PKUcV
         VsIoLNs/p7PWwqfKN2jrETg4cAamVKf4MxfZ7CQhrNF27RjPqrrw/Tl7snpxFmKpgHS4
         Fl/hMJDKaKd+k6kmkIkq48AtGYJfD9J3//ZrlhJrZdVi1Qz8ivDiYVk9Sfm86sfwHEdg
         grLg==
X-Forwarded-Encrypted: i=1; AL+hErFZ/1wrUFKDGiunZdzxEsAB0cMYikBr51w3saJoSFdcS3rXPPxfCJM1GQ0WZ2PaNN/FuU3US2HFi/AD8II=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLo4Y1Xeu6nCjGzVUFCKmMMz0Ps96KCix4GQvVTeUHVFuDRLHF
	lB8QDu21aPdbvqgs/LqV93ALLdUtVqTuKUnkA4qy6JhcEu87NpQGwly5
X-Gm-Gg: AZFdTZfn7+LaHGEMGBcOkzsRdEov2oy2UOyqckJFzJxGUsSPsyVzzQ0eT3BRcA0KPTV
	Sws8lsIbUYyNWqh856/9FkJDc9vglnzRUUeClPOqXphw6T0emNNDrE/CQCdWFmP1hK6vB0qewja
	+Sf+EYy14krQjE6lbTveDL5dZSlkkOh/UDpPbENAdE8+5BLDACourUIrNmp18z5pY8nAay5xbCj
	coVluIytwlvalozJekZcrJ9ROJffkxkuwBszvxPFELqHBWO7TZAOVSZXg+CQu9VRDaJ2O5kHD7Q
	sI0FROcssyAF3LKcgz60V5CslcRa+LnmoFNtn3TMcyHjjIh+9jobOMdkptlpzAxFbsL+EUkh+SX
	Y4JGfWAAzOJHRB6j5X5R0oSPuM1wpQ1nIbnwkRqdG0ocAQR1Y0oVXazzKmAtdU0VXf1e59PQk7+
	0ZnnftQrRuEjkP/lkWvInLPcRIYeCQHsx7Q5+GW0PN9bfKhrSfoUUIU90IRLgt0/t9bovdl9bRC
	GuLsoE7KC0IBWIryp5WJF2048AF8FC/6USkKE1sS3ePXFTlrNr4x66GgDzQevudfAGXzjpwcEJZ
	F8tiTWqa1k1HOcd+bRQmB+YwlhY8Ghb1GjCKY7P5UVgv9HeOdXnQd5f0cWS6+WcRE3r+HGBZ06B
	uBVIGfOriFKg9XFTV8obLvfOAiyPfOyhyEzvKNKV2I2c1bVNe
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr16472467eec.5.1798307682885;
        Sat, 26 Dec 2026 09:54:42 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:42 -0800 (PST)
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
Subject: [PATCH RFT 2/2] arm64: Apply Apple Silicon CPU workarounds to M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:59 +0530
Message-ID: <aff8135f718bcc6a27932ce5ecdf94f79d8dea1a.1798307360.git.sinha.aryan03@gmail.com>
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

Device trees of these Macs got merged for 7.5, but the CPUs are missing
in the lists which KVM depends on.

Apple CPUs do not advertise the GICv3 CPU interface in the ID registers,
so without the list entry vgic_ich_vtr() gives 0. KVM then uses only one
list register and traps all the common registers. The broken SEIS
workaround is also not applied, and guests do not get a PMU.

Add them to apple_cpus and has_vgic_v3, same as it is done for the other
Apple CPUs.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 arch/arm64/kernel/cpu_errata.c | 6 ++++++
 arch/arm64/kernel/cpufeature.c | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d7c..c1837dc40 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -325,8 +325,14 @@ static const struct midr_range apple_cpus[] = {
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M3_EVEREST_MAX),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_ECORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_ECORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
 	{},
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 866385b49..acadf08d8 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2213,8 +2213,14 @@ static bool can_trap_icv_dir_el1(const struct arm64_cpu_capabilities *entry,
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M3_EVEREST_MAX),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_ECORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_ECORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
 		{},
-- 
2.46.0

