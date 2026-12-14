Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260529;
	b=m58nx6o/PU+buF75WDyapdh4fvRBrNXz/Bisf5GUMioIODnQY8OooMwiVoO/OQLY5E3r
	 qA4zu+aQuNJbHgd4PhhRAvb9T+MYiyYZ1exfQ+wOk3p8f40yz+aIrLlBlq7O5vIEotCSK
	 WWRK0KE89Ei9D09hsiddlztAcvmJ5xwP7efvXoq70qU9YjolTRpXZTZLuDmUyyMJMPf5J
	 g+b2q7eEfSSRgTa2VE58Zrz4uBGqC2XuOnrSxtwcl2osgSDdFRQQvRA5yYg4COEBrBlao
	 a06pUYB//BFYRXhPIp9k+28RWDaTANje+SWDcP0PzcopIwGF/drOVgKJ/qccE5MVLqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PVoPT7m0nDpfolvA42Q4lUP/tawHFelgWyzWUE2nmE4=;
	b=KSAYe7NfSdUKAT9lx6pgCxl4JtelaUIfIKOZTa9vv4pHZhYvq1I5rAxL8K0U6gfyGYs1
	 7h5W93lWL3MA2nTp+tlJEZbAg0sjuhAdVphsY4en0qN1GGM0OICzPxymlkvvc72MtFn9a
	 EuqZzZiof+ohrcmLi2iWUJXkqbzvXzv8QzviEaetvMWaBYsvX0rgxL0yOaVagaoZcvia6
	 6Wv/J1alzTwT6NqNrtiOK1+yiY3IcRYn/QIgtqCSOU9LpyYQg7kUpHbm971T9YVsnzveI
	 tqWJvGrqqi0R4haio1dUFSCOmtKqydL/Il3JMVTZXZ02pp+qYX5UZBaAInzDdJ6abFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zUHrqF6J;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DFB606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DFB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zUHrqF6J
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so29813785e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260528; x=1797865328; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVoPT7m0nDpfolvA42Q4lUP/tawHFelgWyzWUE2nmE4=;
        b=zUHrqF6J/q3IMIJAi4vCylIsTKaIZffkQVm2GAfwbTkvA9QrsKUY9RND/YaSgMmoCE
         O3Wj38njZlkqwWR2k+UF5WD8kC1EwjTfZoTDXx8T2XHGCxFCXd1Su30nI7xYZNkNoD9O
         yHSQfMlQEej1R0DBaU8dw4aVRSQIxLAnSZVsdRKeZdAjYPwwEa56omM+bXZs2w0TKf31
         bCJqvQMZo6T2bxlLlP/l0lV2QpgSNxqJCHJ/2v0M2Gp84+If2LLDK0OZz/LEzYKg6qYi
         tRP9hLrNHenAKvCcoLDDduQkApAmL8+zzYTePh8E1phkxixIL7pMgSTuRhkWKigNT96h
         fJ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260528; x=1797865328;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PVoPT7m0nDpfolvA42Q4lUP/tawHFelgWyzWUE2nmE4=;
        b=hyAGFudJZnYmiB2OH+Z6ARDSFgW4kQlbvGwBldptteEZbStG+5bAzjZOUyCmyDfrni
         WwOmaO5KO0gQWMM8aVb+0IWv7c+mXjXvn3SPZnLZwDs97wRd0HdoZlt15WHNNOTKRxWI
         2iRuJPsx3oG9+oBFA4yZZ9XLwrwrxsN8x1NCDbiKCegXaVMLUtTfukRlSBQ9K2We6u/s
         4xHl8NYqicd30G5NJD1F3Osdp9/JpIdazXNw+oxtnW12xdgCyrdPvA3oiPLFckhNz+S/
         RR8zYd57I6taVvx8BI5T1v2Sm29qd1zz9rOWW7hAVqbJOcD5kfzE+GqHwS7kqwx4RQ8I
         Ddpg==
X-Forwarded-Encrypted: i=1; AL+hErGaubPNgMG8heFXnxAged0VnzsZycsbJ8ZC2RhZT97PmEeFQuoeZvLNltOL7OeYvBWQ/LgcWR6dqRRURZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jOARjRC6CSfjqASbgryuxThoj+HlIOcCGA8DeWijrgnA0ndS9
	7QiokVpWdhyCDjotrNSdPyZJuhELbCIUDyeF0EqGgOQ42TL2O4ZB+e+hWVSfdg9LmMk=
X-Gm-Gg: AZFdTZfcDhL27DJ7IDogdxDRWciCqHDZBN2cjhnyS+s6Q/BmQXhGSwVARJgype37M/q
	OCx69kgoeDP8IeOIZNgyLDIgk3K45bOr69gqHFST14IOhEDHsVk3GWjKbV6a/J/cIkVe+qwzbI0
	DTTzhi01KNsnw7L+Nbv/t5JdD/AwnQS7TX/9fQkx+iWeW04grO/7Yiw8wP+2hY2nxYxqaJH2O4u
	CeMGrvUoWAxNXSjh87acXc2U9bTq6cDCKX/aYIGUo8V+uYnLEbU2+ssY4tg36w73x/Px4Sn+v//
	na+jkPq0m6N4bSx8JyhpojhPSJj61yltiWtnC4HhGP59odPU7uilrFfwZPLgRsp15iFgBNsaQ49
	/eBx14h0KObXvlBkUYUW9nZS196nG9eymnF+rjKUiQewibIb1qAukQCmF/VjlESlK+Umae+zLU5
	mwuKtr3E3ivouwbahe7jAj2FBLUjkIa03xba1FVovm0lljjeebfhlBZwMSxluqy6oYwyOsQBg0O
	1YOi1tBvCjANpsLjNj7aPy09/OdYZAJwmwpGsmDe394Rw/efKK07e4i5y1uxwjb2BQhRlATK3tl
	9/0O/jfUab2urrrxXs/Q/yOF9+JACmUT
X-Received: by 2002:a05:600d:82d3:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc3686ef7dmr124823615e9.5.1797260527941;
        Mon, 14 Dec 2026 07:02:07 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:07 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:09 +0000
Subject: [PATCH v3 04/36] perf cs-etm: Disassemble from the same kcore that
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
Message-Id: <20261214-james-coresight-jit-v3-4-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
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
standard vmlinux paths. Fix it by using the kernel DSO's path when Perf
loaded a file for it, which is the kcore for a --kcore recording.

The test already used --kcore, and now that this works automatically,
drop the unnecessary -k from the perf script part of the test. Also
update the script's usage documentation to remove it.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py                      | 9 +++++++--
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 2 +-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index c74f42837eb8..edc375b97c98 100755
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
@@ -105,6 +106,10 @@ def get_dso_file_path(dso_name: str, dso_build_id: str, vmlinux: Optional[str])
             or dso_name.endswith("/vmlinux") or dso_name.endswith("/kcore")):
         if vmlinux:
             return vmlinux
+        # Use the same file that Perf loaded for decoding, e.g. the recorded
+        # kcore. The name is only a path once Perf has loaded a file for it.
+        if os.path.isfile(dso_name) and os.access(dso_name, os.R_OK):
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

