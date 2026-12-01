Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796165613;
	b=3N26DIOYUaYqIO2jbqq+BwFcIyZu7xQcZKNGCCdgF7Ch0+UaegbNJLcXTmmsHZK3R8pR
	 A8GpqQFXVb8EpJ02/qhyHMbxgZ5YC+dH47XiRW/0wLswT6ieoKAeG09p0UwMGhVuEz91d
	 1aBhJnc25ipPFBgz3vx6quJlt2qJiT1/up4o4C5AxsmIH46rdxM6T4Ydq/Cn50hBCycJn
	 hovTomlCzgN/48HhrKUV3zXy1Bk62qyuTJlu0EcdH1VD3+9XKdrThj5jVTNj1+fwXDSHu
	 BftG5AAUGtCCTBggkXkOsX51j4lubTlXpnJRk2BoherhAnzMfZmGUIuaB03RfrbTdNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rsHsq2Uw2UijjqKpeZghR32kLvXB0/gLtS66juNDMIc=;
	b=uMxZsQja9VbMzm4MRCwUZ02cSZ/4ybfFgORgjObIebrU16ce/HymkSJMfH/kNmW53gCN
	 1/qPKxXUmUxWop10xxAfSYUEh0IoZE/zm6b6Jmv1mbI9zzdVi22Anv8zGiwG15yBOhddq
	 iYOXZr7rdX9GbV4bMn8AHbOlmwuqTIjY/6NsV0kexQmXCh/2TcadWy4Z6RE2quejK2GCW
	 l8gTDbxboYho6VA633rXrASDnIPc/n9U9yAiNcRoXRFryujIy0Y0YbhJwsiGnLLF1P3zF
	 PC9WkOKXHz26xuhpSRIndZnhYT+Z4HhDnF6aobuLr+EC3Afrqu3qjNfucbL0+fyMMuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGai9Wiv;
	arc=fail smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8623606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8623606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGai9Wiv
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso825244b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:53:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796165612; cv=none;
        d=google.com; s=arc-20260327;
        b=E3163r1Rh/d0fXIAW20vUJUdOX6ytAzEPetP3eIkmtO1PZ98X1OQsZ3fK2qznbF0pu
         h6sqHay/f79jvOHeu+YFOV5QQHgH/VmWXrPJQex15f7ZSxbAD/Qef8XIKJriR3zFOrFb
         4c8RRN3cpVCbHh+Rv7BQ8PETwgsQX2QIPRg8GkTOLrNMbHWLhc8DP2uawLDKpzjMVNW6
         1eYX2B56/eOciq6bODzLf3noEUdgOq3pROz0pSCvS6SgiWTccYAryJENtu472YSO+lA7
         gRSjYH6mgZ/TfPN+ExgcbyzjFvKZqrD6ox5hUKTgMCqT5etJmGbO/2ikcLllRGjj73Vq
         bJfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rsHsq2Uw2UijjqKpeZghR32kLvXB0/gLtS66juNDMIc=;
        fh=Mz+FpdjZ8lfMeau/ZDUBMMXA5DXAJ88ldtaboIZm9LU=;
        b=i8+FajletzhuOFrv5QxFjvDRvXNznQhOvudd9IUCfU+vYSKtF/AaZqxYDzuBgaVgV8
         Cvq8nirbWdjyWR1Zrd30/fQ8gB5X6MOFKn0HNWB8PqDWE9QJhL3iAuBzopgTIMX126nn
         cFa/bJWIWz7TyI8PVhk64/nQFjh60UoSEVprMUw2ZnWQD8IgSqy2z4sUwf64Q+gnrcdq
         oJUwYOAK9USmenfM4hrxzxXRzoAgvSOhSf+MUgS6qWcdKEn6DFcYuXfAHG3yG5MxxaEg
         /PU0F4nYklW2/IL2mJNNrtC7KaZY9FeWpc5vb49kfEIPIhU3vGcmDUXf530AQAcPNMfY
         HGZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165612; x=1796770412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rsHsq2Uw2UijjqKpeZghR32kLvXB0/gLtS66juNDMIc=;
        b=sGai9WivFa9rTPPANwIJDCRoPj+6eLa1/MQmc7R/ePU69HdQwjhIaU62XiygW8nWcK
         zl6Fle8561C+mVRR4ctvaCLmk/bRpCLytroDT69Hx5xutBaHl831SzI4C9Mk259dt4ht
         yb7JFAe1X1hLUHruLDr7LSetbD3EygrZiwHyGNIdf3BP3I0phVwBHTBkWbJ+CIhFUTiy
         eu7bHP0V1aNsa/Jd9jiXgihnQHl5JUhOtz3bzi2L2yF7YGVgxyYwb1ZuMqu3l6HydNvI
         KeN1sROPUfy0ekJUBxlV0OZEVkXV6j35BM9K2bSTmZ4JbeawettzL6ksu56oab+DtGpA
         VBcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165612; x=1796770412;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rsHsq2Uw2UijjqKpeZghR32kLvXB0/gLtS66juNDMIc=;
        b=Jkj+8mgMErde6tTRfR8bLcZ7geRkZ0NcRg71FOW90Zs3crsJ8vhz8J2cHAPp+RrryP
         dDXnjwm+Q/H9FUXYu9K48fIRiHZKGn20ixh4P5LQO0IvpsD3KiUAC078zPKKlFLVeajQ
         Vj+5xcYkcRiPyPtzPkK7U5ddlaijGRHGvziiZrnVGcO8eyeEzJxmztiwirL5NX+qxJ+7
         LlqP2rmkF1lK6k7ErnViLgvJ+AVelkd/t96XV/aqjmflVg+rHW+uGe0P0Xny7Mzb/HlF
         7tNylnPon2kc/oYjUO0pYtPCiC22RxsaM6lzsiKPnbIgjhwa1dQjCcL4Rc7JoRRS8v0/
         qYWg==
