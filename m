Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613111;
	b=m9LQPFVgIgs7Z6K7H/lKQuPLQZKoruJiRhWuW5Sx3EUmfYRz6SH3c4Gu/TPTmOJb/KAe
	 w/BYFfdwyJs14OapeOEF26ROtzUvHAZ3Xf58yiydgCWE3h01GdMSZf23h1O/Wxs9p5YmD
	 nsXRM18lAKwnFaHJKqoOo+dVplQewyYwRAIGptlgQ+H8YhR0uj/CILmoWzgbV8VFZ6qJH
	 hq9ARncOIZ1+Hnr2IlpcKiXW2ZY+Vboe1nAIQjKm44FScYVGd7X8iQWEEUJw32uwCR3I3
	 DNRTkewhPCJsBY9oK2sLmdWp9nAYf0V8MpITBFOxbAZjDVs72jB8FDOR2VhVFWRobiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Xitw6GO692N37F+C+lEcIH5jo/S3NNR1+hhnzeZFaeo=;
	b=rmiU3Q7leVJzzvFBY2UZuaPbDsIIS3nVtP07brafXNJD1ikTrtnbPKCzkaZ4lWVKgYrL
	 Bbzq2AbheWXPKI+JHol4XoLuF05D5FOzvqYGGJ7CKkMGL1IeVMvfUBpX2w/WECVJJit3i
	 8cbr8pE+cXYb4F8XbqUj1sHXBXr6GhGJvZj9lLICB1VnHn/AGduJ8ODB5M8svi3RCrnJJ
	 I+UukdS5XXJilgWZsD9yk/9Dg4Q96GoNVMlcBbTAE5PjluInuaH5IZ4xA0TlS1I9otIsl
	 rVzkdkqdTKkJOuFnyqwkBLA2bZeWClsQaCsF3KgHKWACUfQoWfr4SKZECr+WKYYmddQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TGyaIuzw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0033606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0033606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TGyaIuzw
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55df91cf1e0so32871cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:58:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613110; cv=none;
        d=google.com; s=arc-20260327;
        b=IPI7gM7Vxkk8CESu9tS2h/61hrrOwSX8qAlCgXbD6MScVjGdT/CbnYU9lVHfufBPm7
         7TeqXnSHhu6IswyeMAmJkaPlPAWJ4pFA8VM5A0JqO08LRnrajbfyoH8yXKQxb3rf2BTQ
         LacTFM34qLXuuX+FYfeNm1swMlMK+oQqYs+v4D2hJiWEK8Khq86r0LZjIv7nrlRBF+tB
         z3SjZ33v3o8giISquHuB6PAylt7oXYo8JDzFW5pSzVvx0sNJrv0e5YzncROQMGgQCH8e
         NWCkSyQRsxT0geGDPAgE8tVB0wZ2kqP7iY2OmdW54PRexy5QvrHuYpHMzN8xbZKhGe+b
         tcNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xitw6GO692N37F+C+lEcIH5jo/S3NNR1+hhnzeZFaeo=;
        fh=THiNpT2QhHmgvaD4iMfOxpjqzhkQV3hgJHoWskPeuf0=;
        b=CnJrFg4Kekdfi9JlCmqon6FbKUYLUrORvoxN/r0INrchYT84Q3lXFuunb2lk5RTulw
         tkynobNJYPdQ1UFEMzyn7DztjNNokgveux1z3xHzFjhuQSfHfoAxOWBVjsZg0HEqL+kY
         FCmPQAYO9vSzzs5wAr6qLkcKq0YIwPif4lPFNUjnBSurvGZu5jLanX0wwNjcY7Qe0DlM
         pc1c/nEnLoDosFTPK6xy4EiEKcJkylzjaT0/Sp3ffYIxMU7n3bGBjfAnFLPoT92DfCXu
         odvbpe7mS9Xghaaa2ZW/IKCelYLskQT76TlZMNJm+a8suflHuQ7ZBpi8qO4jOQUsGbZa
         8WjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613110; x=1798217910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xitw6GO692N37F+C+lEcIH5jo/S3NNR1+hhnzeZFaeo=;
        b=TGyaIuzwTx6rhv6NWAixaHlYAFXceQ7xEQj+rOtzHNHpgBPCNllZy/mJNopmTAt1ou
         EJWLEHmojNS/2gtzL/qRkepyJoWI557jhz6kUQMjXwOrAdnWpk26G05TAOFr8WTvwR5p
         G1XpGjAo8QUeVln9Ylp5zMUTnPkOBh3/PQ17BiRFxOSYrEFzpv6ktPK70gRPQP0GbY84
         Y/uzxAX0tnzybvE6sc8oAaJzasTNCaFRRzYPqKCqmehs/vTX1FrDZC13fTkVCfScDSO4
         2dEGNClnJ0zmVrAl9VcLAYoma6skbJ4EGiPQVUPAu6C2G0xWIhgdm2Scv5fyn+ezhz7q
         mCWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613110; x=1798217910;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xitw6GO692N37F+C+lEcIH5jo/S3NNR1+hhnzeZFaeo=;
        b=v5BsVxKUowdrPV7CGGtGL58AnjeuHkxBT7S8X8kztvfGgxkvaSnuYJG/J8kpxf3d4Z
         fd74S3yaN+1s6XLLiLZv1a2r4LLw64BE3MzDQpOob6yXawogZjamki73AAQwQK+tTco8
         nkqLx/B1VRSKZYCUNOGKFA8c9oSNI5eViFerm5F27iBSA1KFzFZwfBkXwRfbMGXB9xnk
         dVK7sz562DInD/2tRgaiL2muObi9487gtv27AT/YBTTLHtXT3WEgV+aHhGwD/le+Ilce
         vNoiipvBq89s7sJu49lQ6EbOH5VlS0wieO+fyGbeAOHeHfHtjNNfB0rqOVdcsWThot7Y
         JAEQ==
