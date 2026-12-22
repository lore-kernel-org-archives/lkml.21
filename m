Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972798;
	b=SOpDY7Ljot02ALdP2PPNlcThfrJCpXSO8pA7EmRBzWc6KgLZqiN78uPjv1sqDDHqXyM3
	 LuKnioyCatlTgaZIMvHZPoceKUIp2c7ysAw2bRXwT6AuBfHgi0MDQSlzZPRCdt24LrzlD
	 E8h8fechcGHkPkzECdykZ+J6eik7ZfhQqH+YYLOGaCGsd/8kwN/ZHhyJDla95vgA8XI0E
	 MVqelch8YRC7sDRhYgt6EqS0QqweasnXCTjGR0g1fKWYTyvZ2y7AgPNGhBL1sWf/qD6P6
	 jD63Hvmc4F4SqSKvFDYTQzBgeMZgwvy1FJFqVPOgZD1HGYAjMWoVvWQdDPmOXhS9oJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dEHB5m+LohWaxRIwZhdLLX9ZruvoAuiNDS3p+PWSz+s=;
	b=g/Mi5CEYUNWoDVHwYlSkwQ82qSV0YGb5I3h6P8/iyOm/qIm212DK/N9wADYLv9m7ur8T
	 3YJUkmmK8kAcGjiWzdEQa5kzz7QZ8KjmnN0yLYZ9j4GhPTEJ/j5BI8qxolGjrZC1JRL+F
	 9NsdGslUspu3nWMmMgjYGlTYlYs0RSrkclMfTkGzAgIHq0adi4ccOfSgO1ZRQfzk2U5bv
	 Ep9vhX78kyPseQCCtPU8L7TasESfgjgPK6osiDLSz3B+wli9DjIvwGYnLfKL+K6Pcokcn
	 uEdHw+wgKjgC3uQrpMrcHYpuADpuC+aHKPvqIZMDytae30C+voIr7TZJYenjqPiycaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O6MUPdNR;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662D060A2600
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662D060A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O6MUPdNR
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1c00498b961so1933915c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972798; x=1798577598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEHB5m+LohWaxRIwZhdLLX9ZruvoAuiNDS3p+PWSz+s=;
        b=O6MUPdNRqQLbICHO2HM0lm936j9T42yplCdmPSQZTK78y/dgcV2f57zIApgz2g1Xwm
         vxWTh7i7NppgDCkQlYUfgC6PKz0xRciFV74YjEOGyPZeblZvE4ifF/Ix0fNylcm2E2jl
         SqDvhUAJIDhSPk61yRc04VpLF9vL2OP2j/Lt0zki6a/VYO+8bDpohfUOM9d9zDOL/NeW
         TT5YNqlf0m4wywBQBTukgG+58/a3uOROtOFmQ+T/Cw4Nju6O65+gyknUi/DvbzaYjrVv
         atUi9cp8Wfgb7N/e1fMJYV11rqrnVV8Kbut0gC6gkVJqd0HeJnYuQZksDTbZKeLw31LD
         br8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972798; x=1798577598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEHB5m+LohWaxRIwZhdLLX9ZruvoAuiNDS3p+PWSz+s=;
        b=M/Ek5XHGy7ph2H4SeaKXMhcRxPPg9ZHwY3fNIKwCxwQmaXBHMfLHT4d7HtdIwEUFue
         mB88NWdvtYloKtDN8VVEaOC/iwrTPbXWtPxZb2NWW536d70eypn/tlJGqBVfX7uYzDEK
         0UGfbqRJHsZF37OovmoCZhalvgLjzJu7I7aSvqqrVYjs2jiJwrSldgPG+7N56WgxXEiT
         VUMJiSssTJjrG5MyuNX00trLjes9VDD2ia8uETAHcieAUPPDaqP/kU9fbVNoJuxOGhsI
         FbY305u4dWx17XdPcOu3tx2SgSLdWzjI66HiNLMiW6UA4AmtqVpHX2JOOtOWaWlp0elY
         EX3Q==
X-Forwarded-Encrypted: i=1; AL+hErHFwtsju4hMpSr8cQ4aMl7eZR41BP96nFNwr/vxjUrHrWsAm+qOKXxRtGpBNl8TS/5C0l4CIprVRC7N2LM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy9p3hpGCmKJLGOdCDv1VA+2YRl7wIyNZDXaKWIgb6GkUJwrSw
	H9B1lky/MXc1lf1BF3RlkGtf91k2aA6oQ/kURvK9EsfCIn5XRUxTqEmxGgGO3gF0kMY=
