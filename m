Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796161719;
	b=B4d99EI6MfCYVrhEsYuEmt6SWyt4NSngrULbuC73wU4e7d7RPERQE6d0hwiMqCH9i2tt
	 QxxbX6c/LKb7GGeyZWJEs/8W2w6KIJwCHvFNYzjArvDL6vq7QgOwtC02NKexKAKhzBV40
	 JTeGQ9MdWHYycQceg2MkA9V2JgHbi7v3Ul1Go6N6lk2JBVIOACMZTXtbgqc/jONC8zmjg
	 RJ4v6taT/44sYa74B0F/+xsG9tMdmT5WTWq/TeYizz5iseEawzdRNZG2OvrgOUUb3lE86
	 Y88Y4iDMVFAhUXgmgyfu0gQl/I2tcwTNOrOPAFjQr9AdqeyUHZP/u7F1UwTZFlJ/Ldg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nJMHHue47pxEExihNOTeO7VT8j2qBgYtUlD85ZCDdv0=;
	b=THVgseWSH3GJn9mAYSyhFqWJJdprFYVeJA+Ta41qpCrG7zWy8gi1/EAayRsIuvCpIhf/
	 u739GocyCkqi3CM/w5HSUMS+9eT7m8E8jDmOU+xmKs/lCjqYS1Ow3SJsjVOC72u1WGXNt
	 Nxaimto/rPHoVzgHUb/5XYS6o0M3YTQ8fPS6cVyRKz+hAXQvzPHSJduc39z6a+BW57gaY
	 HQGlvL/QEMf4x21BE00MjZkOuz+zSB5PRTHT89R8z3KfV9Pcwew8fNT0ecbHpB7j+BVD7
	 RZSXpEnZUguwwH6jLWbFF7CVRp9fySqdMfNi0X6006qLHYAUrbbJn10lskprxEq3x2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=KISnPYMB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898FB606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898FB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=KISnPYMB
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f11330e550so26963025ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:48:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796161719; cv=none;
        d=google.com; s=arc-20260327;
        b=j2SsxnlBG0RW3JVroxNZL3NRKfkNQ+7zZjy9KWOcA1DcULx27s7ZSYV9su6GLTVqsf
         uyv0ziAxH1UJiYt5K8Ve448Pea9yHU/RPpylghcjGDQu4+ttSYAv7yhsNgAiSKK5E7LR
         gH+6SLrVnNo0Q0A9QNvJNhZTABopW1MzOrF/abidyBn4lDxx3j8FOAEW1r1c8V7ROPNR
         aDUs8ZUXEnYjEumPJuIyaX2gwfF2c6L4hsPtOQs/OuZdYeyobPtzXhdxeL/rs9Z1+iY2
         LQPVpg0ux3p/kKIq2A1yvWJ/xsh0Xu4rTIjW0UkqCRtzuWNRSIpaOR7ewo17nBgRiDrw
         gJgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nJMHHue47pxEExihNOTeO7VT8j2qBgYtUlD85ZCDdv0=;
        fh=ysXvj4bnP/CCQ9nVJ+aToQyrA9GkJiubXv86+9tkfXw=;
        b=hK6bP6A0xpysPkX9MYuXt0ViTpj6j/G2HaWwUCBwIkRlEI2MOtVyGLI3CnKHabHBfr
         qYViKAoy7/ruRSz4mAasRVKsWncWelYGREy2facq04ETG7vDmcf4cjDC4ewB6G1BN3+7
         p+0fvybrwKhHtf6VPZBJMg8/wHh0dLjRjuXTxbMwxyqhC1a7yy4IJjkpsEgmE60F3bhW
         OnfrwfcWq6xJge11ySV5hOiUh3v7/U51baQzT9xyGV+buOsEYNBqoUxugKx2wHZ9b3o+
         S8CbIsKrogxXGNUf7zERleALcxUMceY4WPYaqLQyyfE9d226clGhD0uH2SU4WwLzgg/N
         mdzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796161719; x=1796766519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nJMHHue47pxEExihNOTeO7VT8j2qBgYtUlD85ZCDdv0=;
        b=KISnPYMBmm7+fa1o003hOLL8B+VWCshqWZJBog3r/f96u6zYv+0VBZfXFfomZjxuwd
         LiWlbM6ZUHmUAqSXstDXvPH4ylod0qU5RzWYcIldxdkaJuNIai9bSpqewp5iBL+BVEy1
         7muDLof6lvc5am+1hDgkXbfMJdSHQKcOuEqKEi223Dbx9awz/6yt5rE8fz+prwk8xkRS
         f10EUq9R8ARaUmGqBul3iXscyLInsqh+G0xB0bEzX/duLvBTKTzjy8CywIdULTzMVCFT
         H0cH58RogKrRRws7aEK7W6/LjZ940EQU9PnDYLfWtZuBnnnzfWXFLgYeKtISh7SrSGXa
         vLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161719; x=1796766519;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nJMHHue47pxEExihNOTeO7VT8j2qBgYtUlD85ZCDdv0=;
        b=FzGx23ovMaRaHkDLx83K17r1WZr1hRLxpDsZj/AVKCBW14Yc6lWb0i9o56ospIueUj
         G+i2vRvom3vrY1wCQ/OZzMhGf1HvOXEH3Ka25lUyIrDPjWad09Cp2NLhfZUzu2+GvCuz
         lHluS27KksUmJWZrmgi56Rw5VSbkP5+v8bDXL2BXyB4tKeHobmGM+UxXcmVe//G0w8hV
         RIHtzyHqhQN19okfSwoDV1oSD6hr6VeGDxLrZNf7kpVstj6ec8prIieaEjyFEcSn7gZG
         o2YIomgaOd4At2kGgWMrLEfbYAbaw/JTaFY2efUvGDMXEAYpsbSfAWFYGyoLoSpAOcUq
         zEvA==
