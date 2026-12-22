Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950548;
	b=pnU00e4Py1ilRnchblcr7/EF0mDtR0wWSxajqswIh4Pk8TdXkP4eiLvPNL3pmbrmsluv
	 oReRhUa77kjvyC7Zs6eH71AARUkiRxIqld8Sz7J7y4jnjx+lBEp7uO8t+czlON3rpTcrY
	 TkXNJ+vcwb9/Po/a1qxbewzoSnH4i/AuUvHlryQukzZThniGYEhL3Ykyieqqx2vUygXMV
	 6eQaaDOqbJVN0tDUDTKmyejT5eldBSqXHStuVFgI4WgCXUqc9HoVpel36yPHFncQOjbM7
	 E9VNyEz6xJWw8hBzFACGojngSwmLla3tG/AiN6jEFxwKHlP+LrJcwaWyXZ7FWCCE7hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6vK9+4N4F2FqE9B7fsGg3/IxaF+RuDZSzO3IefekSI=;
	b=2T6kmNXTGlVFhGMgN+o0XVEK7yYJkFlc37yWswS2uWgSNizqyqOsHechnANs72bKqQ1v
	 RqAf2tQMTtjOE6lI2ZS0mDWqHxG9dNN0LIWUH4aAd74tWtC5h5uLiQjHMVuo3Aj98KS2B
	 qK1JvVuTiMm9Rxf+ysAO6e8a36QJnIBn4fLRyQzxAU1I16A1vrKyXn8EqWXDN2H3xABUS
	 R2eesUMpGw7KVUDGUb9RzmnorSNbgS/VL9o0WkWOX6bFRy1iwyu1eCL6AEdUN9ZPepBdh
	 RsCzh57I8CKds+XPxjNYn0EIC1wvNkzxtJjT6An9RlxAFU6fx9mpdgukO9lKx9Vtkhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y74ZSOhD;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CA8606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62CA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y74ZSOhD
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso6559605e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950547; x=1798555347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6vK9+4N4F2FqE9B7fsGg3/IxaF+RuDZSzO3IefekSI=;
        b=y74ZSOhDBV1stJ7h/cEfbUuMuHVKR+yjItPkl9QTVxujg/ZEXSGg9nWd0jc6HBPRCh
         ZqUeAK75zr2Q7JJ3HlhjKn2YATDizc6xM64g4utvj5W1uL0KazUTeu7gnR5eS6uDsDXl
         qOvLviv/5DtTR2VPnTe4g0dSSX4wZGWq+fFYbJsOBBH+4b0PmghLYTviycGCrJ18XOsD
         JQ/BNt+DHaZuK0lXYLhOCcthf0knav68sTT32jDKQITCTlIZ2riiif+r0Rs/mJQfMnEq
         XU9rdRZ3pQ4fTkCM9sW/JA9WcbvLF5WowyBGSg/fTXu8h6/z5dQYeqk/UMu1qanW5inF
         pBnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950547; x=1798555347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6vK9+4N4F2FqE9B7fsGg3/IxaF+RuDZSzO3IefekSI=;
        b=Q4ZCYtLhN2Pxt5tSqukgrlj4qJGyhDGI7rYe6gw5y66/Szok9rxg5zwyPZJozoL4Gk
         Ss/AlIPy/81eJ2fFnPym/wQWbYrvB62nu9sV+Ju0U4yZZd81c180cZfEpIeo25IKjeWy
         zEOFtRXQdwBwz6RosixOJirP4Z5oZqp3EbY97BeWx4Jeh1JX6fxEc6XIwaowZr2vky5a
         sz8P0hksOVTf4pqYaLhJ2yDEHO0q41xN+o+KZC6S+r2ftdvN2Vp/K456UJUlg0P3q8RC
         PSr8rQZ7734Q0/R3FZFO8UhVCI4GZZzTZDGw7pQsZLYerDXbbsRp9Y7VIphe5shAqF5L
         iKdg==
