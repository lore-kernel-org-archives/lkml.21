Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429124;
	b=34ouDRvqPBQ6esqLneYAGYAl+DHvUpEom4pjs8geObvngcHGE0rm5vprwyQsKPo421hZ
	 L4mw08H8sdeAslIqugYk7cvOYujkM8IXuY0+T/KzFagR5hQkle5l88HHaHOvkzkb8/i9z
	 IYrnVXN/GIscpHdEXPAKC5MLnbpHy6xr7wvN8oGUfWkmEcyDemsSg8M+F/X0fG46eWnM2
	 FCPsu1ExfmvGxmOKki7CmE89RFb2yxNGV5S/ea3FpvmQDMCriWhPps7o30FznDrPNVZxZ
	 Umu/cZUOZR5fDxavPI0gsOintyRO2oU8R0LwLpeq2GAqaPQxmGX8C6JoJf6xI9WBMXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=rGfG5DNIq4Ye2YYhwlhMxibWMnN5HKWUt9E9M8lPB78=;
	b=H51o1fLla/iqiAAjw6W0XRIhmqJScUWJasFQpm4Kb+1AInWGGziVd62VikpY1dBa6VWd
	 71QDiOnr2HemLLmAG4eNQ/Hrd6uyF5Kr+q10cKMNPia6LCHuDLUPdnxI6bnYnpGVNmq1O
	 ZHplcIZJAnCq1U+uIuIbPaGZofDvVtui3EE1tbLgCZsVd067F5AmE3TSPuE6bW90ApDNm
	 tNK6gJ9OZIAgYOpo/KBeTx7FTCZzglGeMMxqCaXI1jLMaUikzYFCJSg2tAyxbrk0BaWBd
	 mJcbqz67S0bdispncQPcvUXJ7v5JkCNC3M98h7X0kZz7VmcgLF25sszC6patsgE8drg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YX7gpf8m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5843606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5843606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YX7gpf8m
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91e7af9a67fso11959706d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:52:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429122; cv=none;
        d=google.com; s=arc-20260327;
        b=kCd3fDtAgA/jOisTVjhcIt29lVkC6TzMNyR78240gN9ihSw+ywiYYxeycLf5FimQXo
         B5zvJgy2VPBNqoZUWBmtQ3QmFLFBzOELIHREPovWI53GU2yd94p6ylNT1pksMwUhBuBq
         bQaF7aQTE4RI0gejaUVk2XY3vkAnHLgxHRaCyFsfgUIMNMy9X1OOWHMjweFhwlDyiM+s
         1vOFJSObZLolRInCggXQxAuIcoP8T81ebkXtw0YEsg75xw2YM8uFu+0b/AfC1HfGfuhW
         c7Vn9HqGlk6+6uk089y4tsTrohzKNeJB7YGYcXu7wphndizh684hDKudxfICKpP7AlQn
         ArMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=rGfG5DNIq4Ye2YYhwlhMxibWMnN5HKWUt9E9M8lPB78=;
        fh=FBtVm6sZRu0zVynWCewPKqmeOPDgNulkJ/L4kZ368yo=;
        b=HhtWXvQbGUNK8echRvhPsOa2DO+uuht+CW+D87f3rvfPDXHiMs4RudCkL915y2K8C3
         b7elElNmFWl5BAF3wmf2fMAT2rThI+Hlz9dWIDo7/L/1kgFH0vtJJhikpJrkX5RSufFC
         0f4VsU+LCcL7cJceJ6fbsjRFzkozMOJA5c0+gctALghs2twvZLsGVgqij+vihXqnjATL
         IaDjN2d85YODPHJdlfPeY6y5vAZQi+ENa7VxAweBjV4U6tetmxtukvvDgWM39UHhba4E
         BkppU2FZWRpMgIfh1xL5FPOY3EbI1mmLUFIDiPpHZT+/V9/o9VNTNiScxfseH30ajZjk
         8zAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429122; x=1798033922; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rGfG5DNIq4Ye2YYhwlhMxibWMnN5HKWUt9E9M8lPB78=;
        b=YX7gpf8mEQZCJG4tqhjgjLimrvHTAaG6BDzBgJ5fVykGw1hVClXwOT9mOHat8pODJy
         sOd/FqB/Tt7xID1DTz2HvQHI2UwadSxXax1zrgaEkjKzLCxBLMAtPP6f7Pna+nEKV5C5
         yXiAIsfsjwB+b4Im9sSfHOAGrJrp2/ZQOXgRIfNZm9PXFGrDdwMCAbK4031vYh8kPPen
         B+ywvo4TEUAZcV0c5gsWdND0SLqqGEtfpp5SIstI3GODhvXrjcx3ySyHesY54x2Zfcd2
         3+cj8kVjZ3J/XUgFFuSEJLy0amsbqfMyrKSoGF7PFpmHqNRctx1f7VKQnUQBhpl/I8Hu
         kJ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429122; x=1798033922;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rGfG5DNIq4Ye2YYhwlhMxibWMnN5HKWUt9E9M8lPB78=;
        b=Q9H3VjNOTeq5viVYN2zm7lzGmImyZgi9nBYqgTIAFTuv8fd7XWlibx3JKhTBvok8m5
         IhGKmy6GuZ0lxUEqdnIuN35ezOjOpLTciIdQKQkh5V2xp78UXd3HmyXXCivar+bWSPks
         CYqU9QIaeW/Ah1eUXNMGhm4Fa1P3lPGYdZZSMsYaBpkCXIv7+FgkLnVbdXNmkAxmzj3b
         vNI708X4g0tzH37Qh9NjYrwdSDA002fZsZXq8Aln3VR2JJFrWrYaMLajgxU0kBbTAaXi
         b3k4AzyX4zoWzYuQ/Rmnk1Zk/GMzgb+3Q8zd9Bj3E5dLL6GWKf2LkIu45rk2eUzMpCI9
         kvBA==
