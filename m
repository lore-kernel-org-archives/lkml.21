Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924834;
	b=gF77rO5rjh0dbyFJxeDv5kgGMpS4gaWwKaxYZ0XndSAv+JkbAG1QUIB+XM6Sr6BX4Lmv
	 GIbaiAj+WeoIz2IDn/pF1mmo2klUv5p5bSr5T5PmaTOl2DE7B0f7KHdShA5yNH8vIXag4
	 KPH9KT63Wbr0rKegtGRrMsAOf7Yv/f9k+k40/vA2DlRaRz3n8CxPGklBW448FGNoxLaxA
	 PWRPO2s4SaxlgaiWEmCQI0Fmz0+fzE0tlCrQYMViaqZjlToznWSLH2cb08hs49Jr91c8e
	 FHoDz0VDegmIuS0EKTJQHQkmhEcp8/gd4eK4xGKUzJv5Ezz5Pzj0P02M2ImDzZY0TQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
	b=4Klsx8ZzlfZ5DCnFxqT1jmDKC2twHWjbDqJPaaS1vvN9wr6PToohUI6HxwCIbzQtZoYZ
	 uXOP0d+4zGB4B3G4eZtdtqVUcl3rXvP1DRmrlxFmSU0ueVJxdtspVtx7qHtb3RfgCub5a
	 hf8f9dS8XIA04+9p1Bpe0rFk313N5eq4KOXGOsotf0063if7tz2HD1ythMQPHbiwmG9n/
	 ZJa3uYAt1i+EshartjassGyMIgbj1XP18n2uROC8lKEVgN7t4kTSogiQeu+U74u8YzxtC
	 W3t5NDLIPvLw2rvBPboC5yWmBwCZYrlZyqY984wTC+jNa5gYSfzcoNEY81xo1SxSxyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PM1D4KJU;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E47F606A333
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E47F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PM1D4KJU
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5569551d19dso107034761cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924833; x=1796529633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
        b=PM1D4KJUM8zmRBjbw+kppnop7fEL7bKA53mnbng5zZQBVNjx4rnSRVKKvwNVgPaFZg
         XBiRNTPd4kuRCpgbIXJpBtA87us0qeP1mcCKDdsYJWGTaHvly/O9Izwsco5Caf2hpn+1
         ePbIziazKffyZ20CmxoUp00fKFpnJlipa2DlhRT8Gr6kBeWIZM7rflyogXf9e63Zh2QD
         lYOIfJnPwokgOKKKzN3aZW4qSkNHEBFO2aQ4dYuVpgCOS3gpZZ8eJ9y9bD/yM7j+asz6
         vVz9m9iSfHPLOJh0UzM4f6Xat05Ac6NfQgS5suqWFdk4S35ACqZj1wvwK5DyMxAuAaum
         cJvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924833; x=1796529633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
        b=ZaJ5zXh9WK5YBIE0wESC0WfCtNDNqbnxE8wJdC6eOV+xalWJcYnDAx9g6ZUakNzvgY
         XwCPrx6hvRD3Ookghp8IhG3QUTFwfGNElR6/lrrIMOX21nkiqFni6lpSl0ajt3E4eMhT
         1PvVE1gvP3HYILX6Q1sgvcrOcToVyW+T8U1j5TdMy4hhi6asSRkqcARkBjfKDhq4rAn1
         5yAhtRCQhJEF2dfqn1rADaenSCrR6UKJPr5xVwPvKPxylE9v6uQlP94ZBp+NnVFhgnTx
         7DNNpoOoA77lpV5cpiG2dDjoCujxK9y4hmfKONGMa6+DBk64wzt3nUf6PtC5wIsV8dLJ
         J9/Q==
X-Forwarded-Encrypted: i=1; AL+hErE5l6ugnDBg3jx6AViCvY63od5UahmID2AL07pBnPFUr0AL3OTynaThLxdC8pt3eoe6E+UvkLy2L3DF1Fg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+++ZIpsmSSHqnsrY0K9t+x6xSVTT7ycMXvHJR1XxnNptaHm5hX
	AmOwZpG7/uzHg8Afe8mB1YXiELwfPz0aiHSZsGhB2YJpBgS5AImOSB0/l7FZ7C/lO/VbOg==
