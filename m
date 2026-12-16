Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797417211;
	b=PZ82MKxyBZxxbByqwRnO/eOgYP1hPJc15JONIOoU4QOEvySViuUwsr3KmwXGIHLCFtmm
	 U9UmMEWdWn4mcXt8MHpSdYt6JpcBTvLGfSDdx5siXLXhQPfJx/NT4m7R0Gmxv+q8WmCiG
	 Afi4FGO2Y1/SBM6qaQ8uPwck6FMqctW1iPsZq4nmehL76XUS6QrzIdDeOj9JvI7ejtNm3
	 4f+1jvZK++wWgJXPk+LeGCphbLQSI4Rjk80JkIe/7lsmXT98XC/XdE3DKiqsugdoa9pGF
	 NW++JKHmTPlBYcmhHbJTyoHGl2UibnaLJtSwDfCdEoOV5h0M2E2F20fFoP9Jp+N0QnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417211;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Znl3DzZ//URBCFvwqmI2qRzPdrhD0CAeyB8GoYJlhqw=;
	b=hfejnW0mhamLauMfiVd4Kp1UfwFO5yn7ZWjZ+moVW3BVp+f/6aPAXv4RCo/+omX77wqY
	 P2nTHc+chJFOKvN8vHOiiV/2d9oU5/fJgeSmBBWispMiRltqR+n856lu1aQzH2GLt4ZFI
	 Ya3dm+Un7S83pIOc5ZL25KCediz2sXkLfE38ys40sgBBTDLO5Zc5Ql9DAwE+qTDpUYhDj
	 qReKCJAtsZZQnwrtzWH3phWfAWQLbpNIRM5He0MZ4h5ZaiyVEOduJkVSKXWfdfp58C/Rp
	 UzS4aIpPmS7qi+Q8tx5BrJFqaolhvuIMVm9J5Fv7VaXhxtijP8/Y7tLq7Q+Se8sjGIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ma0Hz6dJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EDeFEqGP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3326606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3326606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ma0Hz6dJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EDeFEqGP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797417209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Znl3DzZ//URBCFvwqmI2qRzPdrhD0CAeyB8GoYJlhqw=;
	b=Ma0Hz6dJV5idUvxZRN7I0cb7xOh8GTwG7N7qzSNxzwduCjEslCF+AbtYIPYDUuiRo7vj7/
	foB5rJQr10LfD6Kfmvph61CHS5FhFCS4xDNG9JLpya56V+bfApEaifbjVcWyW3fPB9gfPh
	bvRIHy7zAHTZhRhrx7MrfqY7I1Zyxgc=
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-532-jXK7xjICMwG0iZVV-4eUbQ-1; Wed, 16 Dec 2026 10:33:28 +0000
X-MC-Unique: jXK7xjICMwG0iZVV-4eUbQ-1
X-Mimecast-MFC-AGG-ID: jXK7xjICMwG0iZVV-4eUbQ_1797417207
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f017abc82eso534262e0c.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:33:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797417207; cv=none;
        d=google.com; s=arc-20260327;
        b=eQOYPD5zRrWx2EnRMLlfDxyQwxgW29AOC3x/6Ybkjkb802v03TPrxcp9ltEctgDHXW
         MyclowWDKyKEeSiHWe3rUva5ZQ6jxsk4xgSxk5tGwznG33pMrwoZSOvdY1nBfnrRezxu
         3yNsUdOT2lX5fnBvFAGTdWp8wjD+qehAg6W/k3zRI1QYiZS72oXDb1kjMMOgrc4tTdVG
         HMo8gWix8wqHBxOKt+myjBhkxgvjfskc61G8zcqM5luDAll8pBdS/QQhnPKreUA3lVPX
         /t6IkOT43PVEpq3F3mO5i+bPahgrZ8igt9IN8mMCloQkRpB3DU7DGCcq0rAExaeAXc39
         JWsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Znl3DzZ//URBCFvwqmI2qRzPdrhD0CAeyB8GoYJlhqw=;
        fh=wXDigX85VpyPXErmyNMeQcWp+HdousOnKTj26OFUis8=;
        b=OHE8VuuB3nGpDCXJ2aDhsAdfkXWdmOdind3J+xA6du8q2idMy5E2qHt02banV8gqg7
         CM35E5sQjR7eJWNGq4PDRUXO5qRCqURDGiolR79yiQSbNiWZWTfvShzWRkKmEYV2EzLg
         cWANc+KC0ZWyLOVQV98h+nq12tbk1T3m3roJkBH68HoNIcethBX+WxkSaB2jTfEdjpMl
         PnCx8wcWopP/ivEsWBEO7mN+sfOI6F33DlxdqEk599BVDGOaItv0ta6xT7MpRm4SUr5h
         gXxeTMW/32QxDTkttoL+ebzVMglw/cdZc1qgpqi0KqTyLLNYSFko/bER2Q6OskE94Ptd
         VqTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797417207; x=1798022007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Znl3DzZ//URBCFvwqmI2qRzPdrhD0CAeyB8GoYJlhqw=;
        b=EDeFEqGPprJcvY1EyiRCGeeJ1FdEPcLSpVk4B8w/0XT2x4TFd5rZ7CKADGWrlSbWDG
         jJljnTRgz9+ntumtuBKlB5IiZ6iGujFP6SatCMTKNDiGHHjPtG+tIAE+AZe9yGrbG+Nb
         99jgLyWIXcftp1xV0bexeJ54+TV7yRaaFUQRX9/1zk99ccZL31vohcpO+M4r6GchI5ZK
         QuoBLDVCFK1kdY3f1586SXXOvGup2TqtIffPwxkeb5uooViW/+UQcuChNSTIIz7cSuh+
         KTED8+Jba6xUsBk9FslWDlQQIQMhTL+km73EKSWhZvMZKZNIFmAya6i/yyvTLPSQpTTR
         kl8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417207; x=1798022007;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Znl3DzZ//URBCFvwqmI2qRzPdrhD0CAeyB8GoYJlhqw=;
        b=Y9p+PVG4sYlsJvMJMPBOt+iTpcjVywnaT6u/l8Nra/8X/Hcv2O79s6Eh4WiZFcvZbC
         vELPz0iZxu/vKCt4AkBBEhyOTsCc3k90Rq8T8/+na2UEHFoSSXM0+yoWRXQYbM6QhEIg
         J5s4QyPcjqQZqkFmtu11qRibi+3rk1201wkq8qM0mc/cx75IWBhOIOYarQm6yvJvVzhL
         6ItCu7tajVW/18TbqKP0MgDmDRIItnpe0sOWHBjNZQREOa87/htj/za0e+LbmxVJrgJC
         ArKAlsk29pWG/4rxqhwdX8HQ6iH6FGi+FhLxS834S10NVC0Wf5d7Q2+LMYBiWAnTsTJT
         mhIA==
