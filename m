Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303298;
	b=ddJ+EpSfRDZwjv+ozwAWGSz2yWv/Fu3h1nf64/2qq5jal7ibybsLTw9r9LzNZHgjgYNl
	 WS7CFiyQzWUT2GB9rWl/kxQjUYzBhr2E5U9weEncl/fk+SoJQFRw5hi2HkiFkKW2Yj2BA
	 +D7NsQglOALpsYZMoOADTFRFpGRHYd2kaKAjQyUa6sHB3/eo0ACuKSl9jFCVBllSbJV+d
	 OGMflOs9tYqWm+I29RdiZL/nyxmxklrQDZPdtQmp6iSqXWGQ+ASW7X5tprCHWDzmJkVUF
	 JVguUfKRawJ2lFvfBbbLMxa20FmwY0+P3fzXxCYEPcOYJApgB8UXlxCbnrCaxUdFOQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2CtxWY1BDFx6HBtc3OKbHAd1oynmrJQ7kLaJfQ2UDHk=;
	b=uGO8vigWdLM5hIK/zvN4omSgvo+CKMz27y/j9xaRvh98qRqY8arJ/juLv/fKJ6u5BGUz
	 GVwc6dz8rOdLfxUESkrCgwk4G9/dcVlyZqWG8VyaYxg4BSj9JnQ9s5rmuoxCEynOR94/+
	 C+7Oy+XsC3nygsDF6fggXPRR7spLJay0E9GlzS9F1pJHbsrpBVvLJ9swNFCdoMRHbzt5V
	 DQgNFCiNpH/XNprICHRII3vzCi8aAmQCsts9vxi4xm1r1gaqQvoA8bO7eIHkV8wPL2CKB
	 Ft5QXP4ABg3kOoli01MxSWJ7i+hCyLpopwF2XHACYOsAaI9j2SclSMwhtAeNSSXYXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfV85Fwk;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE228606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE228606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfV85Fwk
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso6371527c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796303297; x=1796908097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2CtxWY1BDFx6HBtc3OKbHAd1oynmrJQ7kLaJfQ2UDHk=;
        b=QfV85Fwkq38iE7jJZP7XzZj+kKTt7eA/U/7GTJLuUJCDZ6c8GhABOqX8nQdD0RK40/
         9NOr/kyaunie/GWBisAul25bkrN+G5KHOD+nw6HWiRuW1yptVtq4qDtqc58Gs1r1LxdK
         G2ntww0lc6ivwS1WccleE1YvYq+JSvm5bnaIY5rB3zyighIOgtlneqEmV1aTcxSXX4CQ
         34y2GLve+r0JC1BRswr4G9Cbwu5irqzbNVtSaucKcNr9lIYNxvV92YEal59eAMNkvyi7
         rg3XqNJUPSrPNIv65mRB575h9gSlkJK6kZ1orhF+KTOf1/E3m7p+wsWLMfL5wJXdPIeg
         up+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303297; x=1796908097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2CtxWY1BDFx6HBtc3OKbHAd1oynmrJQ7kLaJfQ2UDHk=;
        b=vRDyc9OKYYmtrrovgctAcylB9ivXhps6GIKvOiwsvDYSSUfD96inryzjEO7jNuWIpD
         5APQsO+R/Vcm/NPI9Am+wIk4ufd2zHu2ruIFgiMCle5ZpJEn3nOTleu1aIGi66LeO4MO
         tHV665eEkWLYR7wgwQBbx3cdcFespy+KRDF05ZFgkU29yqXBjeyVPX2B6Rv65s7JeA+j
         vz14ofFwTt2wW7h8/AHr7pEWgzKIQDeVNB24W3blPYIvLu7KTRfjCIKyro0/6TZ32wdu
         yZzRnGJcKRXYVllWLbvLAZ5FDRKAoraC71zU1wNtYn3tE0HSc7N2d84GhYh/olMS0XUo
         E0aw==
X-Forwarded-Encrypted: i=1; AL+hErF+Iq54IgjDMM6s6qPOrgQNIOKRTtTmA8tOaoNpBWDaQD4iwyAkvy4i75dpmTJGuHHlk3/rMkxznaRFp7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NZv/ZnzudJL+aw8+5GE3ITy/fwXAs7sy4RKhTLwxpWTF9KfT5
	sw2HSrLj+QEYBCk7VVxsrPy7CY6rAIU3GWqirP7ooMza26eQQCzqcVCN
