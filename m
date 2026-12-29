Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552945;
	b=jpecDQrzZ5sTv0igJ2dqhfavbiVsyS1ih8SfOoTxmYEIWpHKdSlVjjVJc1k4dn8zOQPi
	 H+FQP1RjQjBkyHej5A3WJW4i/5NJuA7ygjOa0QcvQ1bnS4CL2b04aQPKem+YeRf9KsZKG
	 fLuYcFl7dNUa4nYMHk1G+SN530BGd2uxpQhVqx01uP9Iy+q39NMBipAMnMN/7xRk8CIEq
	 k6AZ1LVccbQ7hHRz46Bef3S6XdKRVx0N2Wlj73fNEaWYOAiPnZBlZWU26Yn0/P+LzTBBh
	 gXcxJ9LMUNQ1sSwCZvpgJjeIppVVc2mnQi8SASPUFY2OvqcqgBXJQq1M/Ixtopn9udw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zdWS6DDXUL19V1HoGZHjYIjz5BmTcj11QahN7dOKZbc=;
	b=qcLlY1ZKHWQdIX70xwyvV+LA56/YUQTCAF10pQJrcyOlpPYdmCvJJ71/mTDFaoO3W9KY
	 jUuUyZONowlOr2jfzHhkEDTPQZEb0hgb8/2BFg2qFbkXH5e19guwJ4KCLJLcMsoIOt/h6
	 nnniF6XgCggGAUTWYEZ7FubEcCtStnxGVUjB6iXRPpjqJUdmwaJJcU35h9IL9vbb2OxXT
	 z92tnY7zLAC7xeweop42vrZCEpYwp8UAlk36/Enevna1fn1JyXxFnwqHBbtG3E14Un5VC
	 uxZzgNlXt2Dg9nD+Fr8tX2v+fISdCcv8SyT7sAnHmohh3ifnxaFS/PQmRWpVKtkZFPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jr9L4u72;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C99B606A686
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C99B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jr9L4u72
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681d866374cso5847946d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:02:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798552944; cv=none;
        d=google.com; s=arc-20260327;
        b=CnB7YfJ29/0qEEXKGr9AQiAdF6RHRKAhgHUexhVArmEKTtF9OrAdOF00axpnDFKMm3
         QtiVW1ZmBLy1CbIkEYU186hSHJkgKLyY0F6xzPlYgsFor/rhH4UOtcuzO4F/dp4FKKSa
         lRLX+lMT1n5ImR/yLVwJwZjBKrG75aFnF/+UtUav7tlTZeQ3gvPVTonggCrTxRzlOi2s
         omgPGGmp2+2BeypcI/yOsMZ4j1/hcUyU7hbdLg6P9qyMsk6GCzhg+vMOkG5fHUIsUP5b
         npiCCx0SFWaAA9Ne7yejU/liYsXKfqo+RCh1vpnWdLaQJmKesddHM0hXTKJkLump1tog
         L+xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zdWS6DDXUL19V1HoGZHjYIjz5BmTcj11QahN7dOKZbc=;
        fh=qE17gESR7bguym8GLFjx1zWzFetHf6myi0lS5n3SvZE=;
        b=NKMWAxUWxp0dPp6Phi9DIR1MbUuk2GdSD/W3ZgkqAH1zWD9qTdMqhLmiP4HsCV3Psm
         HZmC9t5VYobXUwsX5BsfvhHlRSiF/NsF6+kL1l5gRMFZwYTU4D1dhaVBdRjXq2oxztQ4
         /mqMEER+lQUCovIxntUJ4krbGoLtSrPODNdVFeNF1vZin4T2DFNnMUrbEM+6A7/LVUhV
         teU8nc/9hjBdR39wCyz950PkQrPzzhq6Mw5gE+sOH9en0DnCQddXnLqMWFycVBLnO/ef
         rXkCPYciXHqsCalOrn4ZbSxV6dvVCZGVVxaaJFM7mDv4JrfGo+rjtB+L+JhZ9HkLPtuZ
         jJGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552944; x=1799157744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zdWS6DDXUL19V1HoGZHjYIjz5BmTcj11QahN7dOKZbc=;
        b=jr9L4u72mGfwi8f4ZtsB8PZtfrBNlk3+Fz9xwTnJU1XUQBY+tJ3H40H0M93kPZsIYF
         xG33gT25lRUuImy7JPsBMKSqMLyl/lpsyQ9oF9N5OcX9ZkWi37CF8XlTthSk2VlfRtHT
         sowT8+MK67y0wR/kdMWQLTrX1QPAYU8qO/m+EeyjhnPq1NBUcVFk72mSm1bQw/bIcsws
         k3//wdi2Kl1J4ptTjSMeuzbAewebBNuN1DQ7a+qoEKQW5ZFIm2bnVaCjIUVK2BMVlhbx
         EJVD+zClCaQY0A3q4BOP3olySRuqxhNehXlujb7Zbkw7w4utbvLZeVKVqyPluNt3e1H9
         v4AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552944; x=1799157744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdWS6DDXUL19V1HoGZHjYIjz5BmTcj11QahN7dOKZbc=;
        b=VZH0pc5EMrYDECX2N6pzkIyhMZSQXQpaYe+FhZD/VQtvVzZh3yH+NsV6UOfqni+9Qj
         Es3FNdzPkM/gAz/T9ZrMkOoVc7/npbfYyYydLEDVktOo3o/6TkV4UjeBngp/XAJ2sjFF
         Sk7hdmNC4wdjOfXN7nRcK+xRZjMqUcW/V/1mgym4rJ5tqfIOM0Jb5+mxO8mNikQGZ0Ja
         1328NbtCdD4Xgkl+wItqSm0pm6rWA0Evp7b7mcCs4l7oEdoct4lrn1vd4k5xuljdL4cs
         Lofyh1ONdbITu7N6GQGOw+nooXQhKy2oh1njv8XsN6kxej+t+hDegXfmW4+6Gh5Xoas3
         NRrQ==
