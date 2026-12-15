Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306369;
	b=gbjAkceEQI1SvQJSmzNtfzVWQAdis7YpZwVZeQaBy08SkwOdouBnH9RF5JgXRZDabes1
	 oW3wsJH88l8rSxVbMWI88GoDquuxU2QffjlEczePG9C5mZobLtkJF2UmJ+b/7ivfVuNiE
	 fl+LZeUQcd5Lug+LZRog28wsLADrkJyQofXR9d5ZENffxGlOjS0nLDFOGcczj2uM0InrW
	 kH7F2G4x3aHhVuK0yAVxoWSvSL6SWmF80XV6g0n/Bn1cApBlWT8jCKUBq5MY8kyuZbvoB
	 m28lo381DvcJB7S103Zsrp2G+1/hU8322f+g8d935Dm830CLrtmyYpTKLWlD7AVOJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2HF3q5L0lTfXpnu3SLBbxojhXDbALCnY7WPsiOxgaEc=;
	b=4mrRT0b1u4EcToCAsGbAe1yZxDSJYxvmuJ2M5SyQQjKSs5nAVVzxaV1Cj7rkGxr4Qj8J
	 rzcGaE+NTSJzNorFVBsQeHQwsPc/9s7r8u73KcE4G4ktfNJehdeUId5TwrtqK1CCqMNTu
	 TP1lzdcU0zzDDhcuQpo3qsYAIMGcxeqy0QRey7EpsFbpDwOXphvoVCF5vZ0cppXZ0EZQ2
	 W7u97Of5yjdSa0ZxFB0+denDl1Jhi0BTjZH+VLmHjB+Ms6MGDwZmZCijwNQ1OAaY40aqy
	 ArnXyt5TStrdGgjrGx6U2PGEUMl7yVq3JdTOHAzCgODz9VdsvAvnTPeifnh8s8F9HwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQA2XW6U;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65DB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQA2XW6U
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so661736eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797306368; x=1797911168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2HF3q5L0lTfXpnu3SLBbxojhXDbALCnY7WPsiOxgaEc=;
        b=FQA2XW6Um+CmJURdYptQi/cVxeC/yovufEfPot1YuN9/LoZg0+PM7K5aFtfx54reed
         +CC4sbmxlA8fLwnlHumJN2rnIzNUeQsk1Dwt5lSe550HjOlOzlENRaxVg0+cD8clF9vN
         cBHUSGqBXYf2CcLZtLjuiERmRpT8XMKRurCsNREkh2y4qRd+bNWhmqXYL8vLvoarwXW6
         PxUFXWfvj+uA7AiLPZCqvSIGP00yw1SeqPnTCqDHnaGFRNX0m7HtpHuJ9lBRfTUOVnLn
         D3w9/TtHr6MBZ5exGi7s3H5XDhNC/vRjooIkxa79tHaMmwbNidymnyc4aoD2m1ZLT0Yr
         KnHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306368; x=1797911168;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HF3q5L0lTfXpnu3SLBbxojhXDbALCnY7WPsiOxgaEc=;
        b=AFoufuuYZLO90BUO2+aQF/KgCx6HFGSpU6LqlxP2SKF91UCWHe+T2tt3QGFiqtY0XS
         rpM5vLRnXYi/vUARwQXCVtzzO7+FWcLPYy786E/yyu3XkoJuaDYMCRXE8TYwv2aZFQnN
         yhUTfFCXKbWL2/5JaM11mz6x+bJej1PmEhsHCgBKcANvAU98PtRVCtGV3B3rCtNIckRY
         f30LaQjIz8L5TwEh+drOm+bbjIiUMouJwiQxrUsVdC34apqIYBWjh58QaCOp6JAa1LD8
         /KKjGHdwbTK77rfzzbNKtuGyVroQOI/HVfF1VGWCxHaHzRz4opqzbZ+VkuEo3xBrA+qn
         pIsg==
X-Forwarded-Encrypted: i=1; AL+hErEUExQfF3QLOdg45AjkkWkHO2f2gTKAXrnK9L2pr32Sl95MbsxU1akWAHrQX4TDb0vCImyDvMqM9a6oCus=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/t5OoQCtzQaQ9ojnnkBw3jXj++kBSnRSj4zAdBAELY1m2zoOG
	4xOzMYAiU2hFWSpqOSPRV+TGJbnLrX2cZOJElYdI4HrG2AaBkemyHy0p
