Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670310;
	b=UW8f9W02T/cuyTNuw5zlbirDRy5lmujrf9vOHVyBUhn22cSVR0l5L2RclcJNRSTV1NMQ
	 9KCdHvHuckw/5GCuAneUPdu3M5Bc98tdvrZ5b3B8XzBF4THXcrrAkJTtbUEgKJGlq5oXT
	 b99OTJlEVToqdezTHO03adt2fcWGJyCQUhHHL00NM13snfBHwZGllJ/vcegcTXT7ARrzU
	 vyG6aWjwhhq6hDRs4WiwbELEFqB0DZmzxLsIrGRJZqiXNcf+/Tju41uDZQwcJ3u7cYXV7
	 FHUXz0rdPP4fsYfu7ceFM+iUYacdHjL7cogDrfu37ZKKXd6WpYFaBkxqpUx3hLVuRxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
	b=hX3MF6GnjH+lfM2WFbFgLYHFZanx72iGmPthaUgZqNT0w82f/AywjzN2iUnL/Tu7D3ag
	 6386e5SBHikqHDxWnF1VAOkdrprZboVt1lQDTupL23Vrp2JHRWgpLc2bHZD3tFdeRy7bW
	 PLtPc2O8XdFxe5rm97gqMk+S2vlW4FA9I1WBrCHL6/tcE8PYQri5twQUjyqpszm3pG1ar
	 eqNszOkpecd5IbuIWq/ZJOrgMKYHZDvaSmm2HS1C/tKmJKeNtIdMV1kYi9Qdd2TTIQXCX
	 kqXW3eKw3RyB07sN/Qsi9OWvwtzr4kt9FaVqLpPBu6VaFFqWvWYrIdsqKKOouAKy45g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=G2MmUOQd;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA83606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA83606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=G2MmUOQd
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b502b9b702so36645187b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670309; x=1797275109; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=G2MmUOQdn2Y7VYN4UiFN3VPBVeG/GwSbvhlVa5alFaD1w4oZ1CojHdgt/cUlfSyZl2
         Fm2lIQeZmsrUNHM5qjDQ6FckIPSq9HzYg1NV0xKMXjZxjp5PrKX/fXYOyq9lW+0gTNAy
         j7nYh9qxtNZsQI1Yxy608QWflJkI3KwVk/LmE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670309; x=1797275109;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=M6SlqkPGygklNWVZz4c0FActbpiQUp83rNOpZbmKKouW1WbYfkPwnhsw2madDgh8kp
         pj6Z7cW24gpkdkZTiq0Xdv6LcsgH5XDHNOjXTKc4gJaqkAmYjHK7A7pwY8ZsccvTZ3Ex
         uok4/Y2X7YLpjFmy0zh3HojcQVzKY6R9E0J7zCo8r3QfgcUVXic6iXSp6k52jA3W8M98
         YXKEgn5UU9tj3+frxvgaqUB+GajSS9VqP6UZiti/aYF5BOWdxPtbNTDZRb/QdvMmiifO
         oUlNWPwghtQwUGljbIJDW1ZvcMwNMuBlM1SBwV5lFYNydtuR6mEHkCIjIfnaS+N3qJqA
         pYUA==
X-Forwarded-Encrypted: i=1; AL+hErFmfw+RhAN8Rr77EqIN8hc04NMXR3vpPaLeqvl+SzFR0RHAO6iuCTFoYDCIjFXZ/viV7vI0fMLAV8sCwWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSJ4mtDj6xmrykSbJXv0Grd6AGS81zJFTLlW+cbp1A8uTenctl
	rZW+qnegs1e5gI8jFZW+/3KtkAOSGHslfFwA50+nF7WiBghmszg2hG+HQ71iqTKG5VA=
X-Gm-Gg: AZFdTZcp54+NTvZqWEggUFrtaSQQr/tJwwzz1ON3e9uUsmvyVtMyaTLrEFRNAtVyv7B
	JHygDw51vnbi3Lk9cDMU11kIKPiT4FBFw7N06uxAsSn2a3QyldznJO+vr+Bl6OX7tbDwJgMQidE
	enUQHjXnLULsp26yXxh92lfe1/xVQVIlgiJD2lZsSsd6mlKTUmgnaf21dy/he7BCXSZMRZY9CcQ
	oThrH2uXV/eQ7QOlS4tTXM+R4v2uIrgfwGGmZvyc7rgCOxtCR5bQzsTVynSgoGBP2HfNtvKLmbY
	qtfm947L7IePd1tl1Wo8AbCVLRNktE2DZxMr37aZ/Trnvfcudaki//wqE3i5qfqjOHcwl4I+t/E
	/Arx6vQXssnlqRVMMCHlFd6bna8whfuHGiU40e/twjzqW7XBnP2RUUD8C/B24tFdBtN6b6q6WFE
	ptd3YOpDXVCsf0jO6Oec90vpkcZctWSnwzaUQ5VJQ9wIeiAIVJvEMNhgoevQLSPofmXMImm+oAG
	bBK//+PaSnjq5fG+RBAecahCfhzZ03mYoiRxP7XIP226SpOZRYUXJPp5FPFVENggDWVMqOrGcWK
	H+2MYztn+gImU1fWg9FNTDOQ2yyu7liPxiQzTi1GzgMdozL8wl7GPcBar+q9CsGCuAHkzUpRWcq
	O4BOF0t1skyiCZCxxaUx8ywpuv1fM6mgoBV8C1C42xA3PCsSAJ7zuQv93+jqg+HVtz7yf2T7WZP
	JUD8PvgdCUolg0gwIDWb7sOWVPkNF+DPPKiorsh9Badh64DhKyBrOXuI8jB7ci3V8ESE78XFH9g
	D29pwdxFvNi6ff5RpCbMNg=
X-Received: by 2002:a05:690c:6813:b0:8b4:fae5:191 with SMTP id 00721157ae682-8b660d9e0c5mr37692047b3.56.1796670308616;
        Mon, 07 Dec 2026 11:05:08 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086858dsm49855357b3.7.2026.12.07.11.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:07 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:06 -0800
Message-ID: <aae18b9d1db0033d109b0290386c8d36f18a7e68.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/4] selftests/cgroup: wait for removed cgroups in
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
    kernel-team@meta.com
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

