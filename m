Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007137;
	b=G97f3ImHzKrFIMXi0mrUT3BgF6nvDT8uVv2BNg7W7IeSyHAHlxkisQLPVFLRzGI1YF+l
	 +JAerlb7qndspWXZUEcI4JVnH1mLm+iscHlC+vukQFzG9dCGfAypY6oBPVrZIViCNmiIU
	 WlWkUMrhCkSVscHX0/iIdCm7Km3Ll3i7DM6kSf0qzTrCC9GnlYPG2NuT0Be4tpunaicCX
	 fofsDf+dg/xSDWVo8UbX9Lc/KWgTLO0Vep3RBZc5eJdIYyRy1Y9C51F13zfJvPgAZpzf5
	 JVM/Ogd2hC+43Ch3Rsh6mvNClGQRInwuQOjPDWrGhqb25S5pM4d6hRo8DQUxKJvgPNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
	b=TZNdty3oUgDd3LvMI4NdJ6YrKX+j+YBVclWNagHiIrL3UDdDbxJ9c2n7Q16V9Vur9WU6
	 dmpiSW5OcGHCbx43er31KI45tzkbi0bj/wm2c8W003n0XYsCItV1cHGTD6zvAORKbuTeg
	 V1N3jlOcM9NnX+1Xs9FGruBqRhgP9Oggc3bnr12qNtGaE20NlfAtLG4otBVTglAKtQK8+
	 mFSf3g7S0OSy21MpOFxJY0NO4yvaS71pKULvjqbSOkgwZO8LYJUZGbiFwdDqHsVq04YIb
	 CZkfePu/0W4h0Je9jenjn/XY8058WivYosBBfzgZVLY0BzO1CMVG9IebIbjPBferAdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=mzEBGgbz;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEE2606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BEE2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=mzEBGgbz
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92110499585so7500646d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007136; x=1797611936; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
        b=mzEBGgbzYK8XgW8q98PA+hofoZYkqi3ZxRxwZpWkTcRKNh5eD2PpVBtCOnzMyxH1dc
         0+Q0IjJh4L7odvVCJPFcAT2OL8IYYhCA7NEyuZtGv1uwTlhJEoacEYffCiN9Q9IepWIv
         oI2oFZE3UpxDzJbHQV0XPg/xjjflPboQ+PHA5MHjpkTtzCg+YnpKG3OrK2EN5E01F55l
         cRHj0oH2iTZ+9xzcjxpc+RPUTNMOMAGth3FCEktVOmGmenwaXloiPJbzEYwv2CuvaU2z
         ZroOup+ZkXSHODiQJy2w1vM+JcEP6tXDOUmfGn3pfMkOnwHYvsNFObmP2K0YjvU8v2oK
         5vOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007136; x=1797611936;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
        b=VNuYJ1U5LXtZzkGqZ8O89INik3XcOJvmnxebCXvXoGWqorKnAxRQPdWptLk5C/JhIh
         EiLDcEWey3+9GHMgbDfftQ5s//6mZSrnysTxidEXzn/WsD4h7y4l8QcJZ5OWGrZn+6V/
         2SHzIbHVIuVqLe6yEjp2pRqsAK5Ta+RPqkdLqLvoxMwQQaVNfQmrCeZMVizoE5qcyRwm
         FvFYgWqI94dAnmy3rmB+VaOidr6EfCHNtmoO/kfPFJTkreHnRLf/33LL5WnJecdpt7d9
         g1WerhzjKUnryN16yhi01dIpkESFDxKIQRmO15vPSW8mGacuTGhdP5tyZfZFORTf96x2
         Gn2w==
X-Forwarded-Encrypted: i=1; AL+hErFIHThECvkFvgfzXi5vT2RF3nk8n6HmPeiGX3DoW/EbVGQtXMQDzW41N/HKLBErlT15g1lUeteFb5Z87Rc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF77L0oouQVOOS8cvqCQ7zNfQ+uRJ1Dmln3JMkMLNA4W7zdA4it
	ailZBG1LaRTKb33NunkIS9REmriIQ9x0bxXYqfinbCGP95Pc7bky7o3GdSa1CoOCfUo=
