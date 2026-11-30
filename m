Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062479;
	b=NHBbAhllfnvO5kyI4JEbWdFEyt348Rd2sZ0mZAss0pa5yBf7VJE1M9dZQ/a5HEdqe8/L
	 RbhAbuOCGALI8bnhRJr8lzAWVfJ0U5eBx+o+IdWiNlEUg3MKEM+O7ZFUcLMtLLh+qQ9nP
	 d9FKeHR76PxK1AR1CQFAfNklKdDX2/Y/e9+F+ei5Uj5eeNOssB8nx5rNOZbd92ICjd+Qm
	 N7Jm9hgyQmRmzPMZWI5TnM2QWMI+R6DVUlvnIdzYPmm/NTcPo/m4iM6h8n4/W1I71mFWx
	 waimWssc0Tklix6OZPQyLvz3oF2Rd6egIP0ZEXQEs73tIdbURjhlK1e2tSU2PbJsWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=zIj+m4hbOH+uOywM9x3CY9XyKQPLm38hH7w29KoQWIs=;
	b=hiAioZWcfjXIr/Y/aQOTGg3P68QSYeaYr62PsgCDNWG0Wd0PzTW7n9B7gRiO6y84SIAD
	 qZ5/H8MPbfIYzCfxA4YpkGxz5OonRiQPpotzsHe0HmWg7mX/jj65rAWYJPcTWVCjLeQHZ
	 wD0F73/MxZtCaw4S4Xl+G65qr2GANXKbCs0c41JUokKcTMEnxmiqXGKcKovXMW6Bkt2pM
	 HdpxD0sV2wnYmDjs0F1T0WhWatqrZZq8TJ5dDXqHGioBaBEQrOg7Ku0wtk0oq/BPskgFO
	 pW1uNfYdPqxHG4KxkyplPhoJFWc7s9hXLlFP+04RuOVC+ooQiQ2jj8es2nLQ+uVRl7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkV5OFq+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD01606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD01606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkV5OFq+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so6466571f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062478; x=1796667278; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zIj+m4hbOH+uOywM9x3CY9XyKQPLm38hH7w29KoQWIs=;
        b=qkV5OFq+v7hW55MOig7HnCQQDniPETSjwvAh1hZ161Kk1S3R4n7ZDAtDQ/GXel+sdC
         iKregI4uocRf3rqZoZAnp3YcHfgmxT7khoR5Ehyl+d0640wSV5Zuao6zSh/+l6BFGexA
         g8Sm4pIC81dFLkWAOV0uBEs/PGOZKEQHNLzESgg6VcR6SYH+QIOIXBlIucYNgAWXbtuV
         WunirspEz9y4qifgW9P/NRAp1hNxp9ehjcwaNTT+bTH2yjNkLFIrPrrD4n0AD71DCOrc
         gl8CmJl0yEdsdfzNc8MrnzOcukmDS6FlGPv/IsYWuoBj5aVyCeEiUByJuWv+liGvCAMd
         rH7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062478; x=1796667278;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zIj+m4hbOH+uOywM9x3CY9XyKQPLm38hH7w29KoQWIs=;
        b=0WZALw9xd1AALTu/b8LNYW2bDMwwhkkwXlXqyG4dhS/uUvbGd6e3A8d//HsZgSKJ0i
         OkuWbgu7PHOU0riCS4w6bBvrpJmrmkafZ7SeO4JmeougdqLRRZ5Ja1+KOY+zC5j6J6PC
         6JtLVdkmHcfBs+B87xRjEukRyoCkFGD/R9MXV5I0Cxi1IlEG5oyiV6MhrTeC9HPRT0R5
         sB1ZW+HRrGiMXSwmi5ZQaHxSBUwZ+kdlwqVUIOmo6KPgEF3imGrMGweN9DEOQbp0rqcv
         oPFu9c3Cw23A/WuwJreepQ+sK087IbiyZ36fJNhcYBiUU5/XziFaqfHdzKtopQihRM4U
         1/9w==
X-Forwarded-Encrypted: i=1; AL+hErH35H8E2hXPcfuBdW4KhENCTMtMrtiajLMfCNS+Tou0JoSkX38AgF8HoH20UCtKSLg1l2qo2n2tfXva6Hs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TbTmM3PmMxDtUsIfVDF0bygNvQA9BtRyHaVztKJYHmCt+P/vP
	ebVS44QaPbw7sG9Ud+9PTmQX78yJovZj8IAOoMYgqnoC4DizqGUbYIXW
X-Gm-Gg: AZFdTZfQ+aWqj+IG7ESntm2fEqz0NBIHwNj4SEdae4CVAMLGy3DNCZ1EdjIaH/oufNF
	Vnpp5sKy31FCDE3p050ZwRevia74yMrrYUc8BiFJxhO28bobBFBjAwi/FDp4xwA8jj7bJprk5vu
	3lZXnn2ohEC49cyzTyrgonnSZtcEJ9QTL+pAT2e1XthDbszEVmiIqKsJ0sddPNdIzmdbsS9rm4/
	pUkTVyhIDDOmZbjV8U5aZwxZkSC53tNFmOj+VZe/CuNg4ASmfxu0hGKfgMynr+A1N43yXE542Mh
	mVb5lULn/MisoU2QjjmNeVFKKVo0YtNH5gGJHKNwWEN1eX1Rr4odKJUd4yM2auosxSEB9GJYwZf
	plESHJa0FOlyV4vs/GeY9xuFtHPgiaJ6EvHELWe73qOhJDw43qPh4B0Qt9A1Ejw3LD9qBfyYmek
	Nfps4AOVHbqU6ZPOUF6PpTegvaDNQ9wsLIbOo70+Y0L4sjOIh/nsM7EJlv9VlwFj/U/WB38enRT
	lQtVKkD/rIxO1FWFDlLl9pvtDqU5ydJgnRrB6ru0AUY/ns6OnQy7hTpvCzq3AMFmpFTQeVuPmFb
	XCBZ2llDFXZ0b8PhMzu2vt4qOXcCu0y6FzAHiYF9XsS203j/HUYI+b3lIHdC+fyBcAqC
