Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297435;
	b=fehwU7qjFklP0eIwqX2qzjXxMeL5MjV8+QXSTwJSmhaCvTbM0/cV3D/Bftx6sdW2Hc/S
	 wsNIa+C2W6vq0zm4x+F8sjEDmn7B744IZBVaTa7tZCmjjZdSygOydzkCecw11WMfnXLeS
	 Q6GcgVI8Up8n1h/ucrg/cm6kpKVIyyYXfkCIIi58xmB+sG2raSIC+P06bPLaHxTPqSYQq
	 TOnYhJFvNi8sR/YbVNHIa7PkCV0jD5u3jj/4cxXUnvqE/23WPvugmu8R+GcEy4oEhnUvp
	 A7mfzwbchqYl5i6lSHfJS6JQLeXXc/2MRJ0HJlAOtkwMBo7gNeRFubiu3PAvuMThvtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
	b=dqtpjQ1PJ47QzA4uCG0YGLu6qlBKuA9pBHGblhOWOReW8tUHVsGQSWB2+IfRmxHKGcqE
	 NLUFT9MwJL6pZU/LlSDnYN0p7C8YHIMem5uHhYXsFN9aG0EfV4ECHp8YPb0Mg9pprGFkK
	 +XY7E0Wrkn/53PnM2z/fSwBt9MnRKRWfJsQfPiRS/IzxkkdvSV1rgKUs/I/rkhU6QB9wE
	 lTBT4i0bGdntumPeMuMjKry5BQZe5DPMqXOy3yYk+28fwJ9VTddy7kzrltHt5krUpqyYf
	 QNvlC7zqIXsgq6JrAP534XglAbdZLGCxGo/GEuJnb1lJRbR/FG9ZyvcnSWA0CtlFxug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=b3q0G6gn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F4D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=b3q0G6gn
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe71bso193324a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297433; cv=none;
        d=google.com; s=arc-20260327;
        b=L9/zO7XBoSlT6Xuh88L5/u4B+X5Cyz1qulDVpyToQEa1sWXLajQSZXD7ifi1Sw4eGc
         PiU3ObybSuqyvYAf9Ef7rwVoIe9Dp/Hot9eWkICdM0RS87niySFpIzwbZ9TVE83oRdSk
         TvpKwrwAlpBBxNB+NA1kJcbpyeLSzkhOMBF0F/QwIEygJrmU48Cs/9EqeJ/laZ2iB45r
         wzgm9o67k8aUn86NKJTQJ4o05f2VFwrdhBdyDsRlqdT3sSJvvbotor8wi7yJ4j+gOQK5
         ZBfiE1ildAYG4HdVWblWL/XMS4LhpkqOJ9FfiYPxaEEoGgoJ+Y3lX3F9n2tAay68u61n
         X5yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
        fh=cesfJZHWOAAYUEKJS8NjWs8u5pk6+NaUqlotL9pDURs=;
        b=i7+pPMXR4iYQMEyudZ0trmWfd2q85Nwxr7Wzq6eZ5cFwd4ATepvnJcZfvs6vqx2cbr
         Y4bNUMB2DQhV2e4nN13QYxktATH/vqQOCeB4RLIPfw87FkyorMYJrhsJ7BLd7Hpr5kS4
         BqH0ceLpqSEdfaCx5qHEMQq0RGx+3OP2bhj15nMrBWMjkJn5isVBnnsaBtisQHAe8jS+
         84NYyCsxq2/2/HQQ6LID2nUTI1lXKCFHY0OEUSdHEkysKP7uXnb1CmBVDT0yAfqQhpv4
         CdK9ychgasCGwuOEceWjt83KMvjmPKgOpe+EnVPdx6CrxKtqitbxlOqWMTD9HR39Lvzh
         29Vg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797297433; x=1797902233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
        b=b3q0G6gnfxGBKdDLS4ky5INGm3eRgjqYjXRzxVxys9R9hv/pIhno5sYWxz5Ej3ZBTF
         nSrU41ctg93QXRIc9Jme11NqfAjvXc3BIDoSs0pmPCAKhEOXVNZpA5R1fW2RS9nmcErQ
         DpnUqhaHjFLobeBZBw0+PPD0/iW9FnXG0sjRRRY3dx0wudGasxmj0rCH9eYnha7mLrMZ
         ISHdLrzhLE2aGnXtfFOd+1zGGCZ3NMzkL2KgIhNeoSG+6iRW4ljpAMKRA16vNxsbwYZ1
         hcUxtVaiOLmxQiGFbzubGh7GnbSqvJ3kqBx8pk1nKcOv1OCz7padKV4HHKGXjR8je19y
         c7xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297433; x=1797902233;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
        b=kF628iBapw2Um5IRIuVYwnkx0omEndQ81QPSD/AwdvfFaCYZQtRf+PfKSnAUtECphj
         vCddxWijO7+UeyzPjASVecXZ9+HnFp1ug7wH0ytvrM22qqb/fdzYiN+pPbQ5CScWJk3d
         aKi+o6lRt4lr1OKtkxnnOS3CmYwk2E8E4eRZou+HqpCRxUo4BJA8wRCTdZ4GFyxOV3BW
         Yq4h8AIGi+h2/OIKT/YEsfpn9BN19s4ZDwD8tpYRkOY+1ETuRpmwUdxlPmnHetUrTwRJ
         a029yJ+lRPN6QTMOWXHQVdfH1tNwxCBME5ECx0JMaPgRlKO/EiftHMiJAnCsvDagCd+C
         GDnw==
