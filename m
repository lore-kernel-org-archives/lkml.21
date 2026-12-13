Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143358;
	b=qcsAyV32Iyf4uxOpEjczxeb0BbWUiD6wvEQXmNAY3JPnHZRXzt5fFfSwl5T2sMoqhPlC
	 saVmCFukMNf15m3TLFJ85y1W53oovyZyPYJW0QxwqaXTZydaRU9BE1BGmSXvozhwOTVrX
	 /Ixeneasvwmbxcg9I07ZHn9hxDT9glOc/cAoB5PB40PKMbjyA3R8MHv/In9ULANrapoBb
	 L4e1S2FrsG4cnL7Rxzyxoz2XO306+7gXrpkKDT1y19565ZFQfTLlVcvscx5Olg1F8H804
	 JUTSxRMRmS7uqP6SXFXUO/tO3e7EctimPUNC7SHjg8EsqikGnooArRH2/aQGpmGQyXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pei9YJJK7UvTlQ8h+7yY5iG2BThg0xMOU7srLvwec5M=;
	b=DvMhlDHZDlp3bYnHlA5Nlj2+w/SpiwHIDq2L5pka1avo30TcK7RotJes6k5XBNImccqu
	 0JJZ079I8APaqs70UHg5AKap1LQkt91TqF59xPXslMaeIOGizsNHComaSC9g1gC/sTEgs
	 4hkMqE2ZzZC/7MctQVdUBv5IZ7LUCDRRNpfOOW/vKYXMM+m0hlkNTT0qDMLmTYcK2+lwi
	 pafomQ4Pg6ghccfpmVEVod0kqS5crcx+svqmDtVtonVKaI0WeYSX31eP9so/BthqPu5Hv
	 GaovRCojpUUcaq9MLeNQ0lHXg2cF/OE9DREo5UqZCR9X+xZZVSfA9/F7NNiEeuGaI2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8aGqP4h;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE81606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE81606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8aGqP4h
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so418754a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143357; x=1797748157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pei9YJJK7UvTlQ8h+7yY5iG2BThg0xMOU7srLvwec5M=;
        b=L8aGqP4hFAFLA+jKiRKRrGo5JVZ08P4lWxI0vYlmOAbZWWsHWqaFMMNYuFaKUFMWPS
         q3RwYNt6rSZxQE7UPDz2zeXT1lHfPADwTd0T+3FaHIZJaXzRfN3GV6f50q70Txqf9ggl
         Z3S5SA1sUoS55ePT23eHmgkq2O0O6SWnrZB0kFcSpzPkNso9Nx8v91pSxaJA4LNNojQG
         q1lS2nUk5MZalD2OeTGRMp6ecw13NGRD4rmNrLA2rsg/pJqc28Ze9iwN20eA1dAN8SF+
         B/xD5i9einJ+XukTXtUuP/q5IEAEp4X7JftKHq3JE2pI7VA6IG46GiWjrL23aHrKsFVM
         qEvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143357; x=1797748157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pei9YJJK7UvTlQ8h+7yY5iG2BThg0xMOU7srLvwec5M=;
        b=WqDDAAYHe4a9xf+Ly6XeHD7MIrbzyyyylS+AHrWPhgqaYDfxgsB0GT6plKsauWDEzY
         ptBvyz+HFKSzT3KwVQ0JgHb8QLkoRFhSdXe+VFbfgv6YO/mgC5Hl1UJ0qStNjAh/XIpn
         /i+0ivPA+drae+UrZdn48vwZZNtazsJqh4B/jJSbsW7Bv2a3HeIM4F7R7jqkpPE5vqhd
         BWjANyP8gXnt+HLQS1pTFvqlH8SxDMyNs18YQ8mfCF0ZBHqL/zrDv2FAKRdQjXo0S93p
         b4/MOYuJZrolnda+RQplI5IrlLrnuHlHvPgzLbJKnPNt1bi+vqXascsrIqYkgsjnwK7K
         xvYw==
