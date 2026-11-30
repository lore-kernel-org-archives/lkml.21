Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075714;
	b=CGjaihnhcBR818BVI6elQWlYSpZ4Sd8WmPdzJh7PdbyRLRKbqK+D4NnFps85JXeupZFz
	 /B6FTS2BVb8zqUW+5BD3TGPzG0vh1B80OREOHoqGRfgLR585rsRLrrFkO73h5j0aL/lcg
	 1oY5z4h4Epb2X83RcmeWPzOdulzBcER8vPVm42MjwqZe7nO9K2ui904sIpz43RSwGtJJy
	 pWK1jr1QcfeE2a9GOoM+4N/s6VyrX0zLLJYJPb4WcaQNHVV+6DqEl2R8mW4tNMBBUcC5K
	 Xb3rYG2qyK37sGU6Xy0xc4n91dDEdDoQ/Al4v3Wdx5l5DrHc4JEQYdGgTq4zUFDSpLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
	b=lbYoi3lKwe9hsnVjmrntkqwPxLOSqkwF2oQxkG1Li1Mn5j1XLVr6mglTMvLd/9NB+2uF
	 0a94TR12X8iujMEDf1pwqo9vCz5msA9akKY4WkpqOFBouY4unD+XIjfAd0itDyid+CrTE
	 wwBaAuVq2sI5O+aFhWYOH546lKgqY3XMd3XX1kb4YLiSEQWhdyLvDtBHS46pi8ZBOyGR1
	 B75rVaUcrCdnAJBj40gkMrV1dJOWICCx9VmeZlyENUT0AXWh5wCnGOt+J1o34roXCee5J
	 FEvjq06o3m1VgrtuJSjQ6vl/K/YuJu16iF36Drt2HZmfz2+xmPO0g9vFjiwBOBFn+xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h1/qFG6b";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C84606A334
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C84606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1/qFG6b
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-70bf1671c21so6307148eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:55:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796075712; cv=none;
        d=google.com; s=arc-20260327;
        b=X5uhW3cwTmucAPLrNfUIgJLdb1tx7jHHCmGapMfasD0FkAgWWwU2O+hwaZHsxyJBlL
         2sysfsh+PyHYLAcMzNq+hEd48v5Icswh0tN2ftUGIXRlDsKlJcfi+sF1o4vG96d95NZo
         C9VcfeOQfDC/pR/1CYaj1lCFSmbZt4dvaB5Eo8Xss4CbefkRI5yY8zpjUXdDZf2QoiGD
         EMnX3ZznYK9w/o6e/wuTynqcEiaaGLIgXtbTSyqFNiR8nh+hOH1/BhTnLBq+iXCy7/NJ
         3S8xZJ4ZQRnnzzgnYc5UV02Mij8MsWEBTXIc31zM5Qptg4GW0njk374S7JIqFJ3bYl9c
         TJTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
        fh=YbTOWRZ0etyHjgBZ/XtpvV79hVTYp8a0BxX4Fh9UfQk=;
        b=C0pIA87DwoCOlV0WTurbXnQWTabKY7hy5JSyuhZv3AtD6xY4H8pITRa2r86DuevuOT
         Zm4rbB+KV5Ma9NWrZjttuzM2nu6H1iXDjODWMmXjSzVkG02UERNhHg1nC+Cqt/8dQhzN
         TYCiAaWi/tdvRgEPkubEX4kcAJ/95wf3MNv7VRlwGF1+g0eL717Bc0ZmDWMtliVi9ovp
         wd1rHCeNp8hipxc0smvcrHb1Pwz7WbesmswWySFQiuceU4x5Twdkob/g/Nah1wuVXKUr
         Iq0v2n+yCZWWguWUbGRKWNjhScmgMHYblR5nqsvgr9NBH6Y29ejY2cjOKQzr107oRb8Q
         +AxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075712; x=1796680512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
        b=h1/qFG6bhScv8eza5Hty4qjj6Nmn0GE8KhxxGPYj8P0r47b2q7HC+OWqHhX8yvr3jQ
         sQDShMM2qQfUVA2eLGZChpl4LG0ijJLnVYlaTBt/iFPq3vJwVqF6KRTpv1sZIuiAPRw5
         XWNm99mBaNp9oGZGicyZyPMLgveigAa3g6KdTy2N2AmWEK8Kdi7a6x2TMSh70us+t+Yu
         RAi4T8fW9Oln6659nODlkjA25S5+93hJI9lHdTlt9AInACxUmb5Vsin5ggrU3NDqe/IC
         xzI8KvTVFrHn/MGAU+lwrvYNdLxrHM5xXu9/Zu0xIxAK56zDABfvN3cQ2F4hO/DbRMsp
         xFsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075712; x=1796680512;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
        b=b2gzxF18NXdyqfnUsQlLgURU1U/KAo2Pfj/BDs1/gUbZyIhxxAzgSIkk7CdtjWy+qx
         CtW1lYq/3jBi3ROtG4q+rCmZR75C0aMnI96neGa6FNCIbryIcYRsy8U7Sxk68UtU+m33
         U71vqfOl7Rtgz3IQRLYM+Bj1ob+ADInkAXMxf0QiGYAWDsv0Gs/zJ+5mSz+yY/N9GMwY
         FgTkYuiR9qmL5TMLQ+jv3wfSR/gRzXAHIk7PfgihduPMgu8Gm3YcZEMH8ratjuf03pn4
         8de4OcG6Y+KJ2Ag7SUC1bt64pBv0tquBldab9Ypu+noouh2PwI9id5lWfKusq3/iTU01
         e7Jw==
