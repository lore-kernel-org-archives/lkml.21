Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090032;
	b=x/Dj0gq1AT/KVqsRNPuRldTz8syTiJ+r6iESrjMUFSLbzwx9lbXLq+lqtd/ZnT9ibkJF
	 OaffUFSjcCaWAU5joikInSMJUhOrtmNE2aZaTwz271WPD8HFDpXahorqwK4+tpJVGZkrB
	 gbrcHbyYof3J7l6D6HN+Cs0UUWb8JyXHpVII3ZpmXZB5DdhhacU0zqEXKVodDClamk3gB
	 c2CMoR2vTSs8ZvunwzpuC5YbWm/gL5+E7CfcSe/oo4t+RlrO4kAQAEEohm6SK9GPGdYiN
	 PleabKKnJa17e5ShB1o/YPSXKuB0Xy5mdARwZFYSbNkhERQftNRLEiRpxCh9XMUty3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tL2+5Gl5KHsYA7qmZRu1S6sEvI/t6tEmoVKsptZLft8=;
	b=loxdlOkqgk1ofY2sVX4s+p2DmrhuFnywWGsVs+tzE69jmJYCFOEmxaBIKQcwXZVs69ZS
	 Q7NGPT3DNErZf3KTgwkWPmAXMToVJa85OTkNEBpC+H6KsUnXgy3KIoAU6Da4LzFueqmWN
	 Rl1XlLwBlWepUlMsU9lNTMNiYCc2oNo2F2oQaznNijHWNZEm/Tg2ydUv6aSK+ynx9aRV2
	 0/Q+VG2GHLBQVq6sEQadnW2RboqCa8ID5SI3G+9m1HrUxy+BHhtTFw/Gx527TdI4/nuub
	 XuiHkTrEN+jYELhiFv4ODHEwth6sKG4ZAB6NIY/WEa70OqzkZUFzU1xYyEc0uu9ACHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/9+fJxr";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C3A606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C3A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/9+fJxr
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso100155765e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090030; x=1796694830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tL2+5Gl5KHsYA7qmZRu1S6sEvI/t6tEmoVKsptZLft8=;
        b=P/9+fJxrGpQotBKM3UXQGWUojgmXmw+PY7hWTLugT37IIMo7OXhglM0DxYP1CpOsiQ
         MgTRVqtu5sKKbGWOJMtsdF0bgEI5d2bkh76WN9ghzTpsNO6Za9rNPnZdclTmSW5JBMXt
         Dq+n73FCsYzRuckHqz7gM1lggmb0zRoO1VwJJYFT8oGP1cnBWwXd5s/iLoYZxTTbicdz
         hR/OA+2yJYhbk2kYHJBC0OceH45ehyn4xZZRuAYxPS0tPBeMP6/hOaiIFN2RuapsDnhM
         PSoLFLw7/zt/thMOcT8QRK5jRmcDlEH/JVdFvNFGkhHBmNWhyhhXMcvGBF0aEQ8wxp2c
         CN0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090030; x=1796694830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tL2+5Gl5KHsYA7qmZRu1S6sEvI/t6tEmoVKsptZLft8=;
        b=SGMksyWf3S4wd8Z0S1uaQqJT54fe5q/SPsGJogDkAbCUjWMBvEcF+DMadYU0GkqYEN
         53hIHHYSGZsH6xZ2sOWf25ZoHa4aRK1lCaUlsv3QqYTon4X8oQmh8tQaB3Xms0eN7rhH
         wWwLyVDjMxyHRFXnC5MeoOMlMI12V0kVWNbPccbjhm8RjkPq/qwDafqsmckN4yEbw3DZ
         ywJHL7DyeVXDfucocH5BK+jL/IVXK6oDec2JhBGcj7ZhNUfS+hxP8R7zMbbWZky7lLeY
         yXZCqF7N1Kw6UhKgh+sY6Nca+zPZaK6hbJDoAHjXrvgrgt2DBTVy8ceaX3oixr4dL6IR
         8lyg==
X-Forwarded-Encrypted: i=1; AL+hErH5W/h8q6wdJJo+NgT+VEbKG7Yx41/7dUKTgINJc8l4eQnVSAKO67h+mwaN0HbXyjxyIKLjSwy33hqHdn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PQFVUrZSyzIIqmCoSm9ub2vLjJR98nPtRADkCWQPNJvpehi+g
	QfBdhxmeZxt2P3iK+NJC5rBw8XOnqrjwvKI0C1qx1i55nvTAuHIPOwE9