X-Forwarded-Encrypted: i=1; AL+hErHvr/HyjDxU1n3uf7sFVLSrJzb8MPSC2EP1po4J2N9t3SMFg91zVnjyFtPwa2dpm2qn5zryyBcVoUZTtOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYDn+PkSgM8Dau30Ob3kF2x0onmD4kUAdK1eqNFKTtrDe1BGAz
	h9Klhs88j1z59KzbLOR7+0MU+xMw/HO+YgD55pNp77vB6n04DOQVlqQm
X-Gm-Gg: AZFdTZfpXtRvBFqU6WZmreckNBfVWaDkk4P9qystKooOkoZcsOi2AQHQYEmZEX9WuZc
	dWAIGBSkcaJwT2VBLV/6rya/JMr5AMUlZziSvXdvAC2hdleswEsaWeielqWHu/lYPzcLJZLZwMn
	S2IyDT/VICQ4VrCM6zGWmDfp4qvlLKk9pNn9RtWLy5DTccz/FXcYI5cWEKFTizuma5fZn+JkyLl
	j8785HIM0CAzkdbrC5pwQmiF0F6YFnqyPPdXhUH5fcGa9pWNVzdKuOgPovNegv0MMgdnA5oAOFw
	y2FBJREMYkNuOR9crG1eLWIfMBoZfrWzQnxoz/QVym2V2/GPk/i2/Gxl5faVDladKeVq78cvgcL
	wZqQbD1p4ppgC1MrwCJaTWkagDOKsD7Im/8i2SMBQHXaQT6HFmMXg1mTh4Ms5u5YB+MQ+MG8Y1B
	LWtjklNzVbduYbKdct36c2fJIBBuq7UhoJScnQrUQ/hTrcVvOSi66UO1MsH5fzFZsZeml+HA/PS
	dvFwCMb+XOOMDoU0TMS8ZKVETUfO24/vbRzvZ1lP8lkXlk/6ywISGbXJCrVW8Z/z8AKacaiXj9J
	RxXydp461h0tbSYTQfe465h8d67l5/bwuk7oTuljDD8=
X-Received: by 2002:a17:90b:1e41:b0:3b8:5f5b:4cf6 with SMTP id 98e67ed59e1d1-3b8e0638508mr2276486a91.19.1797143357429;
        Sat, 12 Dec 2026 22:29:17 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm10741531a91.12.2026.12.12.22.29.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 22:29:16 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/cgroup: Rebuild cgroup_util.o when its header changes
Date: Sun, 13 Dec 2026 14:28:59 +0800
Message-ID: <20261213062859.11815-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The shared cgroup_util.o rule tracks clone3_selftests.h but omits
cgroup_util.h, which cgroup_util.c includes directly. Editing that
header leaves the cgroup and sched_ext selftests using an old object
after an incremental build.

Add cgroup_util.h to the rule's regular prerequisites. After a header
edit, verify that the cgroup build recompiles cgroup_util.o and relinks
test_cpu, and that sched_ext recompiles the shared object. Verify that
a subsequent build with no edits does no work and that the KVM
shared-object target continues to rebuild when the header changes.

OpenAI Codex identified the missing dependency, drafted the fix and
changelog, and ran the build comparisons in an arm64 Linux container.

Fixes: 2c754a84ff16 ("cgroup: selftests: Move cgroup_util into its own library")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 tools/testing/selftests/cgroup/lib/libcgroup.mk | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/cgroup/lib/libcgroup.mk b/tools/testing/selftests/cgroup/lib/libcgroup.mk
index bcf6fe251..34a9619a6 100644
--- a/tools/testing/selftests/cgroup/lib/libcgroup.mk
+++ b/tools/testing/selftests/cgroup/lib/libcgroup.mk
@@ -8,7 +8,8 @@ LIBCGROUP_O_DIRS := $(shell dirname $(LIBCGROUP_O) | uniq)
 
 CFLAGS += -I$(CGROUP_DIR)/lib/include
 
-EXTRA_HDRS := $(selfdir)/clone3/clone3_selftests.h
+EXTRA_HDRS := $(selfdir)/clone3/clone3_selftests.h \
+	      $(CGROUP_DIR)/lib/include/cgroup_util.h
 
 $(LIBCGROUP_O_DIRS):
 	mkdir -p $@

base-commit: bdf68bbd018fd8d9ca507a412ab0a20508eace9a
-- 
2.50.1 (Apple Git-155)

