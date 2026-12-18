Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595890;
	b=0K5vDam9m8iIXYj2A49wUVbQdgnxsqrJedNBGjhmDvYzhKVTS50PXe+VVIGiYuvICsAJ
	 eux8cw7VDFSK/Hao+NTqlw+MT/XE81C1tiNkOR13ep+IDaq2p5+/Xb7iIoTQgAJvP66/j
	 pzLlWJwRuhWAQdiOwUIApaW6b4AnTOwNm3pZPhjRknwHLWo4zSL6lv3tChClmeVepLh14
	 3ukMTMMiWCBRh6FB7hhZTKLtoRA98d+zza8ZxX51Oxl468N3x9vJe74uDMckL1iJoynwf
	 gJZd0f/2vE8cPE4MoZZs4Rboj/xbnc5S6oS9BAusDyC7RYHiXTpFylNR2Cn35MFU0JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yS6p8EK+dwkpaXeknnDxFD26USopyMFdfi0gpdDngPo=;
	b=3AN2AmGiCr2bTvuSThNbrI/G/ElzVpLVWQqETkSoGW9KXdn95EIdA9VkHBzfoKLsP4Vy
	 /Ek3MHtEyy9+e8pXuKTB6UoMXYBaxq94eDXdaSg0bAej3DKDv9znbn/k+dSSXLujewMJQ
	 Gg66peL497K96WneAGngNDrV4qcoOFQtIyzpkJ86cFUd5ZF2c9LZf9wkyPz9FTG5iJAfj
	 Zp0ZdzeDwItZGAbAgz14KDY7TNH/EtiO9CFYFgxwT0na4G6TxsYd6SikyFU3HruFAX90q
	 A6NMhyc7w1809sDx/JEvX4E83lXOEjFKn7mRXPl/Uq9Dxl6AUb7fMw/9gOhFcgzhhuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onMVu94O;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28B2606A6A6
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28B2606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onMVu94O
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f55f911e36so4002045ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595888; x=1798200688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yS6p8EK+dwkpaXeknnDxFD26USopyMFdfi0gpdDngPo=;
        b=onMVu94OeHGCGGpZQ8AVrS3FukJOvFlXGkIJh2SdsgD6C9msFV++igmG/3NUD69Xxv
         jctKVYM1S7MOQrEnsUyuz818FEekmj3w8kzY8M51XO5J8lQ1+PLSq8OplbWOcWsyySoK
         gLvN6RL5TUkVAgRvubGgUCd5NO/Y9xABKpPg0z5wW4QL5pQl8XJ6qgUv/cyLb5AIgfex
         7SHJ11RF1Gr99wG0Dgljsu4KPE6Dtd0rgT6JNDeN72KH/76xzUArnlT2dI/BJr8NEbhb
         WQmOLvf2lLvZOkUZ8YZ9n5J0ypUWuYPtHocJ8AZ74b81jJ1i2wTgQUi6nO1Q3frwxqkP
         7dnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595888; x=1798200688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yS6p8EK+dwkpaXeknnDxFD26USopyMFdfi0gpdDngPo=;
        b=kfywNAI1Vf97ZjcUpxX4dKqNOLbi09CefyeLlOSEyGh9d5zdI2WlTsAfOeJ7k+867T
         wQwcJxltaAsjUoQmTcyXCxJ/JRHDw/8nEElqLQbGFZQXYr9WO+VHd1eEJdXJkWuR5gmX
         u2llK7eEMVjuTYQts5G0vGlD7sdk3cL5UvpYV2fQQa+hDIvBv4ORU6LRSOFhQB+BoKua
         EGCjSMEpsnxLMnzLOiFvnuGPKcV+s0KzyYIIfi0OUbrLFAFMT/3gw6ysuVrDYMP3Oi65
         EifaHees1bru1g9U5Q1nbyQNsTCctUWgo7B5323N2H0MI0DWgPK8OcU3pfApqdDWb3mx
         VYJg==
X-Forwarded-Encrypted: i=1; AL+hErEKWxVayeH1HBG5MCi2d7aklqI7PvWs1QU1FhZrLAuVmrR+m7mi0nSKplwzDAEu2PQdgJO+Y1GtyPiNtmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzL43OCHDTnL4N4gv3ppUQ76DYpSH7RyPP1HUsbA9a5p5KNpp3
	sqEpMppJbHsMdXrpKYHkKaOB/bLD1lraCweTVxVbzoqYS4oYeFV+VkhP
X-Gm-Gg: AZFdTZeCBTTDZW4crUuxR3lJyjUy/yz4yVwpVQ4XTawjaeu3Z9dj8bIW4YJspv3vxtS
	7AhUuOGh1Z4pZ1k7TQOLPT4FD36SDheppmrOJvYYxzFL8i2oF6OiInd2EK68UQNxa1fAf4D1a3a
	4I44itSf1rV5nOdlR/sTR4xEPidfMAtX3miahP32O/12xKmTyqhkylILwJlT26TBfbJguCk+ZyU
	jzH0AoyOYFGhAhAgNo4z94hDGX38vvHkJGRF+NLgnP/D03cWa15WT448fu9tqscaEOFA9JfqFtV
	RbVZjN/wshX9HGehsl0mtns7Un6+tmeU7LeHmn2075xI+hpHJvfIU5o1NAKMJGtxXTT7uhvgCTl
	KPtgyLkV/o7b3GNICsokHR+CuIB08IVWHMsKbb8nVqsult1HuVbsDTw9mrTFpXS5uHLD0UU67BA
	IezTQSxtL3v4yxGBOpDkyMJ5LpmUBQ83mxX1T6r/yYJY+0K3GSsMu45seNBD34bHZShjMlENmrk
	/cXxXBKt+BTdsv8m7QdbwuQOhbl0J9j1dwX5mdcVpXAiPbvh1RTV9F3F5hly6O4+kJ4fkYrxbxC
	cWNgoQY8u4HdOeZhtI8CpK1uq3yr5EkYbU48ZmuXPRKtUeiBg89l3H3EugFuR9OcieR9SuaqL04
	xetysUw==