X-Forwarded-Encrypted: i=1; AL+hErG6d+Lpa9LeIskJnRpuusNtr590lfbv1HP/U6WA/ocXDOgRY6Fcv/7+qUb6uXIS5zjr6nu2HVo9rEFBn4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS7PsXoHREXmesBFpY4rUjr2YPnOnEf1vJYAzqEx0RBUQz2mYj
	ixeYeJngzpH/3ulukNJlBHRy1wwNX3MloWj+J/xNSrFCy300WumTrNaGm9AZFcX6nbzA101/DKm
	MthrSi0z/5YKnebk8/mSYIDkTXyLAsy941q8bnOVT
X-Gm-Gg: AZFdTZdhd6rKOyugVJMRbQjCTPMAkQ4NadGb/virpJ7Hehr9tQL+VZx1g3QGrNgzP3m
	W7qdm8ucUTbrt8kEq3CfqgYsiPxqNBjWckiN5lciPcxaHwp2UPxvXgi+WKlCcOm5KHsnIm2SQ/8
	HtWoehHrdJuYMzCRbi47SOFbgDJW4ZxZbKQ/tvWvsubWkWfKeYb9eX+V9lUbSnZvtHaGhGfjxu8
	1Mx+Cx8z1FIDStt2/eswq0xTx8VM1BavkHVTvg7aMEt9Jre7egvv8PnN87bgVUJVuORKM7yF6zT
	ZsQbXKU1Cr+srpG0d6HB2bjMuimkwGCa/X/jm0h7R4ad31NHredP6bt20vGJ5qTBVCU8VxbZA1e
	Ywgzzp3w0r5le5osgQytSGtl9IHl4bRTL9kydxm04Uefn/jUddqAOlc0C16eWg2xGu83DlPizFC
	SpWlN5ItblwPeax1iY
X-Received: by 2002:a05:622a:1e08:b0:560:217c:2a2b with SMTP id
 d75a77b69052e-560671f0e51mr621011cf.10.1797613109076; Fri, 18 Dec 2026
 08:58:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com> <20261217164853.3671152-3-surenb@google.com>
 <CAL41Mv4XJcW_f3YHu5TJ8-n_cHDJ0skYBE_XW5DioaSFoBdEkQ@mail.gmail.com>
