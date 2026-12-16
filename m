Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413953;
	b=qMNDIEZIjMneEgJCdZFG/ChsKukC4grDPurbNaM/AtAqNR/Xgg6EgYbiI7Wqf9vZ6aD4
	 Pkzu2oHRmK097TaMmLYq76pFREV+/Ms0goW9YxRR6MwoD0pm/M4XP0lZWvtKWQA5fuID3
	 9W8ezS30o0Wjun1TjsPvrbg8s8C7div+YhYq0HiH6+M0CClQ+flnpw3+FKcO4s/S3jNnb
	 7JgYIvl15vk4D1b1uuy6n8rjpFV7nYUnxm9iEdlDgyJYw23l/mwxOdHvV6xUCwAp4fT6h
	 W4iYxiUSQoSL4fNU4BdMftpKRBMmE7IDrLzzgVgwS3e1L5v/snh6HB9LDZY8ZbEbbgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413953;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:
	 Reply-To:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-MBO-RS-ID:
	 X-MBO-RS-META;
	bh=fsKsJml2c2l9QblgpgSZ3SJrit1gdfGDiRBzzU4ZIoY=;
	b=Bt6SeUG/nXU6er5X/YQNWdmJEfXGVypjNiQkpPD+8yJvniv2xMpjuKQnzDaaKItu5R0x
	 I/Ar8FvWm4OhNSmPwaYOSt84GM/erN85lt2KluUxuTC/pfzgbS3S0Wv68/4fLJZMqM/61
	 wlvqcXQiZK+hOKalEpNhuKc7RBvWgvNmwWZlC52IeV03jY3dtpDPbOEJvg+u/KIS00ntL
	 LZ8AJmZa75TI1UNnLmCFDxVY73OlthOIVpMMnAwNKA1gdW6bJPV07okaePiLpUq5bq6V4
	 lNDpYpoDMeerZIXevxkdlexPXvH0kQKlFaTLx6melgL1MKHN1+SdoqjgeL+vbMhTQCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="AiMKmFo/";
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB30606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB30606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=AiMKmFo/
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jq84n68ySzKw5c;
	Wed, 16 Dec 2026 10:39:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797413945; h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fsKsJml2c2l9QblgpgSZ3SJrit1gdfGDiRBzzU4ZIoY=;
	b=AiMKmFo/8YAfXZ8WX5jfUYnkQ0yJIufKysFLKdPJ67z92owIqQEU5ghCuEkfqNHWgP+nUR
	8VEhOGfj2qDN2KB8e8XyhTShNHPs8mTF6C4ya/VDSNAfMwrEe3UY4nslkHT3CnsNLW+Tq6
	VZD2rzkGu2JkAEuhBq485Nv8YYGVK+QEXAdXHA6a7jUgD5GaPKmFWytdP0YKl640dGK5m+
	wsO84L9Ls8sK5YErnnhM/BKyp2iYMRVtBRl4rBl/mItU239y0jhgv4Zz8A+2mzezZZOl7w
	FM4cur7/pCDFLm/RR1zYMGLxv9HdeSLRseUws3InFX47MOuS0b3rDNzdFuuIMw==
Message-ID: <51c02f0a29011203d724f844b5e477dd4c423bf9.camel@mailbox.org>
Subject: Re: [PATCH] drm/sched: Use READ_ONCE() in spsc_queue_peek()
From: Philipp Stanner <phasta@mailbox.org>
Reply-To: phasta@kernel.org
To: Yi Lu <cod2643377464@163.com>, Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich
	 <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>
Cc: Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>, Cong Wu	
 <cnacwu@whu.edu.cn>, Ruichao Liang <ruichao.liang@ntu.edu.sg>, Christian
 =?ISO-8859-1?Q?K=F6nig?= <ckoenig.leichtzumerken@gmail.com>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Tvrtko
 Ursulin	 <tvrtko.ursulin@igalia.com>
Date: Wed, 16 Dec 2026 10:38:58 +0100
In-Reply-To: <20261216043606.505-1-cod2643377464@163.com>
References: <20261216043606.505-1-cod2643377464@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MBO-RS-ID: ba6c953a90ee3fb682c
X-MBO-RS-META: exgz1cx539j1oc1nefd1cstwsamgae7f

+Cc Tvrtko

On Wed, 2026-12-16 at 12:36 +0800, Yi Lu wrote:
> From: Yi Lu <amatri@whu.edu.cn>
>=20
> spsc_queue_push() updates queue->head via WRITE_ONCE(*tail, node) when
> pushing into an empty entity queue, and spsc_queue_pop() reads it via
> READ_ONCE(queue->head). However, spsc_queue_peek() performs a plain
> unmarked load of queue->head.

This random access being weird is known since quite a while, but no one
bothered to touch it. In fact, the entire spsc_queue is IMO undefined
behavior, and we were striving for removing it since quite a while:

https://docs.kernel.org/gpu/todo.html#replace-the-lockless-queue-with-a-loc=
ked-list

> When the scheduler worker pops the last job of an entity and subsequently
> calls drm_sched_rq_pop_entity() or drm_sched_can_queue(), it invokes
> spsc_queue_peek() without serializing against a concurrent producer
> calling drm_sched_entity_push_job(). That concurrent WRITE_ONCE() and
> plain load on queue->head constitutes a KCSAN data race, and callers

That sounds wrong to me. How can ACCESS_ONCE be related to a race? It
missing should be UB. I'm also not sure whether it makes any guarantees
in regards to ordering? It merely tells the compiler "don't optimize
this away".

Now if you think that there are real ordering issues, then this would
not suffice.

> dereference fields such as next_job->submit_ts and s_job->credits
> directly through the returned pointer.

Is an actual bug observed in the wild?

>=20
> Use READ_ONCE(queue->head) in spsc_queue_peek() to pair properly with
> spsc_queue_push() and preserve address-dependency ordering.
>=20
> Fixes: 1b1f42d8fde4 ("drm: move amd_gpu_scheduler into common location")
> Fixes: 27105db6c63a ("drm/amdgpu: Add SPSC queue to scheduler.")

Don't get me wrong, we could merge this as a precaution, it has upsides
and no downsides, but we could set clear (in the commit message)
whether we completely solve an issue with that or whether this fully
solves something or whether it's a "best effort improvement".


The ideal solution, of course, would be if we (wink wink) could help
Tvrtko with killing the spsc_queue for good.

https://lore.kernel.org/dri-devel/9198c9b7-0e57-4bef-b50b-70dcd5ab7c7a@igal=
ia.com/

(Tvrtko btw haven't forgotten your mail, I'm just jetlagged and
catching up with a billion emails)

Greetings,
Philipp
