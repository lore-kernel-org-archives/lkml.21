Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393824;
	b=INJDmnzGPxDRbDJKGHpZI/YU96nuBReVpQENmBSqmqe99keXb2RDB7SzZA/546xhtcrA
	 WT6yOIY3SUdCersWiXaMRTYonaoW6q861tT4o3Tk9jafolLbT6yz35XqFkNNA+wl6g9pN
	 D1/RogoSPn02/HBnqABJnGejotQDEypq0aQ8j/uDnf440EoTuSGSCuK/PsqKRa0+hN7CH
	 EWvsvMvKF+cxMttVV5BgZw8Ampp94G9X+hugYal8phuFex8XuXxA0+yw33XTtkqHwk4C6
	 /1qveIyFHjIy20n0gRh4AAvDHLCL3MN2hFBrHAYwlZaz6zzdUp6a/MBTb9By3Rl3Itg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iOCsK+cklrVOnU8Y3taHwflQ4A/g/nsOXTkXfB7aO/8=;
	b=aKm8wl+H1M9+s6D+NxMvbMojUhMHOqcwaeolLisiAZtgC8Lb/psJvi0nLjg3cJTOlPK7
	 IR9K6ewkuY4AtCB4VtSZc+2mPOsxcVRoe5r/BqAgdp1JdKDj8U0lOOzap0QQuwNt483B7
	 BXA/56SBjcNt6OupVRDGgd1z9i+Vrm38LKXVlPmTmQnt13wBVIfwWbWViR8vgRf+/MGGg
	 IS/Z9RgN6ODQslXQClsatN8WlkPsy4841wD1r8bQrJzO8Caay0abigNt3UiKmJv6LwuEi
	 9+FKD8ZXDk+77hp0Hf6T70mkxf1meyWT/1msYgTFWkLeoDbPaCV/G7uPH2pCaEJQQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiE0nSS3;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAFF606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAFF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiE0nSS3
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a4e434818so841578eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393823; x=1797998623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iOCsK+cklrVOnU8Y3taHwflQ4A/g/nsOXTkXfB7aO/8=;
        b=eiE0nSS3ETFgXptm0KOUF73ZItM3eEc+BQP+TRKxUUYpuhc7TEMFJGOg+jbft7KPYo
         G+PbkYr9DTn1elinchCvOjcjS6l0g18pi6+HC7A6kIg3ycPx/fNEaY6oxOpz1xkeaNUM
         vYpj4FlC8h0T6OHN5sTN+biV264KtS/r7yKPXfQuABFBkj+MLr6GzSoSoHMoPIfp9EsL
         03V0/2lRVtifpHiHjTVn5e3nMsiM7pQB5M66+k1DBAx2WMUQwT7ShtXcfFHfbeYD2l4q
         dNeglU4OKm0cOMuYcN3SET5aByTZLg/zIQk7Mg1gSfInUmhlGHQw8kFClLIUAaGolhXP
         cYLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393823; x=1797998623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iOCsK+cklrVOnU8Y3taHwflQ4A/g/nsOXTkXfB7aO/8=;
        b=gDHT/+a2NR3VX+drJx7vIFc+p374c3wCi/KhfU2bfffp105O8hTvhqJlvTrvRMIvIv
         texQzwjgSuqwB7w0FKAIMT2ml7QhzYq8O+n+BMYOldvthkZiJ48dcwgT9ozhPYcVmZ8x
         Hv7kayVs7G1SwjsWt3HyvNSLP6SgIPIw2bulhxAyscmNkZqKC66kFr51QM22WiJSzPsC
         BhOU4sr2ZgXSfqB2Yy11tAn7i/XV+pECwjESpWm9BDzaQWL8/kwwgIh5wwaNL65ubect
         gVznDQ9qgbRC8OIHxzGZ4sj+e4xhPHWMYAqPsx9/PJC0Cct5fjVBqZ1pPuU0Qipwkw+J
         Yg5g==
X-Forwarded-Encrypted: i=1; AL+hErETUjvo8H0scurXu0pWGE1Ah0DCvs6+Ry144KtKpFZBXwydS05F5xSKrAVz5B12GXgV2bx87sBJlHKpEhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9cHS6kfr7csPD+Q7n5B4gQDf4wwGAwFVRwGtAG1TmwzazblUi
	WnRnJbpT0N8fQST81xY3rzYKXGhfje1hB6284kn8FS+qc/J9dZBQL8J3
