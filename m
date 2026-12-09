Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778608;
	b=Dq9qKyOsDiPP0qd/LDLK3Pj0xuLj/TMImSKHiS8EKvOvo92L30q8kE+XWZeP+qAr/6Ol
	 GoLFBiTdwUD7QtGjatiQmgIEHaWqMZDW2zAH8hkvzznGjdWWoCqT2LPmpBn934pqRYaK2
	 dUG2N3cFbLw4FqMpK55c/J5yd+1elGgRnqWCHYWzWCLpDobh5zxavOYvYH776XEWv7g4G
	 VjWhU0KFs7/nRzAf4HIQGCvIAoNIKbJlERlWUvy09ycMqY8A5Mn9hRGW32Fs+wq/Cn3xC
	 ukGvLk8BWmPEHaSkBPAn46b33wdwJ+m0k4RxaOgWbUs7onm7OUhm+O+GktfdGbkGZnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
	b=4wshQOu0yB+JhW4XtSr/EXf/vjWJfZco8NdwQga4suZ/Cev58dSmmdkovj287aKY23cW
	 PRMYEILRX1px1X6EgiBt7MXEx39Scp6MivCdKqdvOg+u9A8rQDlQQHyuhW6ZxRCzcopp6
	 4cdhhQJ7GynEtAc8tKVgZTAyKzFd9mr7oKhigbfLwd1dnZaetujsAoL3ScbPMdVHGYAyw
	 zjUY5oRy1mV+M6n9L1CvBMQ96RIINbrSs2ZV6JbQNiQGeAyS1K0N7EY8XKKY0Fi4UW9NO
	 FQE+YJIZYF0rtLhruh1MEeTu80cbpQ338vYl+mAB9dEAe2n/rasu040Yc/sxne8uYBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bKzyLZB8;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E427C606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E427C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bKzyLZB8
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b6fc6923f7so6131397b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778607; x=1797383407; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=bKzyLZB8j7BRrJothn7NWPpZtfzvjtS3sjDdD5AcVTotvAHhJNvzpZtk90/TAIU7vT
         NZiFr9/co1TDHBGBqg6hkYlo/J8vBFHU/n789+bX7+DGit0dq1XbxtDGu97oOJ185Dm/
         XNpzT+EnicP7+r+epPZJ95D8tsHYafSFGCvzg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778607; x=1797383407;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=FBpT1Z0oMKjWZnRGyiscEB0aqQS2wP2FUeb21DELYWG8i/wRbwwHVi0rpzQ/CdyhGv
         vzvzGtjAA6RYHrJoShgJaymt8Rq5GtT4L3WlVhwtu/Op1YMJKhtuazj7ysb4w/Pdjo5I
         JAkeyXwFIOEtFgKQXM5zakxvH8H14lUCwu7SEnJYtq3FkIbhpaUia6oyiyKFwyLAN+kt
         n3LIfvDYvFtWR9ErZ9xl3TzMHMTtSAm79pMDGrYsNk106KL3rYyR7WNddmDlawiWR9ON
         Sxm2Bg2xMjH0tfhStoOJEdsiapPsoHro+IpRnNG4qnaBfpeTsVjdqCuCWkHNlax4Z8VZ
         O9lw==
X-Forwarded-Encrypted: i=1; AL+hErHEslKyj7G17vZZEyUI05oZHwOjWQ5LKo0YaM7qsyTBQohkFAMzw2IQuisrqeXcC1gNhwFnIj+0QPKM4KU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj2NBCHKTjHsgR8yLGRSHarmk7VRB3oTXGi+snNxSJk6WTvALj
	HH11E5S9iSodN9AnaFKvRAoyNU0pNx9PixcLvSp3IoDHEJWWmGRzA0D9UzmBGAuRO6c=
X-Gm-Gg: AZFdTZftl0QIQfktrZ6gf+drmGqjrL8uCaUSxcqB6W1N6EjJUrMRXtFjFF8dbxhcVzX
	4RpY35hbPHKQQ36Ff5Nh1EYjSA5oZjJnLbLQTn4960nEBh0BiGVURsA+96ykyc1wfX4dhvjDvx8
	khuysfB9Wg2ij6tyPD/yrNS1FIchTpZmfhXBMra55n6cTvmZWtria1A4WrRonpq2LVeE1jeo3HT
	LTkzmqq0eowv+mzk06ANKH9enpywhyCXovlBemrdm24SK9zbynVzzHtrIQv3J/LvHMHEC4vNzst
	iXkcpzFaNDlz0/CSpp0mD5Acu7PTrq14bqBGGb6Gmd4tBBfPQKOsZ4CQsF/UxiR0ABc8HM8vtAb
	3SOH5qxxul1hPWPY4rBPM9YtYALyRs08mo7sczg4XFf8NO55GwCh9YWqLohzyvIlOcj6izmZif+
	2FQYYBfL/kdPIFCU5SngEY5xu1/QnSn5MkvTRm42/GMnHdUYW+OgS8EEW1CNz/ZTA624mhy1D8M
	c1yCUYWBg4Rmf1sk5tQJTa8EW5Ex4GaqPCzo8bU5toF48IWUHS4ehfWrXGS1r8l6cXA/VKEGNX0
	6WjlsynlLdAwTVkoEh2i1vOhb++GIaDaK2S36cnUKmDB+0X7Wl6oMhMpxvc/NKrRJTG42ckbPIB
	I7X/YHpwFlQ2lZwviy67nyAK18rJqRoYJar5eEbI6kXAzq3M7OPOSAgrzf9OaAU9blgCk7S3YkU
	zdWQtvYDmsFqI1wkFbeTw9zAbITOQyWUo+ePPP92TN1yz63ZZuVPmk1YZzPMqtL4PVCyCVgNjWi
	SN0DUPQGalbfMEdSKQ=
