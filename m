Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029190;
	b=gqFVyic1NwTbvKC5wdsWTtMci3iPUx0QXWnxezAaXlr7HlsMROt4Ecli1ozls0h5OQ/C
	 zp0o2JUe4d5zLDHMmG1Tyv9v2Dy89U4jtyt9PM6N0NBWGda1brshtoE2ysIrrMCs737EA
	 Y3Jgxa47I1e0YwqooKWvYo/uHDkIkkIGJiT9vgh8VYEkvrSYfsrmYReW17s6Ni73LRVVo
	 gueJwDVC9P/Xi0C+RlLtn1OWBpkB9j4lH40nIJq6OBAGMpC7MycMNB51EpfQSkzdo8mw1
	 k8jSe7kWW+tKpbs1QuEztCsMGINM0CiF+OeNcMNomiqOw7A9x4yqxJbvbJqVWfwWegA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
	b=xVEfiU/cZRpoQuiB8Zc7P4VdgpcnJRAKzqsVCI7s+lLcz6IlKLxf35gHLZWEtJO0cqTo
	 tjHpRkykzJfhVjZGoKtr7bcQyiRvGhl5Gi3OvkkHE5Vpbxdbk4lNqO9bTdmPmRVzPvIQE
	 qXT1Pq2ZiUC8IvkS/dSnAq0aeFXRJHRdjB3kC+yoZEEE8KJUMpCrKUXDFUn0VmA4lQ0o4
	 JVzvdRnti5dU7awOrBIp3w6qosg6I5lgtKUcrZ4FjVsTQKtkdWRfSjmllIdVyxsZVTvSf
	 HCjqBnvwPk67YW4fmjII/QycupO9pyyVDEZpuZG+bUR2Twff3Rd9tmjR9QG8UF98YyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9W1BSFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2FB606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD2FB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9W1BSFk
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1162327f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:46:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797029188; cv=none;
        d=google.com; s=arc-20260327;
        b=AD2E8GASBrU5062sE5odMDKW/kzxhOZ3LnDxzI6T7hdQjOTJw1PtPLOScPfj97u/uc
         n6FwmHotrMmdOQSZAqS5S5mqSR6NnGr5p1K598YnXErD5aewfNmX/sXbbHXiZO2eBoh5
         tO+mTfkR9OswGFAF8oSiDZOiGG8ZV3D8x/fxwOYx7i9VUdh5WgvalA1GYNQmeuWuoQFW
         FgnnPit8dTVR+g6VO1oPQHOgsxdaBFlacmRvGfrvcWH/QO3HP0FBNVoUToYezlXA5W5h
         Agn7NsZbbvkyPFVt1nCpCsgU2Lo96rMMo8+GuTu04bwWJfk6QY1TVCTlyN2VJQFpUru/
         60Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
        fh=Eaur+10NoC7qq5UYElGT5uFdIBzXRUmmngBLRNJ6XRE=;
        b=Yv8GRHYgzAFocRrkZM2C9gwJWVHI+g9v5Rh4HmZ2T3EXYT8klXoABGIFcLjEg5WjL2
         I2M0OrtDTg8u+Rlx71zGPNgZ6XOZyBcSd4Kwcu3cGS4rkdH718Sj/ufNd2dMs5vlRlzo
         VF7C13Pa/FXu5QhBwIJj9o32Pf1ivv1XvwOKsqGA7NXb0aZrYFg7LV8FwQrzSGeHg7bg
         CVyNEszynmD08IaqChnPBGAx58aTkkEVbwTmZ3YMirgwcCf35ssP6usK//gOQ5gc3rwO
         BL4/3Cmv7gVvBUUxvBCL9YrvNsgyO9Lsot6uC/n+a3VrHV/GMkqn6Q0x0jKbUnPhegWE
         8kWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029188; x=1797633988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
        b=g9W1BSFk0n8JXC2tBkZryC5ZuVrQxRnUD4HMw8SaQwz11uLmjDkp5sXyJKLazBMKHM
         8q8zzrpAKpvj2fVEoKZXWHaXQM/7lqvtSNkkhQjvk/sxbIwCKQQkrrTAVcDJOz5CgUpK
         ywB8frIsQ4Nuw0HdtcUMEKdxWNNVRJuRnFFN+49kHD0d+GmQQaicMo9nLd42r+3Z6yIJ
         Q/AekLl8rvSaxr+kUO/DkW6/SMDS3kw0Z1+jOy66s3YX5CVFIaIhUVuVjDlDhWq/tFnf
         AcuibTJi7fpHysKoZUEk/yLa7YOx0Je0tO138v5APFNpFzKu1UWI05dtJ9YvyCQqZW1U
         J4cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029188; x=1797633988;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
        b=Dhu2n0Yf60yg+ToU78FefCwpWcCHO0sCSPquKh//u74Pcw0ExLkLW3l8pnHffpIXIA
         4Qpixaw0yajaOmP8up9oQq3+FT79DUJbIbrK+ApnVpaj0BtGWTot3TSdzEQDur4FPjR8
         rRG2L+AtJdYRzYkrR2IZdUFHcMsmVlAVAv261mQiv0P2CEhLOLu3T42QjaQ6qrgyPj5B
         XOj9/59nhFLG9FqTdmRbh2QRlGMIRZWkDDrAcnQpXiSAZGg7k+Wtne5TFu7rx6aj93pS
         2ERJZFAf9njUG7UJsDLIa6utAddihhYj6eOnGoNP6lBATvGtwR1C8If3ejLRvO9VpgBi
         4raw==
