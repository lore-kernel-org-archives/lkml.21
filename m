Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691644;
	b=tJeTJenB8Ewg4PZ2+HLm5+hrNJwoctfWlHCnSU/Ce6P2OCLJdXYmoit4sjn7faF2qVwp
	 2wYhsW++b2IDsEoJlSdDvT5qroufPA4f5oM2UZBspDO+G3NvhsLCMr407IgpmahsM4bZG
	 RwTI602ltoyah5ZHnTWwUzbRJ+OkqFMPoxbGikThhMbF3TJSzySf7Q/MYh2gqLmoruTBd
	 TwtsmKlwsh5sIQRR/SZtSN1gbd4RIiafkpBhM8XHYif45MlBb8Opl0Y7D27wSObOBTyD2
	 Rty3sXClAgJM2EcDJlTN/1DLQSdQo+vjZ2cQerMlpeE6C3VCkC7l+FA4N0NePQs//SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=/K/IYdiRNy/37Ok9JRsGenl7UHDq2L88xRUrPB1ZaG0=;
	b=YtxQS48BDpC9aGo3qLpw60b+sLbeiTcy5GqtkDkQA5WZM31xUDGyHA1LU1B3KLssJq3G
	 Q7aALC+RWuR35I2vFo6uRNdXM9VlAsEM6zDIkK3L11t3Ba3xCUea4k8t1D9C9LwM8myGE
	 z/Q6sjs7Wv54XJCGHn1c7NzuX/T3bxlwmytkVAoTiAihqMhVezXD0ylxx25T+ZHwsWdNO
	 avuWgxsUz4ZM0t3X2e5gptDEAt6uwjE1C9wo04JjSrFGmoFCuI0FA4SvWENkIbRsTUZud
	 umVrYA8HhiAjdcp1uxxQ0YaRrSva0h4TB4856hOXWpNkH9tRV0Nm37PKjh61LHf842Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ohmnslhy;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF95606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ohmnslhy
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9212d968d19so76581446d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796691643; x=1797296443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/K/IYdiRNy/37Ok9JRsGenl7UHDq2L88xRUrPB1ZaG0=;
        b=OhmnslhyyCTGz+0uKxBqkAWRRBmUClZeF+DgTxIfTH8NO8XANZbxxDSVnBnfffPs6y
         e79nU3qGXDaWmrQKQGKFd8R6o3We8TX1BMB4RyRbwIBscp74zs8XjAK9Kov9AiNKKA3y
         qmjF0SBsSKKW87ky4aURNSEQvP8WABMSiiEHM2BPR+v/YAtwiVhpMIf+vQOXX6WmEsA0
         IRgVnHsSOMQ5AgMXTS0lcDTa9msv8gV1XTP0rl8jfEXHeJ6XLgMrKEXFJ+9sSGhDydu7
         wWhhKcONHtyO0mK/pOfvwBvmIDiniiUajC6FpSJ6sI7EDlzQf05NezTPndmDtApVtHGf
         /NRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691643; x=1797296443;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/K/IYdiRNy/37Ok9JRsGenl7UHDq2L88xRUrPB1ZaG0=;
        b=mDUCrdsChBYMdpIlKU4NBRFZMNoxmKUreOwSin6R1NGCJfdykNDGtgsqsEr46Bqgje
         iqdk/FAH1lKkDUloeDC6Bka1FPh2TlMYnEqKrM5/HSY+hyxCho4Ox5kIJ7BzTmuZGCyh
         bOBlqdU/glBUafYxEWgVrDaou5CfiqXGnWPgh6v+FfyF2wkkd4Tp2suupz26bfBt7eMd
         f3PBPKzeZiZSdeERCu+xzw66vSkkZ7VHTxjEGPgjsuqrzQlME3KEg64Dxj2zozyEWMDT
         d6FYpnIcfo70IctSCdgw8ByrotBpIJNT9XABQrxPU9RitKd7q9QNbtgLyiBfPnpmCZce
         2StA==
X-Forwarded-Encrypted: i=1; AL+hErGoMPOJaq/NZLepzQv/9E0GXfLP0gdMK7uU9fWdTF7sYpwKEF8w0I+nSH/bUl1kvwkZ5CVRjy1isQBRdMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/sL1ja72HXjfSQaJ77Tx+dwJor9NuF1g7cmYVmjBy9ePFCRI3
	c0oDRHHTsBh/Ovt4wf99HRP9bIsd5DoaTQTUuSh5eRHwfuxfH8GlVCO1yWHaN2N8MoatscTnqBw
	aSf5p+YuvkQ==
X-Received: from qvbdu1.prod.google.com ([2002:a05:6214:9a1:b0:921:3d96:cbb9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:c47:b0:91c:74be:97ad
 with SMTP id 6a1803df08f44-921e2684724mr191427096d6.44.1796691642659; Mon, 07
 Dec 2026 17:00:42 -0800 (PST)
Date: Mon, 07 Dec 2026 20:00:41 -0500
In-Reply-To: <axEqwoKBn16RFXBz@fedora>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-bond_broadcast_updelay-v2-2-969e1844f2c4@kylinos.cn>
 <179627939278.3146.9699110701797983880@kernel.org> <axEqwoKBn16RFXBz@fedora>
Message-ID: <willemb.39b81eba20335@google.com>
Subject: Re: [PATCH net v2 2/3] bonding: update slave array on link change for
 broadcast mode
From: Willem de Bruijn <willemb@google.com>
To: Hangbin Liu <hangbin.liu@linux.dev>, netdev-bot+sashiko@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	tonghao@bamaicloud.com, razor@blackwall.org, shuah@kernel.org, 
	jiangjiehua1@huawei.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hangbin Liu wrote:
> On Thu, Dec 03, 2026 at 06:29:52AM +0000, netdev-bot+sashiko@kernel.org w=
rote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 (2) =C2=B7 Low: 0 (2)
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] In balance-rr, updelay is ignored for good after the bond ha=
s
> >   been switched from broadcast mode.
>=20
> This issue has been noted in the commit description.
>=20
> > - [Medium] bonding: stale usable_slaves in bond_change_active_slave() o=
n
> >   LINK_BACK promotion
>=20
> This is a valid concern. I'm think maybe we should remove usable arrays
> for broadcast other than all these followup patches.

Is that sufficient. Notably, no need for the contentious revert patch 1?

Just keeping usable_slaves unused for broadcast and checking
curr_active_slave in bond_miimon_inspect()