X-Received: by 2002:a17:903:1b28:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f54888123dmr34640685ad.2.1797595888076;
        Fri, 18 Dec 2026 04:11:28 -0800 (PST)
Received: from gmail.com ([159.226.43.7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba4d97sm95466585ad.52.2026.12.18.04.11.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:11:27 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	dapeng1.mi@linux.intel.com
Subject: [PATCH v2] perf/core: Keep the file filter count in sync with the list
Date: Fri, 18 Dec 2026 20:11:21 +0800
Message-ID: <20261218121121.59708-1-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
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

A failed address filter replacement leaves the old list in place but
resets nr_file_filters to zero. Successful replacements can also
accumulate counts from earlier lists. The count determines whether
applying a filter needs to acquire the task's mm.

Count file filters in a local variable. Publish the count together
with the new list after parsing and PMU validation succeed. Clear
the count when freeing the active list.

AI-assisted review identified the mismatch. A host-side test of the
extracted parser and list operations confirmed the old behavior.
All 19 cases passed with the fix under both Clang 18 and GCC 11.
Hardware PMU integration was not tested.

Fixes: 6ce77bfd6ced ("perf/core: Allow kernel filters on CPU events")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
Changes in v2:
- Rebase onto tip/perf/core (d3d51ef346fb) as Dapeng suggested.
  No change to the fix.
- Send with git send-email. Five hunk headers were split across lines
  in the archived v1, which made git am fail before applying the diff.

v1: https://lore.kernel.org/r/CAEkJfYPj0S_X0YRwFy0JmeM+GBAk=tGfVJ9hKFL5wTfy4TpEiw@mail.gmail.com

AI tools helped review filter replacement and draft the change and
commit message. Codex also reran the host tests and rebuilt
kernel/events/core.o with Clang 18 and W=1.

 kernel/events/core.c | 35 +++++++++++++++++------------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4408a62074f3..6ed9929d96cf 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12060,7 +12060,8 @@ static void free_filters_list(struct list_head *filters)
  * Free existing address filters and optionally install new ones
  */
 static void perf_addr_filters_splice(struct perf_event *event,
-				     struct list_head *head)
+				     struct list_head *head,
+				     unsigned int nr_file_filters)
 {
 	unsigned long flags;
 	LIST_HEAD(list);
@@ -12077,6 +12078,7 @@ static void perf_addr_filters_splice(struct perf_event *event,
 	list_splice_init(&event->addr_filters.list, &list);
 	if (head)
 		list_splice(head, &event->addr_filters.list);
+	event->addr_filters.nr_file_filters = nr_file_filters;
 
 	raw_spin_unlock_irqrestore(&event->addr_filters.lock, flags);
 
@@ -12091,7 +12093,7 @@ static void perf_free_addr_filters(struct perf_event *event)
 	if (list_empty(&event->addr_filters.list))
 		return;
 
-	perf_addr_filters_splice(event, NULL);
+	perf_addr_filters_splice(event, NULL, 0);
 }
 
 /*
@@ -12227,7 +12229,8 @@ static const match_table_t if_tokens = {
  */
 static int
 perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
-			     struct list_head *filters)
+			     struct list_head *filters,
+			     unsigned int *nr_file_filters)
 {
 	struct perf_addr_filter *filter = NULL;
 	char *start, *orig, *filename = NULL;
@@ -12354,7 +12357,7 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 					     ->i_mode))
 					goto fail;
 
-				event->addr_filters.nr_file_filters++;
+				(*nr_file_filters)++;
 			}
 
 			/* ready to consume more filters */
@@ -12385,6 +12388,7 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 static int
 perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
 {
+	unsigned int nr_file_filters = 0;
 	LIST_HEAD(filters);
 	int ret;
 
@@ -12397,29 +12401,24 @@ perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
 	if (WARN_ON_ONCE(event->parent))
 		return -EINVAL;
 
-	ret = perf_event_parse_addr_filter(event, filter_str, &filters);
+	ret = perf_event_parse_addr_filter(event, filter_str, &filters,
+					   &nr_file_filters);
 	if (ret)
-		goto fail_clear_files;
+		return ret;
 
 	ret = event->pmu->addr_filters_validate(&filters);
-	if (ret)
-		goto fail_free_filters;
+	if (ret) {
+		free_filters_list(&filters);
+		return ret;
+	}
 
 	/* remove existing filters, if any */
-	perf_addr_filters_splice(event, &filters);
+	perf_addr_filters_splice(event, &filters, nr_file_filters);
 
 	/* install new filters */
 	perf_event_for_each_child(event, perf_event_addr_filters_apply);
 
-	return ret;
-
-fail_free_filters:
-	free_filters_list(&filters);
-
-fail_clear_files:
-	event->addr_filters.nr_file_filters = 0;
-
-	return ret;
+	return 0;
 }
 
 static int perf_event_set_filter(struct perf_event *event, void __user *arg)

base-commit: d3d51ef346fbc48a34b08a2e551a1fcb0bff7a52
