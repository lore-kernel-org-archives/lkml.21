Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723286;
	b=h47EIsRgBjBKQYsaMoATqMy9iaR4OvXB/E43Jq3X4JZV+IPTRoCXMIEz0UvaHCkI/4Uu
	 qeQmeULEDJepoM0YFO6+Gru8tobzJZ2ZzMAWaGZCEd7crXElY4dyRTex+GVwtq+vB5vjH
	 UuwnL5X+MFWlA4Xtl0dCEcInue4Y/vY20SP4h9i8Tf/futzV0yG4wyCNJlajsKMkZi2Gf
	 4XwypBbOYRagzSJls4MggO9biewbop9q92Ax95jdaRlfFps/VSrry2TNPddtyGWrzZYYS
	 zk4cJiuUjQ7esZ1XhkPQjUaFC3/6ZNbIpLJxGLzJQd7eToRgMefOs0Tt7R46+GDErTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4msEjyUULAbCmHyIM7IJdz/kl53U8dnD226yrkpo1wE=;
	b=x/kWnZA90z05onPjJltJwhyvcu+4AO9+z+LhdGuWgmDEZnTYkS5xC8JrnG6QHz9Y/lRW
	 VZJA2U9nSv8giO472CsBD2xQySMdfGO9LxuUNgE8w7GUPuuLoMmMrvogqJs7rHJWFsrRg
	 gqpu2pN/iY9bWiDexGUj6L5yTJAB7r3rUm+ykMmlMupAqoDr/sx0oCK5NwHyQaZbAzLWP
	 SZ90Ce62bqIDrxyp7WZ/aTyiZrSoBejjNOxVDHXIbQZQTeacmQmNmAC+z0nvGZKPyI7Vx
	 cAkkmgVp5Cgwg3yrfXkZsvUBNq1i6QRhki+L8SzLy7GqmNvnOzriat5R5q7u//6g39g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9KLQUAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CE1606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9KLQUAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BED421F00936;
	Tue,  8 Dec 2026 09:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723286;
	bh=4msEjyUULAbCmHyIM7IJdz/kl53U8dnD226yrkpo1wE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z9KLQUAUd0lSbHGLFcMIhezvpX0nIpFbEsXSLN35POOF0j1+mjlVzl4wanUReb0Zo
	 opI6QLDO0P5QFHx1RaY40YuIAb0gZGiQt2WfP9sr8VwWd0oupVUHV30cAqqN8UdS3j
	 TOxhfti76FOJMOSVnBMYb7A1AsELn+nHMzlV6oHRMHICNlzXvfncStatZ+IHm+P/ev
	 eLlAmdFjoaPMDC9nRy3Oqi1LFbctuxGovqF9xtbsjPgg4p/jQnsNJCMH+0o0JZ6vHx
	 xFYhcjRuaWi9UqkXd/5OHzyrHjWcDhC0Wx5oGuIyBPZgrSZaKRlESb4PwHWZDbrEyx
	 h1KqhU6f2EzQQ==
Date: Tue, 8 Dec 2026 09:47:54 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Hillf Danton <hdanton@sina.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Boqun Feng <boqun@kernel.org>, 
	Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org, 
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] locking/rwsem: don't let readers retain the lock past
 a queued writer
Message-ID: <axfR4WrupncaTCQg@gremlin>
References: <20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org>
 <20261208072610.574-1-hdanton@sina.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208072610.574-1-hdanton@sina.com>

On Tue, Dec 08, 2026 at 03:26:07PM +0800, Hillf Danton wrote:
> On Thu, 26 Nov 2026 22:14:43 +0000 "Lorenzo Stoakes (ARM)" wrote:
> > @@ -1018,47 +1020,55 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
> >  {
> >  	long adjustment = -RWSEM_READER_BIAS;
> >  	long rcnt = (count >> RWSEM_READER_SHIFT);
> > +	bool reader_owned = atomic_long_read(&sem->owner) & RWSEM_READER_OWNED;
> >  	struct rwsem_waiter waiter, *first;
> >  	DEFINE_WAKE_Q(wake_q);
> >
> > -	/*
> > -	 * To prevent a constant stream of readers from starving a sleeping
> > -	 * writer, don't attempt optimistic lock stealing if the lock is
> > -	 * very likely owned by readers.
> > -	 */
> > -	if ((atomic_long_read(&sem->owner) & RWSEM_READER_OWNED) &&
> > -	    (rcnt > 1) && !(count & RWSEM_WRITER_LOCKED))
> > -		goto queue;
> > -
> >  	/*
> >  	 * Reader optimistic lock stealing.
> >  	 */
> >  	if (!(count & (RWSEM_WRITER_LOCKED | RWSEM_FLAG_HANDOFF))) {
> > -		rwsem_set_reader_owned(sem);
> > -		lockevent_inc(rwsem_rlock_steal);
> > -
> >  		/*
> > -		 * Wake up other readers in the wait queue if it is
> > -		 * the first reader.
> > +		 * To prevent a constant stream of readers from starving a
> > +		 * sleeping writer, don't attempt optimistic lock stealing if
> > +		 * the lock is very likely owned by readers.
> >  		 */
> > +		if (reader_owned && rcnt > 1)
> > +			goto queue;
> > +
> >  		if ((rcnt == 1) && (count & RWSEM_FLAG_WAITERS)) {
> >  			raw_spin_lock_irq(&sem->wait_lock);
> > -			if (sem->first_waiter)
> > +			first = sem->first_waiter;
> > +			/*
> > +			 * If a reader last held this lock, let a queued writer
> > +			 * take precedence to avoid writer starvation.
> > +			 */
> > +			if (reader_owned && first &&
> > +			    first->type == RWSEM_WAITING_FOR_WRITE)
> > +				goto queue_locked;
>
> Looks like a bug added -- read waiter keeps sleeping with a read lock owner?

No it goes to the existing queue path exactly like it did before? Only the lock
was acquired earlier (so there's no weird lock acquire/drop).

--
Cheers, Lorenzo
