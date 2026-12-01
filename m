Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152608;
	b=2FhQId+2OXykch/0syZ7pi87tGtobnsTLrujOJA0zNfS/N08IZ9ZFS6/0bi110/mfhjb
	 49zQScp2OF0o9co2FEICG5HvJXrkIE3+2BzFnb+GBuq0B41gr6GJ10S5FyG1gOncEs77K
	 dx6xwqyJmOpYrpwJacO6bmnkydqsWaex1jYjQhx2rf6TTvnXY/1D7BomRK1Y40hQrcHpc
	 Qf5MLQ/9UQTDBMr4FEdR7YNb1Ju5J7ipoyDer//AcIBJ9wfDpzGb+jKDPZQQxLP2u/UkE
	 TPnbmnYdvtHU2J036ARgVZFhnCR84kNi3YYQnX6x3KEtHlkXzBNDQTKRwItQOflCkvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6p82Eq45aBAraJ/oVOisM5DFNHCqZ7wab63z7lnKH8Y=;
	b=MxrwQz8BpD1l2u5L+AISwHt/o+WjJUD37/F/+bhaFbsCPkfZLPT0d6i0lISPFTRvr2mo
	 IIVtbHBrO9Sr5v8OSloGRHkitxlQZXttEkQMGFLy+s+Q6GGKbQi0Gryz1LlfsicyaWNhr
	 Z921qbw1lqFf+MzIYGStJyZNVZ2TME9B/LUQbafm8pgjb93JCmQx2jPAuUl0rWWamz3Ns
	 KcFqha3PtG7kJBXpXupGF9FDny2eKAGGPoh3anBeovLMFS9CWRrOSbercz7EzpX034S1C
	 PY6FtWfiYbo5L7cEZQIm2NApw0IszrQjTKA32Pmp9fpCQ7sFOv6qKj43+37pg74+loQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKI9FWi2;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D656606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D656606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKI9FWi2
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b502b9b702so146098597b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152607; x=1796757407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6p82Eq45aBAraJ/oVOisM5DFNHCqZ7wab63z7lnKH8Y=;
        b=rKI9FWi2kbL0Jlf/GExpvgT5zaKf0A0z0+SCAgGhNccu9ZBBb7CbHwloCxEYoZcrWU
         jH5v8iWAWTIGz9safRi6fXBp24hZkfhsfj6viFV2Xpm1bUcF2Nm/Gpotois4pIIdIjVl
         kqvBlBVS37cRVjulaP+klsjCzUIjRe/pttXOBs2rQdE39BBhMJJIhXKkkCYCFYASl8vG
         h9rhwFi4s80t3EVCtYgIhKwXoYkYfAaNqUAAGUCYVef9qjy9nKoXh+ncGY+ajxwsyYZk
         MoaK7ifslOjkZ95ijsyk78OJ97M+7P3KiFGyav/ddSCbK1aRNAALyJH0KJ3Qk5dOuuxb
         RTeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152607; x=1796757407;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6p82Eq45aBAraJ/oVOisM5DFNHCqZ7wab63z7lnKH8Y=;
        b=egNo5SSqkzXFELRJIqh7PSd1COJ/r8HqalY+0EgPOTATi/2Y9RtfeeYZN1xNQdRRH0
         Z4WObdqv8VdVIFuNDLVr1ZLVqVLqCPslMqoxv+S5n64hD2xm6Fm4rkBJEyi1kBy2V3Hn
         lpiW1vcV7HIjvwP1FTn87QciSU/luSsjdqMWduE5s15HM+fe/CZgXgJrvgnb0kk+eubp
         f71eZp5FJTLvP+BDDu1tLw1P729+0IzPIFpvkkg7BwYo0sDBpvCbUD/i78/b67jI/N91
         Z/38j17gq6mj27y6Y7VSKnlTHBFCBqrAhyDRpqdvQiV/m/hC4xaUW9haaSZQ2r7mPIc7
         a+7w==
