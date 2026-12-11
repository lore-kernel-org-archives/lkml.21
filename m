Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006818;
	b=aSjnU+5cKEUAY1V5us2K/dgzXF26x5NGrQMdn2cR0i8mQt6LNr69w664T7zryV3K5rhD
	 U0emzcnjYBrmMfWHWIddMwWvY1vsM0k8xMI1YxLkEkQkrIR3TaQQJdzR+ZEr/pUUMANpL
	 CyEm6em1gZHcaYXe7EE8r9tiuOrV6xyFEwva9nzTDV7NKpDmkdaSbszFn8WBjUtM0OdbE
	 QHSoFjilxeXbzhYWZIY4a1N6MsdyKL7p7HsozMd51hcuHNqLKnv6lr4J4/G/kyVUGo4N4
	 yxqjAUtlOiM4xDkgo9WWd7/QELranjZkOvDduldfXUSVKG5H6/6bl7YZ8pCKObaB1ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=svaDaCYrNXfc5oajC4Zydgelb8WrZZP3+JncKPsnoUA=;
	b=vYlezbUNH4RjSp2a6giT6qHxxRelF1nY6lhdCY3llzOvt9tCj80/DmlOP9t/zRnXbmSH
	 kyt+YwiRFB6xVfW6az9gpWXV4oURd5tjqzcByoahOp/3PVUnfFENt60pK0RA8tmoWt2vD
	 oa38r1qFw19+CnRNd+mNoJAI8H7ZH9qQ/Ecwd5+Ux4eOMkA0685y1tYjTky3MOtYBQ6h4
	 3uRiyvHAKmcX6Adt7+IfVR+FalhZEF2ptwKWBr8RvzEoK+gmmC1YzkVDqKne+QrYFM9lY
	 cTBtRCaWNy5Fkk4vCyXOHISH6SG1gDxuaVsXU6gOFhAH3FB6Uau8+NH0LKQBC8nqFyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="ebMHJE/O";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7BC606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7BC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ebMHJE/O
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso501428a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:33:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006816; cv=none;
        d=google.com; s=arc-20260327;
        b=PLFpivfUA1PKGyYjk3AY+zA+Xl01X02XCpbtRCGkN1464TDUWG6uew0JvjOuejxLNA
         HF1UP69QWplki0IgsuS1lSOM4NSp9F7UbLc/RvDhPLsNRsBtbmQmAJakcCUdG8PV0wv5
         XzubLNTAPdhMMLoSeeRtTXx9OX0Lcg2kUJIKJgmsgqu4qtgiZw91UP4depOi8TkIGOHP
         SP3eRW7YAWGdBp+rNEUBHaErHCoEMD+9HzhB2NWn/lXB0ShFQfhYWRUWP5cLOvdPRbxo
         nL5L01W2lgFSeDuvO9oqDsh6Rf+O5uvKV42dD0FkA2o26agdvdCk2kQE2c1lkbm9XTGB
         6cOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=svaDaCYrNXfc5oajC4Zydgelb8WrZZP3+JncKPsnoUA=;
        fh=2gcSyzbNNImSxr5+Xc3ZxwFLwmoY5pUc+ArzMfE7Ot0=;
        b=aEGNWkjc5SYF7rSv/Vkz6KI5SWDgyi93xImwKicbwkQwueEMyuLskWzVyOYOO7wh0T
         5gbKTtw+PHsKDEjCbcPhb4PojYFTapavPcPtrA8wYevA5DVwcQM+H88VmKeb3afJgWNI
         JMlCQcIoCUYTAzayIyULtS1ekEXZcDuWeePvkOHnO4pF1R4OwwS5VEaRIfKhykvLt73P
         v0aS2e4h6Z3t7kybBoTNsEHCRjXDJUEw1WtrEMqNPG4dJJONV5ngLxXMQP1iz8yuTPmj
         YPga9uDOn4ok4CblNOWhyWLf13Lqzp5UIZEM/wo12HLrvSpko0JpORxJ431FjTWIlZ8x
         gb/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1797006816; x=1797611616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=svaDaCYrNXfc5oajC4Zydgelb8WrZZP3+JncKPsnoUA=;
        b=ebMHJE/OnNB++wEK/niMBI3fcCT8nzV4OoMpvv5YMYEQg8zCqkQPbZqKXXxr77RcdM
         4aywQhU6E6W68Gbjx4K9TWdVb81aZTGdJrQrgGXrdIBzfjoGhiBizRj8hxXnJ9UDBLQp
         8/GoJC5shFKuCXDq4bcy4ayHaAmFT4QL5ZUfc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006816; x=1797611616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=svaDaCYrNXfc5oajC4Zydgelb8WrZZP3+JncKPsnoUA=;
        b=Gy48fR44+gQ7cCYEdR8L7K7PkIPHSu26guKbuDXD+CchDhY+ABIOAN9O90go2dmrZm
         on39vwMM0MTrOEEL2wTuQPJSNCFJ3MQtpp/4+WlgOpw3buhezNLO+VENc0Xb1lIlQj1q
         FvrQUrFxN0FwWEZwl/9HRX/G2uEqv4qWwXTNHSksRbFS6dtMOf+ej5u9OUv4Yhu9a65B
         9Q8Eu19fANRk3rg+tpiNd7ZgJMAnKSjnytCs6voiPCKghT3OLJJ9Epx+iPw7sdgsiGDW
         znke84tP8otGKvvftjzjzmUMenStwd5IcwJseqTqjreJanzJvT9H4x7pCQ0ML0xVwz7x
         D/NA==