X-Forwarded-Encrypted: i=1; AL+hErHNX+P1FQYxO+sVIAwiSluThdVOX40iXwW+xuPTAT9oQQKEsBijhsYsV1RnImhRtevy+ubSqsVGCKGhdD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfCChnR5Xo2krMo17UiAD0ObLT4D2DixrzE+2N7Z3kM3YfFYSA
	VDXs6hkFOwyzVc1gcGQcZM+Olc1nbfhg0KaXDU9vrKEzJQlUeFTKiwcK
X-Gm-Gg: AZFdTZfBXKyb9NEy0TBOxJgj1QEaymmbVMpUZzj5aTS6mWzDAKB0m3nlrltUvUjBncB
	Dk1q3cejLCKFYEx+q5uFweXuxgFP8pNlZ0a+XMnXywDzJ0zhPMYJDJF2blHM5ccI7WH/Q+ktUjy
	TnlL2Y4gywYYROptp952WCApx2dDdeZ3txzNndFJLxoGHtvkq+uCuwYYZXJ7RcCvPYgTC1o1/pT
	x4vyOjONeQUkpojf420iPilJOFt+Hz3WU53daJTqfffCxfCBsknnfvWICQRw+cpTr6CY1kXV/PM
	CtHoR7bOwmISLoEedCZYyagCnUGSYborbPYSnMbErIBeKBW85cW/vsnb4n6PRYG7l4csENZcV8C
	01bBRJwuM+GRjV/gT1VA3jC+juAweItswtFBurPz6q+SVVFUik17YGt8qiAX3raIRZPfBI6XU75
	JkrU7lqMeXKA3BfXA4o//6StHhfMoffJk1+d4zsFAYOwPDgJoT5Oou1B1eQnkwotLQ+4LJ8O6e0
	kBM7cDLciAtpmOO9sTMFdj8jeRMMK5010D/B9GJbZzkIl3eA+23gMxc6o/Sia5bdoF4xEZi5HXL
	CEeiJ+Zfj0iHJhDP7KEYkoFMAKWaIc0RRx0SS5tR1AbJzySQjuJb5ZmdOM/Cj3AqYRwF/GaekZT
	pTlBAt7PtIIkU6AnIcocokjsoKFS0IOhp
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr41905475e9.30.1797950546508;
        Tue, 22 Dec 2026 06:42:26 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm273439815e9.14.2026.12.22.06.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:42:26 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] selftests/proc: fix spelling mistakes in comments
Date: Tue, 22 Dec 2026 15:42:22 +0100
Message-ID: <20261222144222.63529-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Fix several spelling typos ('exeuctables', 'resore', 'ioclt',
'modifyer', and 'priviledges') in comments across the proc selftests.

Found by codespell.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 tools/testing/selftests/proc/proc-empty-vm.c  |  2 +-
 tools/testing/selftests/proc/proc-maps-race.c | 14 +++++++-------
 tools/testing/selftests/proc/setns-dcache.c   |  2 +-
 tools/testing/selftests/proc/setns-sysvipc.c  |  2 +-
 4 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/proc/proc-empty-vm.c b/tools/testing/selftests/proc/proc-empty-vm.c
index b3f898aab..26687fa76 100644
--- a/tools/testing/selftests/proc/proc-empty-vm.c
+++ b/tools/testing/selftests/proc/proc-empty-vm.c
@@ -363,7 +363,7 @@ static const char *parse_u64(const char *p, const char *const end, uint64_t *rv)
 
 /*
  * There seems to be 2 types of valid output:
- * "0 A A B 0 0 0\n" for dynamic exeuctables,
+ * "0 A A B 0 0 0\n" for dynamic executables,
  * "0 0 0 B 0 0 0\n" for static executables.
  */
 static int test_proc_pid_statm(pid_t pid)
