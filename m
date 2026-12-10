Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919961;
	b=MuHS64xgkwizFc9rtrUzRMLnAY+AIHFd42m8VaI9XvT9sqNMLP5zR0/ekmJp5ps6M3xZ
	 zMjU6AMKlLXQOMKhMZdzGjHnzWjKIjAs0mLcFi7wO1CDG9WgA0pBGd0t4Az9DvGre5Vn6
	 sPjBjIeqPilMSjNR28XG2m0f93sKyo7fjlQWrd4oSfKwKUiNszkrBX9IW0pRHiEX5Zqda
	 cjFP7eqaIS9yBYwDZYOW0LhhSYkTGLEW9aKisN3MrT7fy6cmfaLFoD41hk4N8hpS5BJMh
	 RK1fUOmgR4Lg6+b91j2fke7H7gbDxqcEr+tuNJurXh6jgl6tQaOgW+GeGF3INblpGIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dht9B8wT9A8swn0YM+L2TzDERGXH+zegElTNoWQ6p9A=;
	b=O5TDx+YA9L9yupUqeNX6p/xbuWJ0Q/aaALNu+XVPOEhHKv2/HUGa6pWovJy/aYh+5KwW
	 q+Dp3BlVl4Wr8CHvAjm85mTCa9E1qOB+qOf7AkK3KEpnELBHgmCsXMIf0H+yMO62mIzQD
	 jw9M0+4MS9V5KIIOGT8GPzgGbFrQv2vaYkrHmdjKbV2D/jOD9RNRGctkofEQgQWYELYxv
	 FMyuDysXUNktnfzipFD9rWhPHlr/Oc5jDVg1jgvXFOK1P6+aEFOyBZOue2vL/4hV0ohyC
	 K9TXy7/GtaLfsVqfhyys3z24jgau1IY7TdWsdaOa85q/lQDSs4xZOmkKNsHa/oKihRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XTOX+wc0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD235606A68B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD235606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XTOX+wc0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so5133635e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919959; x=1797524759; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dht9B8wT9A8swn0YM+L2TzDERGXH+zegElTNoWQ6p9A=;
        b=XTOX+wc0A5pOnuWALkANr8+ibP9hfBMQVDZTaCLCkqLPqk/KWYLZmaVpjAVbQDW7Ye
         8v6rAveXvkA8glvx2Dj6HNqR2qJoeeQp0JXw72mnRohu8vR+9B97V01UtyASUG4TIpkb
         tolq5aYXhrXkJjq6oi6VmE4r6olJagrZSCdo/7VMchHqJ11bvui0qY3qSmqmJTOapVGW
         5T9ytf5KPpDJVn/2eblgOybg1x4E8gj+9RhSRwd/riebnbjH5ZEd0E8njfj89IG60s78
         LRGTLhkP72GvL/ExgsgGUgHC0GE36mZfOBOidmICdPLzM20A/Y6x3xovIGzT6mbKIO6x
         jNcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919959; x=1797524759;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dht9B8wT9A8swn0YM+L2TzDERGXH+zegElTNoWQ6p9A=;
        b=wjyfXjuSsOSz0UTQ6tthn0orE9pDX3NXOq9kUBFCyc8hYFwPWtfCxIWbDpzdGFcD7Q
         KKI+gO14XmTCF5/V9sgQv9k+oC/MQ5eO0j/p4sl5rbZ6Z11qKcCrAOymomuCSBm7LXkC
         VtC6N1wM2QUQkiK35kDAhUz1snq6zKZs3JrZ2oFJeyUvl3RaZb4MsO0B/z7LOvU7q20I
         IUrH1W8um1yM/rWPDPkchdHx2jxBO9VYx9PBxCgquSVf04QObEWuQN+/R1IAS9f49Wjl
         D4EMT93u8hILpNwd95pYcg+wzK1cD6SjvMeph033CWgOGv9/qpNyHSKafOaMaH/Xq68p
         TfLA==
X-Forwarded-Encrypted: i=1; AL+hErGojllasecXhHvOXBAjPj93tHL2/Gdl0exGs9Q2No0xHWJXUTqSIwkXLUNmyBCuE27PiAJjDI7EsvjmzdY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ov13t/Bhe/S5kU9WXdaCrnBUYDFvkXfoyL8BM3TuzAzLbqI0C
	n4DfMPTh+Bfyt3MNrtAAsN5kT/bqYSkBk8wUg28hh6QU+hHlgUgAWYaRRZJtKhvjBJs=
