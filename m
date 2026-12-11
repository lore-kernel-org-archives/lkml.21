Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952274;
	b=ARwnrkqogeCb4ZMJdKa//vJl3ZaVI1BeZFkTdlVdZ+IYlG2bkNVFT4XMypinfBejgt6K
	 54lj0t+vG1446PZxOJFx3kobuvVNTJ734MzwRGyS7sVg9GVGI6UNsSl+s4r2yoG/xek3I
	 fi1mexsluFE2DCKVURn6441aXJKLwvfgDEAdE3vVdbAdals3nCL7/b3E+LdcYS4/qggOP
	 vIJw2duw2IAKXuABF1U+W8u06WGy8xrEI4sF0EMI2OU7OfrZurcPUHSdNI7qU7j351LJW
	 fFbHUC9A02Zjp3PUqLAK0gcAVKV2ZZkor7slOVnM56XVjOfdgbcEEB77yot3X39znvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952274;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6TjXhpwIYFWArmEG97KjuQhtbnUHY+0oxCV33mCpoFo=;
	b=VtskvPnU/OOue5r/kOD9Jhx0hWdm/6qZhSh2mwlndKWfBWgcADK3ggazYfKLFebp/2NW
	 msHqZ7zq9pX8l/bpiKjhgFRHXsTdaw+tSh9hnuo1ml4A6qbUU/4kSGWVuSuXEL8+kIohM
	 4RVYZOCqlcA00B7jtShVVqJ0Ytas65TtH63mmlfIK/clioAy0W346OpoQ8lkm4O1R1YNo
	 47+cHKOMTu4fGQmZ9t/7QLQWB6xo+XikpVZlHPa6VUsVMh4XyKazIyeOpzt7Nn7yOhxn+
	 F47CPw7eIUT73PPF85lOL/qdDG0WGvZxi2It1djGUJHso2u1/LLIInnO4PXq4PaoPNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lFgBa25g;
	arc=none smtp.remote-ip=91.218.175.143
Received: from mta0.migadu.com (out-143.mta0.migadu.com [91.218.175.143])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F96606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F96606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lFgBa25g
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KuoqNquxx4MK3J8AeRxE7swS5d0JxyHG5sqEEI48ZNg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952271; v=1; x=1797557071;
 b=lFgBa25go0B7UobAF4p0lOXfI3w4wM2X8gtI+Txw6WXRa3wz6Zp+3IU+pkEh0T4lUJh+t6+4
 /mcyJ1knaYyLUd+csoOVgnXhKmf22ZB2n3hS2f+6Mte5B7M8IGrUSTYrLqmnzfSeGDh9huEDk8M
 t6+XKPxRXu8vbtJBJXoB8N90=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f5866a1049a8d60b;
	Fri, 11 Dec 2026 01:24:29 +0000
X-Mizu-Trace-ID: f5866a1049a8d60b
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Subject: [PATCH v2 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
Date: Fri, 11 Dec 2026 09:23:58 +0800
Message-Id: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0K6dkxbiAFX3sOwkGEKVdKSTmkkh
 LsL6NLlS/5/bxFMwRKLa7aIQMmy9W4DfcoE9g/XEdh2Y6GlvigtSzA+ANNgInFkwC74aQTCihA
 LU5WGxHYdAxn7PrT3+ss8NU/CuLv2RW85+jAf3aT23S+h5P9EUiChKfK8RV202NDtNQ/WeT6jE
 /W6rh+liURmywAAAA==
X-Change-ID: 20261208-for-selftests-cgroup-ec9ecc4f98fe
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Haifeng Xu <haifeng.xu@shopee.com>
Cc: hongfu.li@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1271;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=KuoqNquxx4MK3J8AeRxE7swS5d0JxyHG5sqEEI48ZNg=;
 b=v1PDKVhhzHLL+9zM4VYIS6uNlaMdAysHAwFUowieGBb0ZHpURb8gI1fQc3T+/Kub7Mj2TqIyy
 LcJ0mQH6qvPAB6J57E22xUiCRtR3QPuWzoUT1WVNeHC7CRew1rPoRJ6
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

This series fixes error-handling bugs in test_memcontrol.c. When a
read or a syscall fails, the error is lost and the test reports a
pass, hangs instead of failing, or fails for the wrong reason. No
test expectation is changed.

Patches:
1/4 keep the 50M charge comparisons signed
2/4 stop sending uninitialized stack memory from tcp_server()
3/4 fail when the initial memory.current read fails
4/4 report failure when socket() fails in tcp_client()

---
Changes in v2:
- Patch 2/4: drop const from the static buffer, which avoids a 1 MiB
  page cache charge to the test memcg on a cold cache.
- Collected Acked-by tags.

---
Hongfu Li (4):
      selftests: cgroup: fix unsigned comparison in the 50M charge checks
      selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
      selftests: cgroup: check the initial memory.current read in tcp_client()
      selftests: cgroup: don't report success when socket() fails in tcp_client()

 tools/testing/selftests/cgroup/test_memcontrol.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)
---
base-commit: 6cce17ffe54a9fdcadbadfd59c00de7ac2cba25d
change-id: 20261208-for-selftests-cgroup-ec9ecc4f98fe

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>

