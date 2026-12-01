Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142488;
	b=xfqZ92d/TCG6YGspvOO2/2G5Oo+tH8hK5HTFc5Lqs9fnEo2DqwLBEvpWyYrfLD7iCmdA
	 Eb9Adi70kg5pjOV81n5MN809dooyg5qe4UaCDPjIRNv3hvWVcNM/mmCNjrc3OweYezvm0
	 U/zH8QPVf+wZIBF11hHTQ9zidf1zvdm2oFZ/bI6JpTugw3QrdjqqNPd+cP2+VvJjtRcCi
	 wEExdgBjku2dpN+wsJVauRqxWqZzo5BSz7eqnqqSojbavBk6IDAlvbwctRC2ddCFNt2VM
	 3ZTDX5SLewtgTFvz893Vj1LwOP7ugKzCU/3oqoun00q2U065hJqudfpKmEhuyX0tD1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SrdmRQv6JKzbciEp8yXkAQBlIcVegs3FxZm+8KPOvxw=;
	b=VelL2QlJGvXCElP0N0bQ59YGq5paMooSPG5R3FRm50StNTpWkjlga/2N0z0oDUN7hruH
	 Pq1iFm8DeAMMMjzS67LvX7rCPVS0dF7kttwIhNEXAJZdasm2Uywkdqv5QEshlZo3Zgfho
	 dJrNgfjOYnBD5J61YHoeyLUQuMJmqG4HENsTOP2PG1GSk0YSuyywn2c0gLhnVzjyyKptO
	 EI124hQZ+Tpoz5A1NGzt3Dls9rXE7fF+BGBHxk53/zRRRmeYfkh7KmuzRXm5IMIbEVFzH
	 b+7GEhH7VsNBfN3e4sf8N51g2ma4Cbq+uovt9/Xfnvi61xl+xR7P0l787cRMRwOMbhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMYNFFZS;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80802606A680
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80802606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMYNFFZS
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91f0274f88cso157433886d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142484; x=1796747284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SrdmRQv6JKzbciEp8yXkAQBlIcVegs3FxZm+8KPOvxw=;
        b=XMYNFFZScWJhTW5IsZMY1IUNRV2EVb/xPEWnznYlFdYmnccdpl4M1mrixleFWjE4hE
         FHX9jgBAksQIfzPDYrzOTVw5jWFOM+kzYnAa78ooZoNp6nOmS7LWpktjV7FsYNN/hltU
         ytq46sOB2TdpeRUAkAwYSUUnFpaSBCydViFeHQVVOCpw4TGHDy0fkE1eQxKOMEibns7j
         7wdV+U/ODr3bjpKl7uaN6AkWJ1j41Yu8hk8BIIb9EFFnhtQEOK4K0rekIteLHq+4omaM
         e+BmViELwjeHoHpVAW8gI4jJt0Y5lqmsTNwwL9LnuTxOOXbzZpzX5Ji7kPuyiMKhgKOi
         cHhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142484; x=1796747284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SrdmRQv6JKzbciEp8yXkAQBlIcVegs3FxZm+8KPOvxw=;
        b=I2LawSKpiw7PrrDClH1hDiLq45jzrQGi6T2CXyYCegrFQAh6toOWxp0+eF+NEhc3qo
         Ple5vC5P7Twi9XKCiuDzM0HqrN2Gqxv2fDAoLkF9Q+tg8kMfhmNPVh02wy8Cgq/aaT2e
         pLXt3BGUiNvHytSqQUTbZlF71+Y3ZaDZPKnriIkVLt9Orr3QMAZX1Z56a9Im04zpIDqY
         nsuv1PEEEXTLzhG4KDO1oAjsHEqBrvSZMEQNClYOBraSuV3ZvKkTqdpz/+gqzjiCc7Vv
         CXQd1oV/i10A8qiPiDxV/UeqQLZL9Lts8uaROdlf4Y8D9AFIbd5veG/SBi5cQxv1Vfv3
         grJg==
X-Forwarded-Encrypted: i=1; AL+hErGUUU3G/npxj6i8Bqm/48VH2QgB0KdN095UiKDYORzK8Bg97p91cqMi/R3Y+toM0KcIyyfS0QwiTWnaanE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7uI5YZKiO2jgGZtmncyI4hJd/1ap88g4JNeNzmewAB7fWcvw5
	zt2dO9k9y2AezSN/6qwWwEXU3OuPGilNe4RpPs1DaTTNibTfR8FmGLES
X-Gm-Gg: AZFdTZesLVwgQ4ofiRrtFKcPHzkemC4BbQQolFihC1xTmhv0BFXSEgOEtQF0SOqgrDJ
	YkAx8Eicb8tXBYhQEn0V+JTTn7nglWTr+s/P7NJ7oG6cs6kae3Z2TLOwFjPymrUiWS2jkiMLqiT
	1V1cqzniU1sVKQhOt49LKb5tnrM/0dr2G6Tbz2q0/A5gsTBpTMWRzgws6ABk6W7WaPM9b1wwB8z
	7JT9f1j2cvA/6gfnGBcXyyhT0v8wyDgka0ajI6kTB8ioVuXBAu8XzzDOW0pSfZwv3jYFKHP3Dk/
	9KTvGwFGt7p8y5+73xHgNzqQ84jbjrB/G/K+pUKgmNBojWYeXVyuK67HcQ0PvU0Qve3lcBj/Mwn
	oiV9+VgQiM+6fhY9BEdVNvK1clF5P9CMVOoCVXJv9Nz/aRtRBLadjwHF9QHm7YeXcUZC+/L/YCO
	PkoiVrZ6gS5+bCa190dfe+1t1/lbHyFm2r++WLi1RYnac+1IXLqoJMsDYr3E8El9Qfs/3j8GVhw
	E+ScXZprRHFiHbM+1yPfSokPpqICpGhuF9nZIOh/eNzRlTZfWXHo9EXA9CJ3cHya11LTKyBAMCm
	LZZ1irPRyNuPMqzoleH+mp+34bAFgJDnMjZ6tHi60iX0HBKREOZvtDC1+UbQgM8eyuku68r9Wyp
	x8FjscG5OpKF/zzHETdHeUTd3wA==
X-Received: by 2002:a05:6214:85c4:20b0:921:1c48:d6b0 with SMTP id 6a1803df08f44-92134b13890mr499989856d6.31.1796142484341;
        Tue, 01 Dec 2026 08:28:04 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134796329sm324019446d6.2.2026.12.01.08.28.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:28:03 -0800 (PST)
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
Subject: [PATCH v4 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 19:28:01 +0300
Message-ID: <20261201162801.42847-1-ndokutovich@gmail.com>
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

test_prot_none() stores a unique value in every page of a PROT_NONE mapping
through /proc/self/mem, which is a forced write.  With the default
CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports

    not ok 5 ptrace write failed

instead of skipping.  Check the permission at the start of the test and
skip when it is denied.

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
index 31c06c72203f..7ae51f3d2c32 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write got EIO (CONFIG_PROC_MEM_ALWAYS_FORCE)\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0