X-Forwarded-Encrypted: i=1; AL+hErFCp+OvGkXk2xa3t/coePsica8YG+OZYkVU5yRlxhQqCjBuJVGt1GVrXwVLhQ7gB01zrY3y8LS3zQipeeM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEipIncMjgzgM5MRMeA/nbhIYwZbAVpZO23NPDNouZS3vbFxIg2
	CjkiRpj6D3bp0GJAJlMiqPfkhBVyGs2oGeQSn87bZO6IRKKDbxjThbbaEgdCewg51FDAiQ7PIdh
	M5+/0pBcHDr6Pcs6YzLYRNdB/iNGLMYb0q8ju+vm4cxamBOGccUbick/Bzo00ZjILUrRMxbHmsg
	V4oeLyLomnACFjTLY7n/ATKuwmChyY1U644oTiVs9T
X-Gm-Gg: AZFdTZd0pRabKcGEmMjUjrkROFoD9LMF/XUckjGuOGK82sw6lPEvD/q2l6pxeNiKA7O
	0Cj9lQ8R//xUVDoRsnHXQ8LOoqus3m2rVNosOaXk0yFMQzmfkEe7Rq/8ImSfuymg45a++si+hca
	EwBfPFzaQcE2KIZFYwaS++e/xjHrxqxtFuuq3jyW+1/lPN3RL/Q3szFX6njaETmqLEQG/ODA==
X-Received: by 2002:a05:6102:3e94:b0:7cc:25bc:3b20 with SMTP id ada2fe7eead31-7dbd02f20bfmr1049981137.7.1797417207264;
        Wed, 16 Dec 2026 02:33:27 -0800 (PST)