X-Forwarded-Encrypted: i=1; AL+hErHHl7cnQoZsMt/UBKDGB0SABVnWuCnvOZDW1KFOGtScyPScVg3QSW6R+hb4scDTmOfKMfZqs2sRyqI8/9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS2tvBXUFdrjvwBh1K9+0PDq7RlesRMBiqkeFtTDoJD7w4w3tV
	hBwhvyhbPQCQJQ4n+QOsudtLs8hhuYsLsbNR3TUXAeIOj10zu608BY8kWZvEbEOsHlgxjPcUcMC
	N7EnwadG8Pfww5pIYHAZw4v3QM/AsU4rm12wvs1nC1Q==
X-Gm-Gg: AZFdTZdO9EI18oJFGQX5KQdCZowMV37W06Av6GYbngxLT3Cu4aW1oUkKYirEw7LW+u4
	6D2eMkT10r+1VkftBae4HMoTDSvC7ehBdLKV13nDh1siMbpAtzL4Wny1FglvL7UjquKm+VUXZqX
	5+Vs/tEfd9p8vXToxmK4Ow5BmHJtK4pKB4nCz70VDz68pU6PX1+2iLEV4IzgE7G1GOZVrdAZpKe
	axJlQKdJ/bzAqnUxWNtfOF3NbSKniahTxfVhSOnReONjyJwjFFXOQc+tLH8ipHxikBCf1ByqHp7
	DLLHJ/vZZMZJMXSOqk5KyD0ypOrosxMcXgkGEMinE3Y2xe9I3UDDAs1iJhVEqeZ1uFZ/rfJ6Rqy
	h6xjZwTYRblQCPIQ7sbph/8+YlrMaCgtUZJBWsZCFwnv6jEUZ0+lrLAagcZvlTYeNJAE/Webp91
	TFVk7pea1mt9s4xvYNnTh4AU2JvRc=
X-Received: by 2002:a05:6402:1f0a:b0:6b7:a357:3761 with SMTP id
 4fb4d7f45d1cf-6c3c6c5c329mr4491910a12.31.1797297432733; Mon, 14 Dec 2026
 17:17:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118003641.1069010-2-kj2864@nyu.edu> <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
In-Reply-To: <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 15 Dec 2026 02:17:01 +0100
X-Gm-Features: Aa3M54q6lwIPKDse-Kfq32t3IpYeQggC5VINSGbBK1FB-ZyOsser-MHQo2UcrcU
Message-ID: <CAOJNxR+ZEFcR0Gv6tdy6b1WiMc5LZKbirnmhK1rh0e=26jG7vw@mail.gmail.com>
Subject: Re: [PATCH v1] libceph: replace undersized receive middle buffers
To: Jerry Jiang <kj2864@nyu.edu>
Cc: idryomov@gmail.com, amarkuze@redhat.com, slava@dubeyko.com, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+a9f1a2fc804a2921@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jerry,

Sorry I missed this one. I will work on it today.

Thanks
- Xiubo