X-Gm-Gg: AZFdTZc1ZihncGoavDfLSGQIlcRb19EssbPoxUFnKbNhr8YPrc6cdyRdS+bW4gv1n49
	aLPZGaa6KLrXuqaYFKqmRVBjcIgx2wetAdRCIkPwbUE0fWuX5vJlJXmgCXGIN8UnN3rxdUg+D/J
	vF+dMSdG+gX4lX8ujQDPW+VZ2wVjzrBTN/pGReAfIJcAstPqXOdUy6kakhrqvmzw4I8dHRv1aXS
	Vx/8uR5BCK6SS8ij2qQR63B0drNB1bV9qSu3cHXpKsxRGmzgMhbiEDXsO7zLNLynEMXm50+xIqj
	gRxK5jEbXkqim4+1j4DCTuR1Mj74MndMzDNJC4YyHregk3HP2sSFAQkOfGr5P3mk7NLkyd2fb96
	1uckA1OLqdO7C56Dp+8pUJrTQ1TpiKOLu8NEfPuT9Qje4+VyA54jc9IxeEQXwaYy/fLZPgNUDRq
	jlCa3D3sGL6rp5bSWvjtKzWfIIgBu6ka1ZsdKA51OajByM+D87A078J9VR+GpyfjYkSDlLMvkcf
	fG/3KyJ/F3JATldG9NPvCfRnHU7ZpPjEFBtqGFArsiY0qXwEliDVVg2C/2mt183XF7cB34SSlHd
	NQQEPDW6MN30qvGT/ZiVDK2SV5KLM0+8Z3KcRbCLM7IoPrxpZ2tCcnv6+sEXK0ITRHZul41yJ9O
	0nd5DzBU=
X-Received: by 2002:a05:6214:20c7:b0:919:557c:f0a1 with SMTP id 6a1803df08f44-923e53d9292mr46606676d6.24.1797007136244;
        Fri, 11 Dec 2026 08:38:56 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:55 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Subject: [PATCH 0/6] mm: fix mempolicy bitmap and memory-tier state
 handling
Date: Fri, 11 Dec 2026 11:38:36 -0500
Message-Id: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBSE4VeRszaQBCmmr1JcmDitR7yRo6KI7
 27aLj+Gf04SRIbQMzspYmPhaUwweUahrccPFDfJZLV9GGuMGjDMU8/hUG/eIUr72pWFK5zToFT
 NEb8hRa/qb1l9h7B8b+i6blj/PclzAAAA
X-Change-ID: 20261211-mempolicy-fixes-0ba98494990e
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1136;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=xVvGk1D8Upck0DnQ830LJTmxAlz5UStIPxuPXBYXqj4=;
 b=n7eGU6Z96QfFxzbQTKdfkmMYYyJjSHGTLz0qd0kxy/HlPzxJ5263ew3vHnCth+IOgUNAcH5nU
 lRzwG1RRMa3BhRpd14V1sGOIJRfp5jT24ow8KYhyKufFyWqjROeDeOU
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

Fixes for 5 sashiko-identified bugs in mempolicy and memory-tiers.

New selftest for mempolicy bitmap bounds checking.

All fairly low priority, nothing major here.

---
Gregory Price (Meta) (6):
      mm/mempolicy: respect the size of the last input bitmap word
      mm/mempolicy: preserve the user mask when rebinding preferred policies
      mm/memory-tiers: set the node bit after creating its tier
      mm/mempolicy: check the output bitmap size before rounding
      mm/memory-tiers: mark the access-time mode read
      selftests/mm: cover mempolicy nodemask bounds

 kernel/sched/core.c                       |   2 +-
 mm/memory-tiers.c                         |  10 +--
 mm/mempolicy.c                            |  13 ++--
 tools/testing/selftests/mm/Makefile       |   7 ++
 tools/testing/selftests/mm/mempolicy.c    | 113 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh |   4 ++
 6 files changed, 139 insertions(+), 10 deletions(-)
---
base-commit: 4c0a6ba4032362f1949e83fdf882d2d288379080
change-id: 20261211-mempolicy-fixes-0ba98494990e

Best regards,
-- 
~Gregory