X-Forwarded-Encrypted: i=1; AL+hErGYOIjKorAZD6pRP5NSXk3BmFixWwjwzu/TrrziGo1Tn2GqE9aBSwupLYAcYMH6rxthoQtyUra3toUOvlQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z90bKCoQV9cZHWpoFH5So1NY8HbnIxNP9VC3yO0JWw+dz18/wPn
	hQzqTczUvNUhhJViuouscW1liLm76DookOzmx41ishzWpx3vFnFpDIpOwRqdwh0gtaMG/ADz0Wp
	nZs+KroOboUp0dfTlo43wpySO0Y3n800COXb28x05
X-Gm-Gg: AZFdTZfit6mRcOzybnulifKfMMRtsWqswBu915qmJZi221QHF6VdqKZUWQjxyTkCy29
	82LCU0jIMZRydfcSVCsoXx0tmKGsSYhSSVVkn2G6610xSovVxFJOpsf5plxu5ROWKTpxZcNimAv
	lrUD3fTKTbNBx2hJwEuAz+oeKr9BEM3H6Yx3g8FBy2HIoUC3GGMiHMzj6THlxxuns41ZxRO6v6V
	twL6d+Ro2iHaYU1NxdQbCk4aBVj95hNxYF/lMfI4GH+NoiYqEaaepufQ18CXlULfe/BauxCah9b
	gbMn3v40ruKKLPvmgfozDVscgL93utLsSgv6tMCT3bBV8xrKhClL1RSqEJSWlfCC14YYugZps8P
	OTw24sHcB2EgdN+E3KgxXqAS9vVA1OuXForGNOkGFnBwP5DWqDn7YtryygCRLkvvv2INdagIsKu
	WWQPtgRBEnS+VoJg==
X-Received: by 2002:a17:902:e847:b0:2ef:e28e:8f17 with SMTP id
 d9443c01a7336-2f03f1dfb9emr386212045ad.49.1796161718703; Tue, 01 Dec 2026
 13:48:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261031211258.1626829-2-Jeremy.Jean@oss.cyber.gouv.fr>
 <b446cedf8a7977337389f8cdc1e5acce@paul-moore.com> <341401a3fa5863542319566051bde1ea@oss.cyber.gouv.fr>
 <CAHC9VhQECaSwpjUgSoCgZAgEphEk2jKnZFESn4ivM6JAjrC7HQ@mail.gmail.com>
 <a9f7228c3ab1989bc1b26a0f4e686293@oss.cyber.gouv.fr> <20261128125650.3511329-1-maguicai@kylinos.cn>
