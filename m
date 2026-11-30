Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047914;
	b=X9H2Bh/USyo3zqGdXXPNDaOeQ0xOt6yHjnTfKq/Fqm3Ygz8vrToiZX0nY1PkuU60efus
	 LxAQU3gw4mqV2kOTCnp4zsgfsmPJetD3XfBiOOpvlzmTkBiN1wxn9OMCMdMrev6x9z7sp
	 j0sxYXrIefwsbID9We/QJeNT1dDs+I5MbY/vkvqhstTAucq5XECUkYLAwNGF6BY+WJ5GX
	 f777nHhgLp+HOS7mf0Ko44eF3Brf8/WWt5hNlYZCYFmqDjZFKKmosb1ckl2I4zh7GWxfv
	 xCr7w6lz1JkOlpEUOstc13vx7XG44IjcvYltmTHf5tCwKbLzplCL7o3IDqW6LN2Hq5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=txE+KIvmET6jDw64FZUG+RAJHxRmmjZPVt+E+jZ+KrI=;
	b=gtzE3JoavqWfc/ZbrzuAsm7dtVE1N6KmOsnFC5ehyqmTbnz2yCCmgridIjR1vKEPEtVj
	 Vzb30v1qTcaBMMvcRlf1FASGFznMXCUtSf2/nclBzl/OI/6c0VR1X+HSr2CBYRrqsFf/b
	 EZfZQLBANxfW3VBq2qbsTTi8wo48oOo4FZvyRuTmHHGnEgjJZfCvw6tyOzk3dbDhm3Ew4
	 cg3IcSn7+lwLtZCUfDUvN+h7Jma8rFcUe+MPiJTpI+q94pKqG/o3uBRglLibcIQf3WhTe
	 8lOOHLEpY/wSuGOI7rxO/+1vAFCfQAA78aYX+rTxPIt/ZUZFjvpjtcoLm82/453x+Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q22cvMFC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C07606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C07606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q22cvMFC
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67da62357acso13580994d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:11:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796047913; cv=none;
        d=google.com; s=arc-20260327;
        b=OAo/uuI191HVj1JEaeg+qxcsGY7YK7TvYDVjR0u/tdaXXXe7p0r0VEg61Cp60bsdwv
         qEzc1N2+AMveF78/AJDFOD/3vMKxsAcKCLWNHY3CVBUpa1+wNBi48hhKWbx03nM1liD0
         Dd8lBbdYIMWDIwX2moLjQuALT5UGaYpgw2iEnNseFDWaZp6WEXjG6MahYSHfDFFW737r
         RNy6/LemEJ+nLng+O7ElJbikm5RbMdjCVdjhgNp87aGpYBm6AkDf2MbUjbzuO1YfJiYq
         wqT6UPk1kMZbzJjzHjx8LDW8on+cyDt62Sn6Z9WoMmtqVtqBO5Hinn8PElB0MHZQJv5Q
         jqFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=txE+KIvmET6jDw64FZUG+RAJHxRmmjZPVt+E+jZ+KrI=;
        fh=Q1gBNMuN8BEDEV/+s0lL/psEAs/FYYQDWuLVjjDZTd4=;
        b=akrsDLBsMuSP7Zwd2xLns1M/ahpR3eFgrz+pI5XEpucCLss8ycJcXSh5tq8H6My3IW
         ziiioDSyYe0QvK083b5gU1BK9XE3ffzd/DPvl3vFBGc9esVE1UkwiaELKH6M8t0CtI7p
         BXjOueMaf5FyTYv6MKJ1hRqgulZrs6X7IynQfOJwxJTzok5rtGHTbVYeVhvjT+jOw4c+
         Iive9mGHoLdbcEBAQjFgo+SKc6yN7NJpC+yBmjPTARK61aU9rsYFK3RiSkKsgfLDwcx7
         m2f4fnqingwytYQNl/aM6K8KZzkvLWoXUTFqsWXY2hGZLWvcbHlKR2ZxM69rYBVnyx6a
         aE7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047913; x=1796652713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=txE+KIvmET6jDw64FZUG+RAJHxRmmjZPVt+E+jZ+KrI=;
        b=q22cvMFCskX6cwoSpyP0syP8hBhsyqYhQyydj+f99SyX58Ez7UCIz1EqOa168R6U8e
         +SZhUGnqqF108tk8S/7wO3hfKhp4O690peywt6TQGi3ItrDZo9YMolGWTZ0N8XPAEQcX
         D1yOjNfIuE0+mbs59hiy7meVrvwdciBZUCObrjLP0G6/LMg/cwbJqNCbFx87oLiH8WOj
         DOw+bE1FNG9kg2t30qfUxWdJbbPYVVOSkoVa39LA04uoMnkzVMMFqJwlnZn1yG2r7eFG
         IXIXS39vVeCI1SDWkYjOdTWECSkLFCeqwqdbVYRruPH/RH+2IULFdFLloaujyfjqjGdB
         NFSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047913; x=1796652713;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=txE+KIvmET6jDw64FZUG+RAJHxRmmjZPVt+E+jZ+KrI=;
        b=hRwAXdJf9NdIlgDI9a3B3A+POYT5fFAOBr5vWN0mesWY524RBBH4R1whDOBF2QmC9V
         Boq5kvXfOcWEDTnOeDOUsw5l0H7J/phgH9oM9NxhQO09nYLRA3rqUWsoSZK0c1hlp2Wd
         bJlXM1QvuyJjvorx6NbNKAL3gQ4dzulTUqrfu+vTMHgByAwcGfWlzBoyEI8bkCSbit3y
         mskzM6vUE6tooXxxVxudaziHWmYSwnUcJse0WvRHiSeumvhoIm6ZoF2lvq8Yn7uFs/K2
         u/LcJ00tqsftrGOkK3Ce6gv4CeGwKMIFOSiMZQf0cfnwrqTXnJVmwoIgKC60Yc/I3csK
         TJeQ==