X-Forwarded-Encrypted: i=1; AL+hErHZdbizcHsIReWmj0pV6wCqxpM5MM8PrF7QitPc4a0KJDa7CLz3ApRkF7HbFNJykLFritK8BQ1aZ+lHUqA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+v9K+pmka0dkZfAQ38Pcz8uQ79DjWLhrxItKdYnJishsTqWf2B
	7/gE6d/E/shDvRKO53+zFGHsgmpZG4lDTtNnnlO7vymQBt2LAuL9DM4g
X-Gm-Gg: AZFdTZfsdw2Wmq30MSmI6JEPA3tvt8bturKzGkPsSdkS9HbhU5Ofme59YrqRxKoqq8L
	ipYJku0gowfv/ZKVQnk+LKr4kEuGnqDVDeaoUf7i+ZaqaCKOD13sbF+BU5uZJC+IdMoepdr9jO6
	En1PJfIP57Ndza35iLeha78QBE0Ru03aHpGKZ+A/7PP1c1LJsdsBUvL7yH1rmOsec/DPlEhLBzw
	/mVGqpnd0P0EOKfRFYDyy1HJZcjWhEr62gHde0BvKkJ+hzrhMpHLtOSDfWUIeWxq8lF7Tqjk1J5
	jJB+E0NQfoKAPr/B97udrhguLe+JUHk7HpM3S5or9gozfwsCAnw92OsCc3tS5DcE0W2M59yeA+r
	CJDQkrXgUGRF5awH7x9jJwKKTFefghjRVmoC9ClHhmi1vRx5XMalIKYy8sIWLfOCNyMolgG96EU
	6UeB4/qfK+FKJXdqOH1Kt7g2x8WCcbYJXiXXgbortzDg5bEZ/IMKrUx3IN7GcgO07GiyrIjnUxN
	6flTMlFE4rG7++URM9LZoMZBEP0dMe+mJQ+JJJP4PqV1B3aDjdwhTIJK37Z0on0KQ5d1tHrJZqh
	COcIBKAw68ttrZuX4t2HBLTLdGU9CM+B/exLf8rIvFXRCYuX+JFWF/5EjucW7arrED45VyoHnoh
	zMSsgSwBmyfnLkhXbzTv0QsN1Tw==
X-Received: by 2002:a05:690e:4501:20b0:67d:a224:6beb with SMTP id 956f58d0204a3-67df4454dbbmr9381804d50.61.1796152606915;
        Tue, 01 Dec 2026 11:16:46 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a5a201ec4sm185919185a.26.2026.12.01.11.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:46 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v5 0/3] selftests/mm: skip tests when FOLL_FORCE writes are not available
Date: Tue,  1 Dec 2026 22:16:40 +0300
Message-ID: <20261201191644.44219-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A write through /proc/self/mem into a mapping that is not writable needs
FOLL_FORCE, which CONFIG_PROC_MEM_FORCE_PTRACE only grants to a caller that
traces the target.  mkdirty and the ksm PROT_NONE test then fail instead of
skipping on a distribution kernel:

    not ok 1 write() failed
    not ok 5 ptrace write failed

Add a probe that performs the same write on a scratch mapping, and skip the
affected tests when it does not succeed.  mm/config already asks for
CONFIG_PROC_MEM_ALWAYS_FORCE=y for harness runs; this covers binaries run
on kernels built without it.

Tested on x86_64 with a kernel whose .config has
CONFIG_PROC_MEM_FORCE_PTRACE=y, CONFIG_CHECKPOINT_RESTORE=n,
CONFIG_USERFAULTFD=n, CONFIG_KSM=y:

  default boot                        mkdirty pass:3 skip:3
                                      ksm     pass:8 skip:2
  proc_mem.force_override=always      mkdirty pass:5 skip:1
                                      ksm     pass:9 skip:1

Changes in v5 (relative to v3; v4 was retracted):
 - Drop the inconclusive branch; the probe returns a plain bool.
 - Shorten the comment and the commit messages.
 - Skip with "FOLL_FORCE write not available".


Nikolai Dokutovich (3):
  selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
  selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
  selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE

 .../selftests/mm/ksm_functional_tests.c       |  5 ++++
 tools/testing/selftests/mm/mkdirty.c          | 10 +++++++
 tools/testing/selftests/mm/vm_util.c          | 29 +++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h          |  8 +++++
 4 files changed, 52 insertions(+)

-- 
2.43.0

