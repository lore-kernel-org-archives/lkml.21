Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934899;
	b=T5qznMnwR5OxK/9qQ+TJ54aqX5T7/Y2JI8fYzhiRsq6m7oE7F60jNanHlT16qjAyoKiq
	 zcZsCY/h0D1lkF/dZHQ6EyZ1+fulDxztlTmqU9KbBFcE+hZ9fOR+7CPtvykzdyYPrltK7
	 puqQNltV/JgcX7gfMJo/fboEatCjtyPUN1NLTQk9NckOdEEAw1oY9PHKcoXwFJy77vMu9
	 YBXYCr6SYJOhPs7txmLKafe5tfaMp9DQsL+dlK0nrCiYUwpGIV7JQOUPeAOzSQQ7VeLpH
	 Smlrs9aE8TkpFDFWic81kJWPxNM2liabe6PKaJ0lyNFx1VwDGOg/OTyP2I5RWfOM7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FLm6Bzvg/fJr+26Wu4mngVqnFSrfTuvWYq42luL1lVQ=;
	b=3IBca9njUolYtrID1cVZHcQVaMPL+WoE8GRR6nKfPs05+DJ4OWQ7MqniJ313nyC0r66g
	 PjWYjJCzgCH5sbNtyqqU0WYk1a7Jzcbe0avGl2GBPPvI533rsbosFb5TNWv2yMKPsShHK
	 F6wW50mpZ8cZH4RZ+htanKLiNi9SiinKK5U1qWsDwrhN4qKmx+2c4TAe5Gutpr8ZKgs6F
	 hNOT5an499nn1nS4/VC70vzaW7GJhzRrsLSY5rYtkGqM2dm53AFR/SER3nR0stwk9own9
	 hV/pSk42TazG3Arbuw4UUga1T8vAdQCSTUQ7rsHAnn1D/eTeQ1jt4xg0ZQZ8AhXjbhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="W3yQJ/YY";
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9886606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9886606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W3yQJ/YY
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8665c248ef4so632969a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797934898; x=1798539698; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLm6Bzvg/fJr+26Wu4mngVqnFSrfTuvWYq42luL1lVQ=;
        b=W3yQJ/YYd/6Zn+QAnXeFgeot8Eak54vB7DkM9+jTDyR799tTTiT4vRMM2BRW8Yd5mz
         h+5Bm46dHLIXR5Sh9RpEIsX4/2UOWYkX1Fa7KnwT/bPuvTIUHTiC0Y+1FHWZds9jLh9N
         92I5b71Azc/Ep5j90lzYHdOtBGdRyZkXjJ18PEcIYZ/xbSwle5A/Wyi2Xlm3IzkdrJ0s
         40AEL6cPhjw4kZ4QtJUr0bUo1RwqKt4TNln58rsDoDTKJwcyQhTVLf6gixZx1iAEKxxG
         ybU1W4mA+wYJQt/lgGCZVb6fkJ0Q473syu2q9L3o1xflWFvPHNutQy84QQCbI13Wn7i9
         VLMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934898; x=1798539698;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FLm6Bzvg/fJr+26Wu4mngVqnFSrfTuvWYq42luL1lVQ=;
        b=K46T65guseJ60P15l3v/UUMvHvyzdjCrN+xxetKXv+BwUJiRFakdi+cNT/J+PdwyW6
         aDsEVwL4UuNpfOYwOjesdQxH/TdG8IsTlW+ZW4OBacpgaxUPBKXsHpUBlsAqY1xLiJHm
         WVGiDDdT94BQFZoc8duOxf62oMdQzjCSBqM7ZQExdGBp7V3feB8V7jH6Hha6Zk+lqhEB
         XWRt/Lv+FqMRQpiHhepJt7kEEQweE1Z6ne/1bcw33589vwUuj6XhAVv0/xhgrV8cilWX
         MAuUdyHd8TBpYzkecdpmPP3SanhuNUsqZII/7teJ8WweqPOXasojUqzo6k0mxWu6Dxna
         ekqQ==
X-Gm-Message-State: AB4q+uFd3a3iB6sE1BOl1ePJ94Xrrc3dzwa7OYWVV6eGg25ArbKo5j+p
	GsmKKlqwq2uZP46601FZv3ZjqB5KJApjTjeMHnyQmE7L33dJ4yAfC/btQA01K8bwDkzE4KfItYn
	pJtk3w28Zq+MySUeso8Sr4dfsMRWJsorUqu3+/FP3MjP8zb53QZJUclLx5nzF2HFkd7Mqiq112X
	kx7B1mh5j4+pYTxBNdXylwMjp/sNxD7i7eO0lUpgKI1ZpqkxQrE8J/5mwzyXGQhRH6CmkRLz64N
	/wK
X-Received: from iohk25-n2.prod.google.com ([2002:a05:6602:a619:20b0:9c7:75ad:5e7b])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f25:b0:583:71b6:a238 with SMTP id 5614622812f47-5899d9b3396mr1219587b6e.63.1797934897386;
 Tue, 22 Dec 2026 02:21:37 -0800 (PST)
Date: Tue, 22 Dec 2026 10:21:36 +0000
In-Reply-To: <20261221100703.2134264-1-zhenwenliang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221100703.2134264-1-zhenwenliang@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222102136.2480032-1-zhenwenliang@google.com>
Subject: Re: [PATCH] ftrace: Do not free the instance ops when fgraph ops
 allocation fails
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset="UTF-8"

v2 posted: https://lore.kernel.org/r/20261222102103.2478717-1-zhenwenliang@google.com/