X-Forwarded-Encrypted: i=1; AL+hErFxTz0MISKB3FGnAuZKX4v6r6bJ541HV+PLdrmagN13PsKboXdHp4xIAFvZPJjEy2vFz5JYjy6yUlXk+K8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OvUapTtlAdYXK7gub4upzSQk7U57w5hHTvkx58/q4/KyE1O0M
	gy6RM6sAwtO7JUqrUPpYOt+WVaRF7UD0LvAJXVJdTbCb5iB0DFYSaKDrnzf3lNlT4/gQeF1Aari
	CPiyNdc8q823u5MI16pWIDGTmVsi178M=
X-Gm-Gg: AZFdTZcWOyByhIJ1M/bM6iI2NzTjooNrM/taCAe/DOv559L9XbUgaJcocG6LmiucFyY
	yjQL5LgymXaEjhpBAk6N+9IIygcLpyy/jeAfFv2hsiAPxVp3s84USoy1HwiSqY5v+XiXvHf2vcJ
	TtfC1AVqekXSjTy7wvvizfnA5aIMg+bJ5/3XKyh+WkhUJGhyQIZBOWzXnDy8F9/gPeZR5d4E/fL
	PM3+CuPy2YWMyqUcQersmT+X6NOfLeWbahsqLGB8+xMJXpt4MpUOmufKghecdB2WN89dzF8d8uy
	s/szwEHnAQ4/GCL6yKfdeUJqv/wqxRrsvMCu3ge5WNz1XouLQkrqB0zdYo+43ZzioI+ZUQ8Tb1v
	Hm7lNlSDV5BExLfr+R0xK0PtAtSRooLTyGwZSBSsRCDrNaXd3E2W7bBXDZG7UgWCcwNXJWV2P65
	cJ5TzRxAPzScl8Q8pGwopkGf6GJx7ZNflg5GybwXCKCy2RBzmQtoOy
X-Received: by 2002:a05:6820:1c81:b0:71a:df0d:ea2b with SMTP id
 006d021491bc7-71b395fe3b0mr28792152eaf.83.1796075712562; Mon, 30 Nov 2026
 13:55:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116154852.7765-1-obabitemitope765@gmail.com> <20261130160839.7a07359f@gandalf.local.home>
