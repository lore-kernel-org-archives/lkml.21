Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924853;
	b=Qn5khO2sDeRwByquFWQ8UXRtnG/utp3wJ5lKT73l4CXbmQui/JKhJDgc7B/Hqiv9AZFu
	 pJsAztL5yurhCFjPdiK2k9nX5q4fVtTHbh1uRL8AlRsgpAMEvbCNSzyr/K5oamoE4S7Ti
	 RVKUiva3EWIWFT6OB6ICn0QmuU8P6QJcDDwylsgZORjqIuhcOFNvjJXhfK7UFQ32EI5xw
	 myqxBnvY7tMw1QXKyS95H0+7fPUdh0qD/wOutMHDeYAaXpQal5E0E9ws1AB1uiFt6+SZg
	 RsHiFKyOx6MAeQ8SuX5oUJiEK6nV98GpGwIKnNxzoyfQ7QufQfJc/DUzWaz3/zbOWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
	b=3LcdMsa41+RDZkwJeR+j4yHOnAg7ZG2cK2wX/vG4bHJlQSYz14SDFYV4RMqgnyBjXxZ3
	 eF0WS10l6qJhbfkwudrK3US+MNU4IZq9PsDwTd365ij8r0Kl3JgBy0aF2wScs+Np1fHG7
	 4hNdeidavezUv3Od/UeoJTJLRfuaf3Trr6+MkPvJ1mTtNUId1fTPOh9iODmtgwwiaEF7u
	 chFiU2R47zoGBU9G2cGeJWfBMT6YI/twYF1EjQlEhtIX4qP8veaXciRth62qhI8L+uCTK
	 RmJSMjmhBGHXJTTUH2mhHZ22NWH1/xYltNyoQsPBKRTi0oMV3h53dolzNdGovYGv64w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmPSUiSw;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF543606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF543606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmPSUiSw
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92100b756b0so72064826d6.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924852; x=1796529652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=WmPSUiSwqjvPde4DY2NDIteej9veB+FGndYI6r8vwmUPKUCI4bypKO+cPdczrYWyNI
         TNu3spxaGNP1ImA/WbdeKVFWkNQNz6oCyOyOxV+/CaTfI5uSrVw9xQUDYYSqY+Z7Wh6n
         iw2dhduMhSR5KY9H2WVRXe9B2s+rfgrX3UhveC5aYEX39Qrf0XH/IuqZt2uErSjChz4z
         uhYsGHUMEMlBtl0KFdwHfXxdAsMG1Ci7DgdkFfbnxPFDo+E3Ulz03PQUAJhLygu/VeGY
         OFlKeY7VU/C+PiCVP8CsuVOH/bDRfTI8xzMpSCoFCYzgL8h07MJbJtHWl7KeMdNSAh1d
         Ap+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924852; x=1796529652;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=r6icagW5NstI0Bc8t2eiaeAgNymVw8l8VS+XunZaaIodeQxnWFNlaPcPPUkqMcdIh8
         91esr3F5MMvWg+81R2JG/+7XzdxisbRXIO1c/rm1xlCLhUdkPb+NiboNHY2jTC8prTvz
         tGw15E7ECouM5NGY+tgttOjyI/uhDcqqGe3XgEuWv7pCawsSADVnPx6BJBBLRIoagyuH
         fhHDU5PqZ3+SUDjsVvzHAkpQfVieKhc+xfsBVDRMh5Yb9Pjd15ne2LLzlOHH2PevnuSA
         liS/SpLsN/hfFYchv5Cri9NN6VIM0OxTmeaRHt6flTeZdeyQmvZ06hU9Sh5jI70cG55K
         yXQw==
X-Forwarded-Encrypted: i=1; AL+hErHtbvf9xukuMMgqnzO8W1YPsea+ErP4piqdf/yLAbsMxJcomZzIBazoT/a7Ip0VqdV/5W3eQiwfaxkTUI8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XaICS9X/juA3H5qlcpLjCwdP7NijpNGpn28DJU9XCDp3atkyE
	TPsk0OFQSLfjRCjuMprda3gQH1uufnIt/NFdQoDz8ZKM/JPK9kpX5LJ7
X-Gm-Gg: AZFdTZfswPJqHemoXetIsT+7SYqZyNCdvPYZh4KYCytrV38o6HuRRYNa/8bqqL5wrrg
	HcGX8RSu8HzxehU3pw9vPXDNZsIbZjXg6oesL9DK67d5N+lZAIkXjPfVksmVHTo+qShIe9Y6zU0
	GO35a3/lJdbZ7JPZUI2Ml3oqCDqPbuc+37n5vXnM/0lztJP4UoXB4h8DljuwKxXiitH3wQpnNJN
	+OrLfqSZRuLwzJJJH8DkcRpHeEChtgplEW41iIYw3PXKGNUnlOc/0FoP1mQU7zkt1jraxt0q3SQ
	OiZVS+6sfoE81UWKrC4HzhCrsjeG+YtF4u2TrTB2rSs6PwYMHkHo6tSREgJp8wJmYrQOqYaH3HT
	pDZhXqrwRbLs9z4yUwpo5L63sH/3rh6E4QR549cHli3CjtHKwBS3N+KNK0HFABvZvIPtD7/T5Sq
	mZ/3Zaa3SheG1KRTEp7cTQVskBZJW/oUc5AhDiVhQM4zUXQ/wcKbqUswWH6nG8sbsblY/KQKLsx
	QRUnxc6KiRulS2sDhiqnIYfolAP8QywKllpysR6+zgSSGyiPHdU7+uYYv5DuAreJRR2kBDAbr/w
	IlOMdQ2N+mX1V+KaFXxUmRQgT7ko5PNX4APqXRxdPDz+BviWvMByzKPBA46YIvyXvKdIBVDTeBi
	VrbiN
X-Received: by 2002:a05:6214:5701:b0:921:7c1a:5953 with SMTP id 6a1803df08f44-9217c1a5a29mr248977306d6.14.1795924851679;
        Sat, 28 Nov 2026 20:00:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a058aasm255473836d6.33.2026.11.28.20.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:51 -0800 (PST)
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
Date: Sun, 29 Nov 2026 07:00:41 +0300
Message-ID: <20261129040041.37139-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040041.37139-1-ndokutovich@gmail.com>
References: <20261129040041.37139-1-ndokutovich@gmail.com>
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

