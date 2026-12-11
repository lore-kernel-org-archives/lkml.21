Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007434;
	b=B5TmhAGyclz546Pxb0jMCfAdAU61U1Sa/7jDHdrLo2w6PZw8FIfbWvevY3RfqR5g0EZ/
	 gkvwDHxCWYbQwUsAgx3pka985rOlibnZgJOAGHqgCrJRpSupFDM2HAGCUkHq8lv6uIFkW
	 Hy/B88ojE+6dBegOM015j78O2GdDvjBNnyWnrd0dRRsZ2/L7dc0rFdrcPlPhtmUm1/tZN
	 GaegOiWkpTGB+TyTXhZJhajvaWek2QK756kFLJTZKcmYcdCeuwTgyVM8uQmSFW+gTMyxl
	 ZxajRlQh6F07KIkuw+Mvnvzqt4njAXnv87Sc7eKL86w9qIzAEABt41bpk9n901g1zVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=km57+1xIVeUIAXqdwePzaEgVSyFn2x2BLD9IsJCtffE=;
	b=oFalgkfrf6WhWfIDbJKhc/CHaRC7XBLIr6UCcq3Qn20i5tjZUIM1D04xKHgKqTlAVWFY
	 GTMbqkEvlFF8ESbhxFFE6N4+NTtmqq114jBt88sb1zm+PgUpKEr1JaCIRYHY1I60NyaM0
	 Nn96TVtk2voCfW6fhUEPwpORzdV+vhe9dWarkp2LZ7aImeNCSN2AVfr7Uu3oMQ+XZrOzu
	 rDFuB8Uhp33mPfoT65VVtHuyKP4Rrl2mK5a9LRpVfxWCiSSzYQ25po0Dj0fkiFbcz4zz6
	 8xwdIt6d73AB54c7+mZxa6foozPkqxHtTz9tQXcy95Tgg7nixWq3xYU6aVg8yDQXN0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxO7PU4I;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D4C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxO7PU4I
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so8424725e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007432; x=1797612232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=km57+1xIVeUIAXqdwePzaEgVSyFn2x2BLD9IsJCtffE=;
        b=gxO7PU4IYmV4FhPHNlXLs769OPl/3wFlgjO9tl5jixU1XNWkpDHCuoWKb5SqA6v8k0
         xfmwsgaLmz1AE5RK6BNtEBGctRK+5kSgHRDEJ5Mv5SFtJsfn3W6AK0jtPx9ZApBphJ9Y
         989CzoK7mhC8PdRkX7Ctvpjk+6b4f9SJdcYjhEvSP6LuFbhwoJTdST6QFThK2WlB4Vw2
         lV2quLFWfhpNMALcObOdY2O7ZIOEW5xfVctDJWyAjC/0gmz/CGcEyOOeqsjAt/4mqZeM
         6XmosIDgaY6Aj+1adZVWsAu6402fDNl4gwXUIM73WbjU7NEe9IgrC2apDOA6va8Ddk5I
         DGsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007432; x=1797612232;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=km57+1xIVeUIAXqdwePzaEgVSyFn2x2BLD9IsJCtffE=;
        b=H+0/+vojxOal8wIECY0aXsxYa5PwsgwC4fhfvmHx/tX25IxoU2H/c5H7osH2IrDCSA
         tefS1e2lUKD1O1IzHSKOmWXmRQZPK2ePAeAi0usmAYSjEURYsXU7s3aJRNyTQ/N+HCU2
         4H6SwGc0J2QDetpX02L4hUXcrcdba0Uo9e+2sLeRAVbStRc6D65ZAxmDSY/km3raAgo0
         Sbx+IKwM27wMsVs47HIZvJqStLHRHPjEhT4YrEC/PXL3Hl8dVFrpKIBsO6EwrGN6qqcN
         hrjXvHto9sUY0LVJgGR4VTZ7bXbpRRsVLNLjmu12xd1DtLD8iJ8j7y/s10DavPvFK2EY
         RqIQ==
X-Forwarded-Encrypted: i=1; AL+hErHceJZXJ3i540YnCqqd+yg1D+gczWAIygY2vW9XfbRMTCoE9P8NO1lfhMVdhyzVm/XvMqiakj8y+yuPb4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UlbzMWaSofRvYhBH7K5/0yErxK5vO9FivsaG3ui1Z5JgkxL1m
	QUFtGntrWd+Y3erxKlqq02EXhIzw+jMEWIhzBzBIXArtKd5qI583bvr+
