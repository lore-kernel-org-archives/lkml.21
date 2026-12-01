Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142372;
	b=XEswgccCREoUJgpE9z5MMo/lvsT2kPTsWKAqyoyJV5lmSz0cvw3mT3lBho43wpEdVYas
	 OYDT/9/l9mAf/4tQLd4iW/3gadnHh97kew2OfBv1ErTCz9OhCy8QqsrSKUJ0IbuSPJ8Jh
	 RqnxQImluHUWDClN+hXWX87AZMUNOPgVdf9qsjOcZJIWf3AAUgML7pw4UkOrAlD0MmyBI
	 CcmHeWehCxYE7M5Y0YvadK2DOSjSvZ1KmovKyCgKyyGjcRu/7/di7hnNfvXD8gPpFNv0v
	 mikuzq2kZICrV9F6Pg3SgCrmmyhtFlBcKBnZ4QfS8YuGyUXBXDjFUfz0CnceeE+5ziw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cmToFX8oaRK6ND1aRVMrV17eDBB/EFOvcc0WVIzYibU=;
	b=ed3ml7yIQuZ0RFsx7nnMC0CJF0r/bHll/J9Lob8ibq+XGzL2dkgnn2Kmvg0DHfKXdYNr
	 Ojt8JLaPwLGC7LeyYULpgSHTFKbEO0Kz8X6zRzhQ8UVBfhM563MWnkmLfxNCm8YrvLyJS
	 /vxNWM6zyaZWdgKsOM6JTCFa93hVIxxno1y5E9tyVVZdgmw+MUBmVd2/OE8ztSd9p5pjW
	 +IdMPgEzdHFh+wESHHEIQzza6s7qHQb164qaUvdz91iGfVEX4lM4bJxyjNm+pQMxON7ft
	 fvDaXvSSakHm0Qn9yGVDLNsMAxtEQKC4g32jWpsIPLU3+UHzH9cz5E0/qnXiN4PIiew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TACqG0tt;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B901606A695
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B901606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TACqG0tt
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f269e335eso1365035685a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142370; x=1796747170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cmToFX8oaRK6ND1aRVMrV17eDBB/EFOvcc0WVIzYibU=;
        b=TACqG0ttCK0HMARsZ+4HuugjN/5OK+k6Vqhb7V6VXA2SpnMXZswF730xGUh53XKVtA
         Q6Av6ymQAgo5u97dPqy97BIxVh/O+Jl9gsNbgdpB8DqI3yP9kGlTAkMgyg2/WBVNVU2Z
         NpFALJTF3otKWZu2spCbh+Ah8KKCpuy9nADwuIVGIXkoGOsQwh11NqmB1bcBi8rJx5KI
         xCcboal4Zifh4ezVXE1p96UfrGhJrxuzblaY9zkPi4TmChdlhDOZ9flYfhqr5u6usv53
         1S9+t35NBuNF0yeZg6E/se96Z3c8XtxwTBRvon+lZF11CgGTGpb08ABOksZZ0RV64wcH
         3v3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142370; x=1796747170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cmToFX8oaRK6ND1aRVMrV17eDBB/EFOvcc0WVIzYibU=;
        b=09s5oLZscYeHeaWfTwm0LQvhdBm3yCxIa4ZQwPkeCUpPcYMeQ16bkts+Yw3cxJTiHN
         OB2GNOj2JFW16wYuMlHEybpWn+lGbNpAbVF8SuFg5fzRSUTtOf3tvGNrqE6Fvt1lCWn4
         bApXjpEmYrjAkna5IlmZOF3GnEJo1UibhNqTCWEXe5T0LSkeYWXUYLeZP7GOfbENnVyu
         64Gx1qlIy64X7zdY12Vg+YHrDPMZm/FN71oFwudaObQTiZN0Zj5PFknT+iPtYOTKZNB9
         yPAzpmsBYJVOnEUp6yp/HZTVSoRCXdISbBdGAC8woPtIGE1TQaBjLJNeXEyv3tJZ0RxG
         mgyA==
