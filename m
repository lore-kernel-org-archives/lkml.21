Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510252;
	b=Zwj29Ao6jre/+M5Z2QYq1XLme7OthuOuEap0tc6FP/jX/o1JWWsCX1DHNWUHbzG1t7wH
	 rPkvU0gCFeP/KLPHwYOrh75P4XrAlGflFOOe0ptpI8enetHPNodP+bg7mINgzofMrFD2F
	 OaNL7CkJxEtDVF/mHX66kPVW847UBTDcyl5GtWczkAZVMWwMszOemkLqB0MVek13UmjQR
	 owzHdTkA7rfpx25nqNsnGugQuL0TKfHQ7IdXElFe1H2r1SPamH+m6CEs2+zKbDdQAzrPY
	 68+BhKWnaIWIUO3UFTd2em/7E/sJs3hs8BQtXqcJIjTxty9jKlWDJaDgOoHbL6tk/DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UfB+PaeTjOtgesXaOPScVH9+xZZPmL/9DdgjQOZVxtU=;
	b=Mvng09cYztJz4rQZyYrjqLeEJXjBbsWGYh4idokHNAzTSmCaEs0I5dyHmEzcyISBSSda
	 5ysAavNzVULfUh+Nm+YpSrySMH3KXzTV+j6fAtAI6dHdV+WQfvXOKKeIcdbKBb6diGa4A
	 roZvTug4vsfv3GVz7M9b+CEasAicu6NPSpFmJYyQAPzlXPr6pEABda76x+f0n8C9sbiQg
	 NYsqjniS+swrOnoQEaTMBBesoQycX162tGVR2Fi+ZDlgdvfaN+mLeIgzunc11U7KaOXcg
	 TzJxMN/UtqVtlx+z33cagkG/xW/RT1POEjiupPfeCb+cQ9QVSN0mXjzQyuFB/7uhlIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngEiV9HZ;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACD7606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACD7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngEiV9HZ
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfe501002eso460609b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510251; x=1798115051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfB+PaeTjOtgesXaOPScVH9+xZZPmL/9DdgjQOZVxtU=;
        b=ngEiV9HZxrjHlnA6sMDRT6Bd6XdFSa1pmqXc5geomeu7oWrd6+/xy6dNVlxUfTCVAu
         TRp7RA+tot49QgzX/kEKnmEHleQ+dUeCedJUESJdSN+viXagW0WGBT6iTvTJTE65tl5V
         w+3YLJWopYT8bK/+tVJJfZhoBYTjluDiSBG74Hn+544zfR4/UREHIZXNcb9fjMhEYoR/
         ImH09p7oNtIPO79TRKcoovxMGZ0O5jmgKPDW1wJF0xv0wpYYUhCv/LdXElg3Ny5VR7im
         XSvWTIOwwSp3YorcoAHzkWZi9bl1Vm5xwptG6ktLhmOGB3EW9U4/guLfUB99giTqaJDg
         Epgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510251; x=1798115051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UfB+PaeTjOtgesXaOPScVH9+xZZPmL/9DdgjQOZVxtU=;
        b=oZp/7fXibvTXQCux8iuX6sMO3C4XNIE+6r3GHiiNYx6xww7VaSA7eu8Z+nlvvBOqYW
         4E2kvzOVpIRj130j7OcefWlcHjq+JWHECiQh0K++prqof7GbSe1QJA/TVO5VLOkhkn4k
         GVBjOD7WKYbWYBWF8DQmZg2alqGTeKTkw08U4IpAHJGLNb0oD7Ob4yzzVZ/31YK8CWqx
         OfFm9o63ixZuhk9aiGzbCN5q1MohIzM/tGRxgsb6BgEte6c8oTV3VBK4rTRtWINZjB/c
         US1I5ks2oRAALz+jPHGmNaa/8AOQAseB/PAWAZ+QZbcn5KtaZjwEb8eIdJkPduX2+eqs
         tA3Q==
X-Forwarded-Encrypted: i=1; AL+hErFSvRc5ZIHJYJb5vBVVFpxnhDCNi5CIZMeKt2Wo4ax1qtJIUsLMyOGCienLovVqOu8K/rSr6FDhj/jfyTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+D+AGsIVQKz98TebMuKp43H5wmA09yDs15bgHMXw9Ild2rE36
	NtsY58y3y4Pn1uvuXXJOx1AmH2bKoxKocRHcLIJ0fDYDUwEU01xj6IQ/
X-Gm-Gg: AZFdTZewkPHIVBscb0gyDwIDcjHWmyHU9k/w6rcFZVPvYLb3x+MIgFeTYIrsp/HDzOD
	EPtvVUb1m90RZAMQFEprdc9FJ1Y0K3ElV5YqdlI5tic7PGmvlHqNHDQ9cDGQQhPihK2xM0ZWNqS
	aYFfN1E/8gHGmhg4aGh1LKwPJ+lizXacDJ5WtQCf7t463W4fBavFv5xoLpLihakN1damea/qtyt
	vJ4W1CPotwGBl2LOjtZ+zDdAd3fuIr43UZW2FrtWbL6G3fNsNUzx0rdx27VxjSQt9HhpLsDBfVu
	WxC5s+Zt/3pCCZ7b0lYnl/RLqaUdEnJk3t8HVKZh2JutInuuwsY3JhMYGlsGDrzg4W8r6xctY2H
	MCTniAcudhVgm5WbFZAQx24KhvapT6fXjqDPKT+IZnoPv8YdNq1v16uhYvKzikEmqLXK5wHQdkc
	s3+hxwXcG5o0U0YTFIRCLeNsn4bxks5GvVlXNWY25njHMrFbRN+RY74WpgEJfhyA8J29LSNb8O2
	9ByPZd3Rvfe/fKXKJGqIkaD7WlDrbhyiGxVr+Df/NOM+iDti6/n8QnPFXCQ1Zr5jylwjxZfYk/f
	m7gsxJq0hLO9npzql7nRu2Qzmp5UAusUjygHiH33AVx+8enmEbctb0uGwk0tvdDvN3lp0MRjv2D
	ld9w=
X-Received: by 2002:a05:6a00:8d4:b0:8a0:3ed7:939f with SMTP id d2e1a72fcca58-8f211bddd5cmr1271950b3a.30.1797510250800;
        Thu, 17 Dec 2026 04:24:10 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm8238930b3a.22.2026.12.17.04.24.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 04:24:10 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: Re: [PATCH] tracing/filter: avoid redundant strlen() in pointer string filters
Date: Thu, 17 Dec 2026 20:23:54 +0800
Message-ID: <20261217122354.78282-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217105918.08bd82eb@pumpkin>
References: <20261217105918.08bd82eb@pumpkin>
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

On Thu, 17 Dec 2026 10:59:18 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> The comment above the call to filter_pred_fn_call() says the code is
> protected by either SRCU() or preempt_disable.
>
> I don't think the former isn't enough to let you use a per-cpu buffer.

I agree, SRCU on its own doesn't pin the CPU.

The per-CPU buffer is pre-existing, though. This patch only reuses the
length returned by the copy instead of calling strlen() on the same
buffer, so the way the buffer is used doesn't change.

The filter entry points I checked all run with preemption disabled:
trace_event_raw_event_<call>() takes guard(preempt_notrace)(),
perf_tp_event() has lockdep_assert_preemption_disabled(), and the ftrace
startup test calls preempt_disable() explicitly.