X-Forwarded-Encrypted: i=1; AL+hErGNxWFABI/Lbmh0R38YIOUuDq/Eutj0unxS1FF1wJb/bZKAyMHWo8h5Mht6k7TITRRd6Mk7HnhmsOXSGDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uECAuNsWWKTFNFsEANMtU6LQu2Kd+jOQxDWVwFYYnLVXk7/3s/F
	B+Vc7AJCdfUd9vGOiTWCU/W3Fn53PxkMIzg9miE4A3kHTgVf6wS5VypRpk8scEBzI8eL0Iu9nD8
	1W+6M0Y8HduE0bdxLaTmDm76AFZ6i4B4q2X6a
X-Gm-Gg: AZFdTZf781DHuQyhn3H0+n48YqMxbGemEQ8/DFLhOevhbHPZILA0ZtL185RRo8ituYh
	a3M5/0cTbvaqg5uDc17Y9o7X/rn+EU7BeDgF2QdBjG/qm+DKigQdtLkPTGD+iCF35EW03DGr0r9
	OPHvI1vBcnpMgLP7NTfIx4RERsA/qdGC3Z4KSexNC/bKNdG7hyKfUHh5bSPAwUMlDK6+wVbsbii
	fqv8J7wLvxVNK+zRedFjov100dEAv2/Ejx7ELZPX/Y5FUTRrwVi3GQW+vAXVBj6KblE2Zhm7SGV
	z0AFB+AtuRwmh9uwT524x0EoGeQ82n6vrnqbsq+lPD/M6QWAlZdp5FwaN4BYxiJ46eOiGWwaYJM
	m2lsx8Qk2vfjhsuzfpYv5klK9h40Pmg0cK7DJscN1X0y3AD/bnID12JIy9ms=
X-Received: by 2002:ad4:5762:0:b0:924:3044:757e with SMTP id
 6a1803df08f44-924363c9cf7mr48342166d6.5.1797429122366; Wed, 16 Dec 2026
 05:52:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 05:52:01 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 05:39:49 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yue Sun <samsun1006219@gmail.com>
Date: Wed, 16 Dec 2026 05:52:01 -0800
X-Gm-Features: Aa3M54rNeNeaDEAxm8cK_aUkY3brRBtE-vqeGEHR-mnvtkut4mlc2bAfI41k1LM
Message-ID: <CAEkJfYPj0S_X0YRwFy0JmeM+GBAk=tGfVJ9hKFL5wTfy4TpEiw@mail.gmail.com>
Subject: [PATCH] perf/core: Keep the file filter count in sync with the list
To: peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org
Content-Type: text/plain; charset="UTF-8"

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
AI tools helped review filter replacement and draft the change and
commit message. Codex also reran the host tests and rebuilt
kernel/events/core.o with Clang 18 and W=1.

 kernel/events/core.c | 35 +++++++++++++++++------------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..9b0eabd8fd20 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12064,7 +12064,8 @@ static void free_filters_list(struct list_head *filters)
  * Free existing address filters and optionally install new ones
  */
 static void perf_addr_filters_splice(struct perf_event *event,
-				     struct list_head *head)
+				     struct list_head *head,
+				     unsigned int nr_file_filters)
 {
 	unsigned long flags;
 	LIST_HEAD(list);
@@ -12081,6 +12082,7 @@ static void perf_addr_filters_splice(struct
perf_event *event,
 	list_splice_init(&event->addr_filters.list, &list);
 	if (head)
 		list_splice(head, &event->addr_filters.list);
+	event->addr_filters.nr_file_filters = nr_file_filters;

 	raw_spin_unlock_irqrestore(&event->addr_filters.lock, flags);

@@ -12095,7 +12097,7 @@ static void perf_free_addr_filters(struct
perf_event *event)
 	if (list_empty(&event->addr_filters.list))
 		return;

-	perf_addr_filters_splice(event, NULL);
+	perf_addr_filters_splice(event, NULL, 0);
 }

 /*
@@ -12231,7 +12233,8 @@ static const match_table_t if_tokens = {
  */
 static int
 perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
-			     struct list_head *filters)
+			     struct list_head *filters,
+			     unsigned int *nr_file_filters)
 {
 	struct perf_addr_filter *filter = NULL;
 	char *start, *orig, *filename = NULL;
@@ -12358,7 +12361,7 @@ perf_event_parse_addr_filter(struct perf_event
*event, char *fstr,
 					     ->i_mode))
 					goto fail;

-				event->addr_filters.nr_file_filters++;
+				(*nr_file_filters)++;
 			}

 			/* ready to consume more filters */
@@ -12389,6 +12392,7 @@ perf_event_parse_addr_filter(struct perf_event
*event, char *fstr,
 static int
 perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
 {
+	unsigned int nr_file_filters = 0;
 	LIST_HEAD(filters);
 	int ret;

@@ -12401,29 +12405,24 @@ perf_event_set_addr_filter(struct perf_event
*event, char *filter_str)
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

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