X-Gm-Gg: AZFdTZdmrg6aqfIqsXMZqd8HkiNBZm2W8dMlxQb6PM26wHRXgCcGIjmvWBfjINAgNL+
	C/+foC0KSXEhoqOtcmpGtqdml/iW8TeSlyIn55G1O7SOozDlkwc9szR/ck3xD85nZfiYl3m7IZR
	kfeIVrj3nKec4uKH5BXIirj0DFLOo64QHtx5Z5vEe+uhAAPMsmBadAU4cqjkhMls4HrmWeJNyt3
	yDD5lVM7nPiUcgwFDoiWIquMpaHrv+rdDMJGZ3JAPZ62NQha4OCmLVWxyx63RHfPXLKopbGdiNU
	x1ZuMM9cXip3bcRWbTYE/T1uuiL1YrEfYkGYnguTb/x11AeUwY+LTbcjUSGCjlQOV0emiOrD+0o
	7AbdpMdNEPlU2P9EABsq2GVbwm0/skWDMYDiF6eb8Ql0vNQXwK1mnBTw22PxfVTa1QWj+kEEN5T
	nqpXT7mSeaxx4Q9HkgRbc3z1Asq3+K41s0XMT13t7ovvpmPDpcdAOafv+nuWxiwc2cZyVupqTra
	82z8UlrykfRO3yE1JHwtNqpTp6+i2/mypVZsHw4/M9jlW3zw1To8QWVhMFxgmRujLyKrXgB8zNv
	wa+FjkVoMHwq4azYvnapTgqcTf99efqLTOMllL1FuIPMFHVpehKel0umks2Iv19HAw==
X-Received: by 2002:a05:600c:4f95:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc2c80de06mr43559735e9.3.1797007432264;
        Fri, 11 Dec 2026 08:43:52 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e65sm6738456f8f.17.2026.12.11.08.43.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:43:52 -0800 (PST)
Date: Fri, 11 Dec 2026 16:43:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Chris Mason" <mason@kernel.org>
Cc: "Christoph Hellwig" <hch@lst.de>, "Keith Busch" <kbusch@kernel.org>,
 "Sagi Grimberg" <sagi@grimberg.me>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org, "David Hildenbrand (Arm)"
 <david@kernel.org>, "Josef Bacik" <josef@bacik.io>, "Hannes Reinecke"
 <hare@kernel.org>, linux-kernel@vger.kernel.org, "David S . Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261211164350.26b2008b@pumpkin>
In-Reply-To: <bb67cee6-3294-4556-82c1-fbba56794847@app.fastmail.com>
References: <20261210192717.31744-1-mason@kernel.org>
	<20261210192717.31744-2-mason@kernel.org>
	<20261211064715.GC26950@lst.de>
	<bb67cee6-3294-4556-82c1-fbba56794847@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 10:00:13 -0500
"Chris Mason" <mason@kernel.org> wrote:

> On Fri, Dec 11, 2026, at 1:47 AM, Christoph Hellwig wrote:
> > On Thu, Dec 10, 2026 at 02:43:02PM -0500, Chris Mason wrote:  
> >> nvme-tcp corrupts data on disk when writing a page that has reached the
> >> folio refcount limit.
> >> 
> >> TCP refuses to splice such a page, so nvme-tcp sends the PDU header but
> >> not the data:
> >> 
> >>     nvme_tcp_try_send()
> >>       nvme_tcp_try_send_cmd_pdu()   /* sends the header */
> >>       nvme_tcp_try_send_data()
> >>         tcp_sendmsg()
> >>           skb_splice_from_iter()    /* -EFAULT */
> >>       nvme_tcp_fail_request()
> >>   
> >  
> >>  		bvec_set_page(&bvec, page, len, offset);
> >>  		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
> >>  		ret = sock_sendmsg(queue->sock, &msg);
> >> +		if (unlikely(ret == -EFAULT && !copy)) {
> >> +			/* TCP can't take a page reference, so copy the data */
> >> +			copy = true;
> >> +			continue;  
> >
> > Meh.  We really need to fix this shit in the networking core.
> >
> > The callers literatelly do not give a f**k if the underlying code does
> > zero copy or not.  We just need a notification through say
> > kiocb->ki_complete when it's done.  This whole mess of networking core
> > randomly refusing operations for no good reason just creates masses of
> > boilerplate code and bugs in the callers.
> >
> > I guess until we get this sorted we'll have to live with a fix like
> > yours, but this really sucks and probably shows up in tons of other
> > callers as well.  
> 
> I'll do a search for similar problems and see if I can mock up a networking
> side fix.

I remember some other c**p being replicated from TCP that strongly tied the
callback for an skb being freed with zerocopy.
The latter requires the former, but isn't the only plausible reason.

David

> 
> -chris
> 

