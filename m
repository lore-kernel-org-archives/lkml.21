Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052221;
	b=xjVR0vhutGcLp9jejob17JbgaCS7W8wn3S5CyMkz9oUbSjU40MJJXkLSyoH4uDTusFVF
	 LllHxSsHEEwLwceTZmL8b0eyjhgfYRf8cKNQD/dznL8g7caxmKhV7cBeJohirZXaujgq5
	 NtFLUh4UNBxhBHoVEMvZs9UOsAQIxFfsAk8SasunzZiJTSmQpufNX+8BVEect52reg9ob
	 pAdFZR2MjF4ykUgl5FQRVUqm+PUfxR1oQBhoBjnU0cWyopHt78EI4IyNC7vF1wuk1Txau
	 Lh6EzMV6T2MjL1wfgMliQO1vIlAfMNXEKbY7daCKlQ3dCmmEdOnefT9BEXn+NEBakzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=NIEqgvJ/EyAXdaGsdr3UMk3G16cccVDsnaAW7Nn9N3k=;
	b=WZNuE6Y6JdGXJJEcfS0d2pICOct/1luib5oG/DJaS/gOJ6NKNloh7JZgY5eqa3tLmtAL
	 V6vZH4g+AIa1glRpP3OJmqJABrl5T3H9wzHbrQZs1zt0j3ghTjMlgC/5X1/7IvlZdnd/u
	 CrlJwOqARRaXwwoN+dWS0aNRQiZ0diBB6gtlvas8oow9BqC9QaOVpAP8VlcGjfWQixCoi
	 kbPrYZH8+6d2TVtgwNW/DlnflMrlnTv+jg5dkuF9bmRWL+nYk78QcpsUUABnQ4ceyWcyk
	 mGZ/tYQL55Pu7zH4hehHtTLLIrEf1upU/9EUT2vR/20d5M1+l33u4dleJ4EjTZfVMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qK0Pp56h;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97ECB606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97ECB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qK0Pp56h
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso81450555e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796052219; x=1796657019; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NIEqgvJ/EyAXdaGsdr3UMk3G16cccVDsnaAW7Nn9N3k=;
        b=qK0Pp56hFDw75IMUzatVvQgeo36QPjutgX/pgnTvcRHMmt47LDw089ANWNyDt9KBLx
         dE3weWwztYIS00PY+tisoPZfBkRuJErSkCKlk8kRvHYKFLBYYfD3AjpMwNOHfNblrVfI
         RhLoU6IMmCzCNSPiXg5vC33MKPdoOHBPelEbjGnd/imxFyMPdOHBMdyMxxc4NGK48tJ0
         GLyQNtSDd8iW0hedwsMqHBmmUt0FBZzP7mAE2QlnLOPebdK7l+MWeX7SbgoDaZgnbYOv
         ONLQTdWQmQgR4CJxMyva2KQmwDl4zbKc7/P71O971Yq1245xlCXqijkmRh3hAYrkIYCp
         H5Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052219; x=1796657019;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NIEqgvJ/EyAXdaGsdr3UMk3G16cccVDsnaAW7Nn9N3k=;
        b=opC5KtgyL8blSgvh3Ov1TEa0oxl+K3HZ+Z8bCR+sbd4BmwNodGJKhiOPtgZs7Yd8JK
         +xRBdpxzJG3t9jWLKGJgBiB39+oU6WEz6LciVttFbIWdTsfX0MxF0NDmQ3X7m0vegmIj
         06NZQW54slnjc+bJwHLtqmGNESTdlwlXiKqTWJshLazgoXjm3MZNhF4TXL4ZKMEQ1q16
         0UiB1rI4BsC2jU8Xtdt9zgwkZPD2FdvuaipWuIWbtMos6uKABN0btmXoP/9qymN5oVNb
         3aNOS36nyzlzz8eaiS+VQZ29tiOloRIAOdR8QWg8Vm/RRKze54ZU0oGCMsS2TRaOGurk
         nzBg==
X-Forwarded-Encrypted: i=1; AL+hErGd21WV0m+Dza4PWdEOntHlmRF7W3JJpPRMSCjAWoDBumD71Oy2sk8FzZo56SsMH5nJ5iHsHadCRwpCmBY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xZGhXmeUNrob9O4Bt2Qk3gIQG5vHTosf2g4D76ePxpnUuR8n4
	ZUI6140XlNFVNEjovGZY90hEO/cjVJHh9Qrql5pc0SWT5J9aQYKZoGYo99Hse8j/vOYdtzVF5tN
	P+sBwl9voAxQZbpXdH3g5fw==
X-Received: from wmbel13.prod.google.com ([2002:a05:600c:3e0d:b0:4a1:93c0:d3c4])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:154c:b0:4a2:729:f7ce with SMTP id 5b1f17b1804b1-4bb8881c378mr685713525e9.8.1796052218849;
 Mon, 30 Nov 2026 07:23:38 -0800 (PST)
Date: Mon, 30 Nov 2026 15:23:33 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130152335.2304881-1-vdonnefort@google.com>
Subject: [PATCH v1 0/2] ring-buffer: Fix reader_lock deadlocks
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Fix two cpu_buffer->reader_lock deadlock scenarios found while working on
the trace_remote panic support.

Vincent Donnefort (2):
  ring-buffer: Use irqsave for the reader lock in
    ring_buffer_poll_remote
  ring-buffer: Avoid reader_lock deadlock during panic

 kernel/trace/ring_buffer.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.839.g22a8290db9-goog

