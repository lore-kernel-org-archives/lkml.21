Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291586;
	b=GY7WVfi7hgb8Fcu3uzzgRt9BjTOXoU7GP/UqHRBM6vQoAw2+Cqx0z0wHpvirfzdMnHKF
	 ea+lAVv5O+fLnO2Oo2TOow1brDYg1UcSwckTGtAXmIRl/E1jL/YixFek01zxlOFd6Kmg9
	 X2FWJdKcJb7199/O69th1GjbYoQS2vHIxr9MIEcGHqEBjB85zsCYUyFGlhIV8+ht6KroZ
	 op9SY1c3xsiIjqkrBbMA9e7c9j+k9C/huWQ+OzwoIN4TOz/tg3w+Mq+h2AAgYrNQCIbZf
	 a9xU2moOOQ9Y16eneQiwbjhicX98o+wIjqJk32HRPJxzdlNwGnjg0TgZefUUA85+smA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
	b=rQG4WLmxoBwDntVi/Z2s/plNhRd4NeaWEjqlPTVEex1FXieR3CUddrOIy7/3ZmoMkuLo
	 h0YtSyMJQnNzuwRocnZPN0RlcclB/s5ugRfwCYwnY9B9gcxa20efM1d2bcooeURvNIQhK
	 9Dtc+8t+9JvL4G78ItfvTh74iv0OA2uM3TdjF1om/rW0acDlaP85g865Kl93pz55ZjX2Q
	 kKbfPGKWURxWa33yP8Kk4B72xfqK/8TeevjsM/a5+COZ2ymUNi9eyKETHzAdmSTxoMEPf
	 EFrYhCp4VMueuBad+OgzfSooqnpXFqg8dSfu7zc+PNFB8vHQas3IK+5BVNdPCBace8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z3mtKRrr;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C2F606A687
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C2F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z3mtKRrr
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso127653eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291584; x=1797896384; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=Z3mtKRrr4r5C9+HK701t8x/grw6XdbzyY8/vOZbEqBA57uxjbwvHOClbY/gTRUq2Iv
         OxI3EDMFXKYroWpf/XAv3zqWoM9viGpanRj0rEsG9ZAG8wzYCWOSv6J/Fa5RlsAHzeIb
         kNEelJl6YX90K8xzvarWdZKJuox1/1DUUQmHVcfdDOK/wuZ96mYyHZiO6JlBlBYLIiQr
         EuaPQwOjAxCb5447GV9X6pZ//1UEUie8g49NgCeNerwLPQQaWihw2VkiIxSeQLj61Fvd
         5qB79iW3qcNYKn4dB0Dsf9CaCZvxm7Rt0VCIpmFWZRcmnT2v2caAUyeLumeQ650fOCR9
         3JUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291584; x=1797896384;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=jljkz2b/vDIUJMaAL67vyhPGvd0zzG6mQzJzsXJ43arbvrCVIDQ+IC/6cPHFDhl59P
         uyaSzBmN0KO8Z5TW/E8vD+HgQRMUj+UNAmrxQy+WOTC+VB9r5ukq16/6DRck4XhsmWgv
         4MqQkf4+lHq36NjW6T3ppNzLT4DgxWfhr6qn3eKo7ium4q5CeMzNTQltbKp6id6PQcaj
         2h8MlpTU3qnw/lZAufxA78CANIjyajgsFDCFnQU0CtGgmwAH+B4nxIdkeZo6KUrxsDBI
         6HrNvDNM3j8N5c3W+HXQ+CCoA3Fenmk0DsLv5z/3MZ4TLqpmMuOgTn7Ol+6kDu217q72
         BavQ==
X-Gm-Message-State: APuU4Z9Nr53eTn+pySmXpZqwJxFY/ybEdLyN2E6tXuYHdPtazfgfaJ2f
	Zuk16Uz52ivZdHh0kW4pxQ7D0VXdtnwjtbSBwXY1iSFbLTnsgMnTQx0pgH+Py3zt2KEVafMGcGD
	/TvxXaM4Cj6h3x3GknsG4XHvoOxqKnt/i2u1fXNFN2tzgAK0oWIRxrExCsmBE10hZgJmU4QxFd3
	QQKt7VbrbqGjdKFUxT0GGXhJHeDmc34Pv0j9ETITNtdmz1So3K9A==
X-Received: from dybfx29.prod.google.com ([2002:a05:7300:c39d:b0:387:1741:8d69])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:1803:b0:386:b494:864e
 with SMTP id 5a478bee46e88-38a40b346demr416202eec.15.1797291583840; Mon, 14
 Dec 2026 15:39:43 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:22 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-5-irogers@google.com>
Subject: [RFC PATCH v2 04/11] tools include: Add linux/uaccess.h stub for
 userspace tools
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a minimal tools/include/linux/uaccess.h providing a no-op
might_fault() stub so userspace tools under tools/ can compile shared
kernel code that includes <linux/uaccess.h>.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/uaccess.h | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 tools/include/linux/uaccess.h

diff --git a/tools/include/linux/uaccess.h b/tools/include/linux/uaccess.h
new file mode 100644
index 000000000000..5a9e6bf4cfb5
--- /dev/null
+++ b/tools/include/linux/uaccess.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_INCLUDE_LINUX_UACCESS_H
+#define _TOOLS_INCLUDE_LINUX_UACCESS_H
+
+#ifndef might_fault
+#define might_fault() do { } while (0)
+#endif
+
+#endif /* _TOOLS_INCLUDE_LINUX_UACCESS_H */
-- 
2.56.1.987.g2ec0ab4260-goog

