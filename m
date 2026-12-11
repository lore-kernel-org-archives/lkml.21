Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017295;
	b=UEg3GDmlaq5WCf/VfycW6kjlz7jYgyHuTR7WQ01kS7zhKDPzcjfrDH1JaLO5p9ULBHLJ
	 sZGyvCeo6vk7QuktYJmo+IF6Jpdzsiq8TODfkWb0NUL/OKnQYVEycW0MpIJIlMVJWa4cO
	 yxBjCVhuc1ZLZwb/4uqWd99K6wgkrRFIbP5jSthcmKfF9G88qcAgsj+ORy7WO2pzC0N2K
	 nAJIgI1+stdJ+w4utuzLMR2SeyLmWKJOzLkY+asumgtWZXwWkGZlHUNigT1V0A02LaQmU
	 CZHztNidGUz+1sUP/yEzX/XdKXi2GanuV/BvH/WWyQ6geqHime1S41vHt3Wa74cCNaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017295;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
	b=q4rTKQYor3P2cieIIK4PtIlt6Kki+svgV84E/2yKzyN3ohhMsCRTtCJTLnEeWe3HfxHB
	 v7o9FuTOEXEhJoRXnyWA8MFexjtTNJ7zbOzTpZyCD9mug8guaKsLDvMevv2e9YhJtTr5y
	 UWrIApH5QlFFkEC87hfA5/4wUxJS9FQpbTjQwIG6J6pOROs1rWM9BvM7g4PLMoNY8zibe
	 mouwpA4VZEq4dwlS5hi9zzgTSgdEWBV8Jc92vjd0RQJlkzWwwYH74cADEsMrNbrewO2Z7
	 knHebbOGYpIFk7MOwxpXScBfrVmQvmSUGAb6zoax38L5Tg/833pKcGgmw9B49oepcjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DhgnUbAY;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rm0nKyeE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FDB606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DhgnUbAY;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rm0nKyeE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797017293;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
	b=DhgnUbAYg4dkpTXbGGJpCbjm4i3lSioeYkZL7pnKSBhWWoPU0YLHchW5ej/8aO44/12bHf
	fRp5i6vYgMY0/6KbgDqDtHGXsbPZWtTQZTi1YYL+MIXuaroUrCdC0evTKt1M/SKuBPmNx+
	jwzyowPNofclCgm48+YZtBP7EkHEQGw=
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-627-psNlsQhCO7i-MK29Kyxtgg-1; Fri, 11 Dec 2026 19:28:11 +0000
X-MC-Unique: psNlsQhCO7i-MK29Kyxtgg-1
X-Mimecast-MFC-AGG-ID: psNlsQhCO7i-MK29Kyxtgg_1797017291
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67c1c64551bso1745786d50.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:28:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017291; cv=none;
        d=google.com; s=arc-20260327;
        b=sxAgmfu0A4rf/YL86a+q6ZGDJyj7Wn+UAAuRZiONrbYyKzZyir0EDEXp0SS7pzF5sH
         PFX7EHQMRi2xQVA1PjcsRC21WbN+g9bfqsYvL+Dr8lV/Db4Ib98r4U55Yojq6Bx7Y+bK
         +yEykD6GV7ZBzeOEtI4eVmphkGab9Wy65PAqjm/my3EB4smrxUBl1EvkeiF5ielBc0KB
         1YwKmL9zMrP0rhEBZ7IVxjzky+R2l2TZzwvVR+3u+fffZbH0tPW5J/KloKQtMXbm4GNL
         anJzKGSGfty+xFse+DsuwHX4dYPC+FlcnqzHmpuYUTasWN9pC6mYohUFtZgvG5ItAY91
         4STQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
        fh=0OPIfajdG94bhEzRIZ6PRL/VyfF2HIZHbggVGC5qmIg=;
        b=jGTlTrtbC3aR4xonAAiC/IoC823nbhHtJeSQnuRvE5HBd2DWyFcXCsNuaELBTOSonx
         je1W3Z+tcd9lU0nkJ5k0LRGO4eNsAxCnFWo5QrPSEoJbn7yAtfATM1wDGOx2iZySDiDL
         RrRLoyAyggZcoKSJy34yjCo7II++evPxa936oO/6joNlJp5y0VjaSKsD8nUqB+0Guelx
         4o45C/NOgKNlV//vq6sT0JG+16MstnV4pFRZ1RYLNtMYkxRzZdMLPLTejSokp22GKy9J
         IYDtRdkAgXyyB70mMLQSLGO1DOphPucVzwf3LJjof/4o7k+lodK1XAcgacfz5I+0Ah8R
         tawg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797017291; x=1797622091; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
        b=Rm0nKyeEqpOYo/ilIYqkCIMMqGWfXsGTj/dLKGYN+ADTC845qd9Sy65mTFA/u5PRQY
         NTvpYAJLdiB9cRBIJRyV2FcVgubQzm5Rq+6CuuMxWzNDjPF3LG9R7O4OTS6hp8pIIO13
         9R4Wh2o+1s2rn/C9Zx+qGF8mxPFUG+I6fCYuCzwoOvHMEznjWAVYJ/bsnauXb72qGHlv
         F1e5TZBhGHJRr8b8PWFfN2WJlNRWa6UikjhO+v6EmYIU3wt8xokMkxyHiWriqV+14MWp
         03YpxdTXRBPYq+eqOtHYr8tvK93g5X4M/dDZKWbvybTXLvz8iIGBXJpo2qZptgJjr8zz
         12JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017291; x=1797622091;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
        b=ypNm+i8R0XH784O6yIFVM8E/HBFxfvnUEZW5LgLvx6TL1IWpgXa49QiXEBvwOXkmi/
         efUdH8EYyLL2ny+J+sV7dGu26nsFkcQdy2h8F0YCbZk8+7dDa2J66bKhh4jSU6TD5UxY
         5A5O70p4YbDF8vmpUHoc/7A+RWRPgvq9m5b45tRT38QQYDb6saTyjULl8V5JCtxPr1HW
         pGycEhQNG9fIq/l+MmD0phnshBbxdP2atL26hLMv66rarXt/rcBrUM3clm+t7QYk5Xn7
         B29DPRSq4nR988bMlM32JoO1M/2ceBvHjRCjICaZFIsryB3DE3OCF6OspFRNnJQtdVDn
         fqTA==
