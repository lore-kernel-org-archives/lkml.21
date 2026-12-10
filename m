Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919962;
	b=qVGM/yBMG9armPANC5DRWfLxWZL2gM1wZNPHSULNF7KPSOyY/kvmQpTfAC2kA7cHt1Pf
	 Y8grr2UOlU3iW9fnd8G4lw2gfbGUoisqJqXqxpeWi0uYQP77U0N9ZmEC8dCwihjRVfNe8
	 qn58of8aFqJub2znKMjjCkmBQJYo/00w222WIObdARmO2/ENlcgrKNDdE7JFRlqI7hIv7
	 Aju78QvNGm8e9kB79B3emMEDrBYtmW32DJuqvmCIJfbdJHqyXtJibdBv791Qz5IvN5Q8z
	 y9AIuiwUIE17Px5fLUyBiI+g4I04eWJFpDLaoicA0bttIRHRLA1pgJutReCwzArlr9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yKj+lm/FXwCe4HwWyxvyWTUJhzwQt+ZyPcntR9r20l4=;
	b=p27mplBvC6yraMkd9e93S6XSYupIM+j3yo9AVeu6wLrFCMHgeGvgsJMFO7+/DFtxe6jn
	 topn83tqj4lIdARihigH7eqc8Ltp+kxVNNLYdbTTo8MnuAvQ0IuKhjpaspoyAxCVXVm2x
	 MdMY07JEhA+94UwkjLh8GZylLPTqmUIXu35trlCrQJOLA+5CLMjh3MiQ0cOT+D5OP5i29
	 8Zb+pBeN1+xfyMR2uEpk8QMew8bZ0lsmWgFdNaLFGr5aM+LvfawllwFX9KJ5EVbRWkMHa
	 uRD3/oQpbi3C6QfB9DV2pKSodAcgd10rL2vIrszy1ozDH08dBikIKPe6wdNXEQdrQGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d0fWyudf;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6F1606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d0fWyudf
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e47347279so1463222f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919960; x=1797524760; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKj+lm/FXwCe4HwWyxvyWTUJhzwQt+ZyPcntR9r20l4=;
        b=d0fWyudfAXDJERusbM7hat3N05GfqEAZs5lBiJ/d2M4Kprd24rIeHr6/KG41OATxQY
         Ho1I7DwwyBuM2dZN4FrizQKDpVF+rY+vCWdJiZXZO1Y5VFnaQEWKX5nbZR/8aUC03T7/
         JHe+C0EXSyEBIEI7Vm9OOb1URZPfuat8TjSDbi42DTWrmQgmsKQ+bIyG/wM6YTmizm4e
         L8H53zN5okwrDBalbr5TEa48BHj4DRkZ5trZSXCyI9HKQ1G7kilVKSJEr1khq4Oz99Tc
         RT2qYPedXdbRCJqrPxj6JeC0YaY2ea0Ncchi23Gfg/gl0SiN+5zxaobd+xN3kxBQZnbH
         lMUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919960; x=1797524760;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yKj+lm/FXwCe4HwWyxvyWTUJhzwQt+ZyPcntR9r20l4=;
        b=x/H9dPR7tQ9kE37VqwdJuvEhQkP+UNyNfI7UkOOh2nyVIp93wElDDoCiyVRWMFOldm
         ftAUS9xPLNqGeN678SEnpxgIKxh6jFuvfBeVJLa+ZRQK3sbjRfRHNGexd8JTegRlz4/f
         4JKyJbsiocrX7xnYyCKZgnhCq08iSFt3Y+Bd2Aipdwzsi4z5FqLNz6G2anrSnCbCAZrA
         VAIVsNl2bSkkCIeHuOEh1eCEuDu9B9C/LWG1dZMzwdAz1qI6SuHKlBlO8h//6Gso4xIH
         Yrs69+Lj3cxQNz+cweVDh+OT/2LSXGWZtEOUBMvHmSy16y/X6t8jbb68OWdRrhDKJI6L
         8OBA==
X-Forwarded-Encrypted: i=1; AL+hErGi3orpEgxU0Nj4Qr2q1eYofCF5rtq+rkkBcHg9arzk+PyElUIwsiomiTXJbM1uEKMwFzTupHG4w+9ZZNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiCE0BybiHYGPGwRc4FpIOYOQtXY4mHxqOaVp862V9oyd/kdGs
	feJeDK5n0bUdidV1k5N5uFTg5Y0335+Cvu0vptTcSHEIThpI6kBla7C564GymENF/EA=
