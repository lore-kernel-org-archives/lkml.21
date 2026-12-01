Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167307;
	b=KjLlFNIJgf+pkdANJDYSwmhwQjVvbg11Qil2YXjfv2E9gZae/14scnQVZlDhc5J99MVp
	 s1LgrgaTWiFFy1OOLyxGAYTjT8YH1URyrgUSLTreAcT3rEcIlC7jz5U1ZhmhEMiCgwTNT
	 BvaVsjIWWkGD0TQkpyN2ftluI2Vzox9Z6zWv/4yffVtl5MhSPEJ3B3EoszV44HTJaIqAc
	 Jr63H5yCDJ09tPBYdh1+c5XRa4wtJTnyls1kwnyStKinfwVSiv59KCEVMtLgO8O9ONC/s
	 Za3J8SqRfmblb+t+r+fLEHI/XTfj1Z/xWbzFo/Ha4oxCliA9d06nO0bwlB1WqP+zSpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1P1oEwqDxOE5FV+poKZh/5bs+uXS9l4cOb6IrdC4r80=;
	b=wTAbBYmE0Lm6fMrd0mxyHkuG/uxbjdY33Zufe8F0XmkB13BmypRX3MM41xORpH7H8/hs
	 WkV7628SVM6U6uE+GD3wYMAztBpduzG3o7MRSt2uE9iZcYbG3sBBzVMBBAjNlTObpo9Vv
	 Z86wtMNBVtCvqgFYfFstRzNyxmJAmraOUA1pquLm6XW9fjw59EFcLsOcaC2mCkx6U9S1C
	 54q9u83P6FZkmjqxMyJ7ZRm9derq2EfGrGAdlqTM9r0y34QGknQNkYlqgme3UQ9V8Qsqo
	 +idFSMf2AG3hqBiUn5E5YmpLejZqzbvRK+QjpdiZq2sM7pxleQnIWbWWx5Ur9gNT88Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UdIBiwBk;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD23606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD23606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UdIBiwBk
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so10062261eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796167306; x=1796772106; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1P1oEwqDxOE5FV+poKZh/5bs+uXS9l4cOb6IrdC4r80=;
        b=UdIBiwBkpfiSOwZe6t/cMactTlCq74t1TyNVGnWZh1QqtcyzKoKWbYnS7OGTGtW4V8
         nbwO0V6lkeMU5pFG9kwdqbaaRfwT2iV1KfHiTl9IfX8+kcUJfPQA/PvYf5juFTr8jgMY
         9Tu1YKs4FjJ8uldU1TqP9FiDPRsUAXkQme6sCw/tf5qhO4eGindpJjDoF+qPshrlS+IL
         Ceb84OF757aWsMa89VNLuNvkN1TCdD1VgYAAqnwlfFIn1EknGfgPNg+GPudvfGHYofIy
         jszm9VU+Dvj9nEiQmntU/0YNrVAlAH7alvGzxbAO6mGs8LxlLiteVJz7kgVSofFthekB
         Yt+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167306; x=1796772106;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1P1oEwqDxOE5FV+poKZh/5bs+uXS9l4cOb6IrdC4r80=;
        b=yMrRpDdHBqHHVoEaaUqMFT6zCHI5TO57ybpqj9PKZWv5zXRjsiZap6F1sgE3B1LUwM
         mzwJlEM5wvrLLL3j7qBy+EnAnNe7CCL7dsJyn1tyaTU7s+vqwuVmkCu4R5w1FG8qdk1Z
         GGDtKiIoBE+33zfb/MkvuSfundQUsCzKUkuRM27C/tldbmXhdrN4zYikZ85VorYoS3j3
         R3OLniSH2eQNCBY3i54fHQOwZWovAH+0ply1710XekRy9LXAWlfGAi9BKOSPeLFfrpqU
         oQG4mU5EOYcL3weTCKLQw6KSzJI0sMRR9jSnwYECWxF1g+lAhNJ2TV8/IwL4T3z67vg3
         a/Ng==