In-Reply-To: <CAL41Mv4XJcW_f3YHu5TJ8-n_cHDJ0skYBE_XW5DioaSFoBdEkQ@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:58:17 -0800
X-Gm-Features: Aa3M54ruOTIatDf8vQfytffJMiSgKikfOrwkjganUY6qMsa-g8GHheCM66i3DM4
Message-ID: <CAJuCfpF2G3KnbmzYqAMMjvcL5fj0fVEzZkze0SNDmfS_hizmxg@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling
 is supported
To: Abhishek Bapat <abhishekbapat@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	dennis@kernel.org, souravpanda@google.com, tatashin@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:25=E2=80=AFPM Abhishek Bapat <abhishekbapat@googl=
e.com> wrote:
>
> On Thu, Dec 17, 2026 at 8:49=E2=80=AFAM Suren Baghdasaryan <surenb@google=
.com> wrote:
> >
> > need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
> > enabled, so every percpu chunk gets an obj_exts vector even when memory
> > allocation profiling cannot be used at runtime. This includes:
> > - when it was disabled with sysctl.vm.mem_profiling=3Dnever;
> > - when it is not enabled by default and was not requested on the kernel
> >   command line;
> > - when it was shut down due to an initialization failure.
> >
> > If kmem accounting is disabled as well, this vector is never used and
> > its memory is wasted.
> >
> > Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
> > instead of the compile-time check. The early parameter is parsed before
> > the first chunk is allocated with pcpu_alloc_chunk(), and support can't
> > be turned back on after boot, so profiling can never get enabled for a
> > chunk that was allocated without obj_exts. If support is shut down late=
r,
> > chunks allocated afterwards have no obj_exts, which percpu allocation
> > and free hooks already handle by checking chunk->obj_exts.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
> >  mm/percpu.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/mm/percpu.c b/mm/percpu.c
> > index 3a42265a79bf..60439d34040a 100644
> > --- a/mm/percpu.c
> > +++ b/mm/percpu.c
> > @@ -68,6 +68,7 @@
> >
> >  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> >
> > +#include <linux/alloc_tag.h>
> >  #include <linux/bitmap.h>
> >  #include <linux/cpumask.h>
> >  #include <linux/memblock.h>
> > @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk=
 *chunk)
> >  #ifdef NEED_PCPUOBJ_EXT
> >  static inline bool need_pcpuobj_ext(void)
> >  {
> > -       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> > +       if (!mem_alloc_profiling_permanently_disabled())
>
> My AI noticed a KCSAN race here which I think is worth mentioning:
>
> This introduces the first runtime caller of
> mem_alloc_profiling_permanently_disabled(), which creates a potential
> KCSAN data race on mem_profiling_support.
>
> Previously, the only two callers ran under __init:
> slab_obj_ext_has_codetag_init() in mm/slub.c directly, and __init
> new_kmalloc_cache() in mm/slab_common.c indirectly via
> need_kmalloc_no_objext(). Now pcpu_alloc_chunk() calls
> need_pcpuobj_ext() -> mem_alloc_profiling_permanently_disabled() at
> runtime under pcpu_alloc_mutex.
>
> Concurrently, a module load hitting reserve_module_tags() ->
> shutdown_mem_profiling() runs under module_mutex and writes
> mem_profiling_support =3D false. Because these two paths hold different
> locks and access mem_profiling_support with plain loads/stores, KCSAN
> can report a data race.
>
> Could we use READ_ONCE(mem_profiling_support) in
> mem_alloc_profiling_permanently_disabled() (and
> proc_mem_profiling_handler()) and WRITE_ONCE(mem_profiling_support,
> false) in shutdown_mem_profiling()? (Either in a small prep patch or
> folded here.)

Thanks for catching this!
Yes, adding READ_ONCE/WRITE_ONCE seems like a good solution for this
issue. Sashiko also flagged it. Will add them in the next rev.

>
> >                 return true;
> >         if (!mem_cgroup_kmem_disabled())
> >                 return true;
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