On Mon, 14 Dec 2026 at 20:30, Jerry Jiang <kj2864@nyu.edu> wrote:
>
> Hi libceph maintainers,
>
> I wanted to ask if anyone has taken a look at the issue? Please let me
> know if any issues arise from my patch and what I need to fix.
> I also want to apologize to Xiubo, I accidentally left you off in the
> email, my apologies.
>
> Sincerely
> Ka Ho
>
>
> On Tue, Nov 17, 2026 at 7:37=E2=80=AFPM Kaho Jiang <kj2864@nyu.edu> wrote=
:
> >
> > ceph_con_in_msg_alloc() can reuse a message whose middle buffer is too
> > small for the incoming middle length. The receive path copies that
> > many bytes into the buffer, causing a slab out-of-bounds write.
> >
> > BUG: KASAN: slab-out-of-bounds in _copy_to_iter (lib/iov_iter.c:77 ./in=
clude/linux/iov_iter.h:86 ./include/linux/iov_iter.h:308 ./include/linux/io=
v_iter.h:332 lib/iov_iter.c:197)
> > Write of size 4096 at addr ffff888023765000 by task kworker/1:3/4983
> > CPU: 1 UID: 0 PID: 4983 Comm: kworker/1:3 Not tainted 7.4.0-rc3-g666539=
eecdf4 #1 PREEMPT(full)
> > Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1=
996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> > Workqueue: ceph-msgr ceph_con_workfn
> > Call Trace:
> >  <TASK>
> >  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> >  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
> >  kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
> >  __asan_memcpy (mm/kasan/shadow.c:106 (discriminator 1))
> >  _copy_to_iter (lib/iov_iter.c:77 ./include/linux/iov_iter.h:86 ./inclu=
de/linux/iov_iter.h:308 ./include/linux/iov_iter.h:332 lib/iov_iter.c:197)
> >  simple_copy_to_iter (./include/linux/uio.h:228 net/core/datagram.c:521=
)
> >  __skb_datagram_iter (net/core/datagram.c:435 (discriminator 1))
> >  skb_copy_datagram_iter (net/core/datagram.c:535)
> >  tcp_recvmsg_locked (./include/linux/skbuff.h:4268 net/ipv4/tcp.c:2851)
> >  tcp_recvmsg (net/ipv4/tcp.c:2955)
> >  inet_recvmsg (net/ipv4/af_inet.c:894 (discriminator 1))
> >  sock_recvmsg (net/socket.c:1154 (discriminator 1) net/socket.c:1176 (d=
iscriminator 1))
> >  ceph_tcp_recvmsg (net/ceph/messenger_v1.c:34)
> >  read_partial_message_chunk (net/ceph/messenger_v1.c:975 net/ceph/messe=
nger_v1.c:964)
> >  ceph_con_v1_try_read (net/ceph/messenger_v1.c:992 net/ceph/messenger_v=
1.c:1245 net/ceph/messenger_v1.c:1417)
> >  ceph_con_workfn (net/ceph/messenger.c:1576)
> >  process_one_work (kernel/workqueue.c:3495)
> >  worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
> >  kthread (kernel/kthread.c:436)
> >  ret_from_fork (arch/x86/kernel/process.c:158)
> >  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
> >  </TASK>
> > Kernel Offset: disabled
> >
> > Release the existing buffer if its capacity is smaller than the
> > incoming middle length, then allocate a new buffer through the
> > existing allocation path.
> >
> > Fixes: bb257664f748 ("ceph: simplify ceph_msg_new")
> > Cc: stable@vger.kernel.org
> > Reported-by: co+a9f1a2fc804a2921@bugs.sh
> > Assisted-by: LLM
> > Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
> > ---
> >  net/ceph/messenger.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
> > index 212e7797f9e4..ccb650708663 100644
> > --- a/net/ceph/messenger.c
> > +++ b/net/ceph/messenger.c
> > @@ -2098,6 +2098,10 @@ int ceph_con_in_msg_alloc(struct ceph_connection=
 *con,
> >         }
> >         memcpy(&con->in_msg->hdr, hdr, sizeof(*hdr));
> >
> > +       if (con->in_msg->middle && middle_len > con->in_msg->middle->al=
loc_len) {
> > +               ceph_buffer_put(con->in_msg->middle);
> > +               con->in_msg->middle =3D NULL;
> > +       }
> >         if (middle_len && !con->in_msg->middle) {
> >                 ret =3D ceph_alloc_middle(con, con->in_msg);
> >                 if (ret < 0) {
> > --
> > 2.43.0
> >
