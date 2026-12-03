Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324428;
	b=g7JJt434CgU44VukBq7SaSsm1UFy3o5BfbcWVmHs6H2vMKWarmSzDiL0NOM2LjK3gqZi
	 TmG3X7rJBGkiJ6hphva2sI4n87HK/zxR8qy0fa39pjegSg2BKBliMowMT6rFR9vFX/j6t
	 5CNA1XbAKKf7ljElDB1fWkVc9fc+mwbhAg4le0Nq6GYzHybSMG8jssO4OFsZ7cUM2zp3f
	 DUW+NH3P315a30BwO+On4c8T1y21hJelkX1A7f/vF2WYmA+WNU5KdXy7Ddn4UVqFAsbh2
	 KsOFEmzg/d1I1LcMoKU6GWzfI65J+aJ9CgtXV9Q2cE2NzHEHvRyhCAV9ovZeEfE03Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=nFmDzubdCqmNluUXG8YZmKOp4d0aHHiCmWeylR+pr5s=;
	b=dbIJ45smvI/lci5RbSr2Z/tP2EeLRvYRxprYVdMZWRZjTRxn3zqjMxG+P5I5giFyN/32
	 3e4iQ/eeRWVQS5RMJbDjIDaKwQRZRGcr9ui15YUlD27MKL5fjrytrxb+JVt4q3co0ilRM
	 JJW/qkdKpbliG0CCyHt+99hoKo++Xrm11JDlYw3Kdus2s33O25+PMQhbpyETWYi5dh0jT
	 gwsX9+n5seefKe5WF1w8OXBe8X/1A3PKDaxggb7Z/BbHgI8AO4M3lBQX+oYKO9WQBcgbN
	 giZJ9FMAFXt1u7Yns8w6me2RTZZ8KSqdXfefD4aZI1jhrelerR4oiHQ48YfLVQh9RIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=diCqtvA4;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98127606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98127606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=diCqtvA4
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4a68703d177so90753f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324426; x=1796929226; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFmDzubdCqmNluUXG8YZmKOp4d0aHHiCmWeylR+pr5s=;
        b=diCqtvA4qqdfyWSOXqOoBWAGYvz36LvAyUZhA8rF0DCxQ4SWvd1gMmgs5/BG4G2/IA
         0dz493kwpYIzDVzmvZsWv4ZxOu8JKhRmjChe0eg7Q/Sz9Do2SBRTe046X+Z9Eu63xNrt
         N+5SZFvEIvQ5hOclFL5Grq55XTBwz94raY4Q2qYBojj7xDNdeCU1EnPjhYkPmolRrYrc
         iEmC1q9+LqT+vdv7hVM84mCWH/VuChaCXhndkJCCwPBEeAocL6qEHKPjQH3iz1wrGPju
         9tuq019QqM0ZtSel76ELtx65KZQZEqcAi2dV++V0mjyyDpKuOnWZc9M5NCAAz8F0UZ1E
         KxTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324426; x=1796929226;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFmDzubdCqmNluUXG8YZmKOp4d0aHHiCmWeylR+pr5s=;
        b=Xk2n6Y6TAk5k4ac+V8jGMBbAu29ZqWBd+Ug5nfZzPVNkh2j6g6nlsIgj+91zFv7ldH
         cLdzzq9LcXoMu23h5UrYtNBTucUrDEbjvKx20ZZUbIHwPrLtg0l4lnEF+LC9Y4JfHtnc
         PBgJHSOX7ya4qYU+qJD5Q8rRsrKX252CqRQBt41DrkGwz4tQlYhuSkXZpH1OGJiDbb/C
         +ZX9Lu+oSDpBalHwuIr3LtZRnR3jc+NH3B+5uM30BrQEOmAhjbkoZLPxpTudpXIZFmeN
         AWnUER5/3+t2thYjmnxgawJTD9VpnbakgUhjJDFi39g72d2edVxMQG0/UGGIhVaJ8Tvd
         Namw==
X-Forwarded-Encrypted: i=1; AL+hErENiROhe7ujW9xV0VQUOkcQNRQcTrV7ev1zHXXVDsQfeFH6ezxbxQhiQflyfRp27HMLVwkSbf0DqZc+DAU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lWhZ5b0yms8172gJ409u4gzpOJXXbZMkj9Q/EAg4PCmHTNYv6
	cZq/u2E/JN6vVYPOZ4Bf16AneDHcqQ+rsRm7pqpL8evbPZ782WahO9jhcgse44AJZY1ia5YG/r+
	kCmAO1cnGb3qRcKdqWB8/bw==
X-Received: from wmgi21.prod.google.com ([2002:a05:600c:2d95:b0:4bb:7ad9:3047])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4fc1:b0:4bb:53e4:a7cc with SMTP id 5b1f17b1804b1-4bb88820741mr949615185e9.30.1796324426058;
 Thu, 03 Dec 2026 11:00:26 -0800 (PST)
Date: Thu,  3 Dec 2026 18:59:58 +0000
In-Reply-To: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203190007.2431041-11-vdonnefort@google.com>
Subject: [PATCH v10 10/19] tracing/remotes: selftests: Prefix hypervisor folder
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Rename the hypervisor tests directory to "00hypervisor" to ensure they
run first. This prevents the hypervisor tests from being interleaved
with other remote tests which is confusing.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 .../test.d/remotes/{hypervisor => 00hypervisor}/buffer_size.tc    | 0
 .../ftrace/test.d/remotes/{hypervisor => 00hypervisor}/dmesg.tc   | 0
 .../ftrace/test.d/remotes/{hypervisor => 00hypervisor}/hotplug.tc | 0
 .../ftrace/test.d/remotes/{hypervisor => 00hypervisor}/reset.tc   | 0
 .../ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace.tc   | 0
 .../test.d/remotes/{hypervisor => 00hypervisor}/trace_pipe.tc     | 0
 .../test.d/remotes/{hypervisor => 00hypervisor}/unloading.tc      | 0
 7 files changed, 0 insertions(+), 0 deletions(-)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/buffer_size.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/dmesg.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/hotplug.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/reset.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace_pipe.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/unloading.tc (100%)

diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/buffer_size.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/buffer_size.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/buffer_size.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/buffer_size.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/dmesg.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/dmesg.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/dmesg.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/dmesg.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/hotplug.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/hotplug.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/hotplug.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/hotplug.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/reset.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/reset.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/reset.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/reset.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/trace.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/trace.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/trace.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/trace.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/trace_pipe.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/trace_pipe.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/trace_pipe.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/trace_pipe.tc
diff --git a/tools/testing/selftests/ftrace/test.d/remotes/hypervisor/unloading.tc b/tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/unloading.tc
similarity index 100%
rename from tools/testing/selftests/ftrace/test.d/remotes/hypervisor/unloading.tc
rename to tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/unloading.tc
-- 
2.56.1.915.g69d5ec7298-goog