X-Forwarded-Encrypted: i=1; AL+hErFWzrdnxmvLRpvmKuUlXO3LVjyQF8iZQFsY7vNkgumt/DWQh4Nu+tuHEFFkMkRDdowDHA9XMTxcUdBQank=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9NSrYUDwSr2lv5+Q5A+60GZjJ7vB7XEgi3gPILZd0iJnycbvD
	LJSVrrZaI5HsHNeTz9EjjlY2yBnE8SixxC24dzCmf4ekNlTLjmd0l5WKbHPvWAgfF+lO51cvt7d
	goB18ieeACpljZT7vKx36tZ8+49CBXkPXzcY1
X-Gm-Gg: AZFdTZeYPPsPpiVcF5cYZihL7auuPQ5AjH7D2LkF/6HmiQM0/PGK0M15kHZ5Sga/sdn
	FegRBAdA3lLFLJuhujOPP++seLYAi4d1BMbaKquhrbW9SJhoPRWAHJ4DwV5/xgqS0dH9fH4jbVF
	ZY4uN1/w+UAWM+UerbtfAlzAsJN73CCDA/OvACLoppSTNPORuT/JCU/2hTMwwsDcXdV5FfBY63G
	b5tze9cAVbLmnRaa+51Qh5WkKbkUO9aKMXQkxilPkteNqVrzwConUYZg2AnbiGg5c2dCN0YLhAL
	xuKNsKOdkV8be3pPMoLRJ58vRfDbosPsLCwWTkt8kqtGb0hS4fihrswvy5+7cyKV3XHeNnG/IiG
	OWXxjcWMPgwvOkkD090tihttqcTf74YyHe7jVPw==
X-Received: by 2002:a05:690e:191a:b0:67d:eac4:6562 with SMTP id
 956f58d0204a3-67df44fed1emr16101382d50.97.1796047912967; Mon, 30 Nov 2026
 06:11:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129075921.2897492-1-kero.io.frog@gmail.com> <2026112903-diffusion-babied-69aa@gregkh>