X-Received: by 2002:a05:6102:3e94:b0:7cc:25bc:3b20 with SMTP id
 ada2fe7eead31-7dbd02f20bfmr1049979137.7.1797417206695; Wed, 16 Dec 2026
 02:33:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213184928.619969-1-ahajkova@redhat.com> <20261214092433.06a6cf0e@gandalf.local.home>
In-Reply-To: <20261214092433.06a6cf0e@gandalf.local.home>
From: Alexandra Petlanova Hajkova <ahajkova@redhat.com>
Date: Wed, 16 Dec 2026 11:33:15 +0100
X-Gm-Features: Aa3M54qe1cCFl_lmGqOi1T571-EdK_XX6XYhWfMQ8kgKM6NAH0_YxDvYgozT28Y
Message-ID: <CAJVr-EOudcBqjOiBg+QRoiJdMXp2HnwW=vNQUyZzqSue5rd+VQ@mail.gmail.com>
Subject: Re: [RFC PATCH] tools/tracing: Add ftrace-next GDB command
To: linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steven,

On Mon, Dec 14, 2026 at 3:24=E2=80=AFPM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Sun, 13 Dec 2026 19:49:20 +0100
> Alexandra H=C3=A1jkov=C3=A1 <ahajkova@redhat.com> wrote:
>
> > When debugging a userspace program in GDB, a failed system call shows
> > an error but leaves its kernel execution path out of view.
> >
> > Add ftrace-next, a GDB Python command that uses the function_graph
>
> Hmm "ftrace-next" is an unfortunate name as it is the same name as the
> branch we use for the ftrace "linux-next" tree. Well, it's
> "ftrace/for-next" but still very similar.
>
> The name of the command is not really an issue, but it shouldn't be the
> name of the director (more below).


I wasn't aware of the branch name when I started working on this command.
I have no problem changing both the directory and the command name. How
about ftrace-syscall?
>
>
> > tracer to record kernel execution for the selected thread during
> > GDB's next command. Report system call return values and call paths
> > with matching negative returns.
>
> Hmm, you normally run gdb as root?  This feature is only available for
> those with access to the tracefs file system, which is fo privileged user=
s.


 I don=E2=80=99t normally run GDB as root. The command=E2=80=99s help docum=
ents
remounting tracefs with the user=E2=80=99s UID so GDB can run as a normal
user. I realize this isn=E2=80=99t ideal either, since it grants that user
broad tracing access. Would you recommend a different approach to
permission setup?
>
>
> > I'm proposing an experimental GDB Python command called ftrace-next.
> > GDB does not accept scripts integrating external tools into its reposit=
ory,
> > so I'm looking for a suitable home within the tracing tools.
>
> Are you familiar with the C libraries libtracefs and friends?
>
>   https://www.trace-cmd.org/Documentation/libtracefs/
>
> We could add a feature for gdb there too. Does it have to be a python scr=
ipt?
>
> I would also be open for python hooks to libtracefs as well.


I haven=E2=80=99t used libtracefs before. I chose Python because it=E2=80=
=99s a
natural choice for custom GDB commands. The tracing part doesn=E2=80=99t ha=
ve
to be implemented in Python. I=E2=80=99d be happy to explore Python hooks t=
o
libtracefs and submit my command there.


> > +def trace_next(instance):
> > +    tracing_on =3D instance / "tracing_on"
> > +
> > +    try:
> > +        tracing_on.write_text("1\n")
> > +        gdb.execute("next")
> > +    finally:
> > +        tracing_on.write_text("0\n")
> > +
> > +    return (instance / "trace").read_text()
>
> Parsing the trace file is not recommended. We don't want to add an API to
> the output of the trace. It does change with updates.
>
> Also, "trace_pipe" is made for reading and consuming the data as the
> "trace" file is an iterator and it's also not reliable while the trace is=
 running.
>
> Regardless, you really want to read the raw data from one of the:
>
>   per_cpu/cpuX/trace_pipe_raw
>
> files. libtracefs helps (using libtraceevent) to parse the raw data. This
> is the most reliable ABI to the tracing data.
>
> If it has to be python, we should create a python equivalent to read this
> too.


Thank you for the explanation. I'm going to explore reading the raw
events through libtracefs and libtraceevent, using the Python bindings
to keep the GDB integration in Python.
>
>
> Interesting project none the less.
>
> Cheers,
>
> -- Steve


Thank you for your feedback,
Alexandra