X-Forwarded-Encrypted: i=1; AL+hErH7OKTGYCqRzBYoYTJZfRL48hPZlVKBg33NTPbsiJt5fttUUXqk8KhH0OAa//9vbOcW/rjxrilyjkDHaBk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aglPNY8EyyTZYL0nSdn83I/OsrxIMvEPbmHr0cY++pd4AycLV
	574mdFCMrapc9YZwR9Ct1u5WlKZnjd0X0SCkqNp/wKih+WaPupH+YUVQS1KB6KWkUWxmeVO1JRW
	ksF2JQNc7vPINVWNEyq1I5o4ZGnuHlAk=
X-Gm-Gg: AZFdTZf+XbOzmPPACnaDvi13CRXMcaX4GDe6z6te/dxCDYp9p1v1OeFXihMLfO4qVeL
	DsvDJCDJ4jRqLVEyRhwwtpDD2YX+Yp5anO0/1qIRVJKl3n5v3PdJIwPNWfSUeAo836rAMCZaesi
	4m4ap56URlf9yRjFSSekXk97C6Zsb97gViVYp67w1opJFodKJmZrWJHjv+W7vhpHg4uAw9C9oVp
	mRVSiVxOEu9IVF21FMl15cLhuYceQf7wtuuT8q6fizUI9/wu9ox+10YoBX3fV6eCa5s/jqJpwTj
	wQs9tllQ4aVqPKTJRheT7zmZ4d+EI/Awd6TWKTcrn/cYnRvF8vcd5NsFIscQvBgoUjOI6YxXmsR
	R66zuc2QYTkinAQypsygG/hqv5GkrBHKTdHAovqYe4V0OsnL2L9r+Eqw6Pf4Yj7c9XniqsjW4MZ
	NJpqRP1EHDw7QRJ9WkDQTH2PnXIGsnXWvfFohsV9M=
X-Received: by 2002:a05:600c:310d:b0:4a1:cfa7:e968 with SMTP id
 5b1f17b1804b1-4bc27a2f2dfmr88383315e9.21.1797029187916; Fri, 11 Dec 2026
 14:46:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210203257.11814-1-ihor.solodrai@linux.dev> <20261210203257.11814-3-ihor.solodrai@linux.dev>
