Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614660;
	b=ZcQyLUI9mbOaVPVKX7YCIOwAGoGALyklgVNnkJtkam9u1gBBIiyL/4cTyRXw+09LCepr
	 kFKuDCKKoFY7Cwzd1LZwaYH+JbYc3xL0062q3GGU6/BSutk2wefrv5YnMHKvlGe1a/ZAP
	 TzZxcC5k0Rt9Sf2iLv/pE5lNqRnO1m+x/aeZTXsYypFp1Akk99/sx6pUFtNM4pqZz2pRp
	 NZufg4QpNgjPyc1ArX/G3NmGqD0h3xKEWeQmD4Hm4obGtXukVBiUsknXUUSVkCoDYz7Qj
	 IbN809joPktGS6dpIcKCr2oz+Vn2u4JOfBoNGxnsGPCPh3kbGSpj/hnb0qHSohH18Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P79pDwBSxc39tJjhKS3BIVr9zOfmwCa9SgcDjDZzg3I=;
	b=ncrfW57kbHi0tS1iTAp/G3koGDhQBH05uetHYSt5ML5wXd9DLtDmpgWkChUe8PVXCkq7
	 DswHCy8tcrVxAZOR+5oua6X8oWUBoKUzanm3bmTIjBKh6cPNX2zjEHpFramp/fPa39lT4
	 QKxQF/jGZxVpEQ4POiFI6dvTTRkbkiyPNWJKOCekuzvuxjXZDsvX4ugq19Oe2wpOnJ1z5
	 pCApxh8ZtjjbO4QZTzJI2mOcSMubDdOIViKiYjzFG1RJSIBlsUWmmvhhTol9TaCjS5qDi
	 PzsOz6wOpXPV5tjdeX3wyKAcup1xH0CZcXR1TtuosYIVB4xuxjWtOysc/vpXUlhcVuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9M7GbeL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A737A606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A737A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9M7GbeL
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db35e7953so1849551d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614659; cv=none;
        d=google.com; s=arc-20260327;
        b=VhZR0FTdQCwtQLEbBwyPbNOVBtsE2UgdE8FxmGOGpUE2HBvLu/9f9K4htRRLHpPg2c
         KauUKYCF5zxfoXVC5dtoXGUtf3XqKuIB6ap587HcSC9lJ/IACMBDO/TR/wDNQp1HaYB1
         B7JyM9vC/fje81Vd5+QO4+z33+nEV99y47Y0+mbaU6sguxa9TkbybGba5mwdb9njxMHs
         G+zh2qe5AkFAM3gGqsdX1AVb28DMx26zMX0O+LbQkw/AIindJ/cT+76Xc9GeXBCDoz+V
         RPvUE9fPVmlWDdlZDn1xeKQXIwP1sqNagxL3/vFpvYC9gmViosEj89wY2bFHmBTqPYzu
         Qb3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P79pDwBSxc39tJjhKS3BIVr9zOfmwCa9SgcDjDZzg3I=;
        fh=AqgpBWEAwxhc8B0BAADsEQo6Qrk04e7Z7wXqikJ6YdA=;
        b=rT/GY4vAigE9S11wO7K8Hycosl3JTl6QrMA0wXlQd6ilHgTgLGrMxxhwq7uuTLEo24
         tx8X68GU9J7pIE7tXy8on2r+EML4cRdAlqwWYUUxj/z7ZSHdSvEyDkW5RiXCPxwkjUPR
         m6HiewAzqltd3/onOKkJ6wk+96uRJQt7IpwXWT+BGGFcU8shaj1OBe9S1OWHULYTFGw/
         BYQuSokZ6ucdpoUJdYM74EDB3mkIM631HTmNidAK4VYf98xdJP6sRztAa7rw7+kMDraz
         yjvYsKkEtDqyBpjL9T7pNBC97XBjHk6Icv2kvHlm6yrE0RiAoX4zZJK2bm9H8ICvrKK1
         B3SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614659; x=1798219459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P79pDwBSxc39tJjhKS3BIVr9zOfmwCa9SgcDjDZzg3I=;
        b=E9M7GbeL+L8x97q7HjIpLfLdrCSnnOAxomcLIstpKvpmmc0g18OVUvRvi6UF0IyTHL
         dNSiEpzvreyLrA/x+RLw8FWogCwM9dhcSRRh6DHAKuM7ao8VGpzVKxEsDC9MhSdRz9NV
         UO6qBNM42qAa71c60exm/d3VtzOILo70SkJMxn+zw/0wsIXhL+BD5wcYoJFcLVZpKc82
         C7xS8eMKAEor9NuVixeJkIQAM02qs7bUWYIhXK5K8O8yZBv5waW1T1Imlc4qm0I6eKTe
         s6OoqAbSScgWfXiYOd3A1aa/MHqj3MQ6E1wgwrcongfmIA0Z5/Xv4tGdrqq6xerv7HgW
         yfRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614659; x=1798219459;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P79pDwBSxc39tJjhKS3BIVr9zOfmwCa9SgcDjDZzg3I=;
        b=L9Etw94fO3VJ0jC58WF88gXL7T81Tn63GbGxUxPek9E7518B3p/lX9vOKb9jyCOZb0
         wX9VKbiyFgu1YC9t4DUArD8Ne1sKzere0b6xZeYp0o2haNFqPlGLI5RuFJ2Z/xUcwBbz
         M1ON6CMwuYQc1qapDrx03z09XoEYIyqr2pSQzq3/81x2xC+HLzi92YGPQjUT8ZTJAi0R
         xdNUtSQA2zTIy/EitMuUSjES2mWGsYL+x1XogON6pbS09ylf7MqXkFWlcfVTrVodhs3k
         XGDDBm7GC+8pDJZ8Ty5MCabZ8OvM6CyAf526kB8kUWeg91wP/fYIrJ3bXON0yWHK/XDG
         6uew==
