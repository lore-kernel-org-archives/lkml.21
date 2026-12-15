Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797306427;
	b=CC7TfFDSNtZom2u/7dIo/P/fW4U8P39PhOuaYl2wwRWxPEWWBmWGjOC0zqlotWfbWAz6
	 6Nl7TTyyq9FNsPmG7pic6vjH+At54FQ6W4t/2i3VL9GIeKwlTDEbCo+MxcPeycBL0Nc9L
	 VvRKJrJXebQUYb4MA1zduwLThwRTHueFX9lAY0C9ewGnROEYwn/zhHrKdy3naEmX/yM/Z
	 t9aAE4XOmXVL2lMsT7k60ya5/fLHkYV6Cexx8dzk/M+k2fKm4qgU5BvMxRDqtNJwFJmPb
	 VaLP6rG7J2uoMAaxw/LEnSKNTcZdqXKSHZe8bWjhx2Joai2q4PbULgWUjKbArGTCRvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
	b=2kmDZIBORqNt98XaMrs1y7fF/fg7fswjMjFqhU1/scHiXLYUyiU4u7LlY01qGcm7SJt5
	 fQy8KHMYtgKvz92EVbPHe1HSlsNwDjjXdEOYmMCIUnQAgftvV0kHxR3NUSv0Td4JyxNoe
	 EeFYVIqUzS5f0WeKKkseD6uVPxfVqnk7eGr/MJO7nEE1tOCIgw5sYJwlYlf3pOwh6bJ9A
	 dqViwW6vasgF7jByijAptb6DIHyWrjI8z0FsuIkhOE7y/kIMRWoSjiCtCFkRFO0UMspMk
	 hTi5xN38aJtOeOyJbSZSoYfG4FS2O44YXx8LMj1dmIDMibiECZgffAdhvivV2MxPTXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VOCtCWWu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEB9606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CEB9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VOCtCWWu
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55c7445cf85so152821cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:47:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797306425; cv=none;
        d=google.com; s=arc-20260327;
        b=GuDhfWw6WrYaI0gjWRLyvlPEtGQDCg5G9mbWy9EWFwPM5p/jIOzStuA1p1yWxsFCcR
         jW1A3cOI4rpEXCWLHBZDxiY+wBnBZC43sQWOLHtl92EwrGrX9cUUcNXBbusZ9+ACAB07
         xYnqhSoBEU6k/KWxs4FjY8ZcidY67fu58xa0Jv8xnOjTFAJhs/uFODg/f6j4HvOgXBe0
         LNnIsuSvUe6B+QKRWsw6+lA8BWlsRhR5nTS11mLh30GCHCBR+wpUNXdBX3XuPZVfVfQL
         i8I/GozTaFgUZV+NmorX51ZbTsujjoeBcUkWapFIPi9qPBidF9LBiw8dxc4JfTcb5t3X
         UA4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        fh=MozzO6z3WwaK2ywtPBibXwoJAr3zD7xrK6zfZNy7Qm8=;
        b=C82Ug4uRcl7bAkFdqN355Y1xlHeO+SlbiRGUzxI+HA9GOtoWO53G8UCX4UrHC7tuj/
         8TD4DuTnrz+ut0tme7X/7+6jQiFW3pfRG5H113DvSmE7xWpN37jljAiX3MVA1xrzUh6i
         pflbvWKTNQyvaSYE0dB+L2bV5N0YGdS6aF3IHWEyqEOKgt9X1CHOanb6ZeEhF+Ry0IkI
         P4f5ejd9YhcvUESeju5ru2JL5RQQu38rxhGnJKTLcm2H59g7rpkr0lVK0sBLTVjUs6OU
         wqBZGzU3hhhuKGXwf4DUCGUO+4Wvg3mVfb1O2AmIp3eJLpzSGyoFW/P+KbJh1GE6DLTZ
         R/XQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797306425; x=1797911225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        b=VOCtCWWurab2YZWiwhgvpI8I2BFuFqCp/hicqLn1DfTjdyfo7p77iH+nOHrKGA6aH5
         aUO+EYQZsX8C2MhDyu2Ya2S+pXzOHj2MdZ+1SxgjjpVhXnQf9NT+WJDzkmtSxGdGyxEp
         dd3liR8a9hndFBjTMGukg0xBWxwREecTbRiHdMUL4c7eFrOgtgYaknrWhTL7OM1uT+hO
         Tri/TBFzBfsAeghzT8o1bYt1dRXoVI7kv+ZzPXA6J0dkbkNk7UyHVMYaEgeLV1lMmwfa
         ce0GdLcFWCQpbRh0TNfKNZhDqhudCXi1bGvD/QdzZuXTT8rB5XE9KRS913cyGDERbYlj
         2fFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306425; x=1797911225;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        b=rdC6YTIStZoIk6+vTrHbutjZG2iEe5d5nMpZwMNZ0Q+i5W5frDhWoJv6bAcWcKPnpe
         jRaaWIKVaJOFV+oBtH5tg/NriMECQ+McyRT/rmZbZHEBWV3JR5Dgdi/0mT1hpOolvx7u
         YIPPBOMvmV6gtlbUfi3yfxibUV0hC7Mgf/BqXm9TubHWMHnZ4CS8yxBpKbVCHlpxv4ic
         MF02sRyca0+xACh/ns5xC/YHyADVSbVxlSHyY6RYRekhe2EpjBIlqiBp+O5PnQpWBPhl
         NA/5sHKC8fOcc8nPGj5/f3FlX0Bc9X8D53BSXLB7GSHVWADYrqTxFyQdMX8pcA7OcMU0
         kLeQ==
