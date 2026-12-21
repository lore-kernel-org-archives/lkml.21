Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851462;
	b=uHAeQiojDw0tLp5N+mMd4XZyGZsj5EJn7vkaMvuU4LJEmQgqJZnBtre1JmWCE1AJWbGh
	 bls7FGC+mGn/kJKD3YO/gqsgI413Ea/+lcAPuBd81PRxrkApgEtZWomJzAJgcS3dXCrRG
	 +nCoUGdwGy2+AXupcErjH7JgQyR/kwkXIuHgXZ0F16FBUucRTOlKmS4uqbyDLwYy9FPCF
	 NadmwNKG+KV8LX4no2lw3S24dmdYG1A47VJZdIIFWJK8cRoYB+YMQgQxwUhw4QmuxUsGw
	 LkQX+ECPO6jW8mcSowVD0+iWHN7v5a/lKTWx55QxlF3gq3th7SHqSYKFUoB+BDgVciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YQW5x3oasT7KMWmXq5jMmp+NBcNhCsjlch3nmheZeWA=;
	b=HZ4Uf18hnq1Lco9Dju0QAl4hhEV0krLaBEBqQ0r/0u8+fbLn8PiAXCKFByqPl5LmfnrR
	 aBk4DH6+V2I124EXvjKRdA0p/ZgNn0xdWa8BBs9SUUWe87gkroNWN6raM0lI3eldQfRDD
	 UrwL8H32hCvDPbJFtPACoQLUO/HvXWFZXRlLvg+FcIfaRHvuDL0MuVjU+isQJhJJt1PzS
	 SzU2oZHMFAhdWDzNYGxLHLfO6zOD1lW2xxcC/CDKfeo5Gu4XA15I0fq4GaYMs9cXMBP/R
	 D1jLPoCNoEx4Eet0aZb+Tg8zZgcqZ5W2fG32Ur8UvfASdfHcl/IfVYhTljhgtTp/UhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oZkhLjLA;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C69606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C69606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oZkhLjLA
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c56c646b924so351442066b.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797851460; x=1798456260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQW5x3oasT7KMWmXq5jMmp+NBcNhCsjlch3nmheZeWA=;
        b=oZkhLjLAHvGkCX4if0L1C2oDwqE5J+jMCf7UBgEv0gtm04MiyRck3zXCsfElA3b61I
         oBUmopjqnejdKcQioNcTzEKc5QVN2simUaUZ3MR3WfghKKlmgidunP8YyDYYu3L+sLGP
         018wv+mY93H7Ag/Jk4JpyBSqGUYpsvMkRwvntEIm92I//rC4IFlwBEY+oEk0l05NTssq
         VjMYurEfJFU9NfKMDLShaLABKJkJwE27X66SNMPlMzxTK7vVWIiaIHlLhXqQYCDsdal3
         buhlQXdGYAeR7r9JK1HEq9dbxRP7aymIDuKkpyCyl5w76CcSAcSdDWnXoOOVRRAUn9Xg
         nUaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851460; x=1798456260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQW5x3oasT7KMWmXq5jMmp+NBcNhCsjlch3nmheZeWA=;
        b=cno0HJZnFVf3p/DmXY0vnMB/LC9lsERjf2wWP1BlPVG4nrdyz8r3yFdSfYyLxPRkML
         /XePbuImuEd5r28Yp5vqASbWgVp2NiwGdSv40kzD2cbafUxV8D9dwLyCFwqXZ7RZ1HKY
         K7V14/ep9oZE1XO/WWOi4UAYEYvXHBsmospJuD/hTOqHXBN90B/bNJFBYcEsQVDmnn37
         CpbkKewVOOFDBZ3wsNEXpFFSIamuGHeT+xcbzgeR//gqr/CBXDJkbE2akNuIVgk5ADar
         Zasqwcm3aVtSPpmySh/CVGW3XUq6Ra2lc261CF9mrx3MBALMKbS5UsCtq7WtVKQdHjJO
         ngSg==
X-Forwarded-Encrypted: i=1; AL+hErGZA7w8gDr35K1r6RMg6fnn4OhZWViALmbGqX0Avtl0viG65Do01p6/IgOyCs+FlajGGe3YIrm0Mc7P9/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUk7W+DEvt5FE2ta4x+qRHvcNlGPOKuTKiZzijGsY9tH5O2ibC
	nXAKlCSsca+Q4VK7Gw3FrUG9cb6wl3B+UphkruFuCIGD+QLUnYmU/XqjAOXJNXgcgyM=
