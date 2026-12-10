Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899360;
	b=OJcRxEpXAHz9PG2NRAFHn00MGlYMQg7H7JjfDm51vnRjIyjysW4xj/tMf9GW/jizTnXW
	 eMPG+QN/D2CzdNqMQTWN96VPNaLtSBp76gcPtVVffmrDJNLkbltw8YGk0WE9X7XG87TTq
	 /qiGULo3Wv0dhFE137ZGBrr6643OXAqPBswwjB5+sFnhr0Alz99sfe5t+AKtX+mwKFXlT
	 rAcvOxdE9oW0Jt5HuGm7cF78nv6DNfn6U4vaMXq5B3vIY7swWPA4C/sLOtG1fqX7ey5kk
	 3Wn2e6j2fRzuPVpBmdzLFmWXBpOIQEl2V82YO7bqqcngJ5/h5uSI7CZ8DuRuKzj6x1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ipbwVbsjiPuyEYD4SggmRAFKFXs91voZQ44UJCO9Eus=;
	b=Jm6/kwqdzxyB9VXCXA1sWEIg6h/LquyQLRt2yFsF21JNogdwwvOu7AYYtGGDEsjHT5Xm
	 5FdbG1QbOukNuFUpoThoERgkQSWJyBZrYgzBN0xtOiVWaKa51/ueLAiaGX9PZWjAJWHy0
	 7S0UrQXIByJRj+RETdhppUjWdk82fOOAPM5T/txNcNnCx0GpVU5Is2YjsKr6NmgiZQ/bB
	 Lgc4wRTRycnE61p5O9orABh0XthOEeSpB7E21wZJEV6uNFxz4hKBDqc3A3UgjoLCXkXRY
	 OmG2gzb5IcW1cOJhP0xaWdtje1rddUgitAmXX6fxxYokGS1DhwD5A2FzexYsztvCH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmmS55oB;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4982E606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4982E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmmS55oB
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71c03f0e077so856543eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899359; x=1797504159; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ipbwVbsjiPuyEYD4SggmRAFKFXs91voZQ44UJCO9Eus=;
        b=cmmS55oBk1rPGte9foa0FK2sNWjg4OC38AT08t21rwR5Xmcly5LaUht+zbFLKxabZq
         ahO6YFCEb15TzHMk/AaZIPb9Ugko8tkxj/ieuku8NQ10Vtn/uT8UZa1KV7YJ48svgjsC
         XnFu8iH8hHitD82AxWHGF/zk2vN8O+nc3MWuNfAad4IWupany5jPVo+Efhj5moKLtyML
         HxzODosfaE/evJsmn72k2NMJVSYdfviE0hbeqNc6pcq/mCyCrj+L5MDy20quPBut0AUT
         BZ/Yt6gjFfM+Qutv5EsJnCjcPTfe/UFoCjKrDw5TU3mI8S8aGE/wkjZ01pqeAbG/QeZk
         PuzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899359; x=1797504159;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ipbwVbsjiPuyEYD4SggmRAFKFXs91voZQ44UJCO9Eus=;
        b=z+16rEDaF/uhw3tFn15giG3ZqN5vqDVoVwdMTLP+dAGbcq8v8jjcMTvgR2lyNnQ/kI
         SXW3b047OUCL5PQWJ1NI7ia9EY1sd4MbhcWENMr1ZBJTdJBVzfXkIzrLMezFHjW53wR3
         iPhhlzfnYtMW9mhE6aNUMYUIPiCgax/4o4bVh3zFWxjzgbKKGYsnhmRmymE0lH4o8GIQ
         MPicATMOgYDAd02UUoLfK1+f2q3PFcB6GUDdh6G8mKAS4JsBO4+kl0rf+5/iRgUPh1Ws
         J6p4sGSbhH42rNp+z+2eDNXac6qc+l/wUeEqN0YUa6UQ1LdeG8kyazo8KcQt/Ji5K6q/
         VUQA==
X-Forwarded-Encrypted: i=1; AL+hErGgT6TVKEXrDqwIrlvC2/ICO1IyO9K9kKu3fpQfMBD/UUc8+11uEmwylnhXot72ssinY8wNWOU2N1e0+/0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zROLG0AwCYQYru/aylzX+RpUOxCtRn3AM3PsP9k/M3xzjgEBu
	20cYZBfDUIqVkuYNG50Pr27xfidQ4oq4cT7oihvvjXC19C3Cv1WzG3D7