In-Reply-To: <20261130160839.7a07359f@gandalf.local.home>
From: Temitope Obabi <obabitemitope765@gmail.com>
Date: Mon, 30 Nov 2026 23:55:00 +0200
X-Gm-Features: Aa3M54qSMzklHdh-B8G6lx6S3fx3Ur73b7FTfY2wqkNwzY9cJIy0xRRrTJXzqXI
Message-ID: <CALUk5xaJbyEup2WU00NhK+JNLUOUaDCrymdo_z_75QFha+vNeQ@mail.gmail.com>
Subject: Re: [PATCH] cachefiles: Remove unused cachefiles_prep_read tracepoint
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, dhowells@redhat.com, 
	brauner@kernel.org, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steve,

Yes. Commit c990057233d1 removed the call to
trace_cachefiles_prep_read() from the read path, and git grep shows
nothing else calls it now. That is why I used that commit in the Fixes
tag.

Thank you for the review.

Best regards,
Temitope

On Mon, Nov 30, 2026 at 11:08=E2=80=AFPM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 16 Nov 2026 17:48:52 +0200
> Temitope obabi <obabitemitope765@gmail.com> wrote:
>
> > Nothing calls trace_cachefiles_prep_read(), so the tracepoint is
> > unused. Remove it, along with the cachefiles_prepare_read_trace enum
> > and its name table, and the entry in the BPF raw tracepoint null-args
> > table, which exist only for this tracepoint.
> >
> > Fixes: c990057233d1 ("cachefiles: Don't rely on backing fs storage map =
for most use cases")
>
> So the above commit removed the use cases of this code?
>
> If it's not used then it should be removed.
>
> Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
>
> -- Steve
>
>
> > Signed-off-by: Temitope obabi <obabitemitope765@gmail.com>
> > ---
> >  include/trace/events/cachefiles.h | 64 -------------------------------
> >  kernel/bpf/btf.c                  |  1 -
> >  2 files changed, 65 deletions(-)
> >
> > diff --git a/include/trace/events/cachefiles.h b/include/trace/events/c=
achefiles.h
> > index a19233e8ae78..8380a4156c4e 100644
> > --- a/include/trace/events/cachefiles.h
> > +++ b/include/trace/events/cachefiles.h
> > @@ -72,17 +72,6 @@ enum cachefiles_trunc_trace {
> >       cachefiles_trunc_zap,
> >  };
> >
> > -enum cachefiles_prepare_read_trace {
> > -     cachefiles_trace_read_after_eof,
> > -     cachefiles_trace_read_found_hole,
> > -     cachefiles_trace_read_found_part,
> > -     cachefiles_trace_read_have_data,
> > -     cachefiles_trace_read_no_data,
> > -     cachefiles_trace_read_no_file,
> > -     cachefiles_trace_read_seek_error,
> > -     cachefiles_trace_read_seek_nxio,
> > -};
> > -
> >  enum cachefiles_error_trace {
> >       cachefiles_trace_alignment_error,
> >       cachefiles_trace_create_nospace,
> > @@ -163,16 +152,6 @@ enum cachefiles_error_trace {
> >       EM(cachefiles_trunc_shrink,             "SHRINK")               \
> >       E_(cachefiles_trunc_zap,                "ZAP   ")
> >
> > -#define cachefiles_prepare_read_traces                                =
       \
> > -     EM(cachefiles_trace_read_after_eof,     "after-eof ")           \
> > -     EM(cachefiles_trace_read_found_hole,    "found-hole")           \
> > -     EM(cachefiles_trace_read_found_part,    "found-part")           \
> > -     EM(cachefiles_trace_read_have_data,     "have-data ")           \
> > -     EM(cachefiles_trace_read_no_data,       "no-data   ")           \
> > -     EM(cachefiles_trace_read_no_file,       "no-file   ")           \
> > -     EM(cachefiles_trace_read_seek_error,    "seek-error")           \
> > -     E_(cachefiles_trace_read_seek_nxio,     "seek-enxio")
> > -
> >  #define cachefiles_error_traces                                       =
       \
> >       EM(cachefiles_trace_alignment_error,    "align")                \
> >       EM(cachefiles_trace_create_nospace,     "create-nospace")       \
> > @@ -210,7 +189,6 @@ cachefiles_obj_kill_traces;
> >  cachefiles_obj_ref_traces;
> >  cachefiles_coherency_traces;
> >  cachefiles_trunc_traces;
> > -cachefiles_prepare_read_traces;
> >  cachefiles_error_traces;
> >
> >  /*
> > @@ -468,48 +446,6 @@ TRACE_EVENT(cachefiles_vol_coherency,
> >                     __entry->ino)
> >           );
> >
> > -TRACE_EVENT(cachefiles_prep_read,
> > -         TP_PROTO(struct cachefiles_object *obj,
> > -                  uoff_t start,
> > -                  size_t len,
> > -                  unsigned short flags,
> > -                  enum netfs_io_source source,
> > -                  enum cachefiles_prepare_read_trace why,
> > -                  ino_t cache_inode, ino_t netfs_inode),
> > -
> > -         TP_ARGS(obj, start, len, flags, source, why, cache_inode, net=
fs_inode),
> > -
> > -         TP_STRUCT__entry(
> > -                 __field(unsigned int,               obj)
> > -                 __field(unsigned short,             flags)
> > -                 __field(enum netfs_io_source,       source)
> > -                 __field(enum cachefiles_prepare_read_trace, why)
> > -                 __field(size_t,                     len)
> > -                 __field(uoff_t,                     start)
> > -                 __field(unsigned int,               netfs_inode)
> > -                 __field(unsigned int,               cache_inode)
> > -                          ),
> > -
> > -         TP_fast_assign(
> > -                 __entry->obj        =3D obj ? obj->debug_id : 0;
> > -                 __entry->flags      =3D flags;
> > -                 __entry->source     =3D source;
> > -                 __entry->why        =3D why;
> > -                 __entry->len        =3D len;
> > -                 __entry->start      =3D start;
> > -                 __entry->netfs_inode =3D netfs_inode;
> > -                 __entry->cache_inode =3D cache_inode;
> > -                        ),
> > -
> > -         TP_printk("o=3D%08x %s %s f=3D%02x s=3D%llx %zx ni=3D%x B=3D%=
x",
> > -                   __entry->obj,
> > -                   __print_symbolic(__entry->source, netfs_sreq_source=
s),
> > -                   __print_symbolic(__entry->why, cachefiles_prepare_r=
ead_traces),
> > -                   __entry->flags,
> > -                   __entry->start, __entry->len,
> > -                   __entry->netfs_inode, __entry->cache_inode)
> > -         );
> > -
> >  TRACE_EVENT(cachefiles_read,
> >           TP_PROTO(struct cachefiles_object *obj,
> >                    struct inode *backer,
> > diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> > index 538129ed2418..c6403edf97a4 100644
> > --- a/kernel/bpf/btf.c
> > +++ b/kernel/bpf/btf.c
> > @@ -7264,7 +7264,6 @@ static const struct bpf_raw_tp_null_args raw_tp_n=
ull_args[] =3D {
> >       { "cachefiles_lookup", 0x1 | 0x200 },
> >       { "cachefiles_unlink", 0x1 },
> >       { "cachefiles_rename", 0x1 },
> > -     { "cachefiles_prep_read", 0x1 },
> >       { "cachefiles_mark_active", 0x1 },
> >       { "cachefiles_mark_failed", 0x1 },
> >       { "cachefiles_mark_inactive", 0x1 },
>