X-Forwarded-Encrypted: i=1; AL+hErGc7NaWSwNEOvpYXgLCXCmEVyZZj4Jb5CYVNoG6hgeYYTE4XoAJG43T8B/yn0+zHUESMR3nAEx/MRx8M1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbUKcxk7tr2/cJUn+A0FcY/QKCIIcbdNnvNmXkm20hfs9az8Mk
	HeHFrf9caOguU2Gc0hhVo636LfKWtKxj00cV1wAadrZ4/vgPck56VdAEMEmMSkB3FPSWU+3NDny
	UMukH89s2U+tYV+O1ej3g2hkvfYiPTfo=
X-Gm-Gg: AZFdTZc3r/SlNEsf+hC3nFlN+fCyd+k6xrrBCWbPtpTJT0wrMu7rXWA6LY9v3nNFhO7
	qhgwbjWSfChGFa1/1CrrD15koBiZrK/H85P4RUciScqbqIfgt2Ieu5aEz6W073tRT+I968fPoOm
	wyGET+GtUOTnrmv8eCvlhL4y1gzCCvhwokhG9iMS9g2dl4hcSMRliybK4fcKwPJSxYZ6RoCvTIC
	BzNk3+XXmWF/xAK3GqcDuALiz4ypqB+fN0N+uydx+kVrZxc3f0Tgj+bhpk/LbwCFGcjYFt4NuwY
	/JfrFfbp4A/pqubW1Ixkqz1ciCXuatKgVI+/30LcCWd66qatFhCLwWXZo1hqCEu0gEGbDt3BSjg
	zOh2WyLqAhPilz5G8vKBzEvIwclGPMmcYys2q6dlQD2fJkYMnkN9oGEQIPw7wlyouZJcnbDPwxr
	mrDIY9Sa8ScQnbyfM=
X-Received: by 2002:a05:690e:4802:b0:682:20ae:b9a0 with SMTP id
 956f58d0204a3-68220aebdb5mr3068263d50.16.1798552944059; Tue, 29 Dec 2026
 06:02:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225075703.2659345-2-bestswngs@gmail.com> <179853157049.2435140.7373785155930851787@kernel.org>
