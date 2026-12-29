Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551275;
	b=YCMckXB3LSmKxfA1RCGlIoqq7/m0JRmdbo4tun04+rLFD96MkdpZXojKNQp7yOQB0h99
	 5s5ff2vrCImxGnQK3mTfTzA/1JDSGcoWrDwE4c+7BY/au9/tsxEebm9LDWpPbqFwn5RpG
	 Fr5OnAvYCR2r6RjgxxljMCE/RYiWXdnk8tS043U6l6SDsNRGKL0tRXzWGmpJMGf0ylLEp
	 Pz9+w50kthiQAJOIQylvLKTLVcySXHs8ZisM3VMyHN64ZSPZkdjlFHmgO3OrTBzfOEWBJ
	 irrFcb2QxLP2kayTEx/3cpxigkX+REooYVO9L6hGqUb9YtkJiYSV8ZmmaIkIRmhpDAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=1FauMDWKLpwbPMuz2bwsecbi+CKIGeHjzBZZOhrBxBs=;
	b=BvkPLYjI/+atgWkAEinbYshwXZO/XEUMRQ+8yLc8QdxAviyNMW013PMtXtoI+Tjit+2Y
	 9XgDC36dRvG7fCYwaJvs7y7qsc51e5RqlYwiXakKFKoqNkGoaUjVDLmyOEtoUl4RhhIIf
	 EuippQzOwIUlGy9gVF016S4LIc6oPATli40I5uBZmjMFSwRWCN4uI4p3+l2r6fwFBm/zB
	 +0AUv3Saa47AMvJL5Ez221uufjYjtlA2mZsmejSPAM7UhUt+RcgLegc36VrLoGP/2no8K
	 fYsZXTZrYXee4J1QZwNneNfrbVvTGU8lKQhepcvh1S969pI0Jj852v2TsgPaSwdtDNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EJmiwLAI;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779D6606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 779D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EJmiwLAI
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38adaf3b69aso6642988eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551275; x=1799156075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1FauMDWKLpwbPMuz2bwsecbi+CKIGeHjzBZZOhrBxBs=;
        b=EJmiwLAIUrI9tX702Skspo2m5Caceyh9oFp+2L6CCWdwMxuR+RKqBpTXOEzJT9QYWy
         jPTwB34w/onXUZm8JFuXxO3fs8LhJCTqMdatlptdb8E08bQBB5uYIDkNG9qnmLUmUXEm
         UoJVWoA6Bv9qygoL8Yo5qS4g/3aKoN0VRyJ+qDzFN37az9NSuIlfJHOCPhwT1SfDO5Zc
         omv+OL0l5WJSZZIiI7ekYNORK0jzNb6rYk9b1W8pRericCjQerhJ4w7FVl1mCx0qU/8M
         y2SQwJ8H57VyCRA5vRsfLJe2+TQcJoANy7i+0PlX4TPvlpIVEMmINfj/VWGZQ6caIERP
         DKwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551275; x=1799156075;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1FauMDWKLpwbPMuz2bwsecbi+CKIGeHjzBZZOhrBxBs=;
        b=UBFe1BMjTDdFHigxzYRly0H9Uz1UXfQZcbc5FRcPPazxstuUUlSfRlz/MWxNKhlXmW
         N24XMsSb0W0KCY2tLgyG/Y+5Jro6qMV7Xy6QgW5ldmk4rzgEo0CPpeWH/KMV6Dzkn76w
         qxpgDR51o75jVWKzL0v8wQX81eQZIJiZEPy0vf9sXBhpSJcozvYXtvlIdJQN1TksKXKG
         X1u3pAZop+oHJZKDR2uWbATT8asLezk1ZBJvCcm9rJkHhF5nCW0/OF0I8EcOHk3P9PPG
         KKX36DxWZTKETM0pZfv6f1ih6HghHB3q9AmUS3c+l7yFB/VOaZd+97KGSa7uvFCoqEdI
         sYkw==