X-Gm-Gg: AZFdTZddO2DVywP5krXat/SdcUem0CKEpyOHCjCX3sYGQvt8Va/SEo6f0cpP3qMCx3J
	bkLnqVbQeCakCEXLoQ0aiqfHIr2pgKoP2/uMbabig3y+0yRhm74V22+vpsGliZZmHyLhQ8hI5ec
	G+opiufD+9az2OFs6HtMBvDZaTaX76/lGP554x5pWthyNVea+T8K6NH83st7ASmwf5nU0XZqaj7
	yo5JCVs1bs5YbD7J1w67p+0xPqEXG14/0qS9usImGnHAj2kTPDndnHRTajXKl0wIQLIEn3fAcu8
	iEUHtyRLjoztzqfFAEcNZqAq+mV5cwABaKh2eUgZ7zpr2IQL2kxj39YaS6c6I8pWH3/fPCUhJWw
	auXYxKXSBYray5i29VY43EyakyBGehq9Ubp9uHiO12uungnKyjH7beN/5EMfIP77J4AFEzkOlTq
	ij7D84jkS4WSvVZJYCqTlVQJtUjKNQYpTobY+BmbE8GlU0G0V9jCcUKLrIlvf8mskiT862518js
	6fSVys+7W3dYkl5calTDQ1wHUYMcq0uFPDFprg24MSKVAM4fdZ32Muah1/BZEQTx+d3unzllBse
	+qXBOBYzLgBQ8ttB80ucLriSQ28SiUruungTuQyvS4NSnx31lDU3r0fyL8torSR+dAtvGVwAzR6
	G2GD1RpAa0JtBQifNyzQcc3UoMAYE0dPKbiH7rKu7ydrr2JguodKwxicn/Jd+A9JQAejEPnlCD8
	MzcEdKzso=
X-Received: by 2002:a17:906:8e17:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c599c7693dcmr430935066b.45.1797851460052;
        Mon, 21 Dec 2026 03:11:00 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098690sm5299695b3a.2.2026.12.21.03.10.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:10:59 -0800 (PST)
Message-ID: <3a3b6606-c3c9-4d47-9b28-a970c1f7ff58@clyso.com>
Date: Mon, 21 Dec 2026 12:10:55 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] ceph: fixes for session teardown and request resend
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
 <20261218161629.4034173-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218161629.4034173-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks.  Both points reproduced here (KASAN kernel, two active MDSs plus 
two standbys); v2 addresses them.

 > In 3/4, handle_forward() drops mdsc->mutex before logging
 > req->r_session->s_mds on a session mismatch. A reset can move the
 > request to a new session while the old forward is in dispatch. The
 > request reference doesn't pin that new session against another reset,
 > so the debug print can dereference freed memory. Please move the
 > doutc() before the unlock, as handle_reply() does for a mismatch.

Right, fixed: v2 logs the mismatch before it drops mdsc->mutex.  This
was the only req->r_session dereference the series adds after an
unlock.

 > The closed-session case you mention in 4/4 can still leave the syscall
 > waiting even after the peer responds. If CLOSE aborts a request waiting
 > for a remote xlock, request_start() drops the same-rank retry while the
 > old request is still active. The lock ack then lets the MDS clean up
 > the aborted request without replying to either attempt.
 >
 > Please pair 4/4 with an MDS fix that queues the retry until the
 > detached, aborted request finishes, and document that dependency in
 > the resend patch.

Agreed.  The MDS fix, "mds: run a retried client request once its
aborted attempt is gone", queues the retry on the aborted request's
waiting_for_finish and dispatches it once that request is cleaned up.
The aborted attempt never got all its locks, so the operation cannot
run twice.  I'll post it as a ceph PR; 4/4 now documents the
dependency.  With a cross-rank rename whose peer rank was stopped
during the reset, mv hung without the fix and returned 0 with it.

One case is left, and 4/4 says so: if the session closes after the
peer prepare was sent, request_kill() detaches the request without
aborting it, so it completes without a reply and the retry is dropped.
Queueing the retry would run the request twice there; that needs its
own MDS change.

Other changes in v2, from going over the series again:

- Patch 1 also covers a session torn down while handle_cap_export(),
   check_new_map() or an OPEN waited for s_mutex (KASAN use-after-free
   in __cap_is_valid() and ceph_kick_flushing_caps(), or a CLOSED
   session marked OPEN or RESTARTING again).
- Patch 2 needs a second MDS fix, "mds: don't assert on a retried
   create that opened an existing file": a resent O_CREAT open of an
   existing file hits ceph_assert(created != inodeno_t()).  ceph-fuse
   can hit it today.
- 3/4 sets the cap ttl before it handles the replies it kept from
   before the open.
- 4/4 doesn't pin a resend to a stopping rank that closed the session
   by itself, since it drops a new session open; a reset still keeps
   the hint.
- New patch 5: drop a session message or reply that comes after the
   session was torn down (BUG_ON() in __unregister_session() on a
   CLOSE, or sync(2) stuck on an unsafe reply).
- New patch 6: take the MDS's message count on the first open of a
   session; otherwise the MDS dropped our close ("old push seq 41 <
   126").

Each fix was tested with an injected delay that opens its window,
against a control without the fix.  A 15-minute stress run (fsstress
on two mounts, session resets, MDS failovers and pin flips) completed
every request; without the series it hit "got corrupt reply" and tasks
stuck in D state.

Thanks,
Xiubo