In-Reply-To: <20261210203257.11814-3-ihor.solodrai@linux.dev>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 14:46:16 -0800
X-Gm-Features: Aa3M54oxQzGv_JX-B7hKg25AjtlQI2g-9Q9fFAcw0-ennU-IiOA75z8eRANmXCY
Message-ID: <CAEf4Bzbe=y4Xow6z7ZwA5FOiBr2Le1q8fYgQCuD+wfbiOkUUUA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 2/6] sched_ext: Prefer ___v2 kfunc names in compat.bpf.h
To: Ihor Solodrai <ihor.solodrai@linux.dev>, Tejun Heo <tj@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Alan Maguire <alan.maguire@oracle.com>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:33=E2=80=AFPM Ihor Solodrai <ihor.solodrai@linux=
.dev> wrote:
>
> compat.bpf.h declares scx_bpf_dsq_insert___v2___compat and similar
> names. libbpf drops the last ___ suffix of a declaration and looks up
> the rest exactly. So these names resolve the kernel's ___v2 kfuncs.
>
> The next patch makes libbpf drop the last suffix of kernel function
> names too and select a variant by prototype. Then the ___v2___compat
> names resolve nothing, and the wrappers silently fall back to the
> ___v1 kfuncs. For example, scx_bpf_dsq_move_to_local() drops
> enq_flags.
>
> Try the ___v2 names first. libbpf with that patch resolves them by
> prototype. Older libbpf leaves them unresolved, because the
> unsuffixed kfunc has a different prototype. It still resolves the
> ___v2___compat names that follow.
>
> Signed-off-by: Ihor Solodrai <ihor.solodrai@linux.dev>
> ---
>  tools/sched_ext/include/scx/compat.bpf.h | 48 +++++++++++++++++-------
>  1 file changed, 34 insertions(+), 14 deletions(-)
>
> diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/i=
nclude/scx/compat.bpf.h
> index 254882bd8ce6..fcbf7908defd 100644
> --- a/tools/sched_ext/include/scx/compat.bpf.h
> +++ b/tools/sched_ext/include/scx/compat.bpf.h
> @@ -29,8 +29,10 @@ struct cgroup *scx_bpf_task_cgroup___new(struct task_s=
truct *p) __ksym __weak;
>   * scx_bpf_dispatch_from_dsq() and friends were added during v6.12 by
>   * 4c30f5ce4f7a ("sched_ext: Implement scx_bpf_dispatch[_vtime]_from_dsq=
()").
>   *
> - * v7.1: scx_bpf_dsq_move_to_local___v2() to add @enq_flags.
> + * v7.1: scx_bpf_dsq_move_to_local___v2() to add @enq_flags. Older libbp=
f can
> + * resolve it only through the extra ___compat suffix.
>   */
> +bool scx_bpf_dsq_move_to_local___v2(u64 dsq_id, u64 enq_flags) __ksym __=
weak;
>  bool scx_bpf_dsq_move_to_local___v2___compat(u64 dsq_id, u64 enq_flags) =
__ksym __weak;
>  bool scx_bpf_dsq_move_to_local___v1(u64 dsq_id) __ksym __weak;
>  void scx_bpf_dsq_move_set_slice___new(struct bpf_iter_scx_dsq *it__iter,=
 u64 slice) __ksym __weak;
> @@ -45,11 +47,13 @@ bool scx_bpf_dispatch_from_dsq___old(struct bpf_iter_=
scx_dsq *it__iter, struct t
>  bool scx_bpf_dispatch_vtime_from_dsq___old(struct bpf_iter_scx_dsq *it__=
iter, struct task_struct *p, u64 dsq_id, u64 enq_flags) __ksym __weak;
>
>  #define scx_bpf_dsq_move_to_local(dsq_id, enq_flags)                    =
       \
> -       (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v2___compat) ?      =
       \
> -        scx_bpf_dsq_move_to_local___v2___compat((dsq_id), (enq_flags)) :=
       \
> -        (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v1) ?              =
       \
> -         scx_bpf_dsq_move_to_local___v1((dsq_id)) :                     =
       \
> -         scx_bpf_consume___old((dsq_id))))
> +       (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v2) ?               =
       \
> +        scx_bpf_dsq_move_to_local___v2((dsq_id), (enq_flags)) :         =
       \
> +        (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v2___compat) ?     =
       \
> +         scx_bpf_dsq_move_to_local___v2___compat((dsq_id), (enq_flags)) =
:      \
> +         (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v1) ?             =
       \
> +          scx_bpf_dsq_move_to_local___v1((dsq_id)) :                    =
       \
> +          scx_bpf_consume___old((dsq_id)))))
>
>  #define scx_bpf_dsq_move_set_slice(it__iter, slice)                     =
       \
