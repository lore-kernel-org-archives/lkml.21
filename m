Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370537;
	b=ai1fhBnX6dWBVgdx1Pe95BFCUYRsNxfF8GWvfRrbKfpPzNHRev/klr14LWNpvIV7DcEW
	 jggm0GhVaxy5hkufp/PDkLD5y+WCBVZfTPJQ/qCL7Il+5tIg+Fh7aoPyRVYa0V1tdd3g0
	 daVQUNRZRl6XpLr3YQ+tgd6VNs/NM6ftDOe4ryDirGg6hv7lIOD91nmB9SfGP/MmRQ5A2
	 7Oy9+aHFdBABr2fCV0brqsxbdLlLLDL2tX0utmUw82mVLy07sucD9BoOIN9d9CDf1SyV4
	 yOx0IM5SbGyrTgPy5jVQoS6Kr3uOEqapkbnYBG1UY7SvdmAT9OHEyMPNRvilOw4OxDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=DjTSV6nerL8sLuQTSsgGyAzRRDcwdrU8QD7GLwi5G+I=;
	b=IBPiuqUxCOp2jtTIi2WmAKEokub/MMOUFDQHs4j0p/RhXYrWEm9vWoRqsGnEmCq7BYJR
	 D+AZsKvblNJbPIvyWuJDdCopoJkB7cvg3op1mvPIT8scfAOlVIfuaDb9BbZz1S4AAhXEs
	 aT1QhdL6eyTfaIEdFs8ZJY9Zf4ji78dEwYW0JRbNINHgpZ18dkTrh/unaf56xKm/Z1cDh
	 G216L7PJDbfMMAMa6bO8RCpyY3lbFquj6v2efC2uqL0nmvY465saZspI4yhWzz/Cw2A5I
	 w0IvNlrIIW0z3aWRCKPxu1Po58E8sgbnscVorYAEFJBXB8kHpkx6Csm3jqG+YqeN1YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nzwFrqBl;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C118606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C118606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nzwFrqBl
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-464fb819ac5so1163017fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370536; x=1797975336; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DjTSV6nerL8sLuQTSsgGyAzRRDcwdrU8QD7GLwi5G+I=;
        b=nzwFrqBlXyTLWBmOcOUhQNVYVubTlciPqu4UeQaq7jduRk2Fsua+yXlwN04KZfR5Ma
         nz3jZhoIPw10ST46l57G2Yzew5oqw/qkt88ogaZ/zuot4ovcL97QhZkmcyT2yT7AVfoc
         zYmd6K/BkSzEPNqxZagEpvjQ5WrYoyjyepaOgNfdQt/7eGgVTubiAbSYbBr5+YMLYBTQ
         cFvBb7LftvD2bjytkwu8gPZIm+xwf6l+WAJZmlCVm9PupUGtvMw3e/dG0bIcy3XLZV5n
         0UaUTu75at89V9MJYkGBR4jfAXf2vt3sTki9rMLnQSXjLX1KvTkXtlK9MDf7vOnG3ZNE
         Zveg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370536; x=1797975336;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DjTSV6nerL8sLuQTSsgGyAzRRDcwdrU8QD7GLwi5G+I=;
        b=ILW7CotCaU6ANIh2eZAx7TbpExpIErWwif0XHxU3+pstetbwtJPPHJNhqaVzk2aeDT
         bpHp7hEkbDDCheAtG1MeXGxJzZayYh0gS8Nw70J4loPgwVdvS4mR3KQzH6uC8HzvMEfu
         v1Pu44PhXurUsZCPs8yox3AxWodrPG/XInnVMrT3gpLsxKVbT7dKJkw1rx9bbjfQT+vI
         XArCWFuHdeNgtOH6Hq1nFRVxzl8dZ8rgoLu2eSawtMT6rrgPvl7nnU6Mviu3gw7FIojV
         b0UbLMstiZL5I7el7kCAoscBgRUixjf8tbLlHB+nigOuxOUh2cg0oOlEqB9yYN+yHV3X
         IVPg==
X-Forwarded-Encrypted: i=1; AL+hErG+NnxonbiVVhN1fG+yUGx51sh7U9ZDv7RceEwEGLgMuYVL1JOlQqAw1KzFXcafhQyaxnBEtbngSbJkt8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXSMQ9Tm5b2c3ntEco8Il/2s8I5XJUwaiRA7c0ePdtyY6TM7iT
	VSA9MyVWAyICa1qBpEUIp0G1i7JI9keenkbNC5+vtSHvOMicvQr74GZe3Cp9rTcUW/CoroOaY2z
	FlhrnjLo5yQ==
X-Received: from oasu15-n1.prod.google.com ([2002:a05:6871:e8cf:10b0:4ad:9384:2faa])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:810c:b0:4ae:6f8d:6260
 with SMTP id 586e51a60fabf-508c38f7b8amr1029617fac.21.1797370535879; Tue, 15
 Dec 2026 13:35:35 -0800 (PST)
Date: Tue, 15 Dec 2026 13:35:30 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215213530.1762076-1-irogers@google.com>
Subject: [RFC PATCH] perf/x86/intel/uncore: Enable extended umask for DMR sNCU
From: Ian Rogers <irogers@google.com>
To: Zide Chen <zide.chen@intel.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Perry Taylor <perry.taylor@intel.com>, Thomas Falcon <thomas.falcon@intel.com>, 
	Ed Baker <edward.baker@intel.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Mark Rutland <mark.rutland@arm.com>
Content-Type: text/plain; charset="UTF-8"

Commit 66e2075426f3 ("perf/x86/intel/uncore: Add CBB PMON support for
Diamond Rapids") disallowed extended umask (bits 32-63) on DMR sNCU,
leaving dmr_uncore_sncu with the generic 8-bit umask format
(config:8-15) and event_mask_ext = 0.

The Diamond Rapids v1.03 uncore event list in intel/perfmon includes
UNC_SNCU_MSG_RCV.VCR_WR (EventCode 0x02, UMask 0x00, UMaskExt 0x1,
encoded as umask=0x100), which requires bit 32 of the counter control
register and is currently rejected by the 8-bit umask format.

Enable the extended umask format (dmr_sca_uncore_format_group,
config:8-15,32-63) and DMR_HAMVF_EVENT_MASK_EXT on dmr_uncore_sncu,
matching the other DMR uncore PMUs with extended umasks.

Fixes: 66e2075426f3 ("perf/x86/intel/uncore: Add CBB PMON support for Diamond Rapids")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Note for Zide/Dapeng: Compile-tested only (no DMR hardware here). Please
confirm whether sNCU supports the full 32-bit extended umask
(config:32-63 / DMR_HAMVF_EVENT_MASK_EXT) or needs a narrower mask, and
whether dmr_uncore_santa (also listed in 66e2075426f3) should stay 8-bit.

Found while updating tools/perf/pmu-events/arch/x86/diamondrapids/ to
DMR v1.03:
https://lore.kernel.org/linux-perf-users/cover.1797314884.git.irogers@google.com/

 arch/x86/events/intel/uncore_snbep.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 1b460cf27a10..2e9f66ea2e4f 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -6743,6 +6743,8 @@ static struct intel_uncore_type dmr_uncore_cncu = {
 
 static struct intel_uncore_type dmr_uncore_sncu = {
 	.name			= "sncu",
+	.event_mask_ext		= DMR_HAMVF_EVENT_MASK_EXT,
+	.format_group		= &dmr_sca_uncore_format_group,
 	.attr_update		= uncore_alias_groups,
 };
 

base-commit: 9ab83cacdf4ce4e00c2240dd2e748166f6132b89
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