X-Gm-Gg: AZFdTZfm9Y48MjpwF+rxul/0wqYaF5ZvCRvCqinAI3SltWCDAbTMzX5LaCMWEUTwU/B
	nhJKt3cP2/BjJfWe44k690Trd9a8o5q073Rl5JUuda1+ID7KTR9WHksjMU1Lc0mVyjsyY8NYeDV
	WJkwnwEDx1CHE0Qu4KAonfHw80Fbxit92NYl9w09ViBOFHw7xSY0JYi6yhx/ZDnoIxZI+ydZdA7
	0b8Bc64MeHuHDLe5bBNKQa6uqvdghagmAh6c+9/XR10xFT067JZcOQ5FVW2Q93DgHdY54jRlD2Z
	5Uf9l/7dt1uZnF+DdEXJ/M2fZb2hyAFs+6bAVh2LMZti1MixuplZoifiYRrUbw2cQDA1MXiOjfT
	FpjlFs/fVLx2U1V/cl9HpD9uia3FqOs32MDai66B1FHf8b+rn9V0fRkqWNyqolb6MDxu+TgXG5c
	aYhVNSvRbruVJ5cXFpnbhx5i6+HDOjxNsdizFxW5ywTwI5622A0dLjmwywScNNNj61V18dd/9Vl
	kngCyOFB0pQ4ktJrr4kgTNjcl5B47QPmqNjhpb/FAOskU4fU8S75sqDBuMcGUUVv0dEdVaKrati
	4SOaweCETtWH9HSpcqQfv88zAfpedKpyGmv6Hpr0ihqMfWw3NXF9D7G4zHexk1JKMt9Ve2svHto
	aV/Aj/zbII7LKtdzNuLjwuLwFa8qo2ukvQMK7lUBkPG+bRSrJEHGsU3/SbVZMBy77w3DrabvTth
	d+F07+ucuoQ+inQrxn2V5stjH93I7ucrhY/QQ+zVbx2a8OHoU=
X-Received: by 2002:a05:7300:114f:10b0:38a:3963:e636 with SMTP id 5a478bee46e88-38a3963e6e0mr1705223eec.9.1797306367622;
        Mon, 14 Dec 2026 19:46:07 -0800 (PST)