>         (bpf_ksym_exists(scx_bpf_dsq_move_set_slice___new) ?             =
       \
> @@ -430,12 +434,13 @@ scx_bpf_dsq_insert_vtime(struct task_struct *p, u64=
 dsq_id, u64 slice, u64 vtime
>  /*
>   * v6.19: scx_bpf_dsq_insert() now returns bool instead of void. Move
>   * scx_bpf_dsq_insert() decl to common.bpf.h and drop compat helper afte=
r v6.22.
> - * The extra ___compat suffix is to work around libbpf not ignoring __SU=
FFIX on
> - * kernel side. The entire suffix can be dropped later.
> + * Older libbpf can resolve scx_bpf_dsq_insert___v2() only through the e=
xtra
> + * ___compat suffix.
>   *
>   * v6.13: scx_bpf_dsq_insert() renaming is also handled here. See the bl=
ock on
>   * dispatch renaming above for more details.
>   */
> +bool scx_bpf_dsq_insert___v2(struct task_struct *p, u64 dsq_id, u64 slic=
e, u64 enq_flags) __ksym __weak;
>  bool scx_bpf_dsq_insert___v2___compat(struct task_struct *p, u64 dsq_id,=
 u64 slice, u64 enq_flags) __ksym __weak;
>  void scx_bpf_dsq_insert___v1(struct task_struct *p, u64 dsq_id, u64 slic=
e, u64 enq_flags) __ksym __weak;
>  void scx_bpf_dispatch___compat(struct task_struct *p, u64 dsq_id, u64 sl=
ice, u64 enq_flags) __ksym __weak;
> @@ -443,7 +448,9 @@ void scx_bpf_dispatch___compat(struct task_struct *p,=
 u64 dsq_id, u64 slice, u64
>  static inline bool
>  scx_bpf_dsq_insert(struct task_struct *p, u64 dsq_id, u64 slice, u64 enq=
_flags)
>  {
> -       if (bpf_ksym_exists(scx_bpf_dsq_insert___v2___compat)) {
> +       if (bpf_ksym_exists(scx_bpf_dsq_insert___v2)) {
> +               return scx_bpf_dsq_insert___v2(p, dsq_id, slice, enq_flag=
s);
> +       } else if (bpf_ksym_exists(scx_bpf_dsq_insert___v2___compat)) {
>                 return scx_bpf_dsq_insert___v2___compat(p, dsq_id, slice,=
 enq_flags);
>         } else if (bpf_ksym_exists(scx_bpf_dsq_insert___v1)) {
>                 scx_bpf_dsq_insert___v1(p, dsq_id, slice, enq_flags);
> @@ -506,23 +513,32 @@ static inline bool __COMPAT_has_dsq_reenq_task(void=
)
>
>  /*
>   * v6.19: The new void variant can be called from anywhere while the old=
er v1
> - * variant can only be called from ops.cpu_release(). The double ___ pre=
fixes on
> - * the v2 variant need to be removed once libbpf is updated to ignore __=
_ prefix
> - * on kernel side. Drop the wrapper and move the decl to common.bpf.h af=
ter
> - * v6.22.
> + * variant can only be called from ops.cpu_release(). Older libbpf can r=
esolve
> + * the v2 variant only through the extra ___compat suffix. Drop the wrap=
per and
> + * move the decl to common.bpf.h after v6.22.
>   */
>  u32 scx_bpf_reenqueue_local___v1(void) __ksym __weak;
> +void scx_bpf_reenqueue_local___v2(void) __ksym __weak;
>  void scx_bpf_reenqueue_local___v2___compat(void) __ksym __weak;
>
>  static inline bool __COMPAT_scx_bpf_reenqueue_local_from_anywhere(void)
>  {
> -       return bpf_ksym_exists(scx_bpf_reenqueue_local___v2___compat);
> +       bool v2 =3D bpf_ksym_exists(scx_bpf_reenqueue_local___v2);
> +
> +       /*
> +        * Without the barrier, clang folds || into a bitwise OR of the t=
wo ksym
> +        * addresses, which the verifier rejects.
> +        */
> +       barrier_var(v2);
> +       return v2 || bpf_ksym_exists(scx_bpf_reenqueue_local___v2___compa=
t);
>  }
>
>  static inline void scx_bpf_reenqueue_local(void)
>  {
>         if (__COMPAT_has_generic_reenq())
>                 scx_bpf_dsq_reenq___compat(SCX_DSQ_LOCAL, 0);
> +       else if (bpf_ksym_exists(scx_bpf_reenqueue_local___v2))
> +               scx_bpf_reenqueue_local___v2();
>         else if (__COMPAT_scx_bpf_reenqueue_local_from_anywhere())
>                 scx_bpf_reenqueue_local___v2___compat();
>         else
> @@ -541,6 +557,10 @@ static inline int scx_bpf_reenqueue_local_from_anywh=
ere(void)
>                 scx_bpf_dsq_reenq___compat(SCX_DSQ_LOCAL, 0);
>                 return 0;
>         }
> +       if (bpf_ksym_exists(scx_bpf_reenqueue_local___v2)) {
> +               scx_bpf_reenqueue_local___v2();
> +               return 0;
> +       }
>         if (__COMPAT_scx_bpf_reenqueue_local_from_anywhere()) {
>                 scx_bpf_reenqueue_local___v2___compat();
>                 return 0;
> --
> 2.56.0
>

Tejun, are you ok with these changes (and them going through bpf-next)? ack=
?
