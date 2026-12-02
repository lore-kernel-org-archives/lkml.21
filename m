Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205297;
	b=TXbGRP0xlUBQ7gyXRDknNxuEPiuD/TK8nfwu2+BIH0pHWx5xxgemJRPKGLhSVuyunHDU
	 p35Xp13HaimOZDm9FY4W0ZbIf9oQ9WNoRtB2HcLhdMQO95nHXBaWVRWGMEq3DYwnBs+xt
	 YFEXObBf9FIgyULlFh7/R1786zYW98HqneORRbgXfpX6P74YU4gMrcl6mWs4P+SwofiOY
	 THjY9MJyYLqBQLb1H0g9CrDDU308A5GiGE4M9PfwJv+rlfTdw1+AMqx8V4vkBkNTCShMt
	 siV98Gdei8KDw5pl+7Y2apQefo0sY39BzBvc6ovEgcNnNVZnlL//Amq7tS50aA0iiYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205297;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e5SSuiJoOdB8hf4HH+0HtwYuui8b626VoJDwCwDttEQ=;
	b=S3r1HoKsrCnY8LkpKTffWisyzakQmYncaJn19Fg/WK8V02EV+Idax9H/DCQp6zlmVrGm
	 PzFXtYdgbumXbmVfiLGry0Ycv3poTTozGeumTSokvDPbT9yGsYcI1qA9OTJClKPYmrCs9
	 V3HsPfxMhtep6ATpjT7z5K+uSpi4tBYc2EXJ83OWr8eYLM8218CaS8muUnJMzCjf50R1Q
	 z58NhCNph0g8v3Ob/m88p3WM8zi/r4XSDDdnRws14UM+nQ6jAFxEssIU1H5PNRaUlM94U
	 bXvwevfnqDXDH/BqvS3xGUcSBezUl96tlKUMUTrfh2rar1t0jz8ohU0LE9j5ZtVQYPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D53C606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D53C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so11757498f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:54:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205295; x=1796810095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e5SSuiJoOdB8hf4HH+0HtwYuui8b626VoJDwCwDttEQ=;
        b=aatI5uWD7zMbfzAM/G3D2fvDQDFQjYnYZmKyPmWrVWeNW5orlwszg7ay1lKSbwdd2E
         5IWqd9FGLcUrytEsfBVKfh/LDLhv+tZEBQOW8Q/lBBo8iLSNlbBrqdXMU3DvN6V9iudh
         Y5rROxRpq3LDA54i4pVFXBD2Q8ufqr3552EOQcZO2bpLD48Iw3f/JEaTD1e+Xm393bfi
         DEUor0kEXV98KhfWAEgn+mvoUvrjrhvW3Lhyou13hz6EwLXjSRxeTCuelwanCTJ6dL5G
         dv9JuLSl6SCXAhcGPN+aLAC0i306SaUm2zuq9DCH/xoIOsvH3QPWYhQvEKG1GvuYeHZ7
         QZsw==
X-Forwarded-Encrypted: i=1; AL+hErHpBQlwfYm1dgJ63DkyIXjsrzhde0pz2M4JtGv5eXtVxtqm1PR+OtY0V3BD1BP79zGWsQcDkWuAhkXfLLo=@vger.kernel.org
X-Gm-Message-State: APuU4Z82GmAlMHX3O9/kS9SDDLxv9fOGBIRxG/Gg94jKcYd/xy7idEmS
	7glAdfHFBobkfnG2WQR7vxCa3mTSZBFPGHdj0kGbSJUZZ1ZN4Pw3+5YY
X-Gm-Gg: AZFdTZdnOjYwVrLfSk79EzH4iHsUx++v6mrEaqQTbFqMr6HHuaN/g9HhoBQ2k2/f5hE
	sD1G7sb3uO7fqBIJKFLossKZIzP6jFcJvV1HPI/JrRvshnfAgqg3F3E5WhEQvQBOfV8JXZr7Os5
	Qet4i+rRPe/iDhz7XfTQ2Ibf2Wswe7R0KKy4usegQbmVaExP0cM4kFIUNxbtH9MI3yeyz2pB/jF
	FM4NAeoQuIeMFAfiAPqkFt+6m/YoT7pXS4JkWvGs3YOgP8s+SEZqIeq8dtKp05VSK/iKR8pFgG9
	XnGFVkqHbY0PsNHDP6Q7YcOWCmO7f4JAMgqPV0DBwZitb5Z/zRCSXpXkSkbYTxOGQ13NpH6D2EN
	2yqovxuRGs35ed6zZ9PpuzyC6sJEtHfG6eqeRMXe1nSfC2LJf9N1xzNu1CL8vkf3IB66K3cBO6p
	+u8EMMiJejaZxb9yztveENFy233SdYfiV5hQ0fWZGwAjok07mnvZLxbWweXw0ziF9VK5S1CyO53
	ClWavVkFaZ8kIY7FQHtUiMIH8XrCDhGLnUDhW8ZditnJeq+e2MMdL6omvqyCVcVFuJb9AVZ+RVz
	+D4UeslzubtSSULLtq1An6dH59oxB6ZF9NBwpg0=
X-Received: by 2002:a05:600c:8287:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bb887e064dmr795143845e9.1.1796205294793;
        Wed, 02 Dec 2026 01:54:54 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:54:54 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>
Subject: [PATCH 0/10] assorted oom fixes
Date: Wed,  2 Dec 2026 10:53:53 +0100
Message-ID: <20261202095450.296675-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Hi David,
these are assorted oom related fixes. There is nothing super critical in
there but the patch1 is using a potential UAF for oom_disabled (v1 only
feature) situations so I've marked it for stable explicitly.
All these are based on Chris Mason's reports so thanks for those!

Patch9 depends on
https://lore.kernel.org/all/20261113-mason-migrate-et-al-fixes-v2-1-50a2ed382b61@kernel.org/
which should be already sitting in the Andrew's queue.

I would still appreciate second pair of eyes on these patches before
merging so please take a look David Rientjes and Ben on those oom
related and I would appreciate Johannes input especially on memcg
specific and the reclaim specific ones.

Thanks a lot!

