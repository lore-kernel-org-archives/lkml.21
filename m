Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797737587;
	b=N5uVzKzlxY0q5g2lEllsIRQ31WXI+cJ9yVWhXXcC19s2LjnZZPqjJyuz7g6FF2KcLnMW
	 4RmN6/w0YYdUHDVcOo01j2yMO5TaRDE5UEdydbTg0s2OMFgN2+Cdi7zWjhdXlJ9oYOI7E
	 /1OlTeh229ycs9ZoRIG/I5y0Q/iL98boaBh/sKk8FmdKDRez+tropSuYQwEidKH60nRgm
	 47RxM8gqtdOgx8bDFPn1ezmw487xQdH5IhjkJvmfxyQTZ5KJsQHEgcv4CH53SodbvphbP
	 hfyIzcJgfGc6W+MUCUdgLZLNe5KHf/f6SN+CkI3rDsEUHDHyMkxz9/KFQNcSMCHNcyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aFTkjoAZ4Vz0v26oKncjxFnmIXiXqRj9XvOhnTXBcCc=;
	b=cjMF0orIUdHW53PLeE21jS2tylLwIaHOIUfe/Iog0NSbYEoZRK6jlLWHwL+OUnC1ROfT
	 9I2aWqXCyrg+6J6md5IX2nNBpOhDMuX0rlwaFsefkSKibwILR4DFOowxrsOW9+zgHcu4D
	 r3oE/lstJ7SFH45vSmdPCfr5Nj2MY5t+cfyNhIXwyfDdJ/bjRXTIQMPF5wpQJA+wSX77M
	 1C0c6KTWtI0Dgp33AJie5ZdZsjVh8e/xVdWJ/BpnmXTNSV1PX92HQqDQ4rHt834SgQ1iI
	 Ydl4tANZLSRf56PIakc1yMDcFlAejqYZBQAoFxOMBC3+8ru6NNCdMI6f022wYAYgXHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNPM6LwE;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747D8606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNPM6LwE
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1c06e85a231so27988c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797737586; x=1798342386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aFTkjoAZ4Vz0v26oKncjxFnmIXiXqRj9XvOhnTXBcCc=;
        b=yNPM6LwEN+U9RJvdSt1ZLVh/gegqAjC8l9VFI7tSO6dDTbODNhn4ANPzNXlQu+Dqii
         EQ/YZhb0odvqKn/BU9bI+Ye29+rv2PCTixmjhaSd1u/wj9rU32UlOrt8n15G4UlrjEAh
         Xfk54STUk27+oR2nGntQLfybwQrgsQ/gSOJ9eixzE+rdGmSw1ke+VlG2D72WnmnT+S9k
         lzJv4zSJ0SZ821rEkKmW/KadULU/kLmgV+YaihaSQVGnYfXNmBNv2m7FBTtMEyqNJPXX
         n9a3JJi04kZm5ejBoJ7AxQvwAifDxuo3+E36wNlBqe8/5F/aLhnl1vSkb5gFSc94DUjV
         QE9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797737586; x=1798342386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aFTkjoAZ4Vz0v26oKncjxFnmIXiXqRj9XvOhnTXBcCc=;
        b=eIJB4h7t6zDmc0JS3X99CbQzL0kJxeQaCFvv7IuEH7K4S+WetvX/n7/lkKtOgTvWQj
         w3sv+dgcTp7H7vK2GToeC3/9z9tBQzGhCwYVydNeLBZupmzmPxl3frZ4cZll3LLMdUXB
         DWe+MO5Co3XaNAj8SLXW4V7UCTB+AR/XMkxx10xyW/K/WV/CVhLs1y4qRtCjX5AwwWgK
         G94tip2tc53K0vme/0umj0jBV2cRPBch/EgbX1J205fG976ktPBfekB0vYmFAfD3qzjK
         QcAFuQWmV4XDpmRo0NqwFwuARoRGIVDkHxlOQZHxyu29Q7+3v40/Ga/5AgwSyy1Nrrzt
         enkw==
X-Forwarded-Encrypted: i=1; AL+hErFbiIj8YqmnxOvT7S9VkprB1l58zUUx9Q7vw0hgor7Q4NU18lnzqM2iPTBTOy9qukIIdMBmFSH3mxOHI2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX6OCLrG3M2VQ63tDM0IEcj9Nr/KGrWdpJM9AqYIeBQ7AQXeO3
	HE+N+vUpwIwGexdK4xa+tRWMY4a6EKH6YbS4ee/P5rxi9pvkjQgEmtoR