X-Gm-Gg: AZFdTZcC7alXWVd0ZU8NXZX6X89R4DJdBOTkGHbnF91aATtq35uZtR+YvD7x5bsEC9X
	sioK94Sa0WX7GI0ijtb9XB0cXSRK/XiJnC4paDnnPTKhrZ4O4uzAwCMpQezDWwWQUOj8xTco7rK
	mxZ0q2ri1oa26jiJIbjqKrwKUXD8Ietf1o42sczmQRsXp2rJa/iQ3Q/PepXXrbPIYbS0k77qxxw
	/bAEeOg/TO0eagMytEH+pcEo1gwegLfGrVkOyAfubhitNN/1RU3lX+yCe3vbh0ZtLE0DwUTebNz
	Nl2a8phEAd7bcNjmu+3QwgXj0Rg9lRNQuP7HYrdHlfqS6aMct29sWmQUc4dMllpXr1GOcAJqcp2
	QOd1XWaHhyxjtvOUsSnTOCxaYV1J82huU9fxNSqSORnnBSNqMp8JNwtQ5tBG2mqDyjE8+ftHdI3
	lU8I7tVwS+R2/cBHxryMfJH6xEQ8v4qERw0/4fbZX1z/Ilwk3fzuESu2QZzdGZGjajhKmVVNfyD
	TwT7UitN00LFP1KK/5UOwpgq9Kombr1jNKvmtL/27F43mi1aViWRTbgvYhs28Cl8erzb1lI6M0L
	UUp4y4UpRpX6NDe8SWcB/pZDcLbwIv43pRm08A==
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr806111625e9.31.1796090030499;
        Mon, 30 Nov 2026 17:53:50 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:49 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org
Subject: [RFC PATCH v2 39/43] crash: Size the vmcoreinfo page array for the smallest page size
Date: Tue,  1 Dec 2026 01:52:11 +0000
Message-ID: <20261201015240.1017259-40-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

kimage_crash_copy_vmcoreinfo() keeps the vmcoreinfo pages in an on-stack
array whose length is computed from VMCOREINFO_BYTES and PAGE_SIZE, both
of which are runtime values with arm64 boot-time page size selection.

Add VMCOREINFO_BYTES_MAX, defined as PAGE_SIZE_MAX, and size the array
as DIV_ROUND_UP(VMCOREINFO_BYTES_MAX, PAGE_SIZE_MIN), which is the
largest number of pages the buffer can span.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 08a51916386a159aeb15a6e51605740a895b7bb5)
---
 include/linux/vmcore_info.h | 1 +
 kernel/crash_core.c         | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/vmcore_info.h b/include/linux/vmcore_info.h
index e71518caacdf..f5d49e71ac7b 100644
--- a/include/linux/vmcore_info.h
+++ b/include/linux/vmcore_info.h
@@ -21,6 +21,7 @@
 				     CRASH_CORE_NOTE_DESC_BYTES)
 
 #define VMCOREINFO_BYTES	   PAGE_SIZE
+#define VMCOREINFO_BYTES_MAX	   PAGE_SIZE_MAX
 #define VMCOREINFO_NOTE_NAME	   "VMCOREINFO"
 #define VMCOREINFO_NOTE_NAME_BYTES ALIGN(sizeof(VMCOREINFO_NOTE_NAME), 4)
 #define VMCOREINFO_NOTE_SIZE	   ((CRASH_CORE_NOTE_HEAD_BYTES * 2) +	\
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index c7eb72748fee..ca7252fda848 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -43,7 +43,7 @@ note_buf_t __percpu *crash_notes;
 int kimage_crash_copy_vmcoreinfo(struct kimage *image)
 {
 	struct page *vmcoreinfo_base;
-	struct page *vmcoreinfo_pages[DIV_ROUND_UP(VMCOREINFO_BYTES, PAGE_SIZE)];
+	struct page *vmcoreinfo_pages[DIV_ROUND_UP(VMCOREINFO_BYTES_MAX, PAGE_SIZE_MIN)];
 	unsigned int order, nr_pages;
 	int i;
 	void *safecopy;