X-Forwarded-Encrypted: i=1; AL+hErFWl9KWOu53sSuchJD8cfQI9DXEeWAdpr31uzI0kaB7uPyagGGsB18x9nV1QMrCIFfMKEgND3qPBF4bi88=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5f/JCJ5MVT0KztQdmePAIa6OrDlEkILup2vwkQkYS81pbbxx8
	vftQYO3qp0kgTQDZumDhh0RDb8b1nBV8nQWjZCHxUaZyhhgi0cFUkcyD3QCobK7AD/NWcbeBbnF
	spd+GupxRlw==
X-Received: from dybkz3.prod.google.com ([2002:a05:7301:1a03:b0:358:2c8e:30e3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:4d11:b0:386:c666:ec45
 with SMTP id 5a478bee46e88-386c666eeb2mr21051696eec.12.1796167305173; Tue, 01
 Dec 2026 15:21:45 -0800 (PST)
Date: Tue,  1 Dec 2026 15:21:08 -0800
In-Reply-To: <20261201232116.1988791-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201232116.1988791-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261201232116.1988791-9-irogers@google.com>
Subject: [RFC PATCH 08/16] tools headers UAPI: Sync linux/perf_event.h with
 the kernel sources
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Marc Zyngier <maz@kernel.org>, Alexei Starovoitov <ast@kernel.org>, linux-perf-users@vger.kernel.org, 
	kvm@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Copy the PERF_SAMPLE_HOST_IP and attr.mmap_bpf additions from
include/uapi/linux/perf_event.h to tools/include/uapi/linux/perf_event.h.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/uapi/linux/perf_event.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/include/uapi/linux/perf_event.h b/tools/include/uapi/linux/perf_event.h
index c49fc76292f7..146df3041c31 100644
--- a/tools/include/uapi/linux/perf_event.h
+++ b/tools/include/uapi/linux/perf_event.h
@@ -165,8 +165,9 @@ enum perf_event_sample_format {
 	PERF_SAMPLE_DATA_PAGE_SIZE		= 1U << 22,
 	PERF_SAMPLE_CODE_PAGE_SIZE		= 1U << 23,
 	PERF_SAMPLE_WEIGHT_STRUCT		= 1U << 24,
+	PERF_SAMPLE_HOST_IP			= 1U << 25,
 
-	PERF_SAMPLE_MAX = 1U << 25,		/* non-ABI */
+	PERF_SAMPLE_MAX = 1U << 26,		/* non-ABI */
 };
 
 #define PERF_SAMPLE_WEIGHT_TYPE	(PERF_SAMPLE_WEIGHT | PERF_SAMPLE_WEIGHT_STRUCT)
@@ -468,7 +469,8 @@ struct perf_event_attr {
 				sigtrap        :  1, /* send synchronous SIGTRAP on event */
 				defer_callchain:  1, /* request PERF_RECORD_CALLCHAIN_DEFERRED records */
 				defer_output   :  1, /* output PERF_RECORD_CALLCHAIN_DEFERRED records */
-				__reserved_1   : 24;
+				mmap_bpf       :  1, /* filter mmap_data events with BPF prog */
+				__reserved_1   : 23;
 
 	union {
 		__u32		wakeup_events;	  /* wake up every n events */
@@ -1093,6 +1095,7 @@ enum perf_event_type {
 	 *	{ u64			cgroup;} && PERF_SAMPLE_CGROUP
 	 *	{ u64			data_page_size;} && PERF_SAMPLE_DATA_PAGE_SIZE
 	 *	{ u64			code_page_size;} && PERF_SAMPLE_CODE_PAGE_SIZE
+	 *	{ u64			host_ip;} && PERF_SAMPLE_HOST_IP
 	 *	{ u64			size;
 	 *	  char			data[size]; } && PERF_SAMPLE_AUX
 	 * };
-- 
2.56.1.915.g69d5ec7298-goog