In-Reply-To: <2026112903-diffusion-babied-69aa@gregkh>
From: IO KeRo <kero.io.frog@gmail.com>
Date: Mon, 30 Nov 2026 23:11:41 +0900
X-Gm-Features: Aa3M54ohm7Yc9KtxNQPBvaqT9TmQWbzvbKpBc-1d042tAOuu09G-P8W_-cD-8Rw
Message-ID: <CAM05N7KXrGfUYR+qWVz2Fr3oJEXBkBAkJ2piArCaKAMMq5pDKg@mail.gmail.com>
Subject: Re: [PATCH] staging: axis-fifo: flush the whole packet on RX read errors
To: Greg KH <gregkh@linuxfoundation.org>
Cc: ovidiu.panait.oss@gmail.com, linux-staging@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 10:52=E2=80=AFPM Greg KH <gregkh@linuxfoundation.or=
g> wrote:
>
> On Sun, Nov 29, 2026 at 04:59:21PM +0900, Akito Nakano wrote:
> > axis_fifo_read() flushes the remaining packet data from the RX FIFO
> > on errors so that stale data does not remain for the next packet.
> > The number of words to flush is computed as
> > bytes_available / sizeof(u32), which rounds down.
> >
> > The RLR register reports the packet length in bytes. Packets whose
> > length is not a multiple of 4 are valid for this IP, for example
> > when TKEEP, the AXI4-Stream signal that marks the valid bytes of a
> > beat, covers only part of the last beat. For such a packet, the
> > driver reports "received a packet that isn't word-aligned" and
> > flushes the FIFO, but the rounded-down word count leaves the last
> > partial word in the FIFO. That leftover word is then returned as the
> > first word of the next packet.
> >
> > This was observed on Zynq-7000 with AXI4-Stream FIFO v4.3. When a
> > source whose last beat has TKEEP=3D0001 sends 29 bytes, RLR is 29 and
> > RDFO is 8. After the failed read, sending the same packet again
> > gives RDFO=3D9 instead of 8, and the first word read is the leftover
> > one.
> >
> > Round the word count up so that the error path flushes the entire
> > packet.
> >
> > Fixes: 82a051e2553b ("staging: axis-fifo: flush RX FIFO on read errors"=
)
> > Signed-off-by: Akito Nakano <kero.io.frog@gmail.com>
> > ---
> >  drivers/staging/axis-fifo/axis-fifo.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/staging/axis-fifo/axis-fifo.c b/drivers/staging/ax=
is-fifo/axis-fifo.c
> > index 233d2b153934..96653e4afa3d 100644
> > --- a/drivers/staging/axis-fifo/axis-fifo.c
> > +++ b/drivers/staging/axis-fifo/axis-fifo.c
> > @@ -145,7 +145,7 @@ static ssize_t axis_fifo_read(struct file *f, char =
__user *buf,
> >       }
> >
> >       bytes_available =3D ioread32(fifo->base_addr + XLLF_RLR_OFFSET);
> > -     words_available =3D bytes_available / sizeof(u32);
> > +     words_available =3D DIV_ROUND_UP(bytes_available, sizeof(u32));
> >
> >       if (bytes_available > len) {
> >               ret =3D -EINVAL;
> > --
> > 2.43.0
> >
>
> If you have this hardware, any objection to moving this out of staging
> and maintaining it in drivers/misc/ as a real driver?  I don't think
> anything is "left" to be done with it now, so I think it can be moved
> out unless someone else has any issues?
>
> thanks,
>
> greg k-h

Hi Greg,

Thanks for looking at it.

I have no objection to moving it out of staging.
I have the hardware (Zynq-7000 with AXI4-Stream FIFO v4.3).

So far I have only tested the RX FIFO read path, but I can
help test related changes if that helps.

This was my first kernel contribution, so I don't think I'm
in a position to take on the role of maintainer myself. But I'm
happy to help with testing where I can.

Thanks,
Akito Nakano
