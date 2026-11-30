Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066441;
	b=jrm1lNsxILIav7TL+ZOc/UHR6nSgfm1EaJWCZ/+4LFUqSqjUbEDOH97Un8OeJv8q+0dR
	 F3MtWRTpCSYD4m724fDEeot3Au6pLXT526TKgC8FxvKU5afguviS9PFU3akcc18D/q3z1
	 FB+wPreP1aeS+7KKWAiNm5lVRKY9LmHKNpENTb/6dNQFHo5oD+cWxTCWW8YWhHGaXawRj
	 7NP5ik0eJTvQUQR6mZSC9l2qd4NfCjTuJ5s03JoXMlsZD2EI3T+K0+Z3C4AEGqjAalzLH
	 D/LHxKMfNL9R2cV1Gwc/Avd23CHQz+XcRC9S6k+Ioj0F7E/jC16+88xShG/1OqsaM5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
	b=aQyoCrNxk/TX4pH9Fqmy6tmSGWO1PoQ0W8hnjhDX9PxsRw84lo2emBEnRDAoCuZgTuQ9
	 ahtQj98Y5Kwy/dMqVuXVce/rKsRHuSV+rIjeXrSI8O+eyezp0rreX/BAeUbEE6d3NOQna
	 +5M4b7jlXX/yrqlyrG01qHpFEt/eU7FJve7vJDevNq+Yffl6Z726wHc73O9aRlhrt1ipD
	 HoWSh0+gO7Stj6zal3BZLZ+MfLmApJv8pXzDFB3fRQpLDlFoSEl+uhLQkUpLctKUF0OLi
	 wZrOt34P/Mf0qfcCRCBBDvDIDPwi1b4oq5H5N+JTNuRsmDoDBTOUjyPmD2PdkU0jy1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFkGarm8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35033606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35033606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFkGarm8
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso4294702b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:20:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066440; cv=none;
        d=google.com; s=arc-20260327;
        b=jQYpv0Jb1+R03pQADVqi6HDOmfu4ReJaWtnehEUeMj6N7dWQTab/6fWTH1L2Y6hQof
         +QODL/H425G1caw9An+ESBTrRMH9fTb+1N4fd60Ei5e87Y6yLi21KEIZAfxQb7YxvJTb
         mj6aM6Iqi7olYtdunFUA7Jf01QhqM/STBo7ObLAC3VNDFDE43cpuFUUaLNb4yifCDnuZ
         VEpZRoypErCvvzWqkVPWh68y/X8zW3l6sTlPof4OcpfaKWjGIyiOuqx/7n+IYqvRcw5s
         dVJj9525CDy/CFQ5J5CGcAX7AqBfLn6Hkw88e2tth3+E5g5RitwLqIfmd2NzlAfgqvch
         rG2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
        fh=8RDOHAnRwhQ4ndUPWtqS8Xz2DfjMgFd1NMKaehlWNJ4=;
        b=MwJ+ZwbIJ4eWXIATIIu+Q2wpGsiRpqvIGo+qT8AkZjtXojN7xGx7LTL6DG8mOPsjpt
         BMIUDzzUg99w3JxUE6JQBqvg73x1Y08ZTZhQXfNFA9foKpBQAL4rJ5NrfO0TGVmz57Mx
         GQCPo7DFj1cN+YYR7Acw18DZrsTDMVxkM/fpoB4YHjoZfNQ3hXQ9KGsH8usNugPpZuI4
         YLcg10d+6QBSoFrBv8ctN4Ugs2u7sKYXx9DZrqchOwpag/t+68ZvF8iZ1WyYw/vG12Y2
         G2qy/Axtc2z1L8mw3WrdX5JKckxqmYd8XaDzdMmqAXAymbjP+Z4MKtTGT6UWlICpyUEy
         NT+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796066440; x=1796671240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
        b=TFkGarm8WIRtjW8cEB3zREc030+QDzdu711Cx6kfDqNp4I+UcH3LJK2xpyWMaWLqxO
         bB2C8uiYwEUH3esMbaGU/JNfHsEjK84DaVM2tgm6+FDOjXNfO4eQzeXAkf045h4NjJ0g
         Q7507OePbW7XYNAgVKLE/1bsqlQdbni9/TAfQkZUG+l1HuV5Q6xMkJeoH7y35T4L20Um
         9kus1ucTWCJO3kCAsh8GVdiUkQolYhruG6TSyTCNr3hj4I6xlmZZT22R3v09Lyy3YG/f
         K+8bPoP/H/Jx5/E0OLk3KlP3McEtuev2eBCCMW7BS3D+BIXImAcdE80Y7T0WDerZNy/Y
         4FGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066440; x=1796671240;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
        b=mDCgDOKNe6iciRTvYlNmtp0F5KGobE11p+ZFz51sR0V3v/RyRfKkGdMeskVHejIln8
         V/W21XH5OxE+YgSzC6oigW5YMZ/uU3cuPawhYfQdAhB9dm/Qhxve8AcHBKB8jQDEfs5Z
         kjX6bwORlNhL1h2mQyi3CGXF+Uax3aonnwoxEg3e+Mx7c8yLcddkbjO95F7j/YdKiZQf
         G/euOGrCOp9dlsMvtsVji6KrkKwy9Z7gENW1sDZb+/YtnFlF2iqMYIzwrDfGVmCzpFwk
         GLLUAEzGY+ggRZMCeU5TytUcTD+V4mv/0yXkYywatTOSTtT5yUK4SBKVNH5N2D73/b4V
         W3bw==