Received: from localhost.localdomain (ec2-52-221-251-137.ap-southeast-1.compute.amazonaws.com. [52.221.251.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm1468942eec.14.2026.12.14.19.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:46:07 -0800 (PST)
From: ZhengYuan Huang <gality369@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>
Cc: baijiaju1990@gmail.com,
	ZhengYuan Huang <gality369@gmail.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf/x86/intel/pt: Fix ToPA output offset for unaligned regions
Date: Tue, 15 Dec 2026 11:45:51 +0800
Message-ID: <20261215034551.2570984-1-gality369@gmail.com>
X-Mailer: git-send-email 2.43.0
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

[BUG]
On a host with fragmented memory, a non-snapshot intel_pt event with a
256MB AUX buffer, enabled and disabled a few hundred times a second,
now and then reports a 16ms window of 270806656 bytes of "new" trace,
more than the whole buffer. The reported range is zero pages that the
hardware never wrote; the buffer is then "full" and later starts fail
with PERF_AUX_FLAG_TRUNCATED until the consumer has moved aux_tail past
the phantom data. Kprobes on topa_insert_pages() and on the return of
pt_buffer_reset_offsets() over 36 buffers and 730k starts: all 14
buffers with a misaligned region had wrong starts, the 22 aligned ones
had none, and 1607 of 1639 TRUNCATED flags came within 2s of one.

[CAUSE]
pt_buffer_reset_offsets() programs the hardware to write at

	head & (pt_buffer_region_size(buf) - 1)

within the ToPA region that contains the AUX head, which assumes every
region starts at a multiple of its own size. The regions are the chunks
rb_alloc_aux() got from the page allocator: each chunk is first tried
at max_order and rb_alloc_aux_page() falls back to a smaller order only
for that chunk, so a buffer can be 2MB + 4MB + 4MB + ..., with the 4MB
regions starting at 2MB mod 4MB. In such a region the hardware starts
d = (region start % size) bytes away from head. pt_update_head(), which
computes the region start correctly, then reports the gap as data, or
takes a write pointer behind the old head for a wrap and advances
aux_head by almost the whole buffer.
Since commit 5768402fd9c6 ("perf/ring_buffer: Use high order allocations
for AUX buffers optimistically") this can happen on any CPU; before, it
could on CPUs without multiple-entry ToPA (PERF_PMU_CAP_AUX_NO_SG).

[FIX]
Compute the offset from the region's start in the buffer, the way
pt_update_head() already does, with a helper shared by both. Affected
kernels can work around the bug with a small aux_watermark (e.g. 64KB):
all chunks then have the same order and every region is aligned.

[REPRODUCE]
Fail the first order-10 allocation of the AUX buffer, e.g. with
CONFIG_FAIL_PAGE_ALLOC=y:

  cd /sys/kernel/debug/fail_page_alloc
  echo 10 > min-order; echo N > ignore-gfp-wait; echo Y > task-filter
  echo 100 > probability; echo 1 > interval; echo 1 > times
  sh -c 'echo 1 > /proc/self/make-it-fail; exec perf record \
      --per-thread -e intel_pt//u -m,16M -- ./sleeper 100'

where ./sleeper does 100 rounds of ~200k loop iterations and
usleep(100), so every sched-in restarts the trace. The 16MB buffer is
then 2MB + 3 x 4MB + 2MB and perf record writes 63 PERF_RECORD_AUX of
260MB in total (272.6MB perf.data), mostly zeroes that decode as PAD
packets; fixed, 104 records of 6.5MB (6.8MB perf.data).

Fixes: 52ca9ced3f70 ("perf/x86/intel/pt: Add Intel PT PMU driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: ZhengYuan Huang <gality369@gmail.com>
---

Notes:
    Testing: builds without warnings with W=1 (x86_64_defconfig and
    i386_defconfig, gcc 13.3), checkpatch --strict clean, applies to tip
    perf/core and perf/urgent as well. The reproducer and the kprobe
    scripts are available on request.

 arch/x86/events/intel/pt.c | 38 ++++++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 3782af40f0..bf148a585d 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -868,6 +868,28 @@ static void pt_buffer_advance(struct pt_buffer *buf)
 	}
 }
 
+/**
+ * pt_buffer_region_start() - obtain current output region's offset in buffer
+ * @buf:	PT buffer.
+ *
+ * Output regions are the chunks the AUX buffer was allocated in, and those
+ * can be of different sizes, so a region does not necessarily start at a
+ * multiple of its own size.
+ */
+static u64 pt_buffer_region_start(struct pt_buffer *buf)
+{
+	u64 topa_idx, start;
+
+	/* offset of the first region in this table from the beginning of buf */
+	start = buf->cur->offset;
+
+	/* offset of the current output region within this table */
+	for (topa_idx = 0; topa_idx < buf->cur_idx; topa_idx++)
+		start += TOPA_ENTRY_SIZE(buf->cur, topa_idx);
+
+	return start;
+}
+
 /**
  * pt_update_head() - calculate current offsets and sizes
  * @pt:		Per-cpu pt context.
@@ -878,7 +900,7 @@ static void pt_update_head(struct pt *pt)
 {
 	struct pt_buffer *buf = perf_get_aux(&pt->handle);
 	bool wrapped = buf->wrapped;
-	u64 topa_idx, base, old;
+	u64 base, old;
 
 	buf->wrapped = false;
 
@@ -887,12 +909,7 @@ static void pt_update_head(struct pt *pt)
 		return;
 	}
 
-	/* offset of the first region in this table from the beginning of buf */
-	base = buf->cur->offset + buf->output_off;
-
-	/* offset of the current output region within this table */
-	for (topa_idx = 0; topa_idx < buf->cur_idx; topa_idx++)
-		base += TOPA_ENTRY_SIZE(buf->cur, topa_idx);
+	base = pt_buffer_region_start(buf) + buf->output_off;
 
 	if (buf->snapshot) {
 		local_set(&buf->data_size, base);
@@ -1210,7 +1227,12 @@ static void pt_buffer_reset_offsets(struct pt_buffer *buf, unsigned long head)
 		cur_tp = topa_entry_to_page(te);
 		buf->cur = &cur_tp->topa;
 		buf->cur_idx = te - TOPA_ENTRY(buf->cur, 0);
-		buf->output_off = head & (pt_buffer_region_size(buf) - 1);
+		/*
+		 * Not head & (region size - 1): the region need not start at a
+		 * multiple of its size, see pt_buffer_region_start().
+		 */
+		buf->output_off = (head & ((buf->nr_pages << PAGE_SHIFT) - 1)) -
+				  pt_buffer_region_start(buf);
 	} else {
 		buf->output_off = head;
 	}
-- 
2.43.0