X-Forwarded-Encrypted: i=1; AL+hErFEhFU/YMlMu4qHI/bTNZHRxCHJgzT+iYRIXiBpQJAaBwOx81RBtcDnVb048XviADtkC4KvDpntXD1qkYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzqDDFJc4eX3kzNf5sFJ4YKyjtFiHkJ6kphj/cZS72f6JlQ9Lw
	aBywU6XOKmszNuP9c5IxHXmCDNU66VyVDbqmRr+FSR80vE/lDDMidUTWzXTu4t6/UHfRoFuC6Hf
	nf7XxkTw=
X-Gm-Gg: AZFdTZdFXfbnSX+6o37c99YD5PHaoBBy9rUHCTBAs2vHfbHVqaz97uS2lArIZMJ6UIo
	txjk4wZs8UtWOwu/OIR7Qk5XmrdkOjhehmxlvGZ3S8Q+fSR4s41pQ0f4EPCMq4ryUkG1OzXWc17
	EaNwOC4GphZfMFYH85SMQf+NzJxaBJ5FJUUQ013z1R6LvomCMp6l0102qKeAY68y4T+y4BLTNut
	xHsK4fOBcOX0GMxTHeSNxNygHup6EJ7rRPB3otRYgXom4AiSihImC4/QXjzJpSQLRko3Sd/xEd0
	B1NmdCBu3YdcHkJ8l4xrweCMpyXJb0EE/tC7Y+KEGX+HwQSBAparjaHvZwjvIrkEqDB0VxEsJho
	RWWK85HKFqNXiBerrW2eGQnVbz3mOtlkxhzk5GD0ySGpZHIUH4QhHtGsIbKbQ4S8hvqWsf4CkFK
	pzVy446gVlel97auLhlbcLZyIX1ScGiC14NQMX/lPzWqiH+yGYsjxlC16WkVwzTmylXd/aeERBW
	5YRndjKtKOMKec66wERqwuWPWWR8DzmK4QI6ZWYqr50TKLDdrlz7+kaPyoomoOyWo2C/vAKKW5P
	GE1+HAoMXXFFri15SreoOCkSfgu4V7ctW7jcFjM1wogsexjqwa6c0gXbiF57ngDnvbLMphBZlA2
	cLjJh84V8/j+epJ9wW09a4AoqPbONEvKjWF+7grQLIDMXn6jjs0EM0EHE7GG8DBJhVeuOvL7Prw
	==
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr31085093eec.2.1798551274521;
        Tue, 29 Dec 2026 05:34:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm49116205eec.7.2026.12.29.05.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:34:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dominik Frisch <dominik.a.frisch@icloud.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261228223547.67226-1-dominik.a.frisch@icloud.com>
References: <20261228223547.67226-1-dominik.a.frisch@icloud.com>
Subject: Re: [PATCH] io_uring/poll: don't reissue a request that is still
 queued
Message-Id: <179855127368.247856.13263027818022224004.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:34:33 -0700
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
X-Mailer: b4 0.15.2

On Mon, 28 Dec 2026 23:34:57 +0100, Dominik Frisch wrote:
> A read of a nonblocking signalfd ends with -EAGAIN after 127 signals that
> the signalfd does not want. signalfd_notify() wakes the waitqueue for every
> signal and without a mask. io_poll_check_events() then finds no event and
> reissues the request, and each round uses up one of the APOLL_MAX_RETRY
> attempts.
> 
> The reissue is for a request that io_poll_wake() removed from the waitqueue
> and that nothing would wake again. It only removes a one-shot entry if the
> wakeup has a mask. After a wakeup without one, the request is still queued
> and can go on waiting, as a multishot request does.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/poll: don't reissue a request that is still queued
      commit: aa744f9b77bf1b604b8cba9648cd487541c02113

Best regards,
-- 
Jens Axboe



