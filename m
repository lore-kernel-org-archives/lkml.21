Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939497;
	b=IT+v5EoRu5xEksfRE0PekjpcTC5mW0bnG8JqS4oQgnB/JzcqoxLvi0VOa9Kza10fs6Pd
	 ditVDgFApEIIyiBUJLT0MISleohkumJUJ620YZwJusxUy50yMuMKr8LtmovoUROZj9r/h
	 tBtrmTfVPcNlCisA2uHVzd4nit/RBqNnX0Pl5Px6LYm2NYmHACwlua7sz2KCbhMrpqf/X
	 PeupaUNieVs4QNX1JnSa9pIeWMBT8UmDKUXUFn9EMaCe3lP3as5gtfO3qBdSjIlM8NRLG
	 Vk1kegzHHGVOy6GZY3BRN8NlIq8dh5sABb7d6gkLnYiNPrdBtFTuqsSipKNS5EQLX/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3zlmmgl4tvfcW2EaiNIA05Qi8RxmocSx3YN+oj9YBhE=;
	b=nFoTnUCXWzmyhma5DtnOzB738/dAzbF7dUtyHgr2Fh4Kze5YQh0eUOAcTQV/X17IhQD3
	 fCMQShztBNNUGavdVi6LteyKB7clXMCYjb60eQwD16TKegKl/0GQDj6Ii2vl/NKaOVqxY
	 YEFQXRbzzb2pBVJeilTkJyHUDuto1R155WSBc2VLVM47jAf2gimcOlW8O868YNdllLgr8
	 cmDyR7TZOnBPjKbOn6PlumMWTD/TJxbue2bKnkTD1r3crDqVSRyuD/ak5YOSRKBGFLX0c
	 pnZehCWnwzD2M2+t2mTlyCPrqjCm7SsHecj/CIPe5c+klXTorFqucfGHdvCL0Ptf58g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U16rbgVv;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73155606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73155606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U16rbgVv
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f146d5607aso19185ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939497; x=1797544297; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3zlmmgl4tvfcW2EaiNIA05Qi8RxmocSx3YN+oj9YBhE=;
        b=U16rbgVvzjQK+cKONwGdNJb+XAVEP6kQfRL1+ueTwt1iBOgjZ1rR3aTCjMV2nkcHYD
         r1ZvtambXGbsOKXBDVzL5fFSf/jFcgyf8SEcFibiaDp/Tcx9QOzPRuTi35dwB5LqLItg
         b0FOHdRJ+RaMEoSQKW7fleP29vCmoXIksVHZ6Ha4QjwAWiLg/3EEu5H8lD7dVPY1xB7a
         0r5jo/bcnoYMJgjpk9i+/krZwyRRKjO4/JcU1Zl5wn2/7ideRoEC3+46rbjmLe9LMtXv
         H9YwRxWt0cUulZvUIhumyODe0DvfVoCCiKYPYFlKGd4nFZlBmDxx034od59FSznfwFSH
         Eb/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939497; x=1797544297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zlmmgl4tvfcW2EaiNIA05Qi8RxmocSx3YN+oj9YBhE=;
        b=pmp7IsgUjUAtfMpl3IDOln3Ahz/+DYRjVNQpIRQg8vkFD4JxhlTZWjVR9ixlq1P6OI
         XhFGAlA4vrZuLaW6pmHkHjekCzG4fx14IxD5qfio6zq64KIG0fY8lBUpvFI/CpUqG2pV
         3tj5yDsV5KduiySWCgjPBawoeAC84ql++ggVgfzCOVewM+jFlIE5AlTR9r0zoEkr8xGF
         iZys5XuDOyGG7a/pWnd9DDxtztj6Y6Q2I7tstlBN+CkmldeUToOzFL2ukaF6CkrWzzkC
         zD7D0o9vNsAZDOGKcUgnFUzVevEEcaJomJGVCLRdJA3dsIKiQL3HyJXgASbhmP9y48zl
         RQvw==
X-Forwarded-Encrypted: i=1; AL+hErFkvUrlygUsLq1k84xFU0FMs/MZvK1AmN8nR8ICnSzy3AZ6cTAQe8J0UANHchQFLRjrsk/cgcoqBr7LnL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1j22qdPcqlBY8tuEO+tAbDDWHnfUV5xjIuD8Y4u6o+S+bYhvj
	7Q6er7oKMvqOZi9ws2DrukI5Gs/+9GYKgH24ARGEKyLgHIDLRH73Uj9xzMHRXpx9Zw==