diff --git a/tools/testing/selftests/proc/proc-maps-race.c b/tools/testing/selftests/proc/proc-maps-race.c
index bf4c5073f..7c617c465 100644
--- a/tools/testing/selftests/proc/proc-maps-race.c
+++ b/tools/testing/selftests/proc/proc-maps-race.c
@@ -608,7 +608,7 @@ static bool capture_mod_pattern(FIXTURE_DATA(proc_maps_race) *self,
 		return false;
 
 	/*
-	 * The content of these lines after modify+resore should be the same
+	 * The content of these lines after modify+restore should be the same
 	 * as the original.
 	 */
 	return strcmp(restored_last_line->text, self->last_line.text) == 0 &&
@@ -942,7 +942,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_split)
 		first_line_changed = strcmp(new_first_line.text, self->first_line.text) != 0;
 		ASSERT_EQ(last_line_changed, first_line_changed);
 		if (self->maps_file == MAPS) {
-			/* Check if PROCMAP_QUERY ioclt() finds the right VMA */
+			/* Check if PROCMAP_QUERY ioctl() finds the right VMA */
 			ASSERT_TRUE(query_addr_at(self->maps_fd, mod_info->addr + self->page_size,
 						  &vma_start, &vma_end));
 			/*
@@ -965,7 +965,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_split)
 	} while (end_ts.tv_sec - start_ts.tv_sec < self->duration_sec);
 	end_test_loop(self->verbose);
 
-	/* Signal the modifyer thread to stop and wait until it exits */
+	/* Signal the modifier thread to stop and wait until it exits */
 	signal_state(mod_info, TEST_DONE);
 }
 
@@ -1033,7 +1033,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_resize)
 					"Expand result invalid", self));
 		}
 		if (self->maps_file == MAPS) {
-			/* Check if PROCMAP_QUERY ioclt() finds the right VMA */
+			/* Check if PROCMAP_QUERY ioctl() finds the right VMA */
 			ASSERT_TRUE(query_addr_at(self->maps_fd, mod_info->addr,
 						  &vma_start, &vma_end));
 			/*
@@ -1054,7 +1054,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_resize)
 	} while (end_ts.tv_sec - start_ts.tv_sec < self->duration_sec);
 	end_test_loop(self->verbose);
 
-	/* Signal the modifyer thread to stop and wait until it exits */
+	/* Signal the modifier thread to stop and wait until it exits */
 	signal_state(mod_info, TEST_DONE);
 }
 
@@ -1122,7 +1122,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_remap)
 					"Remap restore result invalid", self));
 		}
 		if (self->maps_file == MAPS) {
-			/* Check if PROCMAP_QUERY ioclt() finds the right VMA */
+			/* Check if PROCMAP_QUERY ioctl() finds the right VMA */
 			ASSERT_TRUE(query_addr_at(self->maps_fd, mod_info->addr + self->page_size,
 						  &vma_start, &vma_end));
 			/*
@@ -1145,7 +1145,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_remap)
 	} while (end_ts.tv_sec - start_ts.tv_sec < self->duration_sec);
 	end_test_loop(self->verbose);
 
-	/* Signal the modifyer thread to stop and wait until it exits */
+	/* Signal the modifier thread to stop and wait until it exits */
 	signal_state(mod_info, TEST_DONE);
 }
 
diff --git a/tools/testing/selftests/proc/setns-dcache.c b/tools/testing/selftests/proc/setns-dcache.c
index 60ab197a7..70389832d 100644
--- a/tools/testing/selftests/proc/setns-dcache.c
+++ b/tools/testing/selftests/proc/setns-dcache.c
@@ -50,7 +50,7 @@ int main(void)
 
 	atexit(f);
 
-	/* Check for priviledges and syscall availability straight away. */
+	/* Check for privileges and syscall availability straight away. */
 	if (unshare(CLONE_NEWNET) == -1) {
 		if (errno == ENOSYS || errno == EPERM) {
 			return 4;
diff --git a/tools/testing/selftests/proc/setns-sysvipc.c b/tools/testing/selftests/proc/setns-sysvipc.c
index 903890c5e..d03aa4838 100644
--- a/tools/testing/selftests/proc/setns-sysvipc.c
+++ b/tools/testing/selftests/proc/setns-sysvipc.c
@@ -49,7 +49,7 @@ int main(void)
 
 	atexit(f);
 
-	/* Check for priviledges and syscall availability straight away. */
+	/* Check for privileges and syscall availability straight away. */
 	if (unshare(CLONE_NEWIPC) == -1) {
 		if (errno == ENOSYS || errno == EPERM) {
 			return 4;
-- 
2.53.0