X-Forwarded-Encrypted: i=1; AL+hErHLmt8kASS9DR8U9FWh40nUBuGg5S+LqcUvjzLToAAcncsm8Pr3lRH4tQ0eC876O0kudw1G+AMIuCnNbzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUWeAQo5S2CHE4i+IxHrOe7wcgeMOtj3/dNY41FwsPpoc9Vt9Y
	zL/3YNN4YWSm7LZhUEzgEAPDyIub2XIZLKk5U5F8XwCy5gvOfP9KjFAz0S5XOg+f2IJid+zU0o3
	W/V2An5suaY3LwVjlYML1F31oz9Fm5BNLvxuE53gp/cZo8r4aIetZlO6r8d8d5LtU58DBJloT4S
	U+SxZQmKGzI6hm/WFtelOOgV34J29YmV9neO1HnOmj
X-Gm-Gg: AZFdTZdPitLsd+HkIwfqMuloVBJGT5OcUcbcSLkX/RlTx39PjzsdBvgHWqMaRl5eBxa
	1IWw3eGRd0Dy6GT6NXuPCymd+ewJe5Izg+Vj2tgYmAZSj8JcSfzkZNdBoYcep47WiET9GdgMyKM
	2ZqgzF0gJLy4tguYpmnz0/UrffoMoBw/TVtv/VlR6564NkkFSddJVCkME+
X-Received: by 2002:a05:690e:4814:b0:67d:c700:5481 with SMTP id 956f58d0204a3-6805018d261mr1646405d50.77.1797017291223;
        Fri, 11 Dec 2026 11:28:11 -0800 (PST)
X-Received: by 2002:a05:690e:4814:b0:67d:c700:5481 with SMTP id
 956f58d0204a3-6805018d261mr1646391d50.77.1797017290799; Fri, 11 Dec 2026
 11:28:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207020409.1423117-1-xuehaolin@uniontech.com>