In-Reply-To: <20261128125650.3511329-1-maguicai@kylinos.cn>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 16:48:25 -0500
X-Gm-Features: Aa3M54rn3CZwWPoUD2lMo4PO-PSZsM9i6RzViqaeL3qx7ZMpJKbFIt-PpeYVAsA
Message-ID: <CAHC9VhSgJ0QiP+Ab2KThgiCCXV0oUOkLHLB=6xim3JwakdWj-w@mail.gmail.com>
Subject: Re: [PATCH] audit: fix UAF in kauditd_send_queue()
To: Guicai Ma <maguicai@kylinos.cn>, =?UTF-8?B?SsOpcsOpbXkgSmVhbg==?= <jeremy.jean@oss.cyber.gouv.fr>
Cc: Bradley Morgan <brads@mainlining.org>, Eric Paris <eparis@redhat.com>, audit@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 7:57=E2=80=AFAM Guicai Ma <maguicai@kylinos.cn> wro=
te:
> On Tue, Nov 17, 2026 at 11:36:19AM +0100, J=C3=A9r=C3=A9my Jean wrote:
> >   retry:
> > -               /* grab an extra skb reference in case of error */
> > -               skb_get(skb);
> > -               rc =3D netlink_unicast(sk, skb, portid, 0);
> > +               /* clone the skb for retries in case of error */
> > +               skb_retry =3D skb_clone(skb, GFP_KERNEL);
> > +               if (skb_retry)
> > +                       rc =3D netlink_unicast(sk, skb, portid, 0);
> > +               else
> > +                       rc =3D -EAGAIN;
> >                  if (rc < 0) {
> > +                       if (!skb_retry) {
> > +                               /* No send was attempted, so return the
> > skb for a later pass. */
> > +                               skb_queue_head(queue, skb);
> > +                               rc =3D 0;
> > +                               break;
> > +                       }
> > +
> > +                       if (skb =3D=3D skb_tail)
> > +                               skb_tail =3D skb_retry;
> > +                       skb =3D skb_retry;
>
> Requeuing onto audit_queue on skb_clone() failure breaks the main queue
> path in kauditd_thread() ...

Yes, we don't want to do that; the other queues exist for a reason.

J=C3=A9r=C3=A9my, this (likely whitespace damaged) code snippet below is
completely untested, but this is what I was thinking when I sent that
pseudo-code earlier.  Feel free to steal it and see if it solves the
problem you identified :)

diff --git a/kernel/audit.c b/kernel/audit.c
index d0c2036bde75..0d8156a7ddf9 100644
--- a/kernel/audit.c
+++ b/kernel/audit.c
@@ -790,6 +790,7 @@ static int kauditd_send_queue(struct sock *sk, u32 port=
id,
 {
        int rc =3D 0;
        struct sk_buff *skb =3D NULL;
+       struct sk_buff *skb_retry;
        struct sk_buff *skb_tail;
        unsigned int failed =3D 0;

@@ -810,9 +811,12 @@ static int kauditd_send_queue(struct sock *sk, u32 por=
tid,
                }

 retry:
-               /* grab an extra skb reference in case of error */
-               skb_get(skb);
-               rc =3D netlink_unicast(sk, skb, portid, 0);
+               /* clone the skb for retries in case of error */
+               skb_retry =3D skb_clone(skb, GFP_KERNEL);
+               if (skb_retry)
+                       rc =3D netlink_unicast(sk, skb_retry, portid, 0);
+               else
+                       rc =3D -EAGAIN;
                if (rc < 0) {
                        /* send failed - try a few times unless fatal error=
 */
                        if (++failed >=3D retry_limit ||
@@ -827,7 +831,7 @@ static int kauditd_send_queue(struct sock *sk, u32 port=
id,
                        } else
                                goto retry;
                } else {
-                       /* skb sent - drop the extra reference and continue=
 */
+                       /* skb sent - consume the original and continue */
                        consume_skb(skb);
                        failed =3D 0;
                }

--=20
paul-moore.com
