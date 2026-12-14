Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260529;
	b=o67TVRFDV39sPkH1iHbc8RLBa9wVL00rbvVk37dQa0tqculn8GUfQpyZiFfKnQ2AKP9l
	 1VIoEbonpEzgn+C9hox9LDCBztEE3QeNFo1lDnsOowSu7OkX7y6Qx61aRDiPI5lK/J7T0
	 O5Nx9qyB7fa3sp5hepMO7NyHB8XesfBJqQgHujqoZTpts6jt1NyrzCjziSax/5E64+8N6
	 B3l2yGqcz4EMUZzSo9HKOvOo63cBzDOYgfBWB09Sb/dFwIBR5cnSgMYp5WD/hZBvsywoC
	 Yd8fbcZ15KSqJxO6F+8IOXrKvUEl4UN6p7bQ5kLPfR7IxjRGQs4mhfOa46XnJ88TnlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=p6cNgXZSACWXhGj+zDNUF3XVd/uWvbqZX0jGWmaTp7I=;
	b=G1bPmlQEW8wa0Xe/k8qsWzmU83GLb2nPHPcSRR5mNOHJCqobNGjwzOcFdNfuyw8ZbhPa
	 ReMVFuEVXGsrzVIz+5ZsE2zfJaY4W2bQYU3kVrLsi6o6JlmXIL7S36PDgZ+eFopOntOiN
	 scTlPBUKehznVHY1YZiaEYtlxLOZutAJA7vWKkp9i04wWN/L2TCG1O2jNpMgRJmvlXFvo
	 uZHU2Y4acxTqWOLIB+y9Wnvdx658IQiRusMqSMmyp2IGklN1DeXYvwmHsPdayFu+4YDnC
	 KekPWhGo/KLnfthT7MFaSmNjKzZZlZq56ZOwIAbzlQca4kfkhYxStQhAlgnBIMOJwkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M1llaypu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94499606A699
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94499606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M1llaypu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so35355665e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260527; x=1797865327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6cNgXZSACWXhGj+zDNUF3XVd/uWvbqZX0jGWmaTp7I=;
        b=M1llaypu67EHABNsbPcbseqkJmi8lpZqHbymG+UsYj7RPpsVtF3dQi3OQAIzgJTNke
         IWSkYEpAHNvEofFXBVwUBo8SPp656orxwEsdE69eLRd+rIQX5hb/AYvgpZSndRBpJtd2
         Y9cX0uCwzPBk18ISr6/FD/yXr6/lori32lykLPLMs+eCwrDfkMI3dzR72comLBWnz4Ip
         s7AM1Y91bKXjm0G1F6EvFlqhX2Hp/fdnFC6qjsEztXnFiO6yY+w+2Iw4hsuBUbGtsTIV
         CYpJa1Qw7QrLNvEw9vd4am0wZ8q1pjPwEcu6JTRZPVGVlCbW5AZOQazgLFe4kVifs0ir
         MKRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260527; x=1797865327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6cNgXZSACWXhGj+zDNUF3XVd/uWvbqZX0jGWmaTp7I=;
        b=ryQSY1jP74HwIOSau6EAOEmI53t1JrTi2ZOhJ4fqQ+4fUxBJM0SeZzpddoAZdvRCXL
         Fhhjd8sD+b4ArgDlec/lWKuq4TcmZKyPQfcpoEBIMKydhD1+BXKWLLOnCfVX2i0PWzof
         HuRSWBcxhTKcaz7kFgDjFzAAntDBFQUDLQH2t4f5+MZ5wkwhyoHG0qNF+mz79+XguKWW
         v6x540de6/jQ1RT8iQ2/s/4GyGcVNiYNglgE5/QqGp6dHD6RYuZzZ3kqJsN8ipPYEkRd
         UuNg5mnpxmtNxHlBfNx1DW0yIpbzClWUmgcCh9cu2OehD1g+7w8fxQVeHGZ2Lj+nbRns
         PVMA==
