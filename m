Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283223;
	b=g/zCvvT5XklrqZ0mrkuk6hp2xXsBazcKK2v2t+9tCy1HqIlLvv5bGKlwhri1xJ+JMGyb
	 zNuOqgQO4cSQSncfQ0LfTYe8I14dClg4thEVOwYYlcSAm33sjJk+Wuc8hSNaBkUptEh09
	 OOgRfgrB2IYRoeWSVcpeNQIfM+b3zZQZQkDZjULBXfBiAiE3H9p1cAfrJQ28oJGl3GdnI
	 JhfbI38Z6UaqVIfBcukTy29di+8VSZlWE3+YqAB9YtKgZq+UigmvdJGEy9QixsJWTCoxN
	 WclXVfZg5G9zdynSRCAhKHY2O66G6zkudparNs3Eq/3riNULBzztaGpK/lXhFG5rqVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
	b=aIV40XaFlDHBwcfs4MXE9cwoJr0p8cQXYQJV0dOHXu+wW/mfkaI5BfJdKQXutn5d0a2G
	 taMh8lHRu284xBSSDIedtmbemxbEoq13NTsXq1uAI4k2R/Av77f2ShArG0Ih0UaPuGsRK
	 fBTGbXy/Ax1fspbIwhTZAMMgtBj9gVkCmAfjVaUgAinLXFr13Fw4B5pVDwew69jeDa2pO
	 RSWXMwdxb6bV/ixY19vjMccKf1L61Yrae8r4jYjknSnmj4fR4PHsa6oE/QFpzohkCoGKg
	 bLRkcDsqQCQ/ffpn1pZ4IXj3f/2hm1qd9gY7nEkj3U83t5WmlBAq+4Gk+yE7Zi+BAng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egX6U13n;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F16606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egX6U13n
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so868645e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283222; x=1797888022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
        b=egX6U13n0oCXxl2jgV1XGzUrKCHRs3w2Ra+f/QsIck1uSZIwdLnloYsIUAwii3+Vn4
         LwESUuUT2jwTiEsBLHFP0TsN/t9nMc83Mb96ELPxTMJkWrUztfFs+1aMKlQ2Cj3K0oev
         GfMTw42Z4TA1BhSAHVJanlyVjt9mjoBSQRZ7SoJMAoOgwx8w9Ah+qCdM0bOx7VLqEG6x
         OCXnVZwyPTB22vkTIEEWM9FPvLwTS/iOfTLsh0k8Sb5T4KHaFAILpzxzT35nl2t+zpGL
         1oHEQrwU7qS5U1yxeMWaniXYZQj8wnBGzAS2dmI7xRFH20X2R4WzuY5wuNYLf4fQQjI0
         tYOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283222; x=1797888022;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
        b=1KUZWFSb91ZXX98xD8Rv7S4A8KAOX7uucqDwGwNlyewNPzpw0fBu33X7s87VrGOXYM
         YYRsY4/K67opSU0duhhDkhqp2F2SvylHy+F0djiyPWchNMjTGxmkNOhPxpvXAd59VrOu
         kd5G4lL0xs0omjrCK+fyU/JGrdBFDow/H5mrGxxF/pq9thZJthEB/c2jJ7TExdDTyiye
         faA9d3ExLT6dm/1BOO4xB25xk9iPfo6UqI4uyY7kxKWS+oxsXwLDoXlKu/+W6pK9ByLv
         fpP+wF6m1brh+a2sGYSDRarbrRb5SqnNcXFkRHzlvuG/g4+Ts3wjzYQfZGVUWO6xcVyK
         BeAQ==
X-Forwarded-Encrypted: i=1; AL+hErEAprvXD6MEBErP5MfbBAGtcFM/8mSOTnDCWqa/obTVjKPkF0gjUgCC2XqcmX0C5DASyowRCuBvxd/GCO0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RFmDk+wBFB6wMaNZ17PMtECte8Jt6EETmNDK91A5aVpjyL+/l
	yD/4Yp2hebtlY3eJwrz4tdjEdokvHdDiPHR0svZF5XJVH1+uouqobZVi
