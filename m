Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796848264;
	b=HewUoZ7mi+JpTTCkzl/5MI/mSW2URdechZFKhJD0gArFTlRfntC2AduX/0TOyOBZFX7U
	 imc2ubTi7uDNVgm2dMCSxEZarl90g3O5V8mU3Fr1rsj+PYdFsSAwQe+aHOmjah+6p7spk
	 ByCvB1VsiODpB/8635ir+EpOi2+ckZovx3CpoUmQAUL1FVJHxhfRAiJjNT9bWSLSCyPUf
	 d2Sv/7JUytT8ByGhNnZx13mnM1QaU6oeEv5+zFkom48uG4eWUNdb1pZYqbh/xD4VuiXie
	 XxMZr9Qn+1YrQT9+SB8cP/MD7RDtSxKoMZblzFpQH3UQa9oOBacUQyftrTTjTNadYbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
	b=Y8OzS1JN/16qaihyyKvGlul3c7U6+pvo5gpgwV5OKR4csAo7o10cPITNhrb/R2Es0F93
	 kkye6FcEJ2yJKYIJ8Zz/9NXLJ2S0WbG7nQSF3W8ramSm0njioCnZhn3YsElxXeHehqH8c
	 KVbWu22z77Tb6DrU1aoZd3ONQOKHxueERmJKNiUEceFxuon97N2Xjyf5wpYWp/kOwaq6z
	 IinRGs1YG1FUz+mpU9QHhj8Pt7a+d3yl3KApCAPwUadbd2kBbwgh/4cAmj0ZEuBv8SfvN
	 rWEYg1KQESqYKzoTwkWLa0NqV6xGO1G4jGQmV8NLk2aQzWb2s8LukBS63BFNfcfOLbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=yuC5mquf;
	arc=fail smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A115C606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A115C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=yuC5mquf
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b360828905so13525027b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:31:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848262; cv=none;
        d=google.com; s=arc-20260327;
        b=kh+GHYEx7UQwKrOuK2nzZ6KM03RBg18tPGIivsQBLChk4mSJxv3bMcNOQnE6ibBzz6
         X3AVD2EkL1v8byxjoodZxc1e5FgkHm47z7di0Tnt0sW1ZadSdQtw5EVLAd8HBabqMd0p
         Ew4T0AR6eunp7pCHByIjMiRLQu6RU8UKb13PaVyK/r5BkQqeQhQuSa6/lie105QNoqhk
         RQ5DKh+3uOOxiSai0pXTsgxJezNpzIYMmBWG2A7PqDZF9I6BgUpuEfxT6HInwXFrTX6h
         Wh//D5rqrT7+z8x75ovgE5iE6Gep3qd6+4KlKurWYPXu7Lzi1I/JX4dNV/7OyA92RLg8
         BBUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        fh=H2jXskgACyjAn225l4YUtQ1B1V5FPYjcT6PpKvgP3K8=;
        b=T5lGyB2a0f74dejTcSEgNgjjkyLfzmh5YYycbtDdpopJsbY6kvcEHfkDa/Aun2q9be
         AB/fm3h2xu3fvtX+cSgP8B9+BO4P6htDVNXQrNFkN9UzWZhNVPnpktBr1XgpDxhfngAb
         vRa+MlmJpSoe5WaMKnBWyigNOe1Ax3gcofAL/LtxSc9iPTo/B3ahySoO0lJeJCCqAxy+
         Y8KHaEpMOSs3GkG3v8tvqy9MCaTC6vOZ8NwcsKqvmcKpiUZwbk6DqDSwP83dvfJG6ceb
         OcunA0yjMAPK6Pe/CiFBNyYZ3pyuvEPJavQLTC1V0aUnlqGecPGli9kewIXJcoTnTxPF
         4aUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1796848262; x=1797453062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        b=yuC5mqufNfcZGJ2BN3E94Kl2xzt6u+CRe99/+fTGsW2aAvDLV616rGF38gIQ5K6gRC
         pWTDO08IQN6Tpa+IKQa096w+UDN0xYq+oU0Wz/jFOXdUaPAPsS/iso3XrP+KUT8fmres
         MV9NP6kNX4masE7FE/PIdEFHKxJ1QGXBTcFWOhKb4RiSSKwtVXiQXfEIKa7hdpmBmB+N
         3YP7yIZjUH5JP8SwQrr8te/5QfLID8GfMxnGEASKZ96kNPuyXMW8u1V6zH6wbUuhHb0I
         pQDZjrQkPV7SS2YnxUioF3jkMxR7MmDCekdBZ38ovfCI5L+f3vpyZBtALgLXsxTRM00/
         cwnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848262; x=1797453062;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        b=uBLoj9tjVcWTvMgVtpYFwQ8SlY2iuUFKedsdN3nOMyfgHt9oZ2ZVxP3Xo+4hCrbEJk
         8G1sDog9vjetDce+uy1Go9/INNCZkXU8ivUvR1DdstXxlNBCDGBYTwokjAxGJMAWkfDG
         TnWrGkz32qFS08DPjUcK2nWAZswbtwv756NZTAmkpSacgsnQaZ0fWhe5tF5HZUTfwqnf
         6974sISiI6Zbj291NMm8Zr4G1S57lpAg1pwACvNGdKc9AwvxP++fbnTLfRdStiFZbTqK
         I7DCiqZIrlwDp71j7Wo2xFMLHIMX6J9lD18GTD2dM0wkBXOyEJUR8zXdouNj4ifPfJVM
         lVgw==
