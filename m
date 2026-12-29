Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569662;
	b=r4FOhq/BUuTibAimjeYeCTJAALEk/V7UMhp+X1opA3uwpAoqir+7gQhWrruuLB7mwVRO
	 fhw8VVIKAB4PJhoa+nqt2gIjhdS4ZxiL1p7NGkii+vS8BU/upinTpbLsAYikLHq9vqJz7
	 X+YYHWaXGDqXGTX8HRUCBxuBDb8SKKrrN5mdj5rQAqaEB9L/ui9QwmWc1dNXj1B2/do+f
	 oozxc+hvyb73tpyH0y8ZB3od4sNvBkOrrdcljAFugyk1XIcPV+MHQWImUN10zN3zHuxdN
	 nMFQv1d7qicHC3HXbs11KI83QNAl/Tc8jjpBERRSXbsPcPJ+VcCphgdw2GW5iavXQ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=swoOo9p2+B/utzvvoLqaCJ8LNgsHBbz/yhYhOY6Xnfg=;
	b=DlgQoUhGL1wXiz4v3HTpUwJCg/xzoMy7/jEpxBAF5BbtpBf7YuMkOuJAy9j+HOr9mxKQ
	 3fW9APGqXY3c/xMCAwRwePvhaEVf3mXYzyCmeDn+Gr6MjKivfFlEq5bK3Vg00ztLe9HvU
	 KbYRqSbjY8pX6wCCk8orDgHeLLhUEWKdDVoRSrjb6wdMA1EEG1VhB4wEPgfhap0HeoCkQ
	 Z5xwT7sqtTVE3kUYdeZAjYoUGeqZkzjvKrA+vSARBsyEGdja/MRD/oDUGtm6LZ3evxMcI
	 ej9QB2UQDN4WJDQgej3H1uQEvMsk+axbVYt2qatrIvReSLDoQj9qHpTa1mOdDTNQ6qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cynnlahb;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B0F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cynnlahb
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so45234915e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569660; x=1799174460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=swoOo9p2+B/utzvvoLqaCJ8LNgsHBbz/yhYhOY6Xnfg=;
        b=cynnlahbVV770uAxxEsUcQREVQldNCl2L5qoa30t2N8/s9iacnxJRP1EGKLjdA5RDF
         Pk+oRWvuGTJEjWxq0mZcd2ksjLCMgTtzWGzrbdjhjirKvKxgSKhKotAKycSr3JXm4TKZ
         pZrgbMB1gD9ppl3P0odm3tBItwiZ4lL9X4mv8idlpqjrpdjh9pbVLKqjHJL14UpC2QM0
         n8SP/LD1zbA0lh7MW+IHLs4gjHS2ASW9dGHr73WxM5h9GAqY7cS1WUEve83tj36dR3gM
         3gb2sYvBl1TubU1/HAw0gtFgnmYbhB0UZSKxoFnl8A+LWIQJdZdeeAFkT42mOtoIH3wS
         5eoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569660; x=1799174460;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swoOo9p2+B/utzvvoLqaCJ8LNgsHBbz/yhYhOY6Xnfg=;
        b=www6g41XORDHU7vuJzX9amLTAcX7dM3wsB0p+RzFhPyU3lZ1z6ilrBEDiN2o4oPDhq
         4Iho2J2XNqh/Z6P3kFkQDpKBtEs+eYQteSGJoY8LeMm6oeZBMP+CO2BTCjo1h7s9iMpm
         kzdjftOSi2jO5Qeau7XzJbSY1wsgYKqC+/fsuzdBCegcPo64xJnNf0zXFeciRyTLoBPX
         ssqm1WmVmDfjPPYKbqbzZHGKiBbZL618El06hNNVa5PcWD1wivn9hgsnkvejcJCsyLxM
         t0q8RJXZFzYClvA2+UmUPCvQA+7EgMQzYJTfDGb+ZDDvuzdZPX7D31XA6teETrtTvPc9
         Y/Dw==
