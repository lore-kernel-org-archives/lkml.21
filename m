Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035747;
	b=wbr9efpCtgPA0HuvWF1acf8FNxzUwjRM2fXiUXr0QjGgzeReA9inR70YAkwOzZiOiPFi
	 VXSPajBki4y7ObXETgKoMQT+vQElRSFBsHfQ6SOooZDjk6PDGh7yyjv4evQ8HLWryTJY7
	 qaIILyPHyRUOnjW7o473Q0PpuG4RsvsHKVLXOKhsIVI0ypj3zIfyNKLQ8Ef7KMnqbaMmD
	 nsFxiQXbVS5ZXTqZiEX2KwdUpWbAIo+grcjGVj1LIZAwv1eYL43Wiul5Z9mnhVrSM5CVh
	 rMCJ/fdOEMqS+TqHVTS2/c05ERq5KhtfM3YcVL+hmHrz7BqdUigCPJJniwzX9a8Gruw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HxkEP5im3Q0HtRu36AFInMioZQ+nkj/8iE4noXuazpI=;
	b=W7COpznZidNhvVodbN/EyoFo9BwYsyy1qSmCVAUiRF5YrzGFWc+hVT3wfTBwZ/VlRale
	 LkXm6YdJYzghzZtf4fja3bIJTKCWUJWYp3EkUWT+T1bVLyBqlFTgkbWGsFdfXm8vtb5RI
	 E0w6f0LmHfcpfWplvkSlCWZ6RplMKDlNpNouU29hD9FpEL2x693cR+SPRwsrXERZlqXz/
	 //tLZafF3SSWfZt7YTfdsE4O7YJycnIKeGmP3DIScVCxZzPGfckdZBzujqPkiSwvV/cf1
	 VMQ3p1bRI2UcpRN46Q+l64hFTZ3esam/bX6sxjn2KJg07+7wGw8hSKvjqvzVg82YcBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Dvxu90za;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC43606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC43606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Dvxu90za
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so4285933a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796035746; x=1796640546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HxkEP5im3Q0HtRu36AFInMioZQ+nkj/8iE4noXuazpI=;
        b=Dvxu90zaoNL9GWO9W2U00M6SCE0aH6qBBPyxz+CKCRZrGgDdfQZ9WyzXb3kRuJLp/h
         j98CCpR7EV5wawOCBE11HsJZ2u7LMfUJzpgo75u4KjBsG1AMOuQzmowg91l7/msq1m5A
         OF9KIqdjb8zlIBIIwLpAHsE5Yz28s/7dATE0+tt8KOqykf9e0jAgYhWyrSWakQvS60t+
         RmI+QQJgwEkOyYp1g+UH7iB4u2BgksP2krB8o09dbYfFr1+qYhbL7cj4X8wVF1W3KSjc
         DKq9MSgwoi2Dl1Ib09uwXgMS1R8Gr8hLNPWzcUqUZtWYgotIbEXjWtAovrmoPtcadlLF
         sgTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035746; x=1796640546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HxkEP5im3Q0HtRu36AFInMioZQ+nkj/8iE4noXuazpI=;
        b=neIFuKOm+LaLIZN5cIf0lD0bYC1tdJoiiDrFtGFtSKcR0ZRS6qJU0K/jVPYGJdxQdc
         1/natDsoUDq04fsdDB1zu7gaHwVotYSdgIFpIRv/NET4037niCWg3OLKgAntiBeROXke
         YfUm5n1d28Qzx1ZefnbrJxA3oWHuYb0mluRY1GUEiE1KsLfbRgJYvHGOTISNtqqzuh7G
         Uopx2iRG0eu+knpJI22NgS8Wl6rkJ2DQZCjnrcvoR+EowWwBdVDshCL/kAlQ4QHHm6Qy
         LSQ+wvcJm7te+YrvQLriOQgrZZ1BbSiK0mI6eT01TmPxpXxiacMdBOVgAX13+dGfvjY4
         JdWg==
