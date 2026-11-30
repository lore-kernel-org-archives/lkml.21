Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043369;
	b=WHbTivpINm1GCUccCP+SL7DWk/dvIqGXddRjdVylbrGyWjN3eaDUYKyTVkmv+lo3azB8
	 BSy7TKnlozd6gCmHxWXeVrnj/N0PyWcs08oNO/7eDwoStEy6Foyt/ddTYtR6962uCSG+t
	 FKGdLcigQxbzAoBfru3Mzf4IRmysCGJGvO2p9xEMndeDCUpooXVjXshFuEU1bHAw1SJgs
	 PGlaU7qZ/lO6ldOLLUXw4gZfhXStkd9PWYje3Shp/EWAwWvAxPom5xWpnr+7OAnByk8F7
	 I42HWJGNuumZ3rKe/9ys2WIivqvWJd4xWIyVoB86DDTar/9OL8rUGLj/0Mfp8LM8HGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=;
	b=Akc8Ci0uHjg8KrI1IdtiWhrceikoIe7ofMZYJR30t3zJrg+hY8aluUB0mYiCerc65Ktd
	 qr1h4c+PKj1u9kz5j5t/APuYJsiBC2eCU1/Zrt8HgGTjIBSKxVFjw5exoAJo5az6948xg
	 lJlNAw93xpJ0qcKCilckKuX2iin2XLvE8UkvNvEjX4yuIcAjTzV7hGvdK9DUz8liUEhH/
	 55FWnPkrLbLl/CuT+3XdLmN5b10Q+JPeOZi9q6oyKIig8X18IW9us9obqnbdyThsQhdKg
	 KAfMcdP+G6mnBbNqWLQEH7FOEZk/VFyFzoJKnYtYAKLvTkUc87NUfMQ4LgPSjD8ysvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j5Ycmv+M;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A516606A338
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A516606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j5Ycmv+M
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so966625e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043367; x=1796648167; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=;
        b=j5Ycmv+MkHg8qlZFPfe3+mp7DoKfW5XbK9ODWlSyhLgwq6fj0ApwPBlqaZDPimAA1y
         7zIveulWenPat4XMvIzwarK4gH3ZsoSmKNlot+d7TPXTJmsETwDFG9nRk1wbysPd229n
         zyIw/Q33WkAC9vxKEiFKDy0ZrCfJA/N9JTqgTPHxTXM6neQDBz7Ux1rx9EJUG63x1sq8
         pCUS9kkdjbZanKS4i7AxVHTmCHgzEScAqGny2MBjadhTfXI3awOlEgnMib0GYQwuI/el
         s26XQG9aeyetX//+4RodZfPIiYrpO9z17tXS/eOLpfb6NXLUS7JvQoECzlzMrzSawJ8i
         8Fmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043367; x=1796648167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=;
        b=C8UwVH+KtVgOtGc5maeOT4lijohe50A0nkpWCifqOgI3M3NZa4OLNHKyY3dUFz2CmW
         S9FMs3c0OvCjcazGNjhU9+ptNCOLqG1dE6ssPTrZdBAmu5vPmloezg0zWeWkjKSS4h3y
         dF5GOEsLPDvYo2mgmZ4oT/oILZIInNYoxHdhVI7vHA1WiARGa6yAl7MlJ/bgkFvinIYb
         zSY0ElEqmidVe89EV4NppuOA72EFeIhAFJNd1lhUcM6OIS1h6qpfzHILqQuqg/MlUE2v
         z5kpAteHHmR1a3NX8ay5SBE+CtD9GZp3hcAnlp9PtG0u77FCikB55ISQXCNa2R+g1cY8
         EjEQ==
X-Forwarded-Encrypted: i=1; AL+hErEaBCDI+0Be99YCsVG/XfImxZP3/qCrySD86NcU8L0Ql/8pbh64yjp0XM36EFk4mu7BoKVag9t2s4+fEO0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SEezEa9nWx47FTWPtnBLP+pTRGLM52XnzIlU71Pd35M2AC0F+
	AuD5eVCL0O5jtWmuDI+ij4rtundrfCqEqyXRHh4T/5SoJ0oSs32wL9pOLYAw5qnyPE8=
X-Gm-Gg: AZFdTZfWph/EiLb/qHhwwObEnpbBMxyYr8KoCKEZvXy4x5BUj2Xpibh3GxR/TepKvxr
	YMNNSaUXCgHXmTXGO3SiiT5kwO4//YPXnC0/KePxh844wqBiD0r5ddht9/qq3RpfBKYEfygGeuw
	PwrI6kjjk1kYG3kk7OoN0HK2V62UQx1IjTq/c3ve0/zgxufHhWiviWF33UMphxoolSQGijMu0At
	0b0itG/g4mi1mVNRkZAtEeVBb4aOzkg1MhF1nOuvZ59fi6fSkPvT+EqmI/sldYqQFush+Ki8PRe
	VWfMQ2zQeKlvlVAPttDKUmk3PYVtddovSbbLlJRWwu/wTvTucXkI/53nUKihDX1/P8Pw+az4jop
	Py6KzULYN8/PGQ9J0rz05z6MoPwOgr9uglHCUd2qsb2iDQiOt6f3+ospaYEVLJ6uA+Zz+Blk9U1
	oGvwhujPhce6pAgpmPUzkUplh8WX8BVdiBCjD51szp/NXG3ajBwCO9+SFklWCrPFybLjaTEAPe0
	mq3VkPJBerDA9bHSJcDd+V0aO5gRmKwg7HLWcWB/8tQ7C4V5OXZBNIfMqhFWuNPWPnOoHceMH1U
	Cqvj6XdktkDZ2IdSNKQiiUILPnw3MzFwLeAdBiAGnetb3rswybx0Mg==
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr663310335e9.10.1796043367577;
        Mon, 30 Nov 2026 04:56:07 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:07 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:19 +0000
Subject: [PATCH v5 07/19] perf python: Expose sample instruction length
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-7-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

Expose perf_sample::insn_len as a read-only insn_len attribute.

Trace decoders supply instruction lengths on synthesized samples to
indicate whether an instruction was executed or not during a call or
exception. Let scripts read this value directly.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/perf.pyi | 1 +
 tools/perf/util/python.c   | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index 087da00728fd..525d34ed08dc 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -215,6 +215,7 @@ class sample_event(_sample_members):
     sample_data_src: int
     sample_insn_count: int
     sample_cyc_count: int
+    insn_len: int
     type: int
     raw_buf: bytes
     dso: Optional[str]
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 18dfe21104f4..abb34776bb83 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -1378,6 +1378,7 @@ static PyGetSetDef pyrf_sample_event__getset[] = {
 	sample_member_def(sample_data_src, data_src, T_ULONGLONG, "event data source"),
 	sample_member_def(sample_insn_count, insn_cnt, T_ULONGLONG, "event instruction count"),
 	sample_member_def(sample_cyc_count, cyc_cnt, T_ULONGLONG, "event cycle count"),
+	sample_member_def(insn_len, insn_len, T_USHORT, "event instruction length"),
 	sample_member_def(flags, flags, T_UINT, "event flags"),
 	member_def(perf_event_header, type, T_UINT, "event type"),
 	{

-- 
2.43.0