X-Forwarded-Encrypted: i=1; AL+hErHt7MKGX4DkZyfjNi17g880Eo+RPYgYGGrHYy+EXHe+KheT2d+78elnVveXypmZ6UA8FGTVD7sD0fk3iB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFpRojgZh4K/3VeXWTjNNUitPy33UlegaVErWhawkG1pJbtcWX
	tQmwQMHUENRQuXlqOlKjnGG9hF88B1W1Kvf1+iqsDGvNuar/pbqg3FuS7UFcdTQ5WXdyotp8Gsz
	q511Epdoj4wj1/hcm4ix24Ll8Es/aBIk=
X-Gm-Gg: AZFdTZflA8ma1ye7VY6ypbY6isGH0fJ1iKNiAjyCadBfpSRVFeKlevjIL8MiXVqpI7z
	lbvncb75o3it6ulMOu+7jPvxUznWfioGzxIwKei1OrQaJQSKsnY2ajT2aaQ4eNRxL+Q7MH95C7k
	grirgRsRmnm3ZtoyPQD6cSafjCENkbv7vK1WP/gTS0dwe/bBXEU8aEUscns/6ff9E57K/uqBcxl
	3Qeem6BLx2RdaxGfJfj0oo+rz5y6i4TMo1MLH5X3Ii+otR14aiBFDnMB89up7gKwansznbqKjwK
	qzKPWwNCbyikeHPVZ/yLehB/6uI4jONJ6lcgm4X9nW4ymfnDYU57t+TWQV/HMOhlljIyOHAC2gS
	OvexlVQA2B353dbpuh2XWdO0vum1quxcxEF7yser6IPae271zQyeA6eNVMcCb5EQNXLKoETjNgk
	Cd9v9lh4qsAVGUs84=
X-Received: by 2002:a05:690e:439a:b0:680:4750:929 with SMTP id
 956f58d0204a3-680bd4b633cmr1310238d50.21.1797614658598; Fri, 18 Dec 2026
 09:24:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215164349.2472870-2-bestswngs@gmail.com> <undine-1797560430536061205-46bd5b361a9ee352@undined.local>