X-Received: by 2002:a05:690c:6101:b0:8b1:2b0b:eae2 with SMTP id 00721157ae682-8b735b4694cmr4784187b3.43.1796778606905;
        Tue, 08 Dec 2026 17:10:06 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73670192asm3508277b3.42.2026.12.08.17.10.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:06 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:04 -0500
Message-ID: <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

test_kmem_memcg_deletion removes 100 child cgroups and then expects
memory.current of their parent to be within 64 pages per CPU of what
memory.stat adds up to. That allows for the charge that each CPU caches
for one cgroup. But rmdir() doesn't wait for a cgroup to go offline,
which is when the charge cached for it is given back, and the last
children go offline after the test has looked. In a guest with 2 CPUs I
saw this leave more than 128 pages in multiple runs:

    not ok 2 test_kmem_memcg_deletion

With the rest of this series kmem pages no longer use up the charge that
the charge stock holds for a cgroup, so even more of it is still there
when the cgroup is removed. Then it failed quite regularly.

To fix this let's look again for up to 3 seconds before failing.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 tools/testing/selftests/cgroup/test_kmem.c | 44 +++++++++++++---------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_kmem.c b/tools/testing/selftests/cgroup/test_kmem.c
index 30af47ad6979..52ffc617a5a1 100644
--- a/tools/testing/selftests/cgroup/test_kmem.c
+++ b/tools/testing/selftests/cgroup/test_kmem.c
@@ -26,6 +26,8 @@
  */
 #define MAX_VMSTAT_ERROR (sysconf(_SC_PAGESIZE) * MEMCG_CHARGE_BATCH * get_nprocs())
 
+#define OFFLINE_WAIT_RETRIES 30
+
 #define KMEM_DEAD_WAIT_RETRIES        80
 
 static int alloc_dcache(const char *cgroup, void *arg)
@@ -170,6 +172,7 @@ static int test_kmem_memcg_deletion(const char *root)
 	long current, anon, file, kernel, sock, sum;
 	int ret = KSFT_FAIL;
 	char *parent;
+	int i;
 
 	parent = cg_name(root, "kmem_memcg_deletion_test");
 	if (!parent)
@@ -184,26 +187,33 @@ static int test_kmem_memcg_deletion(const char *root)
 	if (cg_run_in_subcgroups(parent, alloc_kmem_smp, NULL, 100))
 		goto cleanup;
 
-	current = cg_read_long(parent, "memory.current");
-	anon = cg_read_key_long(parent, "memory.stat", "anon ");
-	file = cg_read_key_long(parent, "memory.stat", "file ");
-	kernel = cg_read_key_long(parent, "memory.stat", "kernel ");
-	sock = cg_read_key_long(parent, "memory.stat", "sock ");
-	if (current < 0 || anon < 0 || file < 0 || kernel < 0 || sock < 0)
-		goto cleanup;
+	/* rmdir() doesn't immediately put it offline, so retry a bit */
+	for (i = 0; i < OFFLINE_WAIT_RETRIES; i++) {
+		current = cg_read_long(parent, "memory.current");
+		anon = cg_read_key_long(parent, "memory.stat", "anon ");
+		file = cg_read_key_long(parent, "memory.stat", "file ");
+		kernel = cg_read_key_long(parent, "memory.stat", "kernel ");
+		sock = cg_read_key_long(parent, "memory.stat", "sock ");
+		if (current < 0 || anon < 0 || file < 0 || kernel < 0 ||
+		    sock < 0)
+			goto cleanup;
+
+		sum = anon + file + kernel + sock;
+		if (labs(sum - current) < MAX_VMSTAT_ERROR) {
+			ret = KSFT_PASS;
+			goto cleanup;
+		}
 
-	sum = anon + file + kernel + sock;
-	if (labs(sum - current) < MAX_VMSTAT_ERROR) {
-		ret = KSFT_PASS;
-	} else {
-		printf("memory.current = %ld\n", current);
-		printf("anon + file + kernel + sock = %ld\n", sum);
-		printf("anon = %ld\n", anon);
-		printf("file = %ld\n", file);
-		printf("kernel = %ld\n", kernel);
-		printf("sock = %ld\n", sock);
+		usleep(DEFAULT_WAIT_INTERVAL_US);
 	}
 
+	printf("memory.current = %ld\n", current);
+	printf("anon + file + kernel + sock = %ld\n", sum);
+	printf("anon = %ld\n", anon);
+	printf("file = %ld\n", file);
+	printf("kernel = %ld\n", kernel);
+	printf("sock = %ld\n", sock);
+
 cleanup:
 	cg_destroy(parent);
 	free(parent);
-- 
2.56.1

