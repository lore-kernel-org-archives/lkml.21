Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919967;
	b=zxoVNe4we1ES5feGADWQLoYnN2pJ+SeRMCj3lygaDAP1MQJN0udPJ/jPpW2JSJYx1M2u
	 ADbIklMBTxbDVca7mRRO3jBZUWZzQ3GdlXiQREPLSv3Rmf+RoBLoGP9rk7uNzTP5MTxgJ
	 hLP7s8Dwp0dgw2Hmjbvm/xRJcdfCE8FbdRTN3Lgbf9y7dR267ZCdghR+a0vQhB0nASmOm
	 dOIfGaaszBzwz+Yt3pyh+7fsnO8UMulEJLoxm35TZWqAyDg6bdfTaOqBGZIDDnc2DWsop
	 xpnNuBUc76HjLIn4GfXVD+QouiOgYmKiBBih3vg3JI+Edl/NtmoLMV0XPbtfzJXJF3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9rbmVMuhauk6RT7/BuxdWNH6HE9Yom6LLFGVubFIKV0=;
	b=fyVq7q5+ICfsaP7eWHXBVRuGtnrhzqIWMCpPswXF8FRE34Ztb6ImYYmjKh0DeHAUS4Hs
	 0Wr4sRHEMbGKS0JJU1fIjcOLefdadotlZmdpsU6qBASAqnqgFQ7YZZzQEEFm19BjXWtOF
	 05MSDeKmuguOk2avYsLVq6rmfckdJDnyYJy3sKEJOWff8DVM4bn0JGhUxOvNBwCSKw8zN
	 bfD4tCDpezhxFsrhfsgPXGoKUpXP3oOCYHAilErZ/IE6KZdCkbBaUcRq7CH3Z2CKlGq8U
	 7SO/fvV3TU+19wBq6zGC3jGedISrc93qO5QPFiRJ76YwrSeoAEtaNqKjeW9W1d5yvEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vOwt3j96;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C148606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C148606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vOwt3j96
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so764707f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919965; x=1797524765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rbmVMuhauk6RT7/BuxdWNH6HE9Yom6LLFGVubFIKV0=;
        b=vOwt3j96Y8XyPRWQK1rFon6+3pQ0Y6JkGWWQd/C+retgfoRYYYXyGe6/lijgmThLdP
         GfekdEVYZLeX8U+SdTaCS3CKgjjifnShWaJM53IayAXK/TwTBa3UCPItSLMJ2K8SQu78
         jWoxghlkdSRkEqZcieFPMcW9o+IGsLA42Mo04DPys5rEu+B0iTh3bzpZtyU9mUudA1L+
         zI11ElCVke6rEEIAptH/+crb6pIwzQE6nhoeC/o/iaeSgM8u3XORIh3ojbJRmhvokmaQ
         ca4EzidONECCeykWE4wV4vvLMoM/lYpMLVLhR0MXstF89Q58SJMskAO8UX20kBvx7cxG
         oOPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919965; x=1797524765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9rbmVMuhauk6RT7/BuxdWNH6HE9Yom6LLFGVubFIKV0=;
        b=mxXYFswGHhgsXxxmE43K8yq5EAaBnyNGbqsLEY3k8C7hc8WE2SbzXrnKypBUSTJ+/B
         Yr4YktVJCSLWwofkUfjm9KVuHPSbO6wjZGxc55YSt1H/jwRF2cokTPe8Ne4r7AOQT7J2
         h5cR+Es8NKR+4kR8wkr6RTZlmjpSoKRJ5s+HFY6URHyubXVHJY69OES+WqzsOfqIhP5p
         4ldN/OX4IB0p9X/ceGF51dnlbguvSItY+Wimdwo5oEtaf1crqTi+nMs9GDc7UT5pceqk
         7zreKvbPYNAD2QQBqMdPsEUu8SSM1zUWbBu49axNp45t6VLNOJSUTvsukAOLv8UvsRGV
         bx+w==