X-Forwarded-Encrypted: i=1; AL+hErEH30/uH2InnHjyMvj67ioHkQ/rf1CkNq/qJYisytEOKCTOSwJO20U78MHUchaXFrqs2IpDjQNPDlotzzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhpC6Ft3WlhvFFTQ+gjGY6oO3p6dBehW6XUooeK5jF3ue1sAsj
	oxrgEDB4M9zbVbOkrvgqNo+/BT9/McM7/I4Ojq2mjhDKTAr15d9X5GFW/Ku1bSpD7gD8E3CiXdk
	n2RkJyOlcKwM9CJN/XId2m9JS/lyTiEsVQah64tOabZ5mTkxNZFHcl6O+mg==
X-Gm-Gg: AZFdTZeckDU8bEPN3OecVjyjKiKugCJhkT3tUGOOTEUV67LTmX2o6ej5DC2N9FYz6aN
	sLU/lmmYgKlZz4csPmzRPokdIf2lCXE2HgjLMUw0EK1jspdjFyEdtre+UOWP3YPmk/MKIf6xGAn
	+HKgKXVynYUYUMYZWV0/1yDwsvDXWHeFkHQ7Tsu6CocxHPEtLnIvUUNH+CHzbdJ5hXPto1GXkXx
	SPb6boUNOS5ECZxi2KF7snNLjFHNJnI0eed5KRrTZGZOU4LpaV7UWglLxD+iv6X3TFnutQkFiRq
	amtdDFuNjUoYR3EvrfTfcPl6K4xgH5ziEhc/De8efFEylQG8tz+HThFukqcHgKTItKpwEvx98IV
	6i6lb1sIfkiBs9ODIhzYZdMTwTIg31EobjfsFQsUTm03Oax9LMpQetr/D3a4L+LdqsLS3aKQId7
	hpqY2OBnvcU0abjdXzkVuTgLWr89kIi94JQ0zq+qndAms7bjq8kRYiorQ=
X-Received: by 2002:a05:6402:c88e:10b0:6ba:1355:1b3c with SMTP id
 4fb4d7f45d1cf-6c201bbfc5emr999801a12.16.1797006815613; Fri, 11 Dec 2026
 08:33:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207140553.2585663-1-piyus@iiitd.ac.in> <axwdhPJntuGvJayM@infradead.org>