X-Gm-Gg: AZFdTZcf64OKtHm8iYuTmGw2dc1zVRxcAQIQjzqwc+1w9Bw+5BmN0Wzvf8EtTPYV/7z
	kngo3m7/ufwK1xjoFCrdQhLectBO9TJt1Kgx/RJqr54cAZgrgmHC4P6w/v2E04aCWt+9rFH6Fwd
	UW4cIGgO/E/NNfanB0pqoXlEhRQ5frhPVxq8xYYkaClthhE2AQwoGJHyqaCt1Ds+gwWPadMFBwo
	MSTwhVKxGD5pG3iDRk6SqYRmO3VHU5va9WJpq1h42mMaW3/pxYkgdT14dcbQLRJ2vOfwLKfx8oh
	lnwXPL6mHtYuETDigarBmbkSXDgQu2fJk3JZS3wrjYQ1pd17TfW8syudDGxjxEnqAAFuwmUw+xK
	Mx5UuyRWhInlfQgLfi8ZZ3HlBcSOU6ksBzzXKn8cuwrAVBx3bLFYQB+Q9aqjIcUtC2JW/RfC5r1
	HKW3CTIraVBGvYE86uNO1YisqcV0+gWUT75cboTpFZDB26OK2gRCFIW5mhiD49itwgG+ZXr52T+
	SCbCMx/lmAvZmnwYcxh8qhAG5dHD+k1vslZ3MLsJrK2FticLjjBkoGklb85S0f2TIIiwPwPTwK0
	vlRCKd9v3wVRRTDhdOKiSiP5Eq88IHKLHr02aNgbOdtLrqDF+kT3YKhzUo8/VbUrY4DSjvAfaMg
	N3PQxSLnmg3GCaGdx8Ca77fq9BJQ9fpeKXA==
X-Received: by 2002:a05:701a:cbda:20b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1c14ecb3a41mr3564184c88.3.1797737586345;
        Sat, 19 Dec 2026 19:33:06 -0800 (PST)
Received: from mac (ec2-13-212-93-132.ap-southeast-1.compute.amazonaws.com. [13.212.93.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm11026171c88.9.2026.12.19.19.33.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 19:33:05 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dmitry Rokosov <ddrokosov@salutedevices.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] samples/cgroup: report sock_throttled events in memcg_event_listener
Date: Sun, 20 Dec 2026 11:32:51 +0800
Message-ID: <20261220033251.37546-1-enjoyyourlife615@gmail.com>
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

The kernel added sock_throttled to memory.events to count socket
throttling under memcg memory pressure. The sample stops reading
after oom_group_kill, so when only sock_throttled changes it gets
a notification but reports no new events.

Include sock_throttled in the initial output and report its deltas.
Compare only the counters actually read so that an older kernel with
no sock_throttled line neither exposes an uninitialized value nor
prints a counter it does not support.

Tested on arm64 Linux with a live memory.events file and inotify
replay of six- and seven-counter files, including isolated changes
to sock_throttled and high and an extra unknown trailing counter.
On an arm64 QEMU guest with zram swap and loopback TCP traffic, the
listener reported the same final sock_throttled value as memory.events
after lowering memory.max to 32 MiB.

AI assistance: OpenAI Codex identified the missing counter, prepared
the change and changelog, and wrote and ran the tests.

Fixes: d929525c2e30 ("memcg: net: track network throttling due to memcg memory pressure")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 samples/cgroup/memcg_event_listener.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/samples/cgroup/memcg_event_listener.c b/samples/cgroup/memcg_event_listener.c
index a74ad2d1f..5176ef8bb 100644
--- a/samples/cgroup/memcg_event_listener.c
+++ b/samples/cgroup/memcg_event_listener.c
@@ -37,6 +37,8 @@ struct memcg_counters {
 	long oom;
 	long oom_kill;
 	long oom_group_kill;
+	long sock_throttled;
+	bool has_sock_throttled;
 };
 
 struct memcg_events {
@@ -55,6 +57,8 @@ static void print_memcg_counters(const struct memcg_counters *counters)
 	printf("\toom: %ld\n", counters->oom);
 	printf("\toom_kill: %ld\n", counters->oom_kill);
 	printf("\toom_group_kill: %ld\n", counters->oom_group_kill);
+	if (counters->has_sock_throttled)
+		printf("\tsock_throttled: %ld\n", counters->sock_throttled);
 }
 
 static int get_memcg_counter(char *line, const char *name, long *counter)
@@ -98,7 +102,7 @@ static int get_memcg_counter(char *line, const char *name, long *counter)
 static int read_memcg_events(struct memcg_events *events, bool show_diff)
 {
 	FILE *fp = fopen(events->path, "re");
-	size_t i;
+	size_t i, nr_read;
 	int ret = 0;
 	bool any_new_events = false;
 	char *line = NULL;
@@ -140,6 +144,11 @@ static int read_memcg_events(struct memcg_events *events, bool show_diff)
 			.new = &new_counters.oom_group_kill,
 			.old = &counters->oom_group_kill,
 		},
+		{
+			.name = "sock_throttled",
+			.new = &new_counters.sock_throttled,
+			.old = &counters->sock_throttled,
+		},
 	};
 
 	if (!fp) {
@@ -171,7 +180,10 @@ static int read_memcg_events(struct memcg_events *events, bool show_diff)
 		}
 	}
 
-	for (i = 0; i < ARRAY_SIZE(map); ++i) {
+	/* Older kernels may omit trailing counters. */
+	nr_read = i;
+	counters->has_sock_throttled = nr_read == ARRAY_SIZE(map);
+	for (i = 0; i < nr_read; ++i) {
 		long diff;
 
 		if (*map[i].new > *map[i].old) {

base-commit: c7b0cdea4a9603ab15e096a16bb15e75fab692b1
-- 
2.50.1 (Apple Git-155)