X-Gm-Gg: AZFdTZdlzfJy44T6Lbe9PPs+r99udAHNMHa4z7++W+pscAMJH/iO8ETzgRnMIpk9HZc
	j5rvKZjXHxqITTW56Gz5KTgpzDkWq9//Egn91QiiUT6JnPR/K//0B4i9D8zUkLC0bv6Pn21FR4R
	5vBaNHh7bcTX68wC+vQK0KrNUGdJcXGnvyOrOvLCO8BE4DebYycCU9VJS8LV65ZKot/szYunySS
	XBBftR4zeQE5xdb88KYUXrbY1KvmlVimBMLuz7bHOxeRd/LIRwrmZ/QJofUtzqrfvg2IS/kuFv6
	zi/Wk4h/uEL7TyKqWlm9ZKRH9qZZubz1nIuzQaTVFiEGnaNorfbJYMmZ8jb+T8VzzwYlyD0l83z
	q0cvGGKauScnO038cQKHCUNso6nzFLtqVuWx3JN1pcsZ1Mzpy73z/DygP2U/L0JuiyfYoC8+MUa
	T8D3YeV9Aor7VtFRUCyameBRhUlZjVPQfpxR2Iey61XyC700+8yqRMO7wtD1gaSao3hlJyCqGq4
	gLHECUc+axxJYJh+J+93ZFOn5EM9x0FP5SLTdyiyv5QlWmmnGsObuDhk1HDrEELVI+Ie6bhEFfZ
	NFXVnLNIrwnA++wOLgpBuMaYiD1USdCV
X-Received: by 2002:a05:6000:4411:b0:4d3:8d53:3309 with SMTP id ffacd0b85a97d-4e0483c315bmr8442616f8f.31.1796919960006;
        Thu, 10 Dec 2026 08:26:00 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:25:59 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:24 +0000
Subject: [PATCH v2 04/35] perf cs-etm: Disassemble from the same kcore that
 Perf decoded with
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-james-coresight-jit-v2-4-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

When a recording was made with --kcore, Perf decodes using
perf.data/kcore_dir/kcore, but get_dso_file_path() in the disassembly
script ignores it and uses a vmlinux from the build-id cache or the
standard vmlinux paths. Fix it by using the dso path when it's a kcore
recording.

The test already used --kcore, and now that this works automatically,
drop the unnecessary -k from the perf script part of the test. Also
update the script's usage documentation to remove it.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py                      | 8 ++++++--
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 2 +-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index cb1c7d320095..fee2ca6e22c4 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -28,8 +28,9 @@ Output disassembly with objdump and auto detect vmlinux
 Output disassembly with llvm-objdump:
  perf script arm-cs-trace-disasm -- -d llvm-objdump-11 -k path/to/vmlinux
 
-Output accurate disassembly by passing kcore to script:
- perf script arm-cs-trace-disasm -- -d -k perf.data/kcore_dir/kcore
+Output accurate disassembly of a --kcore recording (the recorded
+kcore is used automatically):
+ perf script arm-cs-trace-disasm -- -d
 
 Output only source line and symbols:
  perf script arm-cs-trace-disasm
@@ -105,6 +106,9 @@ def get_dso_file_path(dso_name: str, dso_build_id: str, vmlinux: Optional[str])
             or dso_name.endswith("/vmlinux") or dso_name.endswith("/kcore")):
         if vmlinux:
             return vmlinux
+        # Perf already loaded the recorded kcore, use the same file
+        if dso_name.endswith("/kcore") and os.access(dso_name, os.R_OK):
+            return dso_name
         if dso_build_id and dso_build_id != "[unknown]" and len(dso_build_id) > 2:
             bid_candidate = os.path.join(
                 buildid_dir, ".build-id", dso_build_id[:2], dso_build_id[2:], "elf"
diff --git a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
index 404317c2b96f..bd207507da30 100755
--- a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
+++ b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
@@ -50,7 +50,7 @@ if [ "$(id -u)" == 0 ] && [ -e /proc/kcore ]; then
 	echo "Testing kernel disassembly"
 	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,128K -- touch $file > /dev/null 2>&1
 	perf script -i ${perfdata} arm-cs-trace-disasm -- \
-		-d --stop-sample=6 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
+		-d --stop-sample=6 2> /dev/null > ${file}
 	grep -q -E ${branch_search} ${file}
 	echo "Found kernel branches"
 else

-- 
2.43.0

