Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119341;
	b=0t+8gtTXStpo10cnqLNdQFEgRl9H3a/6fGgj3uZKU7GZazYdVqQ7XDmSqhvbJYBxPUYx
	 fByedsC1kP5Vb20dGRUT10VEP+2ljvXQTC77RwxxeQO5u6RrESIUOqS/Ema3i0q7IPa/b
	 xIAKYK5wAvwQn4WU4lcXS748vUT5sRmhMnTCsrEfrBKHxqcXcdHWBfKZAfBgcUMuzpfiW
	 /q0isZyHGDIe05pSmgPD2usUicRVbI6Vt9ed/+bgMIhIoqzOl8tHtv2jx6nXMGLUrGpJ6
	 buF0eCd7exEIYoo1Jkcz1ZIJE03wRLOvnyq4mPIn7OIGpXgKH2QSK1HiVvieye2iQHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=91FCSldoMWW9XB5c/F7UxHi2/9NzDOImLAfapE6gOYs=;
	b=Fhq+2Vkidoq6/1teA44CG/0H5jZu3+/5Nyo92k6jVkJvkluhRNCtjAW09/rHQwL6yVvy
	 O1wIM8WCJjy2H9qOjqWYeUdXroasvxSOFUDZCdVqq5IlIyNa1k/fXVVbZd4eiCbKsM61G
	 GgLQnE6pWeS8WGEeNIwy3w+eZWf6eV7uxHu58q8i57n7h9iLCzoYCaxQP8Pz/Epo6DQkV
	 6MpmHEBJEN6PwO16XaGwpAkk4aglq62B9G786Er8Q2EuRSD0d1g7Qn3UOR3A/Mb7NXlNU
	 iaAXaWQAs1TydMBksAzoA+m/7iphCf48a5YE/GtzX2mTzqOo0KyIr2Wr9RzzzsZZ4MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="00/SCY++";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3AE606A693
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3AE606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00/SCY++
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d60183f9so2673279c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119340; x=1798724140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=91FCSldoMWW9XB5c/F7UxHi2/9NzDOImLAfapE6gOYs=;
        b=00/SCY++PtGk3pbhwDSBHrFEVpINJFQFKnatVDgonJf9zwjpkwuG8uCQxoGP9yWn39
         Tq/gafmdHr0bxxxUj1DXgGqaho6qUCRohURPhw+BaKvZqudBVRajMWC+r2HsImFa2cqC
         +/XRw5ffx03CLMDSiP6fvElzmi59RxlcUyHY9oHvdJRtV99nqlUQJfNs9m+LQ+ZdKnl1
         nO5B7tqbz3OUdPWnwzs+1Fe3D8pEXFQdYxYOfVqpKcUVRxSpHJD8TDfucY4s5RRsOUm6
         knDu9fLzxpkkjdlhr2nOaIZupgqZ9aSjcp17Y+i8eIaQJ28fhUVu2OvmAWFX8CXrbD9V
         mTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119340; x=1798724140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=91FCSldoMWW9XB5c/F7UxHi2/9NzDOImLAfapE6gOYs=;
        b=aaQuJ1VuzPVSKUDJaWD3lHUTUtRTPPUZiOasWjlH8ezxM+38v7LjhHHdJyhrLE+7eI
         TkvJ4eQFPWiTteXh5pkqdyMmh3Hx7mT0NyQikimiwnCHdBJvEjSV29tDjEc0B4wJPTK5
         KUErvjargsrUZ9V8PaTFTKUcuKjaCdeZkrirI6KpjxRkQRt37U383nnh+wecMs2admVF
         SmntnoOs8n15MoyFBiF9ayBvNpTABuQyh7B9kyo5PhBF9pBGTx89L9NLvjo/TmO8UWOm
         k7cq9w8zE5FxYOu5nQiKBp//KnQHWzTei1o5gaCQM8r7U4uMFRLohg4eM5+/sdMX48bA
         GuVA==
X-Forwarded-Encrypted: i=1; AL+hErFbT0X2fZcp9y2mJoQZpKshn+5cyb0WLV/GhzvvQyhQcxHnmy0ZJT0+/gBldu2q+D3HF+ve/tJNH4H+Oc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9uiAFJfxMtqiYP9POJm/KVQKjUgPc+A/ucCLUkQ7qHESswp8u
	76XE95aYU0Tgcezoev8l7Uv9YhFJHn+/JSuPZjnULA4RrPAIYcbCiko9
X-Gm-Gg: AZFdTZddRuTBM4wuIDWIGLD+kwb0ucHhvRGKy7XjrjYoUvk5wSdwYCDj9GFlxPg6vKH
	cFMclTL61FSh5mBuIbRHMsBg2GRxYAOCQhUMlPbTQi0euiIBunyy4TJ9lSqAOnt6ZLoa7PrVext
	FOPGzMxUjbXTF+tTrjM5/VIjzMQfWfumFEcJkzBYFPs7zIBTpSJ5jbNRwqfrkw8JeQsMdlfgXoi
	UmfgzuYS/YSsDrzsnrgeyidnsKAQv6O7B4y/oRK74JT/2M9Fp1R/V0loVfrMvpuOEFhY7lYejKI
	5nfn6kYbq0GKlrrkX8c7gefdWK9mW2ALFC7/aYFM9pylDENZtTfd48oxl3KkAks2XFo84LBqhQn
	Dhz5VWCH87JYhsaeAfkj0fEj9/J6a7d4injDRT/0LGJtaSl7p6O0hp6o1TlB+GCJUysIwVjzdeo
	KXBN10+zlcBKgcq+nAH8JeoxGXVXbmBhpO0IbITyjro8xlFzwPisNuN3W+kB3+PAbs+FEi/tZs5
	bzPgt8/AWb8Q6+utKfO5TEuu4Qz76IBKpr+0bGZWZlCeOsK93ZpvO6vnpWi4DxHbwHFmIRs46tu
	9SzHVp0oLir1R95hT+2WdUuQE6JG0kz6KXNPUGNf8q27nQ==
X-Received: by 2002:a05:701a:cb94:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1c9b7f9cef6mr8404271c88.12.1798119339877;
        Thu, 24 Dec 2026 05:35:39 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm48603738c88.12.2026.12.24.05.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:35:39 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] tracing/kprobe: Remove stale TODO about module init functions
Date: Thu, 24 Dec 2026 20:35:30 +0700
Message-Id: <20261224133530.1386156-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224133530.1386156-1-congnt264@gmail.com>
References: <20261224133530.1386156-1-congnt264@gmail.com>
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

A kprobe event on a module __init function already works. The module
notifier registers the probe at MODULE_STATE_COMING, when
check_kprobe_address_safe() still accepts the init text. The previous
patch adds a selftest for it. Remove the TODO.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/trace_kprobe.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index da80ccd0182a..708082050b15 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -972,7 +972,6 @@ static int trace_kprobe_create_internal(int argc, const char *argv[],
 			}
 		}
 
-		/* TODO: support .init module functions */
 		ret = traceprobe_split_symbol_offset(symbol, &offset);
 		if (ret || offset < 0 || offset > UINT_MAX) {
 			trace_probe_log_err(0, BAD_PROBE_ADDR);
-- 
2.25.1