X-Forwarded-Encrypted: i=1; AL+hErFc+xUqZuRnzRoTtcmRwsxjXVtu7IkXyqp17/vKgQtEqkI4Chb8971hwsOUquGzvI1lMd0AgbaPKMZjJyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LONIj7ysYUAzNPFgvjSyfjpnEwFXEe0LEhw9ZP/kaRxgDXIZD
	jEI/OJ6H/j7o1JSOFp0QmLfACeIomf8fv3UEhYBgt92bJ3iEibAE4GdIWfYdiAeJScXYmamDKLi
	cH1CnJy17GZrpUr/qOp5AIkX3CYnP2GxWf8SUhbpE
X-Gm-Gg: AZFdTZdSg1+vqULuRp0fjnsblvCWKA41CL1dCtyk4T4LRlhSr3LH1M8zzl7hv0rvGNd
	HY5+XMWeoNBJMD66+Li2wcrns/lS6Jw83If4aAQEUTPPJNh4IP18qLN8abiCy1Tl073rvId8HvY
	awCcltXYQLXQlkn0NVIR9OQvxIR5iBbofPaIFFunaT+j+tuDBqNvNk0QV4bmnSTapS4yw6yAg+F
	40m8FcMmqwAeyvNgKpce20z+hrMM2pdTEjSwN71xnKUSYBhmZbbNFDcInC6/339b+xhvCdTPbV4
	f3RkqwQN2BSXxuIRiVDiT/IWeTN+wpGO64NPNAWImP0WgD+vEevREvGX6WO1/1F0a3VFfHgpdnq
	JNtOJW6w6BR97mBeWji0dQ8DpHciwHAJsaHmcb3fWUlo7yYiQd/sGq+q7S+25D0RPJd0tyJhd2S
	k03cyZCXEvIYSjmRt37cBpZlxzJ/Itsvt4/cjjh7faA8tlqw==
X-Received: by 2002:a05:622a:992:b0:55e:369e:5cdb with SMTP id
 d75a77b69052e-5602f3acd0cmr6019451cf.16.1797306424799; Mon, 14 Dec 2026
 19:47:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-5-souravpanda@google.com> <20261214162237-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261214162237-mutt-send-email-mst@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 19:46:53 -0800