X-Forwarded-Encrypted: i=1; AL+hErFbWjCYY4trhR+mPvzBf+gFxwTYqZODaEng2oOK6q3pNUjiperrm4mVM2YHC1deRR/iZKgK4Wel/Y3Oh54=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PJ7Bcl/Z0UWbaUy45O+jtlawzpTwo2tAT9Jj6nuNY/qHLmNrk
	VbhVRVBIPJhAk6K8W5JI9HX7qx/Xq6ChVsSQ9KXo+2nGYm4M5AXRZQIMsF57TiXB2wbh03phUq3
	emqTl/95lX/3gQ/c+fcUSSvFFRF61q7g=
X-Gm-Gg: AZFdTZekTNUprPQu5qYCYT+aYemlZVbKMm3fD9EStN2K2b3aOarVuMfDB/3820/j/Md
	qb3iZvsNhCZetNf/mtkwHTWxcct0HDudqAMKibzROVcr8AIyL4mf1/qGpzSTPMunOu17BBXpSQu
	OibgQid/NWzfJWnxxO1PFPdk+z3fB8tpt96O5Uj1xASQ1U4DvuLAmZR5rTwMddmProCoV6jWVhk
	UfaQ1qUwfkuJYGn5myll2nP77EtL2241QMDHkL5SUiZEy4/0yqpLGUEt+MtKzVev+m6DcwGYZ4Q
	zM0SIpn5lv8UXzkXZjh08tXG/+Y02z5EtLSJYfvVp4VnTBwJuEK4Wiud64bvMtwcVw3G2bcUeNc
	nH9c0GJ8w9eQeKPOOxk+iUyOtYVi5Ez6xkwhM4pO7GzVQHB3OfwDKwnDTnAdr9KahrArekCvRt4
	T1jgv0nevoOL+2K39SyWK7UfUgRkkbVt1RsJI=
X-Received: by 2002:a05:6a20:da12:b0:3fa:db87:fc3f with SMTP id
 adf61e73a8af0-4014e35c579mr35439901637.84.1796165611808; Tue, 01 Dec 2026
 14:53:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179606760834.392646.8338794156534192538@gmail.com> <179615438903.3146.1656176944205841909@kernel.org>