X-Received: by 2002:a05:600c:674f:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bb88814c37mr660150295e9.20.1796062477506;
        Mon, 30 Nov 2026 10:14:37 -0800 (PST)
Received: from gmail.com (deskosmtp.auranext.com. [195.134.167.217])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1488489545e9.14.2026.11.30.10.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:14:37 -0800 (PST)
Date: Mon, 30 Nov 2026 19:14:34 +0100
From: Mahe Tardy <mahe.tardy@gmail.com>
To: Sid Nayyar <sidnayyar@google.com>
Cc: Anton Protopopov <aspsk2@gmail.com>,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Quentin Monnet <qmo@kernel.org>, Shuah Khan <shuah@kernel.org>,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Giuliano Procida <gprocida@google.com>,
	Neill Kapron <nkapron@google.com>,
	=?iso-8859-1?Q?Thi=E9baud?= Weksteen <tweek@google.com>,
	Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH RFC bpf-next 0/7] bpf: Support struct_ops in light
 skeletons
Message-ID: <aw29CkSnTXrly6az@gmail.com>
References: <20261106-lskel-struct-ops-v1-0-a4486ffc79cb@google.com>
 <f5a22a46-0fd8-4739-bf11-a20e0b3a443b@linux.dev>
 <DMR088J2OR6L.9TOD4IDBHTZ8@gmail.com>
 <CAGn_ityW5Z+JEcTL9wKnQOgLXhjXxC357Q=h95AgR9xP+pcmjA@mail.gmail.com>
 <CA+OvW8ZADPDZJYURT+a2kwvWcsgdJvzP5Q9sJuvXnnL2kgZ2dQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CA+OvW8ZADPDZJYURT+a2kwvWcsgdJvzP5Q9sJuvXnnL2kgZ2dQ@mail.gmail.com>

On Wed, Nov 11, 2026 at 01:05:25PM +0530, Sid Nayyar wrote:
> On Tue, Nov 10, 2026 at 6:43 PM Anton Protopopov <aspsk2@gmail.com> wrote:
> >
> > On Mon, Nov 9, 2026 at 10:40 PM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> > >
> > > On Mon, Nov 09, 2026 at 11:46 AM Ihor Solodrai <ihor.solodrai@linux.dev> wrote:
> > >
> > > > Andrii, Alexei, wdyt? Any other ideas?
> > >
> > > The loader asks the kernel for ids, sizes and offsets only to pass them
> > > back in the next three commands:
> > >
> > >   the loader asks                   and passes it back in
> > >   --------------------------------  ------------------------------------
> > >   id, size of bpf_struct_ops_<t>    BPF_MAP_CREATE
> > >   id of <t>, index of the member    BPF_PROG_LOAD
> > >   offset of data, of every member   BPF_MAP_UPDATE_ELEM
> > >
> > > the kernel can match by name instead.
> > >
> > > The kernel has both BTFs. BPF_MAP_CREATE of a struct_ops map demands
> > > btf_fd of the object already, and bpf_struct_ops.c doesn't use it.
> > > The kernel can find its struct_ops and the members by name,
> > > like btf_parse_kptr() finds the type of a kptr.
> > > Then the loader passes what bpftool knows when it generates
> > > the skeleton:
> > >
> > >   command              the loader passes
> > >   -------------------  ---------------------------------------------------
> > >   BPF_MAP_CREATE       btf_fd, btf_value_type_id and value_size of the
> > >                        struct in the BTF of the object
> > >   BPF_PROG_LOAD        attach_btf_obj_fd = btf_fd, attach_btf_id = that
> > >                        struct, expected_attach_type = index of its member
> > >   BPF_MAP_UPDATE_ELEM  that struct with the prog fds in it
> > >
> > > The kernel rejects such BPF_MAP_CREATE and BPF_PROG_LOAD today.
> > > Nothing changes for existing users.
> > > The BTF of the object is in the blob, so the signature covers the names.
> > >
> > > Then no need for a helper or a kfunc. The 4k buffer, the fds of module
> > > BTF and the offsets at run time go away.
> > > map->def.value_size, prog->attach_btf_id and prog->expected_attach_type
> > > don't hold offsets into the blob.
> > >
> > > The diff below replaces patches 1-5. Patches 6 and 7 stay.
> >
> > I like Alexei's approach here, it fits with shirudo. I also have tested it.
> > (Patches 6,7 weren't tested, shirudo uses libbpf without bpftool.)
> >
> 
> Thank you Alexei, Ihor and Anton for the reviews.
> 
> I agree that the loader's efforts to find out ids, sizes and offsets
> for STRUCT_OPS maps and its members is wasteful since it only passes
> those values back to the kernel. I will redo my patch series using
> Alexei's proposed approach and send it out for review as soon as
> possible.

Hey Sid, I'm working with Anton and we are interested into merging this
to have this for 7.5 eventually. We've been following this and since
it's been something like 20 days, would that help if we re-send this
patch set with Alexei's proposal. Thanks!

> 
> Regards,
> Siddharth
> 
> > >
> > > [...]
> > >
