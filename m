Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924837;
	b=R4dlygSHms0lxIOkxXHbRCqpYyit/E9eOxqeCEqLNdqy2E3eoD6bCkYMVetyQ7fbN+6d
	 qbjPPlrZOEgPjkhK4igZBEPAMALeRaUIwB9dThSY+iIc7M0UDqp2Bd4bf3yXpwm1gO/fd
	 5obPBMB5PQzYUpyw6q81yDeAp1lmTKg6XOkQDup/gRrlikB2inHNMiMXarAtH/6sjfL5d
	 WC8rDstvDTse+tSCbRc9mvWvwd7RFKU+xOZNByNzJZpmllI7nGPFGGQbAcMxW9YvWCr5M
	 fjmjBG3uJ5jOmInB3WjRXdOf5A23kQf+IMeHYUTbEvaNuMTxNNgRAG0jUtTmA45N3RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
	b=TBPx4SPD7pkmwnGTTH8ViUKpi7qkCyyRtz8d0scnBmnGdo6VHThicb6ynqmYZkmje3tg
	 XyZAodAEaf3Kv68K6gYzWkQiOm1phm2i8cAhmbzh/yQW+UvY/Gm0BvNa7oueP9QV39f6d
	 58YzQ9HlG6u7wRk65Y+5NNXPZjYO3NTS4fsEFPNvk+CMuqy+FVGri1bJk9k9HYOFKAk1n
	 H3B8Wi2eexmMl5gR3y/SDATdiBP3QFYa6aXTUwxOkeBJ6WoE1HIja7eQzYhW64B4iK/PC
	 63jMAGHeTPM8TLL85oj/0VdViU/IK2I66z+0taLXlES97bEvJsotYZLQ/IbHqgHUqKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srlJFquY;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92868606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92868606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srlJFquY
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92125687442so91959276d6.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924836; x=1796529636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=srlJFquYEPDIZ7NqyN4zntG1HS2xraKVWT2AQfafSrpa1LAVCUBHfqXIx1goFjXUDg
         l/r2aL32j2BbLw6gM+B8JlmZUF7Oj3vYCziXyEPJ/qXsmBih8u78oJqpIif4971Uyl3n
         +3agIAAe8tMxzzm54Jk/pV8XgYJXfjrAWFKXoBS06u0IgjZjA52gJUCx3sZLcgwE8NVN
         3X8JJGRYVdNlYjhfWUqpWaWFVzp6KAY+m3jNP3flyL+WROolpqeB30kqPzEXqUrrFm9q
         Ih1QabklPpV6c/vemGXmn7QXiQJPRPZ9YMQoYw9nZnKJ25fy1HZwGUauYfGkzq9IAtgh
         X3FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924836; x=1796529636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=NT0hz1NJ3XVi6mSm3tEM7eYtPV/9/PDkgeZyLtqoJQl93IMmoPqENq+HoJKgjOy7+H
         DH9zFZyz1k/nRAdoGT+vlk3r/eo2+qJn7QIFJsRI1okTxFdMnJFxWRNnhh+knqiSmr3v
         mR5a0qO+Iu6FUEAErhibokzYruzExbrEdfDyTpvEkvu9wopPSX5oe+Wf4kYhfm1oftsc
         CGjvCj4LwP/iPtdGf6akXRU/FeOA9S8MiyXjcrzoXB+oQuE3+dqrbj3wGZYhJtv94/4y
         6a4eNeiaYURYrQea3bfh3SBO3MLZAKfCYnSm9r+958KqORUcFuuES/AEQwRp5xes3BD+
         xByQ==
X-Forwarded-Encrypted: i=1; AL+hErHM12C1rFzau8V1iw/f2fgOasu/cT8qn6YxF0tZ38pnF2x1HMdlh0t8Q5gGvfVpSsNTmRkMQUEV4c9CQ4A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iOs2RS/bWeubcTxMuCLk9en1FsEM2z5DneI96GTzZ9kXwUybJ
	wRqrXVXRemrc2Ij4xDAwuE6GkpmM87VdOvUh4PuTD6y6JVhrJcBYou8F
X-Gm-Gg: AZFdTZcYidZV3uXOy1mZ5t9oHL1r9GWGnh3Xp/xPw36pzV9wzR/TZrZR+V88X4IIn1N
	egaM0Qv7tXXpoDW3jTKyEbA/otiH8mVVM23ygX/jVwrgDyrmxoxrdf+2Sch7s0TaREUHSg7mkC+
	Z53vjKhZ0W7q3TdY4XPcUEo6sj8/E2GYrOk86s8P1IJPwKNRXMcuK0Dy/J8Rf8FwUMUtyyDYCi5
	ryGY5vzyigSq/5Ns+lX5dHGARMtitcduiPh85ZO+qSF1wk6JyntiQcpSL0hNema0D4+4gyNfJOE
	cKFuvrJQxLmLz9Inc8FyK3jSuJtwp6+iQJ5MxBviXE8Yy0OFOyc82DbhCkNxLd/wu4WW6H0G2C8
	WyuaoXgHGDVGOgyD6Cm8yiVTVBU/BSe6r9PVOWxzOJWjuV1W0Lqf2Dew4OkgGr50ku+zSZYtPwa
	o7gLkchyshxtWyLak4QJwL2nEk/fny1jCUYIIgEI80kZgHLN2geAKcJB2lpfUthFcS1MyRpho6T
	1X+f3djKoxDotVPfyL/0V6OYo/bmLtyLiUJv1Ws83h8acpuuDkX0dUEQN7/urXF6onZEGc31dor
	ju1C7PYRcYsQ5mwePYzxcUF1ACWw6aB+GdiWOKbYayS/x5yGlYFUCDrwElDpFBT5WPsqeOAvHcB
	J9UYiA3/NHIzOFXKziHiSGqcj0A==
X-Received: by 2002:a05:620a:6886:b0:947:7f5e:2b63 with SMTP id af79cd13be357-949ba99a9demr5135274785a.34.1795924835652;
        Sat, 28 Nov 2026 20:00:35 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb397b4bsm2219730285a.21.2026.11.28.20.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:35 -0800 (PST)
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
Subject: [PATCH 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Sun, 29 Nov 2026 07:00:25 +0300
Message-ID: <20261129040025.37113-4-ndokutovich@gmail.com>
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

test_prot_none() stores a unique value in every page of a PROT_NONE mapping
through /proc/self/mem, which is a forced write.  With the default
CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports

    not ok 5 ptrace write failed

instead of skipping.  Probe the permission for a PROT_NONE mapping at the
start of the test and skip when it is denied.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 31c06c72203f..5d9dd533a575 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (proc_mem_force_write_probe(PROT_NONE) == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a PROT_NONE mapping returned EIO\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0