X-Gm-Gg: AZFdTZekS2wTj9W3TRYckGRSpdwBKhszNjMHENCGJE+s3UsotwIhToRlV3XG8V4pmvQ
	yDTqZjVZ0Hr787nrVBeIgLNNlF8Pi7z6/fj2oSh/FMikDL7v0eZDWKwJxKGZod/87lePNGyEHo7
	v1+MuNUZjTqWXKG1PUIH3QxqxYUD6S+rKgpZ4MdOFSOasGRGtKBfBGqRDKcrY9mz6E18NNYvoFm
	HmX330HW3wDK2pA5B2bOGdxdeFoA5vpiw0hpkMBfygi2ETB01BcF+Mt9xVskmZ2QuXvtv1wS/fB
	2fv/SdyQGDCG3tNpxlBUbyfaoFCjY84r36bSSA4ZNKOcpggSWBQ1a/ypcLZmw0D7mXGo6igh7Jj
	ixUPzh6dQmEqZu8gsWEVdJVkm7NiL4trHpUBwRzfpjSO21dMhnS+uX0/kCR2niaqS9jorByxDp/
	JSM2arWfNLyWrUoKUZhyAiySs4idkNWjGnfb44YrGRN3Y58LwMVCYBbIlAKiu4UWO8x7mqOs112
	YfLFXEGY5xYKVOLH9i2oyqxxV3TbQyvnPnYgB29Dw/V0pYDOBbt9DLrBa5ewQ8i/qBJ9GI+jTB1
	a1VDXGyhd3RTpCfMlzlYRVL7zMk31v6tFEPyHzZkjFwZsRmDH2e9PRKvm/jqH/YdfBmeK+r0m+1
	l3cB4TNA5+l/tyDPUyYotdEGaYhi6ARQA7ldFc9YMTzKeveLFwQWwUqzXbA7NmmuarsGE/YpT+y
	YEvo7HGvt3nD4fz9I4+jAuduV4etQ/KsBsH0IszBCNsdDBwYafrdeuWR5wl25pfzJ/Zsl555EzT
	Jd2SkXxrE0zlt76DQ==
X-Received: by 2002:a17:903:124e:b0:2f1:b8a0:222e with SMTP id d9443c01a7336-2f47e26538fmr250545ad.26.1796939496219;
        Thu, 10 Dec 2026 13:51:36 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c5f66esm158310a12.7.2026.12.10.13.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:51:35 -0800 (PST)
Date: Thu, 10 Dec 2026 21:51:31 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Chao Huang <958028483@qq.com>, Chao Huang <huangchao@kylinos.cn>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] rust_binder: free minor on binder-control creation
 failure
Message-ID: <axse47DVnQHInn8F@google.com>
References: <2026112915-cyclic-cadet-1924@gregkh>
 <tencent_1A58B9876E7CB92D87222EF73098C40AAF05@qq.com>
 <20261130090824.2980912-1-aliceryhl@google.com>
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
In-Reply-To: <20261130090824.2980912-1-aliceryhl@google.com>

On Mon, Nov 30, 2026 at 09:08:24AM +0000, Alice Ryhl wrote:
> On Sun, Nov 29, 2026 at 10:45:19PM +0800, Chao Huang wrote:
> > The binderfs_binder_ctl_create() implementation in rust_binderfs.c
> > allocates a minor before creating the binder-control dentry. If
> > d_alloc_name() fails, the error path frees the device and drops the
> > inode, but leaves the minor allocated in binderfs_minors. Repeated
> > failures can therefore exhaust the global minor IDA.
> 
> Thanks for the v5, though this fix has already been picked up into
> char-misc-next via commit 16ecdcab15fb ("rust_binderfs: fix minor number
> leak on binder-control creation failure") [1].
> 
> [1] https://lore.kernel.org/r/20261102144532.123432-1-adhyanshverma2010@gmail.com
> 
> Alice

We should have picked up Chao's patch as it was submitted first. Or at
least asked for a rebase after "rm -rf binder.c". Sorry about this Chao,
we'll watch out for this next time.

--
Carlos Llamas