X-Gm-Gg: AZFdTZcfR36t77rBzt8jZPl2am246vX4zNXrZayIUwy2XlR2tPnkflm54zGwwcqeFCB
	+1CJr5M5S0veU3c3zwU5TNEFPQ027s3tye1MLat3cYS//fJT9X6X4bcrGVo2LPKM3Qa99YuJsJZ
	8+U+xgheoCxjpDxbPxR7FyVxg7n8QFjfthDdtX6tQaCKvrnFoT+ZqHFZ7LaGcaYARfez1BpSbpX
	aXOlbS3VMzWfaOBU+AVe5I++QT+SgNygCsUHF6Cpu61OqdYX+ScW/6+AEZJDejiskhsb4pBrrFY
	fSYg6K/Tn8ecQaH6vuKang+7b6MseOsgqd4Fnt0FlDz+buta391Z94tJR9AKZlNRBCVHxKxTPmk
	9b0OYRj8cuUIOtq2zvm45zDFVCR/ePz8q+0yU1Pviqm/fx3eM8dK3Skc+gpaxljhWTiAiFSlSof
	ZLA6HMNTXCErleqe3sA6X87j6my1T8nMP3i/8GA0SRYINSFeKC+xD1lYqv/olYlAhRYET8oEOE7
	mQqI+PSu/0F2atauGZRwfYg9rrqLPDLjw+84sw8T6gTh4mBe1/Nftg98EowsarsCDAmxC6EH3im
	HPVKme5WJsUl3zUR3TC8eTe51kPHF/uIT8XdgsE9HPk79pjmU6UqWRMu8Xrknr3muF3cQe9E95I
	mhHQPQQD8L/1e5D+mZoegoC0kjoqh0cTAyOjHQCXjy2afBzNWx7XzN+upapTEoYa4uNtAB1lwmR
	9/7Lhz6lNi4SbEbMopQlZZ6zk6WJfOZlfRwecwpR6QVnXldwRRmWz6agdGNO+eUt8A5xzA5vexr
	h+7bNwoXfKlms7r0v5hNftPvQ==
X-Received: by 2002:a05:6820:c450:10b0:71a:f167:1cc5 with SMTP id 006d021491bc7-71c299e59dfmr3127723eaf.38.1796899359111;
        Thu, 10 Dec 2026 02:42:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2aa1a577sm5171139eaf.0.2026.12.10.02.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:42:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 0/2] clk: send abort notifications when a parent change
 is vetoed
Date: Thu, 10 Dec 2026 03:42:30 -0700
Message-Id: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBBFr0K6dtQZEgKuvIdh0ZYBqlBIWwmGc
 HdbvIDJbN78mZe/Cc/OsBe3bBOOF+PNZCPQKRO6l7ZjME1kQVcq8EoI/q1GE0APL5ilYxtAqsk
 FWBBURTlJXeZNgyIKZsetWQ/5o/5x/H6yDsmYLpT0DMpJq/u0itJLElteQ4p748PkPke5BZPmr
 x5xEKjKCyyxJGr1vRulGc56GkW97/sXvTGbovUAAAA=
X-Change-ID: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Thomas Gleixner <tglx@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: Brian Masney <masneyb@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a clock notifier vetoes a parent change, clk_set_parent() returns
without sending ABORT_RATE_CHANGE, so notifiers that accepted the
change are never told that it was cancelled. The caller also gets the
positive notifier return value instead of an errno.

The first patch handles a vetoed parent change the way clk_set_rate()
handles a vetoed rate change: the whole subtree is told about the
proposed change and then that it was aborted, with the same rates, and
the caller gets -EBUSY. The second patch adds KUnit tests for a mux
notifier that vetoes the change itself, one that accepts it before
another notifier vetoes it, and a notifier on a child of the mux.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Notify the whole subtree with PRE_RATE_CHANGE before checking for a
  veto, then send ABORT_RATE_CHANGE to the same subtree with the same
  rates, as clk_set_rate() does. v1 sent ABORT_RATE_CHANGE through
  __clk_recalc_rates(), which also reached notifiers that never saw
  PRE_RATE_CHANGE, reported the current rate as both the old and new
  rate, and overwrote req_rate (Brian)
- Move the tests to their own patch, use clk_hw_get_clk_kunit() and
  check the rates in the notifications (Brian)
- Add a test for a notifier on a child of the mux
- Drop Konrad's Acked-by since the fix has changed
- Rebase on clk-next
- Link to v1: https://patch.msgid.link/20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com

---
James Hilliard (2):
      clk: send abort notifications when a parent change is vetoed
      clk: tests: Add tests for vetoed parent changes

 drivers/clk/clk.c      |  38 +++++++-----
 drivers/clk/clk_test.c | 165 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 187 insertions(+), 16 deletions(-)
---
base-commit: c3c3f8335c27dbba9bdd330ff30250380f67fac1
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

