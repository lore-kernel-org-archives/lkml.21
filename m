Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393818;
	b=O8vvEjzXpdz4SL8tOM+uECWXb8QWUc4VI1Lh2gl3j/fWJQS2uCXZN6KgNLZJEUa4kXNO
	 0StjSdIWWIXa8hn/4l9b0TfH4KsAjOh0lfgpcHLmzeofBmRcnQUbljN4HgM9yyMvonh7N
	 zh4N1v88QtSyBhvn9JBJLcUh4Dy9VBwd9CNzWxmKOAwoRZYbQVlNQLmnJiwGYMd2irWcG
	 OQuqbF4/gFNejN3KMcTRH3WE1tXAeZZv/YaVRQL57yNWJIN3hq7fF1WLN9RWDGw06otXl
	 mlch++eJVawCP5D7y8vZHf1OFZv3M7AERKGYwC2wQEjIggjANQ6EkMkGESaZOmQykNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c6fYlXvY4dXqRCeFZ/6Y3fuJP6GKG3s30IywNfgjDXQ=;
	b=m+zSHIvFtCN/Fej7/0llm83EeORpXFyogGEDPffAjwWAHHSrldw7oHWcxH4PSrDuI00n
	 w1tVDbdhfEvbMmyZ2Ings/3cwyQe0bSH4AOzIAr9bB2VNGtpE9bWx6YwfePmdr7DvnA5t
	 KyWcxv2Lm/KNBLLR6gZRuLTViG8TjfxBtT5/XgwyC1OcNRrEM9VVm2dyogspNXxe5LYC3
	 x3cUyK/l2rQJrNgPh3O29hfRM3Mki/6ilQUpoEFrZzJoWYpVKryyU3HheOnL7pZYpZGyc
	 TVIDjDhl/5XT015r213gryGPcREHBlNRSURct/H3d0ERjfCz2HVfax+Fvn9xzvlM5jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHqKA8wY;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B741E606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B741E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHqKA8wY
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2318284eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393817; x=1797998617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c6fYlXvY4dXqRCeFZ/6Y3fuJP6GKG3s30IywNfgjDXQ=;
        b=ZHqKA8wYkBmK6y9yrwaS4GbuwsbATNkSlb4sN06M9XAscVXbRYnolch71WX+rnD79P
         eTWXFMtwFqqo7ju92b9ZJgNoeZuhKcpfrq1rN1AO3KiUuLVHpqqt5NW4CKwyRDc2wnc2
         umXTSPZ8rxz7JcGecUcMWJ8RbKXDOJDrMHJLo9775d0TlePQItVnOmc2gS2DqvUZCG8Y
         pc9UrPnB0y1KOSvhY8Qsdz8bB7VL3NGKi5s8qsbXp2ion78zO4LL+5JgI0od/RVyPapW
         DiSJfDBBWL8nWkezGkhtUNIYVrDD8a68xhamuQ7etMbRb5zZntsshCfxL85FiUcAslX1
         Hu0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393817; x=1797998617;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6fYlXvY4dXqRCeFZ/6Y3fuJP6GKG3s30IywNfgjDXQ=;
        b=JXg3mU6c373ttPYHage9EDaTQm2TnnjnYdhD6+fXtbBAqpGoLFEeBCtLOpQgWgN30U
         KUkMx+k9oYRLUYfJPZ+gh5dNj3GFSQFZrH4ie2qUtwAcTFgvwTzkTXUJdgVJZUlaDgOW
         QH/z/LCAxrjqu4+ZZfE0KYIb/A1E+tKucu0w3FuvLCiMCV6sfnP7hKpGrLFYtsVsOoRI
         a6ZG0XQ9qlTYsRjfEYpNhXHsucJmFMBy6UXBJmV6WChJSMikFm/BWtE0qTL91RoSKKc/
         NfjhhI3oXOB6pn02eHYjZRF3FVT/uxow/+bFVSAhx23wVdnooXmtu5qiE6vALBP675uH
         wQFw==
X-Forwarded-Encrypted: i=1; AL+hErG980WV3jp/8aiy3EqZRs3NpEmgI2WoIaynSrHgsMJtF7rKRkF4jNRn8P/oB4yl0Kqq3dRPei7xPEhPWHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uErhNvRV1wa1BFuHkb9BJKoAsnUvYmqAMk8MLS5/xoh0NdcxqV1
	HshQvO4+xqouH6QjKF00H+kW6+uui23kB8BBKhSfAI1ijKmiBhTkw/b2