In-Reply-To: <axwdhPJntuGvJayM@infradead.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Fri, 11 Dec 2026 22:03:25 +0530
X-Gm-Features: Aa3M54rwKgaWB914usmv6bn6-e0iTHYE04BSMnRHZGf889VlzPWtfuutMvdcC-s
Message-ID: <CADq=QSwBKTM0u2Bqi31p+N6_JtUwL7xN_Hov7vDhjPPLSBnQpQ@mail.gmail.com>
Subject: Re: [PATCH] pnfs/blocklayout: reject a negative SCSI designator length
To: Christoph Hellwig <hch@infradead.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review!  Trond already has that change queued in his
linux-next branch:

9d7306dda0ce ("NFS: blocklayout: reject oversized SCSI designators")

It makes designator_len a u32 and checks it against
sizeof(b->scsi.designator) before xdr_inline_decode().  It fixes the
same bug, so please drop this patch.

Thanks,
Piyus

On Fri, Dec 11, 2026 at 9:27=E2=80=AFPM Christoph Hellwig <hch@infradead.or=
g> wrote:
>
> On Mon, Dec 07, 2026 at 07:35:53PM +0530, Piyus Kedia wrote:
> > nfs4_block_decode_volume() stores the designator length of a SCSI volum=
e
> > from a GETDEVICEINFO reply in the int b->scsi.designator_len and checks
> > it against the 256-byte designator array only after xdr_inline_decode()=
.
> > 0xfffffffd to 0xffffffff are negative there: converted to size_t they
> > make xdr_inline_decode() round up to zero words and return the current
> > position, "designator_len > 256" is false, and memcpy() is called with
> > that negative length.  A server that offers the SCSI layout type and
> > returns such a length makes the first read of a file give:
> >
> >   BUG: KASAN: out-of-bounds in bl_alloc_deviceid_node+0x50e/0xd90
> >   Read of size 18446744073709551613 at addr ffff888042b18014 by task po=
c/9486
> >    nfs4_block_decode_volume (fs/nfs/blocklayout/dev.c:224)
> >    bl_alloc_deviceid_node (fs/nfs/blocklayout/dev.c:616)
> >    nfs4_find_get_deviceid (fs/nfs/pnfs_dev.c:217)
> >    bl_alloc_lseg (fs/nfs/blocklayout/blocklayout.c:698)
> >    pnfs_layout_process (fs/nfs/pnfs.c:2632)
> >    nfs4_proc_layoutget (fs/nfs/nfs4proc.c:9834)
> >
> > With CONFIG_FORTIFY_SOURCE the memcpy() also warns of a field-spanning
> > write of that size.
> >
> > Check the length, negative values included, against the size of the
> > array before decoding the designator.
> >
> > This was found with syzkaller driven by an AI agent; the fix and this
> > changelog were drafted with Claude Code and reviewed and tested by us.
> >
> > Fixes: d9186c039765 ("nfs/blocklayout: add SCSI layout support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> > ---
> > Tested with KASAN on d70570cf8003 (dev.c identical in mainline
> > c3500c5ef648 and next-20261204) with a local NFSv4.1 server offering th=
e
> > SCSI layout: lengths 0xfffffffd..0xffffffff hit this in 15 of 15 runs
> > before, none of 22 after; the volume is now rejected with -EIO, and the
> > client returns the layout and reads the file through the MDS, as it doe=
s
> > for a valid length naming no local disk.  Reproducer available on reque=
st.
> >
> >  fs/nfs/blocklayout/dev.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> >
> > diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
> > index 00462e6affb1..2a3bf2bbca7d 100644
> > --- a/fs/nfs/blocklayout/dev.c
> > +++ b/fs/nfs/blocklayout/dev.c
> > @@ -216,11 +216,12 @@ nfs4_block_decode_volume(struct xdr_stream *xdr, =
struct pnfs_block_volume *b)
> >               b->scsi.code_set =3D be32_to_cpup(p++);
> >               b->scsi.designator_type =3D be32_to_cpup(p++);
> >               b->scsi.designator_len =3D be32_to_cpup(p++);
> > +             if (b->scsi.designator_len < 0 ||
>
> For this we should just change the type for the designator_len field
> to unsigned.
>
> > +                 b->scsi.designator_len > sizeof(b->scsi.designator))
>
> This looks good.
>