X-Gm-Gg: AZFdTZfC9bC9Ebl6GTKWO4FvOhiTgxj4H+rVOOOXFcZAkxHRNBeOG4q5xbOzhmPf2Dl
	vLjiRoJvn57DYFF+msbjSx1XVjJm60UhDGQ1fbPwM+anAXn9FiqVGas3NGLCT3eEDDLUfO0yiyG
	R8SoPJu6zyYOe2zerKUu4DakNqxbHFpzwvvFSu+gmCdtzsAS/V5rurrAf2dtPODW0Mjs0ZEU/Jt
	/yHw6+DyioG81ZLDicj6Twm3QADuCcZLjWK28f8iljxppoTzHG324M1ET30d/vRCZUb5+HVubXN
	2BxOH1r5o40eYNzrbuDjGdfIkZrm2Acf348P+I5QXiSp18COJD84ozUo77aMogz0pW4jOAhtpU4
	CU1roenqwI238i7ZDnyTsnnPdo/uSL738aPbW0uIzW8mREuq6Jt9VmsoJsQ8Sm1QEfpnZN21uKY
	k0egCVhiACn2/seCOfo8qPRAAInF1ni2gEay8fLNf8R5ilzTDaVCJGzuUmSPOcIBVlvcYMV9So4
	2gtFsY9RU82YqtBP34ubH7ykhzlkgKLAXi1pNij6mQvk7FmKkglVv83DKcbWFCnN+Y1Z9X/vdZL
	gZ0RdEKzaDkM568ux7lj8Se4vnEWJ7XkboXAezbTdzRvPLUyC1Fs/SPN+cw/cmKdudxrTs1DTqQ
	Ssnu7
X-Received: by 2002:a05:622a:8888:b0:536:54b3:157 with SMTP id d75a77b69052e-55d6fd0763bmr556556921cf.26.1795924833227;
        Sat, 28 Nov 2026 20:00:33 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbb8546ecsm104356991cf.4.2026.11.28.20.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:32 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Sun, 29 Nov 2026 07:00:24 +0300
Message-ID: <20261129040025.37113-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040025.37113-1-ndokutovich@gmail.com>
References: <20261129040025.37113-1-ndokutovich@gmail.com>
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
kernel to force the write.  That is only allowed when the writing task is
tracing the target task, which is not the case here, so on a kernel with
the default CONFIG_PROC_MEM_FORCE_PTRACE the setup write fails and the test
reports a failure instead of skipping:

    not ok 1 write() failed

Check the permission once in main() and skip the two ptrace write tests at
their entry when it is denied.  A kernel built with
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
 tools/testing/selftests/mm/mkdirty.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
index 68dd447a5454..427436330d9e 100644
--- a/tools/testing/selftests/mm/mkdirty.c
+++ b/tools/testing/selftests/mm/mkdirty.c
@@ -29,6 +29,7 @@ static size_t pagesize;
 static size_t thpsize;
 static int mem_fd;
 static int pagemap_fd;
+static enum proc_mem_force_write foll_force;
 static sigjmp_buf env;
 
 static void signal_handler(int sig)
@@ -91,6 +92,11 @@ static void test_ptrace_write(void)
 
 	ksft_print_msg("[INFO] PTRACE write access\n");
 
+	if (foll_force == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a read-only mapping returned EIO\n");
+		return;
+	}
+
 	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
 	if (mem == MAP_FAILED) {
 		ksft_test_result_fail("mmap() failed\n");
@@ -128,6 +134,11 @@ static void test_ptrace_write_thp(void)
 
 	ksft_print_msg("[INFO] PTRACE write access to THP\n");
 
+	if (foll_force == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a read-only mapping returned EIO\n");
+		return;
+	}
+
 	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
 	if (mem == MAP_FAILED)
 		return;
@@ -350,6 +361,8 @@ int main(void)
 	if (pagemap_fd < 0)
 		ksft_exit_fail_msg("opening /proc/self/pagemap failed\n");
 
+	foll_force = proc_mem_force_write_probe(PROT_READ);
+
 	/*
 	 * On some ptrace(FOLL_FORCE) write access via /proc/self/mem in
 	 * read-only VMAs, the kernel may set the PTE/PMD dirty.
-- 
2.43.0