In-Reply-To: <179615438903.3146.1656176944205841909@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 1 Dec 2026 17:53:20 -0500
X-Gm-Features: Aa3M54rk6OtST7A5B9DKjm2qH6h_L1hot0_ZosK23MNBtSxawLqco8dZ3394k5M
Message-ID: <CADvbK_cQse-H8XYW6kbb2h1cuG4rbJFbuaZLRsPohzPp5bvhrw@mail.gmail.com>
Subject: Re: [PATCH net v5] sctp: fail the association when the INIT-ACK
 cannot be processed
To: netdev-bot+sashiko@kernel.org
Cc: kyuwoncho18@gmail.com, marcelo.leitner@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	willemb@google.com, junvyyang@tencent.com, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:46=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete.
> - [Medium] Every sctp_process_init() failure in sctp_sf_do_5_1C_ack()
>   (net/sctp/sm_statefuns.c, around lines 606-613) is now reported as an=
=E2=80=A6
>
> --
>
> sctp: fail the association when the INIT-ACK cannot be processed
>
> This patch calls sctp_process_init() and sctp_auth_asoc_init_active_key()
> directly from sctp_sf_do_5_1C_ack() instead of queueing them as side-effe=
ct
> commands. If either step fails, the association is aborted with
> sctp_stop_t1_and_abort(). The now unused SCTP_CMD_PEER_INIT and
> SCTP_CMD_ASSOC_SHKEY commands are removed.
>
> > diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> > index 6a4205de0aa69..206fa0b6cd4b8 100644
> > --- a/net/sctp/sm_statefuns.c
> > +++ b/net/sctp/sm_statefuns.c
> > @@ -603,13 +603,26 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct =
net *net,
> >
> >       initchunk =3D (struct sctp_init_chunk *)chunk->chunk_hdr;
> >
> > -     sctp_add_cmd_sf(commands, SCTP_CMD_PEER_INIT,
> > -                     SCTP_PEER_INIT(initchunk));
> > +     if (!sctp_process_init((struct sctp_association *)asoc, chunk,
> > +                            sctp_source(chunk), initchunk, GFP_ATOMIC)=
) {
> > +             if (err_chunk)
> > +                     sctp_chunk_free(err_chunk);
> > +             return sctp_stop_t1_and_abort(net, commands,
> > +                                           SCTP_ERROR_NO_RESOURCE, ENO=
MEM,
> > +                                           asoc, chunk->transport);
> > +     }
>
> [Severity: Medium]
> sctp_process_init() returns 0 for allocation failures and also for peer
> or policy rejections. Does this report ENOMEM for failures that have
> nothing to do with memory?
>
Since sctp_verify_init() failure already refused the invalid params,
using ENOMEM for sctp_process_init() failure is acceptable.

