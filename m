Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194860;
	b=2gUCICbkSYWv1cTsx7snI4R8B7TlG3hw8n4YD6/V2uCuebKgxQTA7jpyLodiKk/ftn90
	 nLXWYLFSeHs88mAFEFPKWhwEmlLrwnP97P4UCi7JJVn0mI1xD1LTUH227C41Cdi+Xa8FG
	 xbj0VP9wum5aVC8r608qX+B4ln+Xbe5vU7NDiMYOOVLF0oayfRSzQEDG0Rzppe+K1t22S
	 +slQue2xDZpoBUZtlz0fQ8B3944qa5TXOZKp3M3JhwTEyKX3HnS2bSupbHplhYpFm/wgs
	 SQO75RTw9Wud9Gj/XYNguI0rKBI+gj0fSFtrtalgTe+hEYJxXS6EcnKGAeZa9n/rbew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
	b=eJoQJysWMuX3Pn24cCfe1WYxM0zs2p7O/bqofSHcpDEBzZ2bJGjBk6G1anb2JTtMRo9j
	 U7Kd2+Y2J6VkRoP6vSxeVmDa00Ql5cFZFBeNStMxprI8Edd70/uCUMIQ6XLgoySruXrQq
	 i97bGu7RgjRSfCFazmqLrpefjvcz9wPHSOGIk1HNr18t464Zx82gT6Fj5ToltFUwNLvVy
	 1eWEwWgtsVYnsAMi7gprdfxt+a+jm9QUCmjo+3AYDzslMWOGo8Uda/qo0ahlL2JXdWZSp
	 WOCwO1RHQtSf7KSimcV1Hw8DeSJyYsmHJCbT3qj6UfLJ7v/6nODgODK32E8ixHspXnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hcysKljs;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE448606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE448606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hcysKljs
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so23671380eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796194859; x=1796799659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
        b=hcysKljsHn7ZikQMH4BM1FRW1342P8rx++FyOAxO466TlaUiVlYE0hxV6dK1r/LQj9
         XvdOYOhm2bcNGRUniuEz3IuMvoMnm1mQs/qY/4BrcJfXygg6PYUaRwEwisQ+m/E2jDOm
         psZqZb5h1LTr9sxaCk2FbwkSJbk4k8GctrjiQaxxrVR/2BHT+l+G1OXk5Ju2IkvwI/nP
         wv1PzLptsH/6zVUQNRDc7XnxWNIzmvVOIYhxS9nMexP2EWghkvaTYO44UV5tAgiTfsnd
         ctnvfHfXFnLlN/OPKyLfFoQGhqWjzu1hI+nOHK4jV1dJPQ4Q21EI0PCPqig2R2kFwpbG
         qOpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194859; x=1796799659;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
        b=qIFhiUIl2TEDUSjQFdqRVhPdcMSmbcUxCXhTVrTqHKfs7MMit4RbZHMFbWA0Is7Tpv
         cY5VefTr6iRxqrSJE/Ha1KaLn3sOaDAPNBogXvmrOUxV6lMca/Zd/SktNFLF33sfSMi5
         kquUASBV6L4A7FEmh6eHZHwTyofXS7X+k15Fn4I040pjo9dyp6EqNcj/po4oikmAUKXJ
         YV/Z27bJ53E3wr4N7F4+J0e5n/0+wl512/06IfX7ae1451czVLjzAUODeU22dNiuKwhT
         shE+t8MfEiIWZ8azEXyUQ/iXX9UTDPbR5v/LFMKQmwOAjH0C4G9aOa289i2wNStTu9/8
         cBvA==
X-Forwarded-Encrypted: i=1; AL+hErHq9oQ9DQGb5DQCRmtb0zXdbwM9qmMzOvIHnDKOkYCUGw+B8WVx3TmsmEe1rjvbWqOvlEF4CuDIlP2xe9Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b/ItDyZKbqbiBuJYe73HbEvX1A6zoVIC5LzlrrVEDBX9TPMC8
	95uIQG2uRYodIcZE94cbthib9Gg9yiQd8sjEbDIdhDZA+fbkG0AMqilW2klkOW/k2Mg=
X-Gm-Gg: AZFdTZf2qL+Z8bWQrNebj4IyJ5p0IzZ9Sbn2ssHQ+leGYD4xDarXwK38LZFNGlI+9fB
	zNKfUa+u2hQlnM/yLzqpP62RG1Ya0kC3mkw5fMP4+MC4K4W2xR+tkQBAv83r7zuc3qtipRr82Qa
	8aHmHgeTAUc9CVtFLJiWJKfIxugXiure2Rh/8Yzg6Zq3am2cpNqm8CyNGpdQ6bqxFaA7/X24Brp
	2r5dgLOYYuxprF9mY1Q+62E7YzY4S9YB2TuG2imGyqqr9tbIesdTmlcvUNMY2BedX1ntBMNWROl
	cGmeAyQXqCK8pHOOPbBMTaXXJ6Mh3eg24j8Oj7egogaSMKbVD48VgEbiVIqwLJkh+iMj59xsIUx
	hX6pNMfdqGkA+aCAVG6STtqHLyYWEDlidn1BeSiuFLDm2+eYKqXow18RtTKZjBE7cW8lXYrI1iS
	iU8+QId8GuEyqyz1uWDKLgHToJyelPN/fzS5r2yNidSk7D7vUdmRpFWKp7oT742Cg6CptiQ4wdf
	EKyNyMq+9XeJdDkEJ+SXT7j/AmGzaGuQikdK5n/5OWBmBH1Xa0aFqSAZzmKdDiSKHzsNMeVwcsv
	WBflBp1NYfW+05/SoBBBMkowGfXqIMem1VtzG1YVBtLOLVRGjIw47vX9fHu6qAsFYKMzU8MEsIJ
	fzKJ5Ig==
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr29731971eec.5.1796194858550;
        Tue, 01 Dec 2026 23:00:58 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.00.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:00:58 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 01/10] riscv: add SBI SSE extension definitions