X-Forwarded-Encrypted: i=1; AL+hErGZ7Q5h0Y8tkIkBIVNJxmuM0t7Daq7tnZS8AM3K+wlBo05dqynI9AHddJcV2QVkCdrVr+3yOuwb9DAUA+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ux9X8l+IVsijzQDMRE/eE7/MQViGmLlOk//nCah2q3hFVlnLA
	+QA8bO6BH2zPA3hi87oRzsHOzoWbbwpMdLucOfzhySLQMypiWNhxcR7P
X-Gm-Gg: AZFdTZfiDrxULXcFq1pfz+5pRSzB9zD3u9WbwwVeREn3eiGOqrFKjLPvdaXin3oDBgP
	jvqj64n7Yt1VZxLjggg4g/1laW9d3W+CetCPo0S/p20bzOa7GwEwMfT8Z/BmJlphOP5BLDieQkw
	JqkhHIOXf9W+IhzfyBk2SRImfYsWjW4l9+TwuWdn7K8zwmTPUVFtygxgRP2S+TmgXMAedUla8cN
	sQxCSuwY2nueAIfkotqbWYvBfeFAJY/BsTF/sq5CJq8yPPiQAAaIN15Lt31TJVNrxcU4VlAXUw0
	vUTahdYzimCHZGOAS1qwIvxtHpkO/4MrrpmQWHA5im+/6clpNUhJHCleCzU5UC6Ye3gLByF9IK9
	k8P+609srOy3PV9wLyC7jsSGJCdGchVdD2XoOvxHO7eYHgvTrDI2ZoHT7zilXIT+NASMWO8J/O0
	A9fozdKoViJhMUNzCtH6Os4WsNmMvSl+xas5qz8qd1o/pkcgkq3cUHwwuksZ2YnKeTlfyfxb7Bn
	ssPXuDJ4apG498cfQoFEC5v4LSymAU7g9uB96BB+kiWdH/Su/0ZgOxHJP7cCD8wMKJQNJtSHu4H
	9tjctZWk2LkD5/SQafPNDWR2DyTZ6FqU4u5glIcKnZK7L/3CIagq3N5WbRhO86PldUG9Xjv6ZV3
	mF3hTuA==
X-Received: by 2002:a05:620a:2b45:b0:949:a7d0:9fbd with SMTP id af79cd13be357-949ba9e2668mr6891012385a.41.1796142369965;
        Tue, 01 Dec 2026 08:26:09 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm2886665785a.22.2026.12.01.08.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:26:09 -0800 (PST)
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
Subject: [PATCH v4 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Tue,  1 Dec 2026 19:25:59 +0300
Message-ID: <20261201162600.42818-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201162600.42818-1-ndokutovich@gmail.com>
References: <20261201162600.42818-1-ndokutovich@gmail.com>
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

mkdirty writes through /proc/self/mem into read-only PTEs and expects the
kernel to force the write.  Under the default CONFIG_PROC_MEM_FORCE_PTRACE
policy that is only allowed when the writing task is tracing the target
task, which is not the case here, so the setup write fails and the test
reports a failure instead of skipping:

    not ok 1 write() failed

Check the permission at the entry of the two ptrace write tests and skip
them when it is denied.  A kernel built with
CONFIG_PROC_MEM_ALWAYS_FORCE or booted with proc_mem.force_override=always
still runs them for real, so a genuine failure is still reported.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

The remaining subtests do not depend on the forced write and keep running.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/mkdirty.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
index 68dd447a5454..1b79657d89da 100644
--- a/tools/testing/selftests/mm/mkdirty.c
+++ b/tools/testing/selftests/mm/mkdirty.c
@@ -91,6 +91,11 @@ static void test_ptrace_write(void)
 
 	ksft_print_msg("[INFO] PTRACE write access\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write got EIO (CONFIG_PROC_MEM_ALWAYS_FORCE)\n");
+		return;
+	}
+
 	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
 	if (mem == MAP_FAILED) {
 		ksft_test_result_fail("mmap() failed\n");
@@ -128,6 +133,11 @@ static void test_ptrace_write_thp(void)
 
 	ksft_print_msg("[INFO] PTRACE write access to THP\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write got EIO (CONFIG_PROC_MEM_ALWAYS_FORCE)\n");
+		return;
+	}
+
 	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
 	if (mem == MAP_FAILED)
 		return;
-- 
2.43.0