In-Reply-To: <undine-1797560430536061205-46bd5b361a9ee352@undined.local>
From: Weiming Shi <bestswngs@gmail.com>
Date: Fri, 18 Dec 2026 09:23:40 -0800
X-Gm-Features: Aa3M54pr92vyN2tJkCobATAaB3v4q4M9DO_T4fMHXYFE9NgVKpGcp2BtwIiAPMI
Message-ID: <CANgPUi3yHCxr5QM1A-=ktx+iTD-mFdHXJgay60RF6rTnOE=GHA@mail.gmail.com>
Subject: Re: [PATCH v6] ftrace: Finish removing subops after a hash update failure
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mark Rutland <mark.rutland@arm.com>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, co+bba0c6b49150bef3@bugs.sh, 
	Xiang Mei <xmei5@asu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:20=E2=80=AFPM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> Hi Weiming,
>
> Thanks for the patch. The overall approach looks good to me, and I have
> a couple of comments on the fprobe.c changes below.
>
> On Tue, 15 Dec 2026 08:43:50 -0800, Weiming Shi <bestswngs@gmail.com> wro=
te:
>
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c
> > @@ -279,6 +281,25 @@ static struct fgraph_ops fprobe_graph_ops =3D {
> >  static int nr_fgraph_fprobes;
> >  /* Is fprobe_graph_ops registered? */
> >  static bool fprobe_graph_registered;
> > +static void fprobe_graph_cleanup_workfn(struct work_struct *work)
>
> Nit: please add a blank line between fprobe_graph_registered and
> fprobe_graph_cleanup_workfn().
>
> > +{
> > +     unregister_ftrace_graph_finish(&fprobe_graph_ops);
> > +     ftrace_free_filter(&fprobe_graph_ops.ops);
> > [...]
> > +{
> > +     lockdep_assert_held(&fprobe_mutex);
> > +
> > +     while (work_busy(&fprobe_graph_cleanup_work)) {
>
> It seems better to avoid using work_busy() as a synchronization condition
> here. As documented in kernel/workqueue.c, work_busy() is only intended a=
s
> an advisory hint or for debugging, not for synchronization.
>
> Instead, you can track cleanup state explicitly under fprobe_mutex with
> a pending flag and sequence counter (for detecting another
> __fprobe_graph_unregister() call during waiting for flush_work()), for
> example:
>
> static bool fprobe_graph_cleanup_pending;
> static unsigned int fprobe_graph_cleanup_seq;
>
> /* May release and retake fprobe_mutex. */
> static void fprobe_graph_wait_cleanup(void)
> {
>         lockdep_assert_held(&fprobe_mutex);
>
>         while (fprobe_graph_cleanup_pending) {
>                 unsigned int seq =3D fprobe_graph_cleanup_seq;
>
>                 mutex_unlock(&fprobe_mutex);
>                 flush_work(&fprobe_graph_cleanup_work);
>                 mutex_lock(&fprobe_mutex);
>                 if (seq =3D=3D fprobe_graph_cleanup_seq)
>                         fprobe_graph_cleanup_pending =3D false;
>         }
> }
>
> static void __fprobe_graph_unregister(void)
> {
>         if (fprobe_graph_registered) {
>                 if (unregister_ftrace_graph_start(&fprobe_graph_ops)) {
>                         fprobe_graph_cleanup_seq++;
>                         fprobe_graph_cleanup_pending =3D true;
>                         queue_work(system_dfl_wq, &fprobe_graph_cleanup_w=
ork);
>                 }
>                 fprobe_graph_registered =3D false;
>         }
> }
>
> That keeps the fast path a simple flag check and avoids relying on
> work_busy().
>
> Thanks!
>
> --
> Masami Hiramatsu (Google) <mhiramat@kernel.org>
>

Hi Masami,

Thanks for the review.  v7 will be sent.

Thanks,
Weiming Shi