X-Forwarded-Encrypted: i=1; AL+hErG7xBR97/HMCI4cQjXrMOkS/NRbm0WKybeIc8eD6KC78g0jsI0ByBBO8IZglIY7UsY6jL8ngiTDAVPb+i8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bgkmg+6chsx35aYXR3aDIXlS4zqxRmHp+sfUpTw2J1AG8sAqw
	bbFmiWv3J80vzxba4DyfndMYl655ef8YrWeCeT26HN0kOtsmYXdx+bRwEk/JXmoYAVs=
X-Gm-Gg: AZFdTZeLjoNvlxccq2Yl+E6eU8fCOSC6HkeMbORIlS56B3tTXvQctlaVlDNxM2BE5Y/
	dBSYu4h0BygQEui1girLWxt3rguALUi9SxRzElXIQLQotW/dBfnrvpL2UP38L3srDho2jf2yh74
	er17MWQ2Df3vEDI8mtg1xTl/LZYVYrNeSV9Jg8fiHZUhiUygkZpGB/q95zo7v/PNFs7iyYf3IyC
	ih7o3TDKIs4TWwjGit4UWddgqzuAbVloqSs28HRBOhJ4quYHUEz7A5UZOCbtZFT1m34pYkfvVLF
	F8WA2wksLMytyhcFLFtzLtI+PVrj7wmDswp40WcZsutZDV065EZ3vuObUOYBEqp8C4VYwWkKGXs
	DTlG18JRV7uw9c89kGdHG5to9PDH1Z6DPhvUNAxgzMUSPQkljLhlb6NdhdqWqBmIIN4Z2FX1WDd
	4ryusH38uMNxsqHD3R5M/rVeMpS6Wj27jCSdczfkyerjf3Or3YvqxhspsiQhhRYxbZbrXGv1BVT
	07Nl4JsXn5BgWL+ABBHuiXlqTnvKqGznC9bgAvzcZouJZslh/sv35u+XAN7zuf/OsPk/hwIVcjw
	NnD8BCYS1UUZ9sGghq65gZZHvWwgvKz6TdcPecW8jU9Q97D+mT5/ha7vhMUXozcjM8ONsYWKeP3
	RqOKYIodPjh9Rvx1XwsVSDXLKaSbXEbMxo+D3Yw==
X-Received: by 2002:a17:902:ce87:b0:2f0:4a4f:635 with SMTP id d9443c01a7336-2f04a4f0945mr319345795ad.49.1796035745983;
        Mon, 30 Nov 2026 02:49:05 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:3b46:24c1:3b59:eeb6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f146b84sm162161915ad.71.2026.11.30.02.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:49:05 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-tcp: drop the queue's reference to a timed-out request
Date: Mon, 30 Nov 2026 19:49:01 +0900
Message-ID: <20261130104901.2140780-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129031537.1993449-1-yhlee@isslab.korea.ac.kr>
References: <20261129031537.1993449-1-yhlee@isslab.korea.ac.kr>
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

On Sun, 29 Nov 2026 12:15:37 +0900, I wrote:
> Closing the reference closes the second completion too, because that
> can only reach the request through the same two references.

That sentence is wrong, and I should not have written it.  Going back
over the paths that still lead to the completed request turned up a
third one.  nvmf_complete_timed_out_request() ends the request with
blk_mq_complete_request(), which never passes through
nvme_try_complete_req() - the only place the host advances
nvme_req(rq)->genctr.  The command id is therefore still live in the
tagset: nvme_find_rq() accepts it on the generation alone and
nvme_cid_to_rq() checks nothing at all.  The receive side of the
stopped queue is still open too, because SHUT_RD does not discard what
the socket has already received and the read_sock() path does not look
at the shutdown state, so a residual PDU can be resolved back onto the
request that was just completed.

I have not turned that into a crash - holding bytes unread past the
stop also makes the reconnect's freeze wait expire, so the controller
never reaches LIVE and nothing is dispatched to the stopped queue - but
that the command id still resolves to the completed request is
straightforward to observe through both lookups.

v2 drops the false sentence, describes that route, and adds the second
half of the fix: clearing rd_enabled in nvme_tcp_stop_queue_nowait(),
so a queue the host has given up on resolves no further command ids.
Please look at that one instead of this patch.

Superseded by v2: https://lore.kernel.org/linux-nvme/20261130104426.2140231-1-yhlee@isslab.korea.ac.kr/