X-Gm-Features: Aa3M54o1Vjxn-evnOxdHY9-W5Gwj5_1pSlgIQzXy-9cZA0eQEmOHwN3Tw9G5kEc
Message-ID: <CANruzcRZB-kmLP=VWMR4cakSXWB8imVquJAcX+OAaxB886PEJw@mail.gmail.com>
Subject: Re: [PATCH 4/7] virtio_pmem: add VIRTIO_PMEM_F_DISCARD
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:23=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Mon, Dec 14, 2026 at 03:04:45AM +0000, Sourav Panda wrote:
> > A virtio-pmem guest can ask the host to flush the region, but it cannot
> > tell the host that part of the region is no longer needed.  The host ha=
s
> > to preserve every page the guest ever touched for as long as the device
> > exists.
> >
> > Add a discard request, negotiated with a new feature bit
> > VIRTIO_PMEM_F_DISCARD.  The device advertises two config fields:
> > discard_granularity, the alignment in bytes that offsets and lengths
> > must respect, and max_discard_extents, the number of extents it accepts
> > per request.  A request carries a count followed by {offset, len}
> > extents relative to the start of the region.  The device validates ever=
y
> > extent before it releases anything and completes the request once all
> > of them are released, after which the guest reads zeroes from those
> > ranges.  The status word, so far only zero or non-zero, gets named
> > values so the device can tell an invalid request from an I/O error.
> >
> > The driver does not trust the advertised values.  A granularity that is
> > not a power of two or is smaller than PAGE_SIZE, or an extent count of
> > zero, turns the feature off, both when features are validated and when
> > the config is read again in probe.  A discard status the driver does no=
t
> > know is treated as -EIO.  Flush is unchanged and still turns any non-ze=
ro
> > status into -EIO.
> >
> > Discard requests go through virtio_pmem_submit() like flushes and are
> > serialized with them by flush_lock.  A call with more ranges than the
> > device accepts is split into several requests, so a failure part way
> > through leaves the earlier requests applied.
> >
> > The request is installed as the discard operation of the nd_region, so
> > device-dax can use it in a later patch without knowing about virtio.
> >
> > Signed-off-by: Sourav Panda <souravpanda@google.com>
> > ---
> >  drivers/nvdimm/nd_virtio.c       | 81 +++++++++++++++++++++++++++++++-
> >  drivers/nvdimm/virtio_pmem.c     | 31 ++++++++++++
> >  drivers/nvdimm/virtio_pmem.h     |  5 ++
> >  include/uapi/linux/virtio_pmem.h | 49 ++++++++++++++++++-
>
> Please note any changes to this file need to be
> accompanied by a virtio spec patch and sent to
> virtio TC mailing list.
>
> We do not want feature bit conflicts, they are way too painful.
>

Yep, my apologies. Thanks for the guidance. Here you go:

https://lore.kernel.org/all/20261215034222.3075178-1-souravpanda@google.com=
/