In-Reply-To: <179853157049.2435140.7373785155930851787@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 29 Dec 2026 22:01:48 +0800
X-Gm-Features: Aa3M54rlYw9Gl2ht6ftAiYEGObz03MdmXRx-_dBOIK0obIBm0EMgILP3UR908rM
Message-ID: <CANgPUi3YW-xQxRaBRmQs0HhoM1PLVbdxbwUY-=jgcyDFkPPLpQ@mail.gmail.com>
Subject: Re: [PATCH net v3] net/smc: skip CDC receive action after connection teardown
To: netdev-bot+sashiko@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, 
	sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com, 
	guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 4:06=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 (3) =C2=B7 High: 2 (2) =C2=B7 Medium: 0 =C2=B7 Low: 0 (1)
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [High] The new `!smc->conn.freed` guard in smc_cdc_msg_recv()
>   (net/smc/smc_cdc.c:431) does not close the stale conn->rmb_desc=E2=80=
=A6
> - [High] conn->freed is a reusable boolean, so smc_cdc_msg_recv()
>   (net/smc/smc_cdc.c:431) cannot detect that the connection was freed=E2=
=80=A6
>
> Pre-existing issues:
> - [Critical] This problem wasn't introduced by this patch, but
>   smc_conn_create() publishes a connection in lgr->conns_all through=E2=
=80=A6
> - [Critical] This problem wasn't introduced by this patch, but
>   smc_cdc_msg_validate() assigns `conn->lnk =3D link`=E2=80=A6
> - [Critical] This problem wasn't introduced by this patch, but the
>   producer cursor count in a peer's CDC message is never checked against=
=E2=80=A6
> - [High] This problem wasn't introduced by this patch, but
>   smc_buf_unuse() (net/smc/smc_core.c:1246) releases conn->sndbuf_desc=E2=
=80=A6
> - [High] This problem wasn't introduced by this patch, but the
>   failover_validation path in smc_cdc_rx_handler() still runs without=E2=
=80=A6
> - [Low] This problem wasn't introduced by this patch, but the comment on
>   `freed` in struct smc_connection (net/smc/smc.h:282) says "normal=E2=80=
=A6
>
> --
>
> net/smc: skip CDC receive action after connection teardown
>
> This commit updates conn->freed under sk_lock.slock in smc_conn_free() an=
d
> smc_conn_create(), and makes smc_cdc_msg_recv() skip
> smc_cdc_msg_recv_action() when conn->freed is set. The goal is to stop th=
e
> CDC receive path from dereferencing conn->rmb_desc after smc_buf_unuse() =
has
> returned or freed the buffer.
>
> > diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> > index 32d6d03df3214..499a2473b79b4 100644
> > --- a/net/smc/smc_cdc.c
> > +++ b/net/smc/smc_cdc.c
> > @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, =
struct smc_cdc_msg *cdc)
> >  {
> >       sock_hold(&smc->sk);
> >       bh_lock_sock(&smc->sk);
> > -     smc_cdc_msg_recv_action(smc, cdc);
> > +     if (!smc->conn.freed)
>
> [Severity: High]
> Can smc_cdc_msg_recv() still reach a stale conn->rmb_desc when the handsh=
ake
> retries on the same smc_sock?

This is a pre-existing handshake-retry issue (mainline already leaves
conn->rmb_desc set before smc_buf_create()), and is covered by Bryam
Vargas's series  ?  [1]


>
> smc_buf_unuse() in net/smc/smc_core.c releases or frees the RMB descripto=
r,
> but conn->rmb_desc is not cleared. smc_conn_create() then sets conn->free=
d
> back to 0 before a new RMB exists.
>
> On the server, the sequence would be:
>
> smc_find_rdma_v2_device_serv()
>   smc_listen_rdma_init()         /* conn->rmb_desc assigned */
>   smc_listen_rdma_reg()          /* fails, is_reg_err may be set */
>   smc_conn_abort()
>     smc_conn_free()
>       smc_buf_unuse()
>         smcr_buf_unuse()
>           smc_buf_free()         /* conn->rmb_desc now dangling */
>
> smc_find_rdma_v1_device_serv()
>   smc_listen_rdma_init()
>     smc_conn_create()            /* back in conns_all, freed =3D 0 */
>     smc_buf_create()             /* can sleep before rmb_desc is replaced=
 */
>
> If the retry reuses a link group with an active link, a CDC message that
> resolves to this connection before __smc_buf_create() assigns the new
> descriptor passes the freed check. smc_cdc_msg_recv_action() then does:
>
>         diff_prod =3D smc_curs_diff(conn->rmb_desc->len, &prod_old,
>                                   &conn->local_rx_ctrl.prod);
>
> Is that a use-after-free read of the old descriptor?
>
> Would it work to clear the descriptor pointers under slock when they are
> released and test conn->rmb_desc here, or to clear conn->freed only after=
 the
> new buffers are installed?
>
> [Severity: High]
> Is a boolean enough to detect that the connection was freed and then
> re-created after the lookup in smc_cdc_rx_handler()?
>

This is also pre-existing: conn->freed only resets to 0 when a failed
handshake retries smc_conn_create(). For established connections it
transitions 0 -> 1 once, closing the teardown UAF targeted here.

[1] https://lore.kernel.org/netdev/20261112-b4-disp-1c8d3a53-v6-0-36a38ae35=
021@proton.me/

Thanks,
Weiming Shi