X-Forwarded-Encrypted: i=1; AL+hErHBaxL6Q6NNDqbfUBiBjN3xW1TfhBGzuH4S7hlZXVk/6VtSlVA4h4WR33RJJeNm2icZ3nH9RW4wGES09q8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8U8nC963ix4h+AxWTAfbtB8Xn/1TN6esjQzl0bcSKSMvLs+7gh
	G7sYcGqtOVObE5zCm4kJBT4je1B8nN2k6etA2xTMS9sAmtZxoHo87J8ZfkCxUOR4A23sp1YtyHk
	5GxnueZ0rl02w68Y6Fy3QoIVAHgHQBLAi8cAB2YNs+g==
X-Gm-Gg: AZFdTZdVY1499rFitBn9ead0UVlrMqMWKMB+7824/v6PyNCICNm+MzJC8Sv7WuUFmF1
	P4uHx4cy6mVsCxO0INmFWbUnayknnSidt1EundS0ZQKEhEUpXCscArVJrEq8QZWJbIltdcEXTdG
	Yn80fUmelmBC9wJY+9v0FG2RpHzfxXYRuneAr8XnN2JWwupPP5SGFXfSxxiKPPgoP1kd6CuB5ZP
	k28WJaErqCszCOGt3ESruRlDwEWQWc86avAaynaOiNN9Jyd+MYC8ZlsUoIUuVrkxOTrXup0RMtN
	DygBY4t6pOTfD+elPpbfDQFwbNpOJ9wAcVCI3GHQJbeVSjtTv9lwnJz51pfO6Y407Z8lGw775Ml
	avv8yjPv8D6fYhnf8sJR3BS2jk+8N5I3XBoQkoS9q3n163kQ+wpoHk2Bae5zJuJPzF4eW1VAh
X-Received: by 2002:a05:690c:dc8:b0:8b3:a12:2 with SMTP id 00721157ae682-8b735a974e2mr15972197b3.32.1796848262625;
 Wed, 09 Dec 2026 12:31:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124060357.11700-1-emil@etsalapatis.com> <20261124060357.11700-2-emil@etsalapatis.com>
 <DN38HGVL8JHQ.2ZVZQCKFXVA9T@gmail.com> <awWRZ9xCzWLnj_R6@thinkstation>
 <20261125140902.GE2668804@noisy.programming.kicks-ass.net>
 <DN4QLI2XAGO1.2DDIFJ49PNRPS@gmail.com> <20261126094403.GA49833@noisy.programming.kicks-ass.net>
 <aecebb39-47c9-4b0f-a076-ac0ddc7724d9@kernel.org> <DN5FM9P3X2P0.2IFD5DFBRELP1@gmail.com>
 <3a44dbfb-265f-4749-b411-9491a0bcf8c0@kernel.org> <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
In-Reply-To: <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Wed, 9 Dec 2026 20:30:51 +0000
X-Gm-Features: Aa3M54pjOjiUjJe4BJAAUTKsvof9GQIkrEMJuaxndH72o9o8uVPZTw7G2mYRd4A
Message-ID: <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v1 1/4] bpf: Add call for selecting kmalloc or
 kmalloc_nolock at call time
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Harry Yoo <harry@kernel.org>, 
	bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	daniel@iogearbox.net, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, Vlastimil Babka <vbabka@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	linux-mm@kvack.org, Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 9:04=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Thu, Nov 26, 2026 at 12:45 PM David Hildenbrand (Arm) <david@kernel.or=
g> wrote:
> >> Which part?
> >
> > kmalloc_nolock :)
>
> lol. Agree. I guess it is in some ways :)
>
> >> I don't see any new concepts of failure modes vs existing code.
> >
> > I hope we can sort out the rough edges.
>
> 100%
> That's the goal of this diff. It removes one of this rough edges
> for user's of kmalloc_nolock().
> Today it can return NULL when another CPU holds zone->lock
> or n->list_lock. It took long time to debug in production,
> since it didn't look like lock contention at all.
> With this short diff that rouge edge/corner case goes away
> and spurious NULL returns disappear.

Following up on this, should we take in the initial BPF-side
adjustments and look into modifying
kmalloc_nolock later? Avoiding kmalloc_nolock calls whenever possible
and making kmalloc_nolock
more robust are orthogonal. It makes sense to use the least demanding
alloc call possible for a
given BPF call site imo.
