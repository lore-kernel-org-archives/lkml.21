Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751667;
	b=gpnhFp9nws3feu1+sGWV7DgJ8PMdEnhVywHCwCN6K2eHDPsQyBajwFuPBU8W52btBFgs
	 VCk22upK4mJymLXZYQV9dD0S5jeCsPJOsN4lWQu/R3wLG8m30ns7xJ3dGHY/CTJr4LUsh
	 NK/KreKtUAy1v0GrD7dkwPlY7ckO3tsX4C7pkxcSEbM8j6J2I7wDOHyQGeUeYkLqVIXVp
	 ccj5iygjn3JTIrrKEAjwNVFvhsC8o9yHB0AS3GOZaSINRvqLxRCrJQODKYpdJsnEo78cJ
	 Y5QHc7yiZuWhB7/JP63KWxJJxiqUBaJflDfEBESyNniWS9qjZnMgdwFpoShmf1hTCAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Zs2Vn4/zccc4xHFY+kvuwTuabh0g9keWd9hF1JoGHp8=;
	b=0nWYMfZSJnwEMoBjEFRfWJ/E0HbXLZV1++GiyZtqQjaWcbn//Y15SZEfV+urbYhz9TeN
	 NiKxOQmVpDT9Tj5DUHo+4jrg802QFl4KQnfsPq6MAMDEUhSvcn9Bj0Fl+ZomJDy74+2VL
	 CJqQ778KqWNYraoaPPMFk5zGr58ThYNW8MViPgaFG/f1Y25V9bD8zR60lJ2EYKib4dq6c
	 CEuKltI5CZv1QQ9iyFxlcDJD0fF5uv0fhRPAfi/yCOvNUepDs5tYZhXSsv/pjxInYJh0I
	 /cgT85GsV49Isa02J3P0X0zdmNjp5SDoazh+xsRrZsGNrelZCwtpdvpt/lCr/L8qFzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X5zVDQg7;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B36606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B36606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X5zVDQg7
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8643c5315b3so8808a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751666; x=1797356466; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zs2Vn4/zccc4xHFY+kvuwTuabh0g9keWd9hF1JoGHp8=;
        b=X5zVDQg7t/q5MO2T5VVx1DxMbjPvs4mXtb1KyGWG5SvlnI/ih4ZdbpzDpK+7hlCH+T
         Rpzpidvl0J5WnfftLTBdI/CHqr+PRxCUclWsQnHBaL2Y2HACwJmO7vmVznS5XA4LjoFn
         vpB2ITi7FQaUkYT4I0FzKd7Z4k81YyR1pgjy/pFf8RMicXA9ZhdV7jjdla/7OGp0fqqQ
         zm5CF0H9P9z0kA9OhTM6UWyl6+OrHsHNFFS/0AegIIXQRxiqbulr8f9aRHwcMtJ/CltH
         W5i4EMJNC0ugOJ5vmn/TMqUmZ/vtBU8gS2PDZUzVZxkMISfvpw53YlwbxKeNroswNOuz
         bi1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751666; x=1797356466;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zs2Vn4/zccc4xHFY+kvuwTuabh0g9keWd9hF1JoGHp8=;
        b=nG7z3cuhhtrzpXa37bUVq6Y80QsQEux6XCL8ho/fY6zYLAQ8/UoiHvWEv3eQuTrDzi
         stWJyD9fa9jNKHXV3hjOBzn+k0xFwPVlwWC96g3kVt5kZLxxoHj6zIFcwN4VDuSqBtlU
         Gw6uZs/mb7CHUtkDq5osJ7QwxPjCAklzUEbygXAdjD55gJcPE389+zkE7iuNUIG9doIl
         APhIpw2y1VVV8s0rjB+OFlvScnjG1+Js+cFAiM1XuG0uYW1IEhOqDWC65EO2pv6+K9MY
         CjwGUrIvfE15urGHyEn5d6K7b8Yn0mV2FducfhJpJCzusqnOM+POuIwMf5JSTRFnte0g
         D9BQ==
X-Forwarded-Encrypted: i=1; AL+hErFw9aXHDphUox7FfmXYRQQ8704kY4cALIXlMh0HAW/QCSqOKXS0xb9VBwERBpj23qKCjllBRU30wejcAG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ywPoM6pjdt8L0DAbapMxEpTZ5NvSfbsBMD4/7VnbU7dBou9+Q
	qVphEICb0TAbdb62q+T7NNqqYOOXL3WdhGzwlaITVPH+Koo4BgvukojaVE4UdDdEl5f9Pbo/yEF
	YI7Z3PY2/w/95kKDVZdyWUaXxza6sEw==
X-Received: from ilbek26-n1.prod.google.com ([2002:a05:6e02:4f1a:10b0:54e:9371:e0d7])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c168:b0:564:5fe0:dd80 with SMTP id 5614622812f47-57f93e66d78mr77720b6e.49.1796751665836;
 Tue, 08 Dec 2026 09:41:05 -0800 (PST)
Date: Tue,  8 Dec 2026 17:41:04 +0000
In-Reply-To: <20261205132441.3471472-1-zhenwenliang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205132441.3471472-1-zhenwenliang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208174104.1625329-1-zhenwenliang@google.com>
Subject: Re: [PATCH] tracing: Order var_set against the variable value in tracing_map
From: Zhenwen Liang <zhenwenliang@google.com>
To: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This reproduces on real hardware. On Linux 7.0.0-1018-gcp (Google Axion,
Neoverse-V2, 4 CPUs), a userspace test using histogram triggers saw a
reader find var_set true but read the old variable value 38,870 times in
1,920,000 races. A second mode with a single hot key showed 0 in
1,000,000. Not tested with the fix applied (the test machine cannot boot
a patched kernel).