X-Gm-Gg: AZFdTZdkjuIW8thB2TYZdlwjGUQewbQu4ZPf79hzodN0dIBwMN5WoHFXyAYne9Haqqz
	LOj0BCtnC/RXRjFv95mULgw1Af2rIoubMJR8wBwlKP0eu0za8EN8wzRN4FzLX+Cz+DMDi2XdEzD
	8sI1AXPpzZ1/b1pnsoaPs3uWvbmp2wa1R8+cR67DOU1MhKE9TKcyybQDB7xa8iiOlbsV+EGJX5u
	Kh35qKAp7ddL00jnc6o/zdCzHBm201XA+r+b/QXJp8ofsTKZd76ooDa38X04ZjSsjuhQicCLWUa
	cTQi3a6yiPWkdbcLjE3XusT+x6Y5baqjIQWxhIvYjYFwuiyOjw/h+c9X3wvfPDfIDk3b1LEpgPr
	I2sNJPBuTV42EmGbNK7UVSIkvJcdiFnc+n2d2zyWD5uKEUcucRpKm+DMmHValc5+LnMRjmVRe48
	bThQUlux2VmATfZeGr3J9eSb/4JKex5Kp3GxkKwNSjIHusbFh6BsXorGCnaPDCdewI1pqLcXm8f
	RqyhesyWgXPA4hBxY6PtHNFegjQrMCpo4sRNpXAuEwcUL5WzzIRPfpfqs051HxOFQiTxzfRa1CC
	wINZWe+U7/J437gIMWdA7niFfvR4BjSivJiskKcFq14LfdpxnuMjoSeioFKP9QR5Aw==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bc368b45f7mr125804635e9.20.1797283221198;
        Mon, 14 Dec 2026 13:20:21 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm24967075e9.6.2026.12.14.13.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:20:20 -0800 (PST)
Date: Mon, 14 Dec 2026 21:20:19 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer
 size
Message-ID: <20261214212019.596f77d8@pumpkin>
In-Reply-To: <20261214165931.3288986-1-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-3-usama.arif@linux.dev>
	<20261209112535.1abd1229@pumpkin>
	<20261214165931.3288986-1-usama.arif@linux.dev>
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

On Mon, 14 Dec 2026 08:58:50 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> On Wed, 9 Dec 2026 11:25:35 +0000, David Laight wrote:
> > On Tue,  8 Dec 2026 14:23:33 -0800
> > Usama Arif <usama.arif@linux.dev> wrote:
> >  
> > > Let the opener set the size of the first buffer and have sysfs ask for
> > > PAGE_SIZE, so that the default can shrink without every sysfs read on
> > > 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> > > seq_preallocate(), the buffer is still allocated by the first read or
> > > seek, so sysfs files that are opened only for writing, or never read,
> > > don't pay for it.
> > >
> > > [...]  
> >
> > If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
> > code can go away for readers.
> > That would let a whole lot of 'slightly dubious' duplicated code
> > be deleted.  
> 
> seq_set_initial_size() doesn't allocate, on purpose.  kernfs calls
> ->open for every open, including O_WRONLY ones, so an "echo foo >" to  
> most sysfs attributes goes through sysfs_kf_seq_open().  If it
> allocated, each of those opens would also allocate a PAGE_SIZE read
> buffer it never uses (64K on 64K pages, zeroed with init_on_alloc).
> Today those opens allocate no read buffer.  Checking FMODE_READ would
> avoid that, but for readers it only moves the same single allocation
> from the first read to open, which is what seq_preallocate() does.
> 
> seq_preallocate() is in next, from Christian's procfs work.  Moving
> kernfs's ->prealloc reads over to seq_file would be a separate cleanup.
> ->prealloc was added so md's userspace metadata handler can write its  
> sysfs files without allocating.  Reads share that buffer only for
> consistency, so the write side stays either way.

Wasn't the write-side buffer size and allocate added earlier.
I thought the pre-alloc was done for reads and always (currently) uses
the default buffer size (probably explicitly).

In any case being able to request the buffer be allocated would solve
the problem the prealloc code fixed without requiring a separate interface.
(But I haven't tried to code it.) 

Maybe I need to re-read the code - especially if there are changes in 'next'.
I had some ideas to make it all a bit more 'driver friendly'.
It particular auto-removing trailing list separators and adding a final '\n'.
But annoyingly I found one place that puts binary data through path that
usually uses sysfs_emit().

David 

> 
> > Once the buffer is allocated (by open for pre-alloc, or the first read
> > otherwise) it isn't freed until close - so it doesn't really make much
> > difference to the amount of kernel memory a user process can keep allocated.  
> 
> Right, the series doesn't try to change that bound.  What it changes
> is the cost of each open and read: 64K allocated, and zeroed with
> init_on_alloc, for files like /proc/<pid>/stat that return a few
> hundred bytes. 
> 
> Thanks,
> Usama