X-Forwarded-Encrypted: i=1; AL+hErEVmLncNqFGFaqHpDJskl7V33Bjz+eqBNhvkB2/ylodU9jI8jT3/Fzcieec4MkySV/H9rYg7o4EaBaQwX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qua3lBXu6qtrCPerx/Sw+DGEKr7i0UrdsA20Q3w0nUsWThqT4
	tGKFE9HuV5PBFCxt+2YjLc55Sx7wxTmOrI/oSqHnI6mloEwrl1tHK9/yROz+No608aY3Zs7AoJB
	tX0GE5rO14Ar18vRQ0DcDyB3dUYUNqLM=
X-Gm-Gg: AZFdTZdEoDnoZ493zIQhPbYMFlZp+rAknO8Vp2HVctlW4EoH7VrY9BpX4Ctf+GWIl8S
	nj9WN/iM0GjgUK5O7vfnSw4fPgWwxUQundxhyZV23WAcGEs/3FNE8VJFEvgKnt+u7MPqz5Dk0xQ
	6tR6PDPcI9ZwMRSYWoBJT8hbLOG/1gcBV13ccApR2zOhF1MZ1dA1AkLq28hHG9iPQszLlolQtUn
	+zoSi7diZ87Kit2Pvipmy+WA/6qeFrO3+8liU9MAMDF7Lg9DMWsR6uh/apLlqhYjhPbju0AE1oJ
	KO+ovMKo65TALeYgwD9mDGpppoS3HnTfoq0maP/NS71zyKF62/WdOkBBH1UQb8JeDkbTHmsM+GJ
	q+bAKR1XSlbQU4dlav1VQSm+nqX+QDEL+b+S9janNCEaEQBRWXSMAx6uQy9FjU/VbkeN9C96MAf
	vCPjQI6QcTVBaHaawt0uimRgcoRK3qYA1kPtM=
X-Received: by 2002:a05:6a00:b87:b0:89d:29fb:b5e7 with SMTP id
 d2e1a72fcca58-8c87c3889c1mr34964870b3a.24.1796066440516; Mon, 30 Nov 2026
 11:20:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795572890.git.kyuwoncho18@gmail.com> <5d2a09ae8d660d10091942d426c0c8f1f82c1705.1795572890.git.kyuwoncho18@gmail.com>
 <CADvbK_f36Xbdv-ybXLH2Dz-_sk=YSk1htLncSP0g2k5NpZCzeQ@mail.gmail.com>