In-Reply-To: <20261207020409.1423117-1-xuehaolin@uniontech.com>
From: Alexander Aring <aahringo@redhat.com>
Date: Fri, 11 Dec 2026 14:27:55 -0500
X-Gm-Features: Aa3M54ogTdtJMP-1KY2htykXGzQ-ezwIcMjUkxxQcMFNhg5_AZUjzifsgMAFacM
Message-ID: <CAK-6q+j5_sHc=YYJ1rHWZXZHp4kt=dKXwf1ZhbCb3Po0buHP=Q@mail.gmail.com>
Subject: Re: [PATCH v3] dlm: fix out-of-bounds read triggered by short rcom messages
To: xuehaolin@uniontech.com
Cc: teigland@redhat.com, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 6, 2026 at 9:10=E2=80=AFPM <xuehaolin@uniontech.com> wrote:
>
> From: xuehaolin <xuehaolin@uniontech.com>
>
> The dlm_validate_incoming_buffer() in midcomms.c only checks that
> received messages are at least sizeof(struct dlm_header) (16 bytes).
> It does not verify that rcom messages meet the sizeof(struct dlm_rcom)
> (48 bytes) minimum.  A malicious cluster member can send a DLM_RCOM_LOOKU=
P
> or DLM_RCOM_NAMES message with h_length set to 16, causing the payload
> length calculation in receive_rcom_lookup() / receive_rcom_names():
>
>   len =3D le16_to_cpu(rc_in->rc_header.h_length) - sizeof(struct dlm_rcom=
);
>
> to produce a negative value (16 - 48 =3D -32).  In the LOOKUP path, the
> negative len is passed to dlm_master_lookup() -> _dlm_master_lookup(),
> where the signed comparison "len > DLM_RESNAME_MAXLEN" (-32 > 64)
> evaluates to false, allowing the negative length to reach
> jhash(name, len, 0); promoted to unsigned for jhash it becomes
> approximately 4 GB, triggering an out-of-bounds read and kernel
> oops/panic (CWE-125, remote DoS).  In the NAMES path, the negative
> inlen reaches dlm_copy_master_names(), where the signed "inlen > 1"
> check misroutes it =E2=80=94 a logic bug rather than an out-of-bounds acc=
ess.
>
> Fix this by restoring the sizeof(struct dlm_rcom) length check in
> dlm_midcomms_receive_buffer_3_1() and adding it to the DLM_RCOM case of
> dlm_midcomms_receive_buffer_3_2() before the rcom type is read: the
> DLM_MSG case validates its message size, but the DLM_RCOM cases lost
> this check when the midcomms receive path was restructured, leaving
> only a stale "length already checked" comment.  Without it, short rcom
> messages reach dlm_receive_buffer() and the recovery layer, where
> fields beyond the validated header are read and, in the lockspace
> not-ready path, echoed back to the peer.  Additionally, guard the
> entry of dlm_receive_rcom() with the same check as defense-in-depth
> covering all rcom entry paths, using a rejection log that references
> only the validated header fields, and harden _dlm_master_lookup() in
> lock.c by adding a "len < 0" guard to the existing bounds check, in
> case other call paths bypass the rcom dispatch validation.
>
> Found by an internal automated security research pipeline (static
> analysis scan with automated triage and audit).  The fix was drafted
> within the same pipeline and is submitted after review by the human
> signer.  Reproduction was confirmed on a test VM with a kernel module
> demonstrating the out-of-bounds read.
>
> Fixes: 63e711b08160 ("fs: dlm: create midcomms nodes when configure")
> Signed-off-by: xuehaolin <xuehaolin@uniontech.com>
> ---
> Resent to gfs2@lists.linux.dev (previous submissions were not delivered
> due to not being subscribed).
>
>  fs/dlm/lock.c     |  2 +-
>  fs/dlm/midcomms.c | 15 ++++++++++++---
>  fs/dlm/rcom.c     |  6 ++++++
>  3 files changed, 19 insertions(+), 4 deletions(-)
>
> Changes in v3:
>  - also restore the sizeof(struct dlm_rcom) check in the DLM_RCOM case
>    of dlm_midcomms_receive_buffer_3_2(): 63e711b08160 dropped the check
>    for both protocol versions, and a short 3.2 rcom message reaches the
>    same stale-commented rc_type read; it can also reach the lockspace
>    not-ready path in dlm_send_ls_not_ready(), which reads rc_id/rc_seq
>    past the packet and echoes them back to the peer
>  - drop the stale "length already checked" comment it replaced
>
> Changes in v2:
>  - restore the sizeof(struct dlm_rcom) length check in
>    dlm_midcomms_receive_buffer_3_1(); the DLM_MSG case kept its check
>    when the midcomms receive path was restructured, the DLM_RCOM case
>    lost it, leaving a stale "length already checked" comment
>  - stop dereferencing rc->rc_type in the short-message rejection path
>    of dlm_receive_rcom(); the guard now logs the validated h_length
>    only, since rc_type sits beyond the 16 bytes that
>    dlm_validate_incoming_buffer() guarantees
>  - point Fixes at 63e711b08160, the commit that dropped the midcomms
>    length check, instead of the original DLM import
>
> diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
> index c715e171bab7..56ec68e28f93 100644
> --- a/fs/dlm/lock.c
> +++ b/fs/dlm/lock.c
> @@ -1270,7 +1270,7 @@ static int _dlm_master_lookup(struct dlm_ls *ls, in=
t from_nodeid, const char *na
>         int our_nodeid =3D dlm_our_nodeid();
>         int dir_nodeid, error;
>
> -       if (len > DLM_RESNAME_MAXLEN)
> +       if (len < 0 || len > DLM_RESNAME_MAXLEN)
>                 return -EINVAL;
>

make the len to unsigned int instead.

- Alex