>
> >  4 files changed, 163 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
> > index b99679611f5c8..1b13d68f2ca0c 100644
> > --- a/drivers/nvdimm/nd_virtio.c
> > +++ b/drivers/nvdimm/nd_virtio.c
> > @@ -38,7 +38,7 @@ static bool virtio_pmem_req_done(struct virtio_pmem_r=
equest *req)
> >
> >  static void virtio_pmem_complete_err(struct virtio_pmem_request *req)
> >  {
> > -     req->resp.ret =3D cpu_to_le32(1);
> > +     req->resp.ret =3D cpu_to_le32(VIRTIO_PMEM_RESP_TYPE_EIO);
> >       virtio_pmem_signal_done(req);
> >  }
> >
> > @@ -128,7 +128,7 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
> >       while ((req_data =3D virtqueue_get_buf(vq, &len)) !=3D NULL) {
> >               virtio_pmem_clear_inflight(vpmem, req_data);
> >               virtio_pmem_wake_one_waiter(vpmem);
> > -             if (READ_ONCE(vpmem->broken))
> > +             if (READ_ONCE(vpmem->broken) || len < sizeof(req_data->re=
sp))
> >                       virtio_pmem_complete_err(req_data);
> >               else
> >                       virtio_pmem_signal_done(req_data);
> > @@ -138,6 +138,22 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
> >  }
> >  EXPORT_SYMBOL_GPL(virtio_pmem_host_ack);
> >
> > +/* Translate a VIRTIO_PMEM_RESP_TYPE_* wire status into an errno. */
> > +static int virtio_pmem_resp_to_errno(u32 ret)
> > +{
> > +     switch (ret) {
> > +     case VIRTIO_PMEM_RESP_TYPE_OK:
> > +             return 0;
> > +     case VIRTIO_PMEM_RESP_TYPE_EINVAL:
> > +             return -EINVAL;
> > +     case VIRTIO_PMEM_RESP_TYPE_ENOTSUP:
> > +             return -EOPNOTSUPP;
> > +     case VIRTIO_PMEM_RESP_TYPE_EIO:
> > +     default:
> > +             return -EIO;
> > +     }
> > +}
> > +
> >  /*
> >   * Submit one request buffer to the device and wait for the host to co=
mplete
> >   * it.  Takes ownership of @req_data and drops the caller's kref befor=
e
> > @@ -282,6 +298,67 @@ static int virtio_pmem_flush(struct nd_region *nd_=
region)
> >       return status ? -EIO : 0;
> >  }
> >
> > +struct virtio_pmem_discard_request {
> > +     struct virtio_pmem_request base;
> > +     struct virtio_pmem_discard_req dreq;
> > +};
> > +
> > +/* virtio_pmem_req_release() frees the allocation through &base */
> > +static_assert(offsetof(struct virtio_pmem_discard_request, base) =3D=
=3D 0);
> > +
> > +/**
> > + * virtio_pmem_discard - ask the host to release the backing of ranges
> > + * @nd_region: region created by virtio_pmem_probe()
> > + * @ranges: physical address ranges (inclusive end), validated by
> > + *          nvdimm_discard()
> > + * @nr: number of ranges
> > + *
> > + * Sends the ranges in requests of at most vpmem->max_discard_extents
> > + * extents.  The host releases all extents of a request, or none if it
> > + * rejects one, before completing it; the ranges then read back as zer=
oes.
> > + * A failure leaves the requests sent before it applied.
> > + *
> > + * Return: 0 on success, -ENOMEM, or the error reported by the host.
> > + */
> > +int virtio_pmem_discard(struct nd_region *nd_region, const struct rang=
e *ranges,
> > +                     unsigned int nr)
> > +{
> > +     struct virtio_device *vdev =3D nd_region->provider_data;
> > +     struct virtio_pmem *vpmem =3D vdev->priv;
> > +     struct virtio_pmem_discard_request *vreq;
> > +     unsigned int i, chunk;
> > +     u32 status;
> > +     int err;
> > +
> > +     for (; nr; ranges +=3D chunk, nr -=3D chunk) {
> > +             chunk =3D min(nr, vpmem->max_discard_extents);
> > +             vreq =3D kzalloc(struct_size(vreq, dreq.extents, chunk),
> > +                            GFP_NOIO);
> > +             if (!vreq)
> > +                     return -ENOMEM;
> > +
> > +             vreq->dreq.type =3D cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_DISC=
ARD);
> > +             vreq->dreq.count =3D cpu_to_le16(chunk);
> > +             for (i =3D 0; i < chunk; i++) {
> > +                     vreq->dreq.extents[i].offset =3D
> > +                             cpu_to_le64(ranges[i].start - vpmem->star=
t);
> > +                     vreq->dreq.extents[i].len =3D
> > +                             cpu_to_le64(range_len(&ranges[i]));
> > +             }
> > +
> > +             err =3D virtio_pmem_submit(vpmem, &vreq->base, &vreq->dre=
q,
> > +                                      struct_size(&vreq->dreq, extents=
,
> > +                                                  chunk), &status);
> > +             if (err)
> > +                     return err;
> > +             err =3D virtio_pmem_resp_to_errno(status);
> > +             if (err)
> > +                     return err;
> > +     }
> > +     return 0;
> > +}
> > +EXPORT_SYMBOL_GPL(virtio_pmem_discard);
> > +
> >  static void virtio_pmem_flush_work(struct work_struct *work)
> >  {
> >       struct virtio_pmem_flush_work *flush;
> > diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.=
c
> > index 3e06ff34c4afc..f654c4b0af283 100644
> > --- a/drivers/nvdimm/virtio_pmem.c
> > +++ b/drivers/nvdimm/virtio_pmem.c
> > @@ -45,9 +45,22 @@ static void virtio_pmem_del_vqs(struct virtio_pmem *=
vpmem)
> >       vpmem->req_vq =3D NULL;
> >  }
> >
> > +/* Read the discard parameters; false if the device advertises unusabl=
e ones */
> > +static bool virtio_pmem_discard_config(struct virtio_device *vdev,
> > +                                    u64 *granularity, u32 *max_extents=
)
> > +{
> > +     virtio_cread_le(vdev, struct virtio_pmem_config, discard_granular=
ity,
> > +                     granularity);
> > +     virtio_cread_le(vdev, struct virtio_pmem_config, max_discard_exte=
nts,
> > +                     max_extents);
> > +     return nvdimm_discard_granularity_valid(*granularity) && *max_ext=
ents;
> > +}
> > +
> >  static int virtio_pmem_validate(struct virtio_device *vdev)
> >  {
> >       struct virtio_shm_region shm_reg;
> > +     u64 granularity;
> > +     u32 max_extents;
> >
> >       if (virtio_has_feature(vdev, VIRTIO_PMEM_F_SHMEM_REGION) &&
> >               !virtio_get_shm_region(vdev, &shm_reg, (u8)VIRTIO_PMEM_SH=
MEM_REGION_ID)
> > @@ -56,6 +69,13 @@ static int virtio_pmem_validate(struct virtio_device=
 *vdev)
> >                               VIRTIO_PMEM_SHMEM_REGION_ID);
> >               __virtio_clear_bit(vdev, VIRTIO_PMEM_F_SHMEM_REGION);
> >       }
> > +     if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
> > +         (!vdev->config->get ||
> > +          !virtio_pmem_discard_config(vdev, &granularity, &max_extents=
))) {
> > +             dev_notice(&vdev->dev,
> > +                        "invalid discard config, disabling discard\n")=
;
> > +             __virtio_clear_bit(vdev, VIRTIO_PMEM_F_DISCARD);
> > +     }
> >       return 0;
> >  }
> >
> > @@ -66,6 +86,8 @@ static int virtio_pmem_probe(struct virtio_device *vd=
ev)
> >       struct virtio_pmem *vpmem;
> >       struct resource res;
> >       struct virtio_shm_region shm_reg;
> > +     u64 granularity;
> > +     u32 max_extents;
> >       int err =3D 0;
> >
> >       if (!vdev->config->get) {
> > @@ -133,6 +155,14 @@ static int virtio_pmem_probe(struct virtio_device =
*vdev)
> >       }
> >
> >       ndr_desc.flush =3D async_pmem_flush;
> > +     /* The config is read again here, so it is checked again */
> > +     if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
> > +         virtio_pmem_discard_config(vdev, &granularity, &max_extents))=
 {
> > +             vpmem->max_discard_extents =3D
> > +                     min_t(u32, max_extents, ND_DISCARD_MAX_RANGES);
> > +             ndr_desc.discard =3D virtio_pmem_discard;
> > +             ndr_desc.discard_granularity =3D granularity;
> > +     }
> >       ndr_desc.provider_data =3D vdev;
> >       set_bit(ND_REGION_PAGEMAP, &ndr_desc.flags);
> >       set_bit(ND_REGION_ASYNC, &ndr_desc.flags);
> > @@ -219,6 +249,7 @@ static int virtio_pmem_restore(struct virtio_device=
 *vdev)