X-Gm-Gg: AZFdTZdfIEzifaGeKxZB4Lq92HPDQOBcZFjXXGXNeJoR9yWRxqFGmBZm6fV2x3BQvp6
	s7Gg3UgC58kW+vyboqwkLgIl0LhapzIoJS/n69VdcUyHGeJ58U0JfHhAkryaz/OJdVmPv41n0wX
	sI6EAHZKkwsQM3AsaMFm23KzhidPmORXeq41DKjMhaCBQim09XCW+l4b9n36X87/GjMjo6lFABR
	GJ4TCpOvwsbEXJ+3zNVrevyFcfd8YJwWRac6lfnjCWHhABqoYyQPWZcemwGePYLEdyQjCFfFQrb
	UZQm/EWxsBbQ5ed7ju5tla9MAOlAkRWpqSBy/szRK1PMPZraNurPLDRoWZ6A1d3pyFlTwIUo3JF
	nX0dri35P+21EeFcydtrPfZTkwJXLVV2Gu7BBU1wAWE3WQOgCgg6SE/EzEgHLKD1FoZ0cJ3gP5q
	icOchvRFSL52dunZLN/VcZXhJWdT5gRayRlnnYPgsBGJ20aygQXpLv9VQ9BQQ/fgmZU2aVx3yjj
	KBKzXNwtqzsLCCw7R1thFhceV77FUvFo77p7240IhG+fiP3vPUYsVEfiOMe/ZCpLG4P9F3L6YTN
	wwOYKxCjw2S5Y5/nd2d6YMIFU7Phv3y/7H03WEny/93Hp8zehlG+pfA0sAG7tAYYVEv0ZRhYG7g
	xoyCeDn4mtRqd9Hg6ixPAGUk=
X-Received: by 2002:a05:7301:d595:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-38a570dabb2mr943919eec.0.1797393822652;
        Tue, 15 Dec 2026 20:03:42 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a65e3bsm8722314eec.25.2026.12.15.20.03.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:03:42 -0800 (PST)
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
Subject: [PATCH v4 2/3] perf/core: Don't look up a guest IP in the host page tables
Date: Wed, 16 Dec 2026 13:03:31 +0900
Message-ID: <20261216040332.7195-3-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216040332.7195-1-ljyoung04@gmail.com>
References: <20261216040332.7195-1-ljyoung04@gmail.com>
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

For a guest sample, data->ip is the IP of the guest.
PERF_SAMPLE_CODE_PAGE_SIZE looks it up in the host page tables as if it
were a host address, so the reported page size says nothing about the
guest code.

It can also leak host state. A guest can run at any IP, including the
address of a host kernel mapping, and a guest in user mode is sampled
even with exclude_kernel set. On x86 this lets an unprivileged user who
can run a guest (access to /dev/kvm) find the host kernel image and the
direct map despite KASLR.

Report a code page size of 0 for guest samples. The guest IP itself is
reported as before.

The problem was found by the Sashiko AI review of an earlier version of
this series.

Fixes: 995f088efebe ("perf/core: Add support for PERF_SAMPLE_CODE_PAGE_SIZE")
Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
Cc: stable@vger.kernel.org
---
New in v4. v3 instead hid guest IPs at or above the host TASK_SIZE_MAX
in perf_instruction_pointer(). That also hid valid guest IPs (5-level
guest on a 4-level host) and still looked up all other guest IPs in the
host page tables (Sashiko AI review of v3).

Tested on v7.4-rc7 (same setup as patch 1/3) with nested KVM, a vCPU at
CPL3 and a cycles event with exclude_guest=0:
- uid 65534 in the kvm group, exclude_kernel=1: guest IPs equal to the
  host _stext, the host _stext + 2M, an unmapped host kernel address and
  a user address are all reported as before, each with
  code_page_size=0. Without this patch the first two report 2M and the
  third 0.
- root with exclude_kernel=0: guest samples report the guest IP and
  size 0. Host kernel samples of the same event still report 2M.

The extra should_sample_guest() call is only made for events that ask
for PERF_SAMPLE_CODE_PAGE_SIZE.

Not covered:
- PERF_SAMPLE_DATA_PAGE_SIZE, which this series does not change.
- s390, which does not use the guest callbacks: its guest IPs come from
  perf_arch_instruction_pointer(), are only reported to events without
  exclude_kernel, and are still looked up.

should_sample_guest() exists since v6.13. Older stable trees need a
backport, which I will send once this is merged.

 kernel/events/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 6212f9b88..a7b6f42ed 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -9025,7 +9025,9 @@ void perf_prepare_sample(struct perf_sample_data *data,
 	}
 
 	if (filtered_sample_type & PERF_SAMPLE_CODE_PAGE_SIZE) {
-		data->code_page_size = perf_get_page_size(data->ip);
+		/* A guest IP is not an address in the host page tables. */
+		data->code_page_size = should_sample_guest(event) ? 0 :
+				       perf_get_page_size(data->ip);
 		data->sample_flags |= PERF_SAMPLE_CODE_PAGE_SIZE;
 	}
 

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1
