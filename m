Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668504;
	b=oj/+BTr7mSiOm7q3O2vURsOSUac78YG4g76IuJ0ShUSG1wvwK1+qKmyw2qCzJiR1Ffr0
	 +VROTal+Io8Alvjc2K75BaqTp1Q9eZdzzqs9k44VsS/6o/NfAdkwuoFeAurbgmV6aA1Bg
	 +69gcPaNH/fULnZhJxKmwE4x5IompBzaxof3Bns5glXEj/wn5mE8FwDmgL/c35ii5uLHR
	 p3/l1ZOx+TWESqCpT5fyipCdEH+bc4iMmaQQu34mrUtLNNEoXOs8o03ujvSxbJaboYrLe
	 d6WCDswwxktK+Ms1rOAHLHLgsRFkfNYo89yK+MlejZHxwW12REGw+awpA/qgeSwE0Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tp6StsfPPEgxkEHa04q+U1DPfRi1vi+x8ekKM4mKE8Q=;
	b=3DtFds4tXUSvo8fx9SgeZa9KkGk3LpDJ0BuUQUrP5MrKIiSj28lFO/KtrqiNShaDiMJl
	 vpMron1Uj9i3xbAOnDKVpfz9pBROATgmvb+8IGrv1vl1piSSUOznzyhVvCK30PyZsYZvP
	 1N6Zj4nl7yEX7Ryudf9GCp8CssROVi3+UcGSplf4YYmhRFtWYWSeWH/Z4NXNxWZPj7VWz
	 TjXZ76HxK7fEsos5WLX45G/agKYQXt3aQBIWMnqMOyhhXafm/r/qWP+0qQmST9x5Y2Mfq
	 EeQGmWa5I8Clfc5Yak4casM/pCyGCZcmn8OMmV6oVJMk3ddGO6pgwqXvzkX1uv6ALfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdiCgsky;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDE7606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDE7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdiCgsky
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59daa6f98so323625ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668503; x=1798273303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tp6StsfPPEgxkEHa04q+U1DPfRi1vi+x8ekKM4mKE8Q=;
        b=TdiCgsky6QY0s0RKTvSIzc2odpeweCXnrHCKRfMc4HO3hnRTYF9mg5Hadp9/iW/+va
         xDEUxOUYjkCNPU77YVD2HcWKO+D0kIFA12+dbo2AHR86jckxfn3a/eQZSEJqBzGN58G+
         V2RQlWy12UfWCkRi+NtshmYBVQX4BrkJt2I16xQp4xRYuT20h0jMV8UEJMx94r//wYI/
         M9B+atKEP59XI6lLBhbQwwVELIERc9CSSRCE1K3mfsuDnBja+X3s+5viHsyqpNq3vZ1e
         KPex31YA7MIKcrFdIbjjmEdszq+83uWBq4CrYw73qoSK2s8y+HqIy6MDNd/MJLzt1/ZT
         f94Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668503; x=1798273303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tp6StsfPPEgxkEHa04q+U1DPfRi1vi+x8ekKM4mKE8Q=;
        b=zXbFeTxRG9ieQGJZYLMvTSXNBdHeBiDsgmDir/hUVmdILnfwRWVy9fW2idpDFdYbZX
         44FHsNyNmdV24v5ic4OrPY4PU4sBi/5emH79n1gaRzwx+3E3dvugVDN9QYrYeKmEpvJi
         BNFglQlYse1/MuRH3MsG/ExpoLQuoBbJenR/7q1XCeaaPkN/d0QjlpVWWSAqmu+jtY+s
         GSjqVYCDH398GLL7lHMaA1iiwL2SpRotDvCQWYQKpb1/wKS8ISq5dHT8WiTqLpuN283a
         B3qbondvHha/4HbBxZO+DuXN8xgjJ/R4nEgnw2BgrZLPegiNjxTgudN5AGSofdEdTwcM
         Nvnw==
X-Forwarded-Encrypted: i=1; AL+hErG9n1d9oIFleh7vA9vkkIIq2qCp2RWu77Kp7/7cy7Pr3NFqZvCxDBT1AUvHQINYc+g+KYmCnHfXSCXcVrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT4G8kthCO7VlRhIKkQcc7rjGIC+QYD0srCYHsEn2vToJGBbH2
	9iP46f9Tui6ZmFXvjvGhfEJeim03qLDYc8HzlRqkMZ5n2/Y7EH5yC2Zm
X-Gm-Gg: AZFdTZfkjyGhfmPFce+Z7aTI4Y5yiYrtPdQ40yvsUeqfNO09jMHGk3no0yhuLnH57fB
	kb4Z/+7s577FmnKgUfsuU6KQopYZ7qziYWekXTTJJ2nuPIjl2K1QAEJ6vA2tj1lViWaJpfZkeDH
	oW4INbPZR71C2VDHbLDHYazXno4YKqwZXzeOYpSqv5Cg9WPeLFFeuZrsBHoWjaoJZK+pZpnyl+J
	EjRGOUn8eU58q36Oo7qxlF6C+4CnyIF2vXXtItmOKzSysjIoTbDGnEagsRnhXvRi3RQmCZHFl6I
	upx5V4IBtnX2znDT6XTww72FfmibDaEbr1e34OE7FZM9lIYqwSXMDGQn/e9/H9dDSCxN6hRBIvI
	RQGQ/RJx+nKGRETEdz5wO4p08uqkm/VYJAXVUelcEtTCj/857ZC9Gbp9XciLa6yNM4PxG96e4rU
	GVqk6/TbYKlRcvg9ZoonVoiskpiOYCkadJKrqDgl/nU/uXd3BRk/GRjaYCvjWBxfz7O55TNJUnh
	GYsILVg8yDOtHg1u5VnTkl/oXfADU1T/bDNfly5R+AQxmruqDAKNd2cz0Cztj6FDMVtZNEpn3Ai
	Zyh6ErzvZ5We4UXUogK9L9D5koB5VLJ1tRnoUn08XCSaLAp2wCfOJiRtNvg=
X-Received: by 2002:a17:902:d503:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f590d8ad89mr8452145ad.38.1797668502940;
        Sat, 19 Dec 2026 00:21:42 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm6967465ad.55.2026.12.19.00.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:21:42 -0800 (PST)
From: l1za0.sec@gmail.com
To: srinivas.pandruvada@linux.intel.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: ISST: validate CLOS only when setting association
Date: Sat, 19 Dec 2026 16:21:19 +0800
Message-Id: <20261219082119.729292-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The CLOS field is output for get-association requests. Checking its
incoming value rejects callers that leave the output field uninitialized.
Restrict this validation to set requests.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 124e2dbabe46 ("platform/x86: ISST: Validate logical CPU id and clos id")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
diff --git a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
--- a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
+++ b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
@@ -762,7 +762,7 @@
 		if (copy_from_user(&clos_assoc, ptr, sizeof(clos_assoc)))
 			return -EFAULT;
 
-		if (clos_assoc.clos > SST_MAX_CLOS)
+		if (assoc_cmds.get_set && clos_assoc.clos > SST_MAX_CLOS)
 			return -EINVAL;
 
 		if (clos_assoc.socket_id >= topology_max_packages())

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