Date: Wed,  2 Dec 2026 15:00:05 +0800
Message-ID: <20261202070003.42491-13-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Clément Léger <cleger@rivosinc.com>

Add definitions for the SBI Supervisor Software Events extension [1].
This extension enables the SBI to inject events into supervisor software
much like ARM SDEI.

[1] https://lists.riscv.org/g/tech-prs/message/515

Signed-off-by: Clément Léger <cleger@rivosinc.com>
Co-developed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Co-developed-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/include/asm/sbi.h | 63 ++++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/arch/riscv/include/asm/sbi.h b/arch/riscv/include/asm/sbi.h
index fd6266a7b339..eb22d79cea61 100644
--- a/arch/riscv/include/asm/sbi.h
+++ b/arch/riscv/include/asm/sbi.h
@@ -40,6 +40,7 @@ enum sbi_ext_id {
 	SBI_EXT_FWFT = 0x46574654,
 	SBI_EXT_MPXY = 0x4D505859,
 	SBI_EXT_DBTR = 0x44425452,
+	SBI_EXT_SSE = 0x535345,
 
 	/* Experimentals extensions must lie within this range */
 	SBI_EXT_EXPERIMENTAL_START = 0x08000000,
@@ -508,6 +509,68 @@ enum sbi_mpxy_rpmi_attribute_id {
 #define SBI_MPXY_CHAN_CAP_SEND_WITHOUT_RESP	BIT(4)
 #define SBI_MPXY_CHAN_CAP_GET_NOTIFICATIONS	BIT(5)
 
+enum sbi_ext_sse_fid {
+	SBI_SSE_EVENT_ATTR_READ = 0,
+	SBI_SSE_EVENT_ATTR_WRITE,
+	SBI_SSE_EVENT_REGISTER,
+	SBI_SSE_EVENT_UNREGISTER,
+	SBI_SSE_EVENT_ENABLE,
+	SBI_SSE_EVENT_DISABLE,
+	SBI_SSE_EVENT_COMPLETE,
+	SBI_SSE_EVENT_INJECT,
+	SBI_SSE_HART_UNMASK,
+	SBI_SSE_HART_MASK,
+};
+
+enum sbi_sse_state {
+	SBI_SSE_STATE_UNUSED     = 0,
+	SBI_SSE_STATE_REGISTERED = 1,
+	SBI_SSE_STATE_ENABLED    = 2,
+	SBI_SSE_STATE_RUNNING    = 3,
+};
+
+/* SBI SSE Event Attributes. */
+enum sbi_sse_attr_id {
+	SBI_SSE_ATTR_STATUS		= 0x00000000,
+	SBI_SSE_ATTR_PRIO		= 0x00000001,
+	SBI_SSE_ATTR_CONFIG		= 0x00000002,
+	SBI_SSE_ATTR_PREFERRED_HART	= 0x00000003,
+	SBI_SSE_ATTR_ENTRY_PC		= 0x00000004,
+	SBI_SSE_ATTR_ENTRY_ARG		= 0x00000005,
+	SBI_SSE_ATTR_INTERRUPTED_SEPC	= 0x00000006,
+	SBI_SSE_ATTR_INTERRUPTED_FLAGS	= 0x00000007,
+	SBI_SSE_ATTR_INTERRUPTED_A6	= 0x00000008,
+	SBI_SSE_ATTR_INTERRUPTED_A7	= 0x00000009,
+
+	SBI_SSE_ATTR_MAX		= 0x0000000A
+};
+
+#define SBI_SSE_ATTR_STATUS_STATE_OFFSET	0
+#define SBI_SSE_ATTR_STATUS_STATE_MASK		0x3
+#define SBI_SSE_ATTR_STATUS_PENDING_OFFSET	2
+#define SBI_SSE_ATTR_STATUS_INJECT_OFFSET	3
+
+#define SBI_SSE_ATTR_CONFIG_ONESHOT	BIT(0)
+
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPP	BIT(0)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPIE	BIT(1)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_HSTATUS_SPV	BIT(2)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_HSTATUS_SPVP	BIT(3)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPELP	BIT(4)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SDT	BIT(5)
+
+#define SBI_SSE_EVENT_LOCAL_HIGH_PRIO_RAS	0x00000000
+#define SBI_SSE_EVENT_LOCAL_DOUBLE_TRAP		0x00000001
+#define SBI_SSE_EVENT_GLOBAL_HIGH_PRIO_RAS	0x00008000
+#define SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW	0x00010000
+#define SBI_SSE_EVENT_LOCAL_LOW_PRIO_RAS	0x00100000
+#define SBI_SSE_EVENT_GLOBAL_LOW_PRIO_RAS	0x00108000
+#define SBI_SSE_EVENT_LOCAL_SOFTWARE_INJECTED	0xffff0000
+#define SBI_SSE_EVENT_GLOBAL_SOFTWARE_INJECTED	0xffff8000
+
+#define SBI_SSE_EVENT_PLATFORM		BIT(14)
+#define SBI_SSE_EVENT_GLOBAL		BIT(15)
+
 /* SBI debug triggers function IDs */
 enum sbi_ext_dbtr_fid {
 	SBI_EXT_DBTR_NUM_TRIGGERS = 0,
-- 
2.50.1 (Apple Git-155)