X-Forwarded-Encrypted: i=1; AL+hErHpww5OEianUwd4fLL94N04UW9VleFKZQ2ZaAjhrNZ4ZpT5yIHeXa8tiAiX84z3XnCl/GOELDMVcbkY2dg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OgTOMqd9uE9XHXUcdIwui/EcSNsTkK+/tgDGKIluOYNSLxzV8
	UAgbj+4fNCQM0tsvDdJgyJ8KwplN1DQKDHMDsX351gdVz/Xz8tsolJDqW/cvhJSOyCiOxUd1h4U
	Gmkj1
X-Gm-Gg: AZFdTZfRk0/EJhF9+LkC8IlTSvu5EUGdhEQY3VKUg6Pp32pqONf1hLTMQP6DECp3l4i
	2je44eQeal5GhRAULJ0+yqDiJBPGJ5JEP3XFCITHzhhYTUDFX7dL8hWe5RGp8PHAc3KzrY+QzkH
	ZOZP8BzoP4bcGjZBFPZHCaZkAkJJJEZKTuZU62G9fOI26wS/xsCTVyVk5CItW0OQn/zeLT1Hx2V
	K5OM1vpTC7wlgOX8siwbtN7KrbhexEpTSADh0jMetocmjF1JnU24bagz3+fukAFQlTQTaM0VtXQ
	rWuhHKm89DFCzT98uTI0/h5BEztO7wZIbMrjC0AqG+EAH+TxLa/YxRSS+VPq2aouw4vFK3U1xyJ
	3/AzFBPSaHhNhmQQTzn1ZEmv+3ax2y3L8XVNde9BRp6iQw/ESOAqIPMzA9jqYrDc1OFoZEj/lz+
	d0QVNTt/BPQ6NEx7Fi2SOQuBTBT5w6VRAght96VXZrjvyzBXaF/cKwq/y516/eDBYsfkCvJSrqw
	XuFfJzs2J7Pwz3hiJk+dAzu2x0vVICFALOTGeThxZhdrm9DIXkKF8EAfz6Ou+771XQX68cd3ERt
	oSVKJkT8jOOIvSQ0iVpGMX2pNR0mSHg6a4/4k2kRg7i9zdR2x+X0IA==
X-Received: by 2002:a05:600c:83c3:b0:4bd:811d:582a with SMTP id 5b1f17b1804b1-4bd811d5c36mr67253775e9.25.1797260526896;
        Mon, 14 Dec 2026 07:02:06 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:06 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:08 +0000
Subject: [PATCH v3 03/36] perf cs-etm: Fix kcore argument in disassembly
 script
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
Message-Id: <20261214-james-coresight-jit-v3-3-ded477841da5@linaro.org>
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

The script documents passing perf.data/kcore_dir/kcore with -k, but
since it was ported to the perf module it passes that path to the
session as a vmlinux. Perf can't load kcore as a vmlinux, and setting a
vmlinux also stops the session from using the recording's kcore_dir.
Decoding then fails as soon as it reaches kernel code:

  CS ETM Trace: Missing DSO. Use 'perf archive' or debuginfod to export data from the traced system.
  CS ETM Trace: Debug data not found for address 0xffff8000803f893c in [kernel.kallsyms]

The CoreSight disassembly test only greps for a branch so it can still
pass on the few ranges that decode before the error.

When -k points to a kcore, only use it for objdump and don't pass it to
the session. Perf already decodes with the recording's kcore_dir, which
is how it worked before the script was ported.

Fixes: 279b402e5143 ("perf python: Port arm-cs-trace-disasm to perf module")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index 7cf0af5d2780..c74f42837eb8 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -381,7 +381,10 @@ class TraceDisasm:
                 "sample": self.process_event,
                 "itrace": self.options.itrace,
             }
-            if self.options.vmlinux:
+            # Perf can't load kcore as a vmlinux, and it already decodes
+            # --kcore recordings with the recorded kcore, so only objdump
+            # needs it.
+            if self.options.vmlinux and path.basename(self.options.vmlinux) != "kcore":
                 session_kwargs["vmlinux"] = self.options.vmlinux
             try:
                 self.session = perf.session(perf.data(input_file), **session_kwargs)

-- 
2.43.0