X-Gm-Gg: AZFdTZckKhhhfjN3Zro3v91oXIHwcqDHZ3zmVQ4JILjoJNmbnpqfyJf0kUhazH/VIku
	Ift7RqXvvsQnz4+DygGgqXzB2NrzSKfgxhP94ltu9xdQV4mS2hbFMb2NdLhfcezDJfXo4eEZpm+
	Lv3zRVGCGLxDAp2Gh55BkTwogt90r2JdlU2bWw0DsLiAxKRdUhhyS0TJP9vPOptm7YkqIrAp21P
	q4+dt+F+H+DkTraMihrciukWEZhlGyH1Z0ifOsSt0/ezGoVJPmke8/Y79aQaDDviUbhu7f7PteC
	66s9qdLDIhnZK4rGBLfHmcKe+S6+1x9qqBzME6oWaQPTk2Ygmxiy1OBNm1Dw0mox9K/SV6FvEoO
	O88e3BifkQQfbHIt9bKYKneIaDtsiFSbN3WRVNiZGHmg4JAWXW5NcIPY1Kr8ueXNx+MBKsEyQav
	fKe96JxcAhWdOfsDHAXT+7IVo4SMiDIuWQsGDzMCmKpFMFVEZQStlr3vw9zQBdz8xIpRi4pjN7U
	vH9fBBf/0CdYwuTtDn9IpozV1Kaq3T9Jk5MY14QOmS/flyYGlvZlF7cQeMhMN1fW0b8ZipOilX/
	fo5PLlnf6tLqxHZ1xMIZcg++O6Tu2jMp7XaqGcEKHmuI2vUuAhx+dXLFdnZ1RGWKxCguATsMWrQ
	gA/E=
X-Received: by 2002:a05:7300:640a:b0:389:a95f:28ed with SMTP id 5a478bee46e88-38a540bd02cmr2136377eec.11.1797393816769;
        Tue, 15 Dec 2026 20:03:36 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a65e3bsm8722314eec.25.2026.12.15.20.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:03:36 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>
Subject: [PATCH v4 0/3] perf/core: Fix code page size leaks and espfix hang
Date: Wed, 16 Dec 2026 13:03:29 +0900
Message-ID: <20261216040332.7195-1-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Patches 1 and 2 close two ways to learn kernel page sizes through
PERF_SAMPLE_CODE_PAGE_SIZE, which on x86 breaks KASLR: a kernel address
as the IP of a user mode sample (patch 1), and a guest IP that is looked
up in the host page tables (patch 2). Patch 3 fixes the endless page
table walk on a bad pmd (espfix). Without patch 1 an unprivileged user
can trigger it; with patch 1, events allowed to profile the kernel
still can.

v3: https://lore.kernel.org/all/20261214043722.109440-1-ljyoung04@gmail.com/
v2: https://lore.kernel.org/all/20261202115902.586760-1-ljyoung04@gmail.com/
v1: https://lore.kernel.org/all/20261202063433.279947-1-ljyoung04@gmail.com/

Changes in v4:
- Patch 1 no longer touches guest samples. v3 compared guest IPs with
  the host TASK_SIZE_MAX. That hid valid guest IPs and still left the
  other guest IPs to be looked up in the host page tables. The new
  patch 2 reports a code page size of 0 for guest samples instead and
  leaves the guest IP alone (Sashiko AI review).
- Patch 1 reads the IP only after the exclude_kernel and user mode
  checks again (Sashiko AI review).
- Patch 1 keeps IPs in the gate area (x86-64 vsyscall page, ARM kuser
  helpers page) (Sashiko AI review).
- Patch 3 checks for a bad entry at every level of the walk (Peter). The
  checks come after the leaf check of each level, see the notes in the
  patch. It also returns 0 when pte_offset_map() fails instead of trying
  again (Sashiko AI review).
- Rebased on v7.4-rc7.

Changes in v3:
- Patch 1 also filtered guest IPs (Sashiko AI review of v2).

Changes in v2:
- Filter the kernel IP in perf_instruction_pointer(), where data->ip is
  set, instead of in perf_get_page_size() (Peter).
- Split the bad pmd fix into its own patch (Peter).
- Shorter changelogs.

The problems in patches 1 and 3 were found with an AI coding assistant
(Claude), the one in patch 2 by the Sashiko AI review of v2. Claude also
drafted the patches and changelogs. The tests listed in each patch were
run on the kernels described there.

JunYoung Lee (3):
  perf/core: Don't report a kernel IP for exclude_kernel events
  perf/core: Don't look up a guest IP in the host page tables
  perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()

 kernel/events/core.c | 44 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 5 deletions(-)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1
