Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305256;
	b=HZN/P+7TxHcLvt9sfEGVTBFuFXWpijSTBK/5QXKb81NTFtal522Uxi1B5LzmGf7mDFpn
	 mqxGjI2XTj+MOHM7k9wMkRHx5bRZ3GosrqtrJ+N/czwioZ9eryJOiBD/3nd3RUb/Qqp4E
	 C8mPB+95WNDQfOlhND6mNdQM2mRKqzC0yETLbjO9Wu2524fbrcps6SaFnJFzp44VGdFf+
	 LxRmqBnZKspcq8ZI4c/yqElILAkIGcKw6dXkbkETCYAw41kEJrZn/dBRmLdyHod4V8WKI
	 4RdVevWhg52uAaGCEEAdIAeinYqWm19bGTSRMS5aMFkn8fuyy2yQUK8/wR6iPUcl06w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 User-Agent;
	bh=EPISRN0mCg2Uyju3UYymFOuyqow9uhIsPuPwxk079k8=;
	b=V6j/h34XqqOkaqlNJjEYyVAiHXPDFQdPZ65Z0/m01TL05mTfOFZqo5YnQYlKnuND/2so
	 1BT19XAWAohjnDUX4KInTEhmFng6sjQsMPfzZ9M7DUKqeIv1jIxNTW90aG24Q67NbSeea
	 yP+UezqDDkhwqlbfE1BZSO1xeygUBMRafzEpH8zrTtCmGCbTAG6bUUDHnK3eeQtXS9r2C
	 sDLHdYRkK0XNfDj6pfac2amJ/e51pFMxjBvpoHopng0DHGTF3skVsHVJTx/SsZ2Z97OMQ
	 kMwkBJbfTiV/Ah3kAGB9qPr5gNcyvghS/h5PuJF6KuHwpuxgJxtUeQaj3rRM9Em2Bdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VifecRw5;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1EB606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VifecRw5
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so30073505e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798305254; x=1798910054; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPISRN0mCg2Uyju3UYymFOuyqow9uhIsPuPwxk079k8=;
        b=VifecRw5sIBMhPHTjfhTNB2BDdbMi+HHGpW5knKXn2GCvt1aBtW7cqNLxgkFVQSMmz
         yjdGk1+09fj/BXqK2w4kIf7vSu9dMxOwjiO3JPgbBBWEIxTOjRHZxrs1CeVeyMeBudyh
         9Kf3Fq1c9EmGIDXWbnBiV0XvzhvAs7mr5Z9sk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305254; x=1798910054;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EPISRN0mCg2Uyju3UYymFOuyqow9uhIsPuPwxk079k8=;
        b=mXZraq/hSbYtnqqaX8mCfcbgDYUhkakb+C3isTvRO2VuDPg6rved2CoDznwuytVX7R
         ViNYMGy+3Mfh/4C5bwRShBNG3vT4IfrRKRfDkqWP9IvbJYnyK1eGdo7s1H2Nv9v5AMBs
         T7NSlV5vQHiek19hGUyzGyTyax2pSoSA7u8WOKT44Wi47Z0wgSSqAOLOVi+8qyj2Vtdo
         oGcvJ/SmKmSn1KYi7Fjrc5gweyggnxz2MRqPfFuJ/9B4IxWQPBoJjyd1UC23IY+r61hj
         0oSHqCmvsIKwWDr64nS/Q7JvnvVgzWDNuAMPgewY22z458A2ySYmUjIpa5UyQKp3Rczf
         IggQ==
X-Gm-Message-State: AB4q+uHZshmR/8oxP7W4Y8jxINYb40hpIz4HKcJjzRoQUHKxma0PjONo
	QLthmUIoRc78P2eIAh1z7RVcWdOrPRtRE0vmqjf7E3Ot0YeUxLAFBys4n5e+qmngF3E=
X-Gm-Gg: AZFdTZebvmJpmOOIZmPApZ/eGJ7QOz7C/k3L08/Dc3YV3pUQmw6YNnIqQ1n1852ef3T
	KNMXvLonYwD+vj/atZ/WBHfCnmSzGCK93gr0043BITY3mxYC6vg5KRpl6Xtp22AcSbCQhmZqD8A
	bFj8jY6baPOzLicMPyZLMvZD4Rnf+sl+yG/7iL9NLoXPO1CaiwP/Q6gRUITionJ8wVgYqdZW9C4
	VG5Jjt9yJ6qyFoA6CMLIS3CjOp8YDggO4JXACm5q9tiHOOkXN+XcLvq+X7R6hWCUGpCCqBfh3yR
	iWtwdXZYIIAwGBCmZ+oAlh9I9QfVjG+COHzbRfUGJuoSoZyEsRQ7lwL2vBSUsVkrjfEHWDKcJPe
	xrW9xERUr8I10ON99RzZmEbKNamh6THXY+hWfxv+XtjSSZ2JczdMLqAeIe52J9HdxTD7yANgRjA
	kzfEDH12nHBKsjyTq3rchvP2/CVEFVwHocO9b8jidra+wuyGYjxtkZdKYToiPC2Qb4y3YEK8l1O
	sVWaSgCb8fHICGTUuFtlSqgCEQH1elYQMPqE9xXDVZTJibYAzSIW9/fmebzE7KJs6kdDOc04Nm0
	4oKETl5nti29Im6id3wZoYKHJhbxvzr5rkUMmn+i37tWe+w4GtMP5AV25BVmotZyv5Ecks6IIg3
	kJ2zdhtDOQReRERzIwvDSL2XVyPokjIxh7GApvUV3rkZRPiw9QE9XXMrlbz1AkaQ/xZqhr2y6W+
	2hWd+fLlLQFYdgTNwuj+HwKwmUUvPUieHkaNEJR4+PCnb6Ap/75zLDhpFygbkZvgHmGi3Z/rIsj
	Jnqfhhx
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr261411125e9.13.1798305254050;
        Sat, 26 Dec 2026 09:14:14 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a03::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm179567095e9.0.2026.12.26.09.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:14:13 -0800 (PST)
Date: Sat, 26 Dec 2026 17:14:09 +0000
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, John Hubbard <jhubbard@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	bpf@vger.kernel.org, kernel-team@meta.com
Subject: [PATCH] MAINTAINERS: add FOLL_FORCE keyword to GUP entry
Message-ID: <def34702207068bcd57ae7471aabf135a128ac2a.1798304455.git.chris@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Commit 0efac50f3e2e ("bpf: Add user memory kfuncs") recently added a new
user of FOLL_FORCE without GUP folks copied.

FOLL_FORCE is only meant for ptrace and a few similar core mechanisms,
so new users really want GUP review. Let's add it as a keyword so that
the GUP entry is picked up when a patch touches it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..e107b11f07e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17575,6 +17575,7 @@ F:	mm/gup_test.h
 F:	tools/mm/gup_bench.c
 F:	tools/testing/selftests/mm/gup.c
 F:	tools/testing/selftests/mm/gup_longterm.c
+K:	\bFOLL_FORCE\b
 
 MEMORY MANAGEMENT - KSM (Kernel Samepage Merging)
 M:	David Hildenbrand <david@kernel.org>

base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
-- 
2.98.0

