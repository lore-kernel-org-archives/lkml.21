Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415946;
	b=XacMo//q95n4Nyb2fOpG6VXVaKdrw++5jB5dlBa5zjSOjZr3aAwIAhR8bwyeRBKEhs3i
	 H6R17evgTuNzgQvOPeddLfJUg7MddDk5iFTzgHfuyeNQ2v8WD8k3OqYacrtLuM0AGNQnf
	 4zJ0GgAGmC6vsXkbuoiQOBtagcTe13D/Xb2nP+MVDFiGMHDe8/BI+3LPVcnvZI2YqcFND
	 Cn3tbtwzkKYlBbDUFwK3HSOE83jUr49Ev5GevMJ98+YHqSm/kAVKcN7Sb8tY+h/Gwng5Y
	 r/O3v78LQ3psDlUmwaSUgJz1B6U1LuWmXYArN1hCkiErSh6wr+jy0FWXedlxz6+3GhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415946;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=i5e4+bI35aOOS7x60gHA8ELsZwgWyv+/rhmkT/wualk=;
	b=oPPVFshaQ313JVdzEx5tDSry/99lnW3V4VF4StTLk0YPLesaL7BOb2U0o4kNAYLH9F2+
	 s+/U56g7olKupBdV9XAvi6fHAnGisPXv62LJHBWfke2np1PxzEDQtQbXokXzcInZdHu6l
	 WQmfoLHNwW+6ovEkLrkrxH571KeR7p2EvWuSV9yc0A3V6oSCoMdKVyQri/DZpk7dgXDP2
	 6Ysj2xSaLTXHmGUN7CwkVeLDck/1OmPi5YX7YuZ+EalMAWR3DBSdOLLGFedh0C8A2jONM
	 cILoTtjB2wsNcjPjECOXygb7S/XhrnTrp8YV7QD+rO45eeGRvzD/E02Es4Ni7SDlDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dDeJ8rKM;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE022606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE022606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dDeJ8rKM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=i5e4+bI35aOOS7x60gHA8ELsZwgWyv+/rhmkT/wualk=;
	b=dDeJ8rKMfvXlKSbsO6XGeHej+p1vO4D77ha1/zZR6XsQvz2ZHZV80fW7iELsBP
	/rL82WK2FpyHAS063ACkHwQ/oq3yXNQgcs+/b3XKgFKh6id3Lv/rCARdPZBRYMwE
	VWHC+6L8rK2wTpd/zFF7ywzOCFYZ8+UlBFo0wJoR4iyno=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H+7DYyJroJ4HQQ--.15771S2;
	Wed, 16 Dec 2026 18:11:15 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Philipp Stanner <phasta@mailbox.org>
Cc: Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>,
 Christian =?utf-8?q?K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Yi Lu <amatri@whu.edu.cn>,
 Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,
 Ruichao Liang <ruichao.liang@ntu.edu.sg>
Subject: Re: [PATCH] drm/sched: Use READ_ONCE() in spsc_queue_peek()
Date: Wed, 16 Dec 2026 18:11:17 +0800
Message-ID: <179741587709.401.8695780451919498006@163.com>
In-Reply-To: <51c02f0a29011203d724f844b5e477dd4c423bf9.camel@mailbox.org>
References: <20261216043606.505-1-cod2643377464@163.com>
 <51c02f0a29011203d724f844b5e477dd4c423bf9.camel@mailbox.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3H+7DYyJroJ4HQQ--.15771S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF1fCw47KFW7ur4rXF48tFb_yoW8AF4xpF
	W7tF9rGF4kJrWfKF1kGa1UuFy5Ars5JFyYqr1fGFykAF45Z3Z3Zr4ftryxXF1UXr1qy34F
	vrWFgF9Iy3ZxZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRt8nwUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0gNsWmsiY8NvVgAA33

On Wed, 16 Dec 2026 10:38:58 +0100, Philipp Stanner wrote:
> That sounds wrong to me. How can ACCESS_ONCE be related to a race? It
> missing should be UB. I'm also not sure whether it makes any guarantees
> in regards to ordering? It merely tells the compiler "don't optimize
> this away".
>
> Now if you think that there are real ordering issues, then this would
> not suffice.
...
> Is an actual bug observed in the wild?
...
> Don't get me wrong, we could merge this as a precaution, it has upsides
> and no downsides, but we could set clear (in the commit message)
> whether we completely solve an issue with that or whether this fully
> solves something or whether it's a "best effort improvement".

Hi Philipp,

Thanks for the review!

- No actual bug or crash was observed in the wild; this was spotted via
  static inspection of spsc_queue.

- You are completely right about READ_ONCE() and the v1 commit message:
  READ_ONCE() does not provide general CPU memory ordering, and we are
  not claiming an active ordering bug here. Moreover, on current
  mainline (since commit 2ab510e63197 ("drm/sched: Fix virtual runtime
  race")), entity->lock and rq->lock already serialize the
  empty-to-non-empty transitions on entity->job_queue.

- As you noted, the point of marking the load in spsc_queue_peek() is
  purely to avoid an unmarked plain C load (compiler load
  tearing/reloading UB if ever invoked concurrently with a first-element
  push) and keep spsc_queue_peek() consistent with spsc_queue_push() and
  spsc_queue_pop() while spsc_queue is still around.

I will send a v2 shortly with the commit message rewritten to state
clearly that this is a precautionary, best-effort improvement (and with
the Fixes: tags dropped accordingly).

Best regards,
Yi Lu