X-Gm-Gg: AZFdTZcWbOFLDWBKdIUN4SFK5wsNTgRUeeYaMXYHek9ebX9SwIkmLlIHBZi6Tmfci3E
	KDK5J2AnRJAJQjEa/SOi7xcdoNm56dX577XWFxugqXAY9Siz7LF7oKW4MYllC4D/XfEt96W2+LD
	S4UxYn/YTWwvzVdyZlQr0VnKDhjhFKBWgoC0/mV2k/TPh457ZTUxvUMX6Ght3RgCurRCwjqwrBh
	QbT2vcewCoTYfyZn8LnyMC1EY0a1Y8ZN679Csye5hzuvUEgmZrk2QN70cjh87PgJmb90XU8dPXq
	wEzCeHUf2wb3IHJ+QeM73p+FGAcizumaarExgGL3WJ+g3a540oo0nAn3ER/pBtBXWCNakNteXSR
	BCc+O/L0lHFKJhZacPiRqD4690szT2CxSmX7bLkry+MCefBzrsev6V8FIAbXQk/6zCteQ3XvMD5
	BixvkpeSI2TuZq2pU7ohNb/tsNH55CNhSr+Qi5hW6ZkfszYb9QG8pbXYeL4ddTMzp+fZxz5LTzo
	rGKJ8Wc+ARIoaeJ4C3h+uF/qMR++qkPaEtPo5knmzwu816VqvvQyWbrLLT5IaGACU8omYxXV8Jd
	mvbTWjLBNJrZp8/cJ8ZPkZwX+Q+GdPof9LY=
X-Received: by 2002:a05:701b:4555:20b0:187:c940:21b9 with SMTP id a92af1059eb24-1b5568d53d4mr42954997c88.30.1796303296592;
        Thu, 03 Dec 2026 05:08:16 -0800 (PST)
Received: from fedora ([2409:40e3:504b:902a:9687:c84e:8a5:c3d1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm122052333c88.6.2026.12.03.05.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:08:16 -0800 (PST)
From: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
To: Mario Limonciello <mario.limonciello@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Perry Yuan <perry.yuan@amd.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
Subject: [PATCH] cpufreq/amd-pstate: Do not cache bios_min_perf from populated CPPC_REQ
Date: Thu,  3 Dec 2026 18:37:57 +0530
Message-ID: <20261203130758.38506-1-farrukh13hasan31@gmail.com>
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

Since commit 0e850278016e ("cpufreq/amd-pstate: Remove the defensive
check for bios_min_perf"), msr_init_perf() unconditionally reads
MIN_PERF from MSR_AMD_CPPC_REQ into perf.bios_min_perf.

That assumes MSR_AMD_CPPC_REQ only holds a BIOS-configured minimum on
boot, which breaks on warm reboots or crashes because amd-pstate does
not reset the MSR on reboot. On a Ryzen 7 4800H, warm rebooting after
running performance policy leaves MAX_PERF and MIN_PERF at nominal_perf
in MSR_AMD_CPPC_REQ, so msr_init_perf() treats the stale MIN_PERF as a
BIOS minimum and amd_pstate_verify() sets policy->min to nominal_freq
(2901000 kHz) instead of lowest_nonlinear_freq.

Only cache perf.bios_min_perf when MAX_PERF and DES_PERF are both zero
in MSR_AMD_CPPC_REQ. Checking only those fields instead of the whole
register rejects stale limits from previous boots while still accepting
firmware that sets a default EPP alongside the BIOS min option.

Fixes: 0e850278016e ("cpufreq/amd-pstate: Remove the defensive check for bios_min_perf")
Signed-off-by: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
---
 drivers/cpufreq/amd-pstate.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 4bedfbfc18b6..69bfeb923a53 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -533,7 +533,8 @@ static int msr_init_perf(struct amd_cpudata *cpudata)
 	perf.nominal_perf = FIELD_GET(AMD_CPPC_NOMINAL_PERF_MASK, cap1);
 	perf.lowest_nonlinear_perf = FIELD_GET(AMD_CPPC_LOWNONLIN_PERF_MASK, cap1);
 	perf.lowest_perf = FIELD_GET(AMD_CPPC_LOWEST_PERF_MASK, cap1);
-	perf.bios_min_perf = FIELD_GET(AMD_CPPC_MIN_PERF_MASK, cppc_req);
+	if (!(cppc_req & (AMD_CPPC_MAX_PERF_MASK | AMD_CPPC_DES_PERF_MASK)))
+		perf.bios_min_perf = FIELD_GET(AMD_CPPC_MIN_PERF_MASK, cppc_req);
 	WRITE_ONCE(cpudata->perf, perf);
 	WRITE_ONCE(cpudata->prefcore_ranking, FIELD_GET(AMD_CPPC_HIGHEST_PERF_MASK, cap1));
 	WRITE_ONCE(cpudata->floor_perf_cnt, FIELD_GET(AMD_CPPC_FLOOR_PERF_CNT_MASK, cap1));
-- 
2.56.1