X-Gm-Gg: AZFdTZe0Lq6vy5CmmNYiOeKTUv6hm4YgI4cRv4RPdIX8Gredgs67gCQwsWFxVqkvhhO
	NfSRu+1UbpinnHxiKxgu9IlnCCep6U9RacyLweaaWW+k6ZD37Jf2ZdNARSCGEKDuUmop/B0e+08
	C2G4Fc+Y8Rh2CG6v8oWO6TM63UUb6tl15yPA4YcRKpR85xjJSq2mQ+Zx1pUZ6moCqzNR8pKPa6q
	cVOVovhtG4wOIa0qFd/j4u2LvZeajdscCBjr1YKnHfMdNMee+MRcvf45WyPbgtQ4YfzWkCuygU4
	XgbfHVbuq6GJ5thHUGZOo16C4yQjOIrQE9qU95IxzepfhKnz0xUWc0Z38qc+ocX01ayrvbY2oCS
	etaSZJEOFsde1cJZ8fvyvbFCxCvT85ymIvGLuweC+/lKBVJuMdYT9tQz8oIx3DxwFUfHyglQ2LG
	dcu8URHfNBr4I/YRuxMUEs86N4fJBA054Rs/wUBEtr1pfoLlTym7tAvE1oWRswzM/jdlbOcywYa
	e7LiJgOnH+gPeIsa5RnBGD/XQg+fLPbhc5SF7uuodDBeNTKY5kSFk0vJq8vup6EniRua77Haf1H
	Cm3OKgFsdSadVkCCk/oyF8a87E55+aEqKCDuegAWXZ8h/Uhynhip+A==
X-Received: by 2002:a05:600c:6218:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc0ed65db3mr112097165e9.32.1796919959013;
        Thu, 10 Dec 2026 08:25:59 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:25:58 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:23 +0000
Subject: [PATCH v2 03/35] perf cs-etm: Fix kcore argument in disassembly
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
Message-Id: <20261210-james-coresight-jit-v2-3-981dc795deb0@linaro.org>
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

The script documents passing perf.data/kcore_dir/kcore with -k, but
since it was ported to the perf module it passes that path to the
session as a vmlinux. Perf can't load kcore as a vmlinux, and setting a
vmlinux also stops the session from using the recording's kcore_dir.
Decoding then fails as soon as it reaches kernel code:

  CS ETM Trace: Missing DSO. Use 'perf archive' or debuginfod to export data from the traced system.
  CS ETM Trace: Debug data not found for address 0xffff8000803f893c in [kernel.kallsyms]

The CoreSight disassembly test only greps for a branch so it can still
pass on the few ranges that decode before the error.

When -k points to a kcore, pass the kallsyms next to it to the session
instead. Perf then loads the kcore alongside it, which is the same as
what happens automatically with the kcore_dir. Keep using the kcore
path for objdump.

Fixes: 279b402e5143 ("perf python: Port arm-cs-trace-disasm to perf module")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index 7cf0af5d2780..cb1c7d320095 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -381,12 +381,18 @@ class TraceDisasm:
                 "sample": self.process_event,
                 "itrace": self.options.itrace,
             }
-            if self.options.vmlinux:
+            if self.options.vmlinux and path.basename(self.options.vmlinux) == "kcore":
+                # Perf can't load kcore as a vmlinux. Pass the kallsyms next
+                # to it instead and Perf will use the kcore for decoding.
+                session_kwargs["kallsyms"] = path.join(path.dirname(self.options.vmlinux),
+                                                       "kallsyms")
+            elif self.options.vmlinux:
                 session_kwargs["vmlinux"] = self.options.vmlinux
             try:
                 self.session = perf.session(perf.data(input_file), **session_kwargs)
             except TypeError:
                 session_kwargs.pop("vmlinux", None)
+                session_kwargs.pop("kallsyms", None)
                 self.session = perf.session(perf.data(input_file), **session_kwargs)
         except (OSError, ValueError, KeyError, RuntimeError, TypeError, AttributeError) as e:
             print(f"Error opening session: {e}", file=sys.stderr)

-- 
2.43.0