> The non-memory cases are the !src_match check, sctp_process_param()
> rejections, and the ASCONF-without-AUTH check. That last check is active
> by default because addip_noauth is 0:
>
> net/sctp/sm_make_chunk.c:sctp_process_init() {
>     ...
>         if (!asoc->base.net->sctp.addip_noauth &&
>             (asoc->peer.asconf_capable && !asoc->peer.auth_capable)) {
>                 ...
>                 goto clean_up;
>         }
>     ...
> }
>
> In those cases sctp_cmd_set_sk_err() sets sk->sk_err =3D ENOMEM on
> non-UDP-style sockets. That value is what SO_ERROR returns after a
> non-blocking connect(), and later sock_error() callers see it too. The
> SCTP_ASSOC_CHANGE / SCTP_CANT_STR_ASSOC notification also carries
> SCTP_ERROR_NO_RESOURCE.
>
> A blocking connect() still returns ECONNREFUSED or ETIMEDOUT from
> sctp_wait_for_connect(), because that path ignores sk_err.
>
> The verification failure path just above reports a similar peer-caused
> rejection as ECONNREFUSED with SCTP_ERROR_INV_PARAM. Before this patch th=
e
> -ENOMEM from the interpreter was dropped, T1-init kept retransmitting, an=
d
> the application eventually saw ETIMEDOUT.
>
> The commit message says the ASCONF-without-AUTH case now aborts at once,
> but it doesn't say that userspace will see ENOMEM / NO_RESOURCE for it.
> Could the non-memory rejections report a different error here?
>
> The comment in sctp_process_init() also still says:
>
>          * also give us an option to silently ignore the packet, which
>          * is what we'll do here.
>
> The INIT-ACK path is the only caller with a non-temporary association,
> and it now tears the association down instead. Should this comment be
> updated?
>
> >
> >       /* SCTP-AUTH: generate the association shared keys so that
> >        * we can potentially sign the COOKIE-ECHO.
> >        */
> > -     sctp_add_cmd_sf(commands, SCTP_CMD_ASSOC_SHKEY, SCTP_NULL());
> > +     if (sctp_auth_asoc_init_active_key((struct sctp_association *)aso=
c,
> > +                                        GFP_ATOMIC)) {
> > +             if (err_chunk)
> > +                     sctp_chunk_free(err_chunk);
> > +             return sctp_stop_t1_and_abort(net, commands,
> > +                                           SCTP_ERROR_NO_RESOURCE, ENO=
MEM,
> > +                                           asoc, chunk->transport);
> > +     }
>
> [Severity: High]
> The commit message describes the bug as:
>
>   with the peer marked AUTH capable and asoc->shkey still NULL, a
>   chunk that the peer wants authenticated ... takes a reference on the
>   NULL key
>
> Can the COOKIE-ECHO restart and collision handlers still reach this state=
?
> sctp_sf_do_dupcook_a() and sctp_sf_do_dupcook_b() both call
> sctp_sf_do_assoc_update()->sctp_assoc_update(). That function commits the
> peer's AUTH state before it installs the key:
>
> net/sctp/associola.c:sctp_assoc_update() {
>     ...
>         asoc->peer.auth_capable =3D new->peer.auth_capable;
>     ...
>         kfree(asoc->peer.peer_chunks);
>         asoc->peer.peer_chunks =3D new->peer.peer_chunks;
>         new->peer.peer_chunks =3D NULL;
>     ...
>         return sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
> }
>
> sctp_auth_asoc_init_active_key() can fail with -ENOMEM when
> sctp_auth_asoc_create_secret() fails, and then asoc->shkey is never set.
> Suppose the existing association had a non-AUTH peer, or was still in
> COOKIE_WAIT (the dupcook_b collision case). Then shkey stays NULL while
> auth_capable is now 1 and peer_chunks can list ABORT.
>
> sctp_sf_do_assoc_update() then builds an ABORT on that association right
> away:
>
> net/sctp/sm_statefuns.c:sctp_sf_do_assoc_update() {
>         if (!sctp_assoc_update(asoc, new))
>                 return 0;
>
>         abort =3D sctp_make_abort(asoc, NULL, sizeof(struct sctp_errhdr))=
;
>     ...
> }
>
> This looks like it ends at the same crash site as the KASAN report:
>
> sctp_make_abort()
>   sctp_make_control()
>     _sctp_make_chunk()
>       sctp_auth_send_cid(SCTP_CID_ABORT, asoc) -> retval->auth =3D 1
>     sctp_control_set_owner_w()
>       chunk->shkey =3D asoc->shkey;  /* NULL */
>       sctp_auth_shkey_hold(chunk->shkey);
>
> A remote peer can trigger this if ep->auth_enable is set locally and the
> same GFP_ATOMIC failure that the reproducer relies on happens. The peer
> restarts or collides with an INIT that advertises AUTH (RANDOM, HMAC-ALGO=
,
> and CHUNKS including ABORT), then echoes the cookie.
>
> Should sctp_assoc_update() commit auth_capable and peer_chunks only after
> the key is installed? Alternatively, should the ABORT built in
> sctp_sf_do_assoc_update() not be authenticated?
>
As commented in v3, this is an pre-existing issue and should be addressed
in a separate patch.

Thanks.

> >
> >       /* Reset init error count upon receipt of INIT-ACK.  */
> >       sctp_add_cmd_sf(commands, SCTP_CMD_INIT_COUNTER_RESET, SCTP_NULL(=
));
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/179606760834.392646.8338794156534192538%40gmail.com