X-Gm-Gg: AZFdTZeZazR/kuD0t2q+FE+jrjeBjy8+/vaxtvZRHHf6bIvKhtOU8dgKoARKNdbJo/g
	HpAzQ4xemRj2QY9BcJPqsOGYV8qOi25WoXo4OwAxx65x5k75nj6y9nzuuBbpVxcxgyWhoFuKxwH
	0q7tePsU2YU8vzGrscbEQ0xSQZb1B1/4A9mUUo6uK3E1yOjm9x9w9TIoE0ZM7Okj/t8xr9+Nlyk
	t6u4Dl9FdzbNpIumeWrUhnr2Jz68M6tqpbN0YgPAIrjuu+VRJT3RsWhpy/fKor5xMMil2jbUuGH
	6JDiySSxx/2VNvHnASiF0sSowsSLlpwqtIqK6ctu2Hw+zAII8Q74ecFVhlT7Im1MiWusY7U5G8v
	wNxpGMGEVGXVwD0aS/ZuWyvkwFQ4XGQzfHzrqFoAwUs4F6hcfrWe/ywpG5+JzbIxaa42qJQ+QPO
	hTS2SuM7aXKT683VE+VqCEgZHwM85cFtQhF1gloB5+nDz+HInZonzmHzO3IlRa8m6aCn5uANeHK
	JbATAg53lEvRRcxWUKgEWzhjcPgoeK80tFhqEx0+Y4rD/en7KB+YIGIi1CQpNH5u7ZC7G1Pitmm
	kcNqNTvCgw5FetzK5S9lMSxEgQG/iIJ7e8eAZ9lmGud5Nk2z1iDl03R0YDJUTXeHLYuMSbx1J73
	5CAcv44Vc/DdR/3gxHIbUYiF1NqiSsPQjVErOwNFAgKQjMlRpsfEisJ0LMpMaUocNgeHHZHEg5o
	Yq4dkBGE6QH76xeMG8gUg=
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id 5a478bee46e88-38b278d04fbmr4193858eec.22.1797972797441;
        Tue, 22 Dec 2026 12:53:17 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 05/13] exit: take ->wait_lock to reparent children
Date: Tue, 22 Dec 2026 13:44:46 -0700
Message-ID: <20261222205311.269442-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222205311.269442-1-axboe@kernel.dk>
References: <20261222205311.269442-1-axboe@kernel.dk>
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

When a task exits, its children are moved to the list of the task that
inherits them. Take ->wait_lock of both for that.

A tracer looks at ->real_parent of its tracee, so take ->wait_lock of
the tracer as well when that's changed. Same for a child that's a
zombie, which may be marked dead here.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index ef3360a676ea..a4542f482968 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -711,6 +711,8 @@ static void forget_original_parent(struct task_struct *father,
 					struct list_head *dead)
 {
 	struct task_struct *p, *t, *reaper;
+	struct wait_locks wl = { };
+	unsigned int nr;
 
 	if (unlikely(!list_empty(&father->ptraced)))
 		exit_ptrace(father, dead);
@@ -721,8 +723,13 @@ static void forget_original_parent(struct task_struct *father,
 		return;
 
 	reaper = find_new_reaper(father, reaper);
+	wait_lock_sig(&wl, father->signal);
+	wait_lock_sig(&wl, reaper->signal);
+	nr = wl.nr;
 	list_for_each_entry(p, &father->children, sibling) {
 		for_each_thread(p, t) {
+			/* a tracer looks at ->real_parent as well */
+			wait_lock_sig(&wl, t->parent->signal);
 			RCU_INIT_POINTER(t->real_parent, reaper);
 			BUG_ON((!t->ptrace) != (rcu_access_pointer(t->parent) == father));
 			if (likely(!t->ptrace))
@@ -731,15 +738,20 @@ static void forget_original_parent(struct task_struct *father,
 				group_send_sig_info(t->pdeath_signal,
 						    SEND_SIG_NOINFO, t,
 						    PIDTYPE_TGID);
+			wait_unlock_to(&wl, nr);
 		}
 		/*
 		 * If this is a threaded reparent there is no need to
 		 * notify anyone anything has happened.
 		 */
-		if (!same_thread_group(reaper, father))
+		if (!same_thread_group(reaper, father)) {
+			wait_lock_sig(&wl, p->parent->signal);
 			reparent_leader(father, p, dead);
+			wait_unlock_to(&wl, nr);
+		}
 	}
 	list_splice_tail_init(&father->children, &reaper->children);
+	wait_unlock(&wl);
 }
 
 /*
-- 
2.55.0