X-Forwarded-Encrypted: i=1; AL+hErFHPNNVBYzbvEg+824qQ7CiKZ8NpIsNVN9lMfOsWg7NnQpHo9Je/nGAjBWAzKbmT2AcWdn/cE0q29diFHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8Nyvk3SDsg3eEbmkUZLFehZ6L3sp6581Tcr2UKChX/U+2yktx
	R28U6+scsr2pxyZH8GQX8Op/CGix3eRrwqSwRY+aUWhmwUyM28CO6FmN2UGTKI4RmwHKZYtReaM
	kBUpGY1I=
X-Gm-Gg: AZFdTZcCuR9GShsW9cLvwdBWoZJRrIPajkv6t++DsXig4OBcnUABU0otZMFJyncI+zf
	s+/K/urD7Fnhciy3QJipzf5jc4smCjDtN5a9niSJHJjb4US3H1WAoC0vHAVIIVgJaxjYE07AGnD
	SfIhCF2mVcKjUsWS+hkHwi2yNs5qY5zR3Gk/ah9zjry+SAB9mpzX0cC8FE8YScZXC86/LjhVvL3
	ZefCMwcCrBwdgwNwJy5kctjbjho8YVLFkZmIkxpShyb31nMvgizXdwlHrJixJNj8/KC/JOZetnT
	p+v25EYQCHMwCJETrJwNrO+D8LIDBc6cRGKkCD7jXGqIfRmv2LW2O1pvY90cJXBOFRurDp+CeL6
	+4YMIhisqUGiMaJyx4xEfgq9IBBvXdWZqAPbneLfiWHf2tpL6f1et3D2kXRDLOCEXQlvBZXr43a
	eeGzM4wkCP/0FvzY2nJu6ZROXCHqOBQLZXa/bzinExWaHRESEeQBzs+k0dX5T2QSIeeWGCFZ8pO
	1jF2jD3/+7pxgKQ1i0+dR224wksuS6WN5NCiXow6Vsx2uk/BVp4t6mHwBlS444vDw29KYyXC/3j
	dT1rzVywmDwCP1lRXJnm6vkIN6EypuJPzw==
X-Received: by 2002:a05:6000:616:b0:4a8:eed3:760 with SMTP id ffacd0b85a97d-4e18ad14987mr7134573f8f.31.1796919965013;
        Thu, 10 Dec 2026 08:26:05 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:04 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:29 +0000
Subject: [PATCH v2 09/35] perf cs-etm: arm-spe: Use arch timestamp in HW
 tracers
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
Message-Id: <20261210-james-coresight-jit-v2-9-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

To allow the JIT dump records to be correlated with the HW timestamp in
trace, set JITDUMP_USE_ARCH_TIMESTAMP.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c    | 5 +++++
 tools/perf/arch/arm64/util/arm-spe.c | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 84a5d7392a5f..809da6f1a892 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -909,6 +909,11 @@ struct auxtrace_record *cs_etm_record_init(int *err)
 		goto out;
 	}
 
+	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
+		*err = -errno;
+		return NULL;
+	}
+
 	ptr = zalloc(sizeof(struct cs_etm_recording));
 	if (!ptr) {
 		*err = -ENOMEM;
diff --git a/tools/perf/arch/arm64/util/arm-spe.c b/tools/perf/arch/arm64/util/arm-spe.c
index 8d6a2bde2892..53899c7de846 100644
--- a/tools/perf/arch/arm64/util/arm-spe.c
+++ b/tools/perf/arch/arm64/util/arm-spe.c
@@ -521,6 +521,11 @@ struct auxtrace_record *arm_spe_recording_init(int *err,
 		return NULL;
 	}
 
+	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
+		*err = -errno;
+		return NULL;
+	}
+
 	sper = zalloc(sizeof(struct arm_spe_recording));
 	if (!sper) {
 		*err = -ENOMEM;

-- 
2.43.0