> >
> >  static unsigned int features[] =3D {
> >       VIRTIO_PMEM_F_SHMEM_REGION,
> > +     VIRTIO_PMEM_F_DISCARD,
> >  };
> >
> >  static struct virtio_driver virtio_pmem_driver =3D {
> > diff --git a/drivers/nvdimm/virtio_pmem.h b/drivers/nvdimm/virtio_pmem.=
h
> > index 81082a4a215b3..82377a1ffe902 100644
> > --- a/drivers/nvdimm/virtio_pmem.h
> > +++ b/drivers/nvdimm/virtio_pmem.h
> > @@ -68,10 +68,15 @@ struct virtio_pmem {
> >       /* Memory region information */
> >       __u64 start;
> >       __u64 size;
> > +
> > +     /* Extents per discard request, set if VIRTIO_PMEM_F_DISCARD is u=
sed */
> > +     u32 max_discard_extents;
> >  };
> >
> >  void virtio_pmem_host_ack(struct virtqueue *vq);
> >  void virtio_pmem_mark_broken(struct virtio_pmem *vpmem);
> >  void virtio_pmem_drain(struct virtio_pmem *vpmem);
> >  int async_pmem_flush(struct nd_region *nd_region, struct bio *bio);
> > +int virtio_pmem_discard(struct nd_region *nd_region, const struct rang=
e *ranges,
> > +                     unsigned int nr);
> >  #endif
> > diff --git a/include/uapi/linux/virtio_pmem.h b/include/uapi/linux/virt=
io_pmem.h
> > index ede4f3564977d..2698f7a7410a2 100644
> > --- a/include/uapi/linux/virtio_pmem.h
> > +++ b/include/uapi/linux/virtio_pmem.h
> > @@ -17,6 +17,11 @@
> >  /* Feature bits */
> >  /* guest physical address range will be indicated as shared memory reg=
ion 0 */
> >  #define VIRTIO_PMEM_F_SHMEM_REGION 0
> > +/*
> > + * Device supports VIRTIO_PMEM_REQ_TYPE_DISCARD: the guest can ask the=
 host
> > + * to release the backing store of ranges of the pmem region.
> > + */
> > +#define VIRTIO_PMEM_F_DISCARD 1
> >
> >  /* shmid of the shared memory region corresponding to the pmem */
> >  #define VIRTIO_PMEM_SHMEM_REGION_ID 0
> > @@ -24,12 +29,29 @@
> >  struct virtio_pmem_config {
> >       __le64 start;
> >       __le64 size;
> > +     /*
> > +      * Valid when VIRTIO_PMEM_F_DISCARD is negotiated:
> > +      * @discard_granularity: power-of-2 byte alignment (>=3D PAGE_SIZ=
E) for
> > +      *   discard extent offsets and lengths.
> > +      * @max_discard_extents: maximum number of extents per discard re=
quest,
> > +      *   1..65535 (virtio_pmem_discard_req.count is 16 bits wide).
> > +      */
> > +     __le64 discard_granularity;
> > +     __le32 max_discard_extents;
> > +     __le32 reserved;
> >  };
> >
> >  #define VIRTIO_PMEM_REQ_TYPE_FLUSH      0
> > +#define VIRTIO_PMEM_REQ_TYPE_DISCARD    1
> > +
> > +/* Host return status (struct virtio_pmem_resp.ret) */
> > +#define VIRTIO_PMEM_RESP_TYPE_OK     0
> > +#define VIRTIO_PMEM_RESP_TYPE_EIO    1
> > +#define VIRTIO_PMEM_RESP_TYPE_EINVAL 2
> > +#define VIRTIO_PMEM_RESP_TYPE_ENOTSUP        3
> >
> >  struct virtio_pmem_resp {
> > -     /* Host return status corresponding to flush request */
> > +     /* Host return status corresponding to the request */
> >       __le32 ret;
> >  };
> >
> > @@ -38,4 +60,29 @@ struct virtio_pmem_req {
> >       __le32 type;
> >  };
> >
> > +struct virtio_pmem_discard_extent {
> > +     /* byte offset relative to the start of the pmem region */
> > +     __le64 offset;
> > +     /* number of bytes, non-zero */
> > +     __le64 len;
> > +};
> > +
> > +/*
> > + * VIRTIO_PMEM_REQ_TYPE_DISCARD request.  Offsets and lengths must be
> > + * multiples of virtio_pmem_config.discard_granularity, and @count mus=
t be
> > + * in 1..virtio_pmem_config.max_discard_extents.  The device validates=
 every
> > + * extent before releasing any backing store (e.g. fallocate(FALLOC_FL=
_PUNCH_HOLE)
> > + * on the host file) and only completes the request once all extents h=
ave
> > + * been released; subsequent guest reads of the ranges return zeroes.
> > + */
> > +struct virtio_pmem_discard_req {
> > +     /* VIRTIO_PMEM_REQ_TYPE_DISCARD */
> > +     __le32 type;
> > +     /* reserved, must be zero */
> > +     __le16 flags;
> > +     /* number of valid entries in @extents */
> > +     __le16 count;
> > +     struct virtio_pmem_discard_extent extents[];
> > +};
> > +
> >  #endif
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