X-Forwarded-Encrypted: i=1; AL+hErHMHxh2gYiZSnx6pg1VMIzLJa6CbH5fwB73VtUXG+09apTNMzhGH4Orj/F8LA74gDr26BioghWSOI7IsEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqkTn09vq+vA4guKs7/8uaLAFBqDmTxM50vCedeJz2ZDaY4WnD
	nmc/4lF53t82fyxGkNobEXgGVyafrYerVujaoiwrMXftVtGKFaBznaLk
X-Gm-Gg: AZFdTZfqIjPPLOV/CzNg6ZzevDE4Roe1d+EOOYAeiyWoize1OdJiVLmwo4pIcB3HdpQ
	hFpPoy7KEc5fgVSl2Qxzu9j7JtwmIjGK4cJU0PqIEM0VbpiKCoxufrMzw+jI3M+tGiCgAqVt6VX
	fX2RaNaMw/Flz5NrkcFJ9P2tE5lBPqzcmLoyG9NGVqlbUXB4o+zdP7PNBdGrS4eoMz72ne4rhVX
	olo6qnP9dU+PjkesqrzOdLvt+mPtdeWp2QpO+CAISjO7ue2q1nbc0Pvx9QMaByC3ECNFTzLZ6sH
	8+YeNQBeK0EldTNsdYRcmYIgMVoI/kEjYLC4ro4szNNS+Zb1ZV3rmGWlf9ihK1aLYbQBxfFYUVW
	1kitqJJPo0M6EqnlvUS6zqVbR+8XsuGaZzKmbIJdQ49bSbiMzC+4MvtnRflFD/maGydwo8EBvUh
	Eypn9w3EohAsErMwgENoyMFUvB9mgaqpf6RFH5yaTivtr4AVUOTkdKQ9jasV/R+GG08G0+OdVN0
	hzBirnZnPxx7n69Jv/wJ8VqMXXLAz30BI+LDeqO5tcd5Wg9npyhhjOfuMUZVfXppRGnAv2GPcWY
	fI0kbGOndQRqpdMQwfNHteZByjodhaGEjziM3Cc1nvqSnqtCYHj1IkAnF1iCv22nGELpSvFyP5u
	Grba+DlIfBPtqCzg3l/ceVk73r9srYKGbsVwJhx8cXn7sGKlaRkWzbw==
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr383152425e9.22.1798569660258;
        Tue, 29 Dec 2026 10:41:00 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm618307655e9.2.2026.12.29.10.40.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:41:00 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-man@vger.kernel.org
Subject: Re: [PATCH] signal: make sigtimedwait() sleep again after a spurious wakeup
Date: Tue, 29 Dec 2026 21:40:43 +0300
Message-ID: <20261229184043.15571-1-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <azO-Q4U-QYK2XtZa@redhat.com>
References: <azO-Q4U-QYK2XtZa@redhat.com>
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

On 12/29, Oleg Nesterov wrote:
> Well, this is even simpler. A thread T sleeps in sigtimedwait(), a signal
> comes and wakes it up. Another thread calls get_signal() for any reason
> and dequeues that signal. T returns EINTR.

I can reproduce that one too. It gave about 12000 wrong EINTRs in 20
seconds, and none with the patch.

> How come? That comment didn't change this behaviour.

The general behaviour is older, so the tag is wrong. The reporter's case,
one signal and two waiters, does come from that commit.
__set_task_blocked() now runs before the dequeue and wakes the second
waiter for the same signal.

> signal_pending() can be true due to TIF_NOTIFY_SIGNAL. in this case
> do_sigtimedwait() will spin "forever" in a busy wait loop.

The loop ends when signal_pending() is true, so it doesn't spin. With an
io_uring timeout during the wait, sigtimedwait() returns EINTR at once,
with and without the patch. That case would need ERESTART_RESTARTBLOCK,
as you say.

> IMO this isn't worth the trouble.

Then I'll drop the retry. Dequeueing before the mask is restored is
enough for the reporter's case. It failed in 20 of 20 rounds before and
in none after. With more signals pending, wrong EINTRs remain.

Would you take that smaller change, or should I leave it?