In-Reply-To: <CADvbK_f36Xbdv-ybXLH2Dz-_sk=YSk1htLncSP0g2k5NpZCzeQ@mail.gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 14:20:29 -0500
X-Gm-Features: Aa3M54oqh9a8kZ6pc6KyJxcikfbi2I6ul1DvOkDpADtZAgufa1s0GeurOSBOF9E
Message-ID: <CADvbK_cBxHOoB9e4RmysOg8nwkByPyP=wVy6ys9sTMrXYSrBew@mail.gmail.com>
Subject: Re: [PATCH net v4 1/1] sctp: fail the association when the INIT-ACK
 cannot be processed
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Jun Yang <junvyyang@tencent.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:19=E2=80=AFPM Xin Long <lucien.xin@gmail.com> wro=
te:
>
> On Tue, Nov 24, 2026 at 9:36=E2=80=AFPM Kyuwon Cho <kyuwoncho18@gmail.com=
> wrote:
> >
> > sctp_sf_do_5_1C_ack() queues SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKE=
Y.
> > If either fails, sctp_cmd_interpreter() stops there, but the associatio=
n
> > stays: with the peer marked AUTH capable and asoc->shkey still NULL, a
> > chunk that the peer wants authenticated, such as the ABORT built by
> > close() with SO_LINGER {1, 0}, takes a reference on the NULL key:
> >
> >   BUG: KASAN: null-ptr-deref in sctp_auth_shkey_hold (net/sctp/auth.c:1=
13)
> >   Write of size 4 at addr 0000000000000018
> >   Call Trace:
> >    sctp_auth_shkey_hold (net/sctp/auth.c:113)
> >    sctp_control_set_owner_w (net/sctp/sm_make_chunk.c:112)
> >    sctp_make_abort_user (net/sctp/sm_make_chunk.c:1016)
> >    sctp_close (net/sctp/socket.c:1564)
> >
> > Process the INIT-ACK and set up the association key directly in
> > sctp_sf_do_5_1C_ack(), and abort the association with
> > sctp_stop_t1_and_abort() if either step fails, as is done when the
> > INIT-ACK fails verification. This also aborts when sctp_process_init()
> > rejects a peer that is ASCONF capable but not AUTH capable, which used
> > to drop the INIT-ACK and leave T1-init to expire. SCTP_CMD_PEER_INIT
> > and SCTP_CMD_ASSOC_SHKEY have no other users, so remove them.
> >
> > Fixes: 1b1e0bc99474 ("sctp: add refcnt support for sh_key")
> > Suggested-by: Xin Long <lucien.xin@gmail.com>
> > Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
> > ---
> >  net/sctp/sm_statefuns.c | 16 ++++++++++------
> >  1 file changed, 10 insertions(+), 6 deletions(-)
> >
> > diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> > index fd9f94c12d42..206fa0b6cd4b 100644
> > --- a/net/sctp/sm_statefuns.c
> > +++ b/net/sctp/sm_statefuns.c
> > @@ -605,9 +605,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct n=
et *net,
> >
> >         if (!sctp_process_init((struct sctp_association *)asoc, chunk,
> >                                sctp_source(chunk), initchunk, GFP_ATOMI=
C)) {
> > -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> > -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> > -               return SCTP_DISPOSITION_CONSUME;
> > +               if (err_chunk)
> > +                       sctp_chunk_free(err_chunk);
> > +               return sctp_stop_t1_and_abort(net, commands,
> > +                                             SCTP_ERROR_NO_RESOURCE, E=
NOMEM,
> > +                                             asoc, chunk->transport);
> >         }
> >
> >         /* SCTP-AUTH: generate the association shared keys so that
> > @@ -615,9 +617,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct n=
et *net,
> >          */
> >         if (sctp_auth_asoc_init_active_key((struct sctp_association *)a=
soc,
> >                                            GFP_ATOMIC)) {
> > -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> > -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> > -               return SCTP_DISPOSITION_CONSUME;
> > +               if (err_chunk)
> > +                       sctp_chunk_free(err_chunk);
> > +               return sctp_stop_t1_and_abort(net, commands,
> > +                                             SCTP_ERROR_NO_RESOURCE, E=
NOMEM,
> > +                                             asoc, chunk->transport);
> >         }
> >
> >         /* Reset init error count upon receipt of INIT-ACK.  */
> > --
> > 2.43.0
> >
>
> Interesting, I don't see this patch show up in the Clashiko review:
>
> https://netdev-ai.bots.linux.dev/sashiko/
>
> Maybe you should review the 0/1 cover and repost?

Sorry, s/review/remove.
