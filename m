Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797903181;
	b=w840rD9S71u4Nqk6cCidxU5cf28lK5c2X4p5dLlSQXD7wAfu/TftQWj9QctbTDTCmjrd
	 p51hmxT/0Eg31UNC/qe2vkMWlk64P8y9HuYhumXTmH6O5IB5tqrWC07gRVcjLZfwa2gEc
	 JV4rkrweHbmMJJbohOJQTsCoVzXH+YaZA/Z7g7dq+PxJzHkjXjeoYkaygXsdaSc1c9bMV
	 lw7lvTiWLYMpHUrWF3VTVh79DtlO4ryHXMyvZf90NE2HFTTGgNQ27kpUQvZGbjLzATZ9G
	 pFrDmzziHXWxiD1h6QyIBlcefrlNOVDL79pQZlBq2uIz+N9gd1+/Ipq2RwqeksR9bkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
	b=ElaDCI8NENBrOLyz9oiZ+V71U7lpPV3WsPYoyzWQZc5+Fv+vZP1tIOq3DpCQppwHvF3y
	 3nx9D3ZmEU9xwQreOse7+9zwR84XG9VlnuJnHYJiuSe5+vuriiV8NFW3ocgEZSfReRSFe
	 eNRDUZRr5opjh98dwfSGSzVCH8xk1/1Db4Ib7dpRO7EK0VtFOV0LbVNFkJWBjhcNk+4EL
	 S64Whf6poESkfZk3eHtEsuVEEsoD8N+i6FSw55FlfZRun9XA+WHIDSDoctLCliG8I7EEQ
	 VZYK9XR0SZv8jDSzBI3eII1MIXXzjr5H5Z0Sve9Mpo8HOrE9TQlw0UFzlyYiogn0AUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kj5dcAWD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D931D606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D931D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kj5dcAWD
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b8f92dbd76so1153247b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:33:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797903180; cv=none;
        d=google.com; s=arc-20260327;
        b=LN/5Ec9l/oSOdHYyPe6WQbBDengy7AG2ZztQ/bz7BttRfQCyKg0I5NQOC/OYBNXRnB
         SRwpvBx3VQ4Q18VPyawlf7W7faG7tLi0ly1GJBXdDDZraABJEQNTsKjHBrz5lI4Jqb9S
         5AGddz+2XflODZPr0l0/xeahZXO6f9UB8CL/GyHFcZx9b4HDBfd1OaiIaQtg3TXxCZ71
         FJLQH4do/fIstEv/QwuHqM555RuZalPvNsAUnlX39MbisTYJd/Ta/Sw72lddrpuXQC6B
         aaq4a7GLxrbKsyhf86YPlA+4pBzxvkCr68pCmne4RHg4Rdrb5GZtNNv3jk0QVblkcOOt
         evqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
        fh=bwDgCMLH8QBtqQZLWpsglBr2Nt4KpdAWfxsN41qhL9E=;
        b=QRftxw4y7EWkHsD6S0rcOzzCCRmxwFND0RSEoZL2xxbR1K07xILCLXwNT0dx8nJHpr
         VMNPgymHF/e0mOesWRwinQJ9oaWQB65rwht2eHf1OSntlpGMzBNTPZwII89X+uoZQjMR
         +DkeVY5yaqjCRc9FXlOItgXRTcPwIACYMlxqCyDy65ScuGGDNCTMLt2gG8Pciv5j1rK2
         suwdEGeYQhjfKF8c3w6LGdIACa/BnbRiV4QAfjhiVZVUVql889dLiqKzpae6oZeX8VpN
         0q9FEkBeYJbvgLIfIyMCehazAjEzX7jssRdcqB2L7tFnSgyig9pi9EFLkjA4V8htC0iU
         o5Ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797903180; x=1798507980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
        b=Kj5dcAWD5L6+siJ33SoLNbpENm70IBJiUS//LExVQTRBfO1ctHK2n6VtTpoEvCmoLe
         4zr//AD36gvzxw6AOz341+QR4U+EDlYjbvQ3Lcl6HeCF2cErypqOT4vTelwlnv3VVYJe
         15KzYJilwVV5/2aRv9wgV1gygf0tYVbSLIduwNMnDUaE93+bXg0NgGlcoawcaWcDenwV
         z2Sx5ot/E16uoxthB+MLXPxMgxWmRLD9kA84x9mv9xmjvzAuJ+Ny7NDW3a7fP4Ek+GZk
         MOMss8Ab4VxK+RArA2p+F4HWyj6oK7/uOZ7Z17aAIH956l7QMiN2iC+8mNZuRbLG7MHg
         Gs1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797903180; x=1798507980;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
        b=fUSNLQjuG5M/Xf126jr2Z4H1m7AjC49x/FkPdHhBiUAkjrOE4p+QkPAAZ7a91GUW3W
         ORfa8g2HFNSrJYc2xtOWPv6BIP4W7SidfkRZhLDzaI6qshzVs8+258HYViTu8kxk1THL
         WFrhw3SAzltHgS0+vnsv69zAdq5fOeg65Owttzs5Fp1ieRFwDG1aix5jmlJL/aDoRYyR
         RfeM6saAj3pB9JjF8KszEphUarSJZJ22TOqUmLJQ/ByUpEh82T9OYxaNoEXT1OgNlH6c
         P4LyC021I3BDdA5cwiHQ82lls+wrSfVWLLyczJQxPDw7P28yYJpcPRXpZdwc9HLmXqrm
         DyaA==
X-Forwarded-Encrypted: i=1; AL+hErGwSSQltLcR0qs20t8ZAyz2oLNTaf/cNKy9Tlizq9YEtPCflCGaXDrlybU4Hd4X9ttDx4ngZU934M+llDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIGBmRvwoBXreFlLYj3kGK6h0vcRD7+Lb6t2r1dZ3g56OGl2Tl
	Zyw4KgCaoJtocq+0/Y0oiP4/DK89mvwWM3ta/yP3PxaU63Z00uAT2DxOuCg5NQRfTzcSCPp/i1l
	TeUdHFuafKjoZcMCk6djMH0tP4gpqdf0=
X-Gm-Gg: AZFdTZdCNnBQxbPXcCbnx7Yx0uaHCGX2fO086Ip9i3E70fRNS053g5UQELzMRBoAG7j
	u1E1gEnu76Nly2XoQo766Lp5Pp25wP4OBWKP7yplis4jJWrcoiN3teUEVUA3g6+DVL9GjxbKNNG
	6ukDX27rXqs6Trx8STFR8QJQ0rxmxlyD7D5GD79g7OTAOhgyW1EJcdFwEMu0nIIxB3AheYXTZxy
	EhlfAtWDvgdIuWKKNC2gxSD5s9UHDujh3ObLptAmI8LPf7f9qqkhNTkyrEZR5gIKtDoFiOr309d
	uo/ShGseREMcfuef7KaYuViNxFfI5nuntLDHAfonNjncmCHRxhs2j99gpxVI9sMLQ9KisZ04vem
	wFqp1ljdyzFWGDzc0BBfAWzCkJHbGrzVXEWWqed8KZ/b3gTtBwLw0xaNH0FOY7511nKEC4b+mB+
	sIwkkC
X-Received: by 2002:a05:690c:6f85:b0:8b9:2a4:373 with SMTP id
 00721157ae682-8b9192ca520mr1582687b3.39.1797903179900; Mon, 21 Dec 2026
 17:32:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221112817.585657-1-l1za0.sec@gmail.com> <87a4lyiyc1.fsf@bytheb.org>
In-Reply-To: <87a4lyiyc1.fsf@bytheb.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Tue, 22 Dec 2026 09:32:48 +0800
X-Gm-Features: Aa3M54rZ1GL88snHPz9RTG9fpyx_jy2gsaAwD8qQMz5jeeF3-UtYc1hXQQOUsy8
Message-ID: <CAAwbnpeK=LsF65W1o5SpF86tTnt4FDhG3RKhD8fa4t9XODXsYQ@mail.gmail.com>
Subject: Re: [ovs-dev] [PATCH v2] net: openvswitch: only export ND data for
 zero ICMPv6 code
To: Aaron Conole <aconole@ovn.org>
Cc: "l1za0.sec--- via dev" <ovs-dev@openvswitch.org>, aconole@redhat.com, echaudro@redhat.com, 
	i.maximets@ovn.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	dev@openvswitch.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 8:59=E2=80=AFPM Aaron Conole <aconole@ovn.org> wrot=
e:
>
> "l1za0.sec--- via dev" <ovs-dev@openvswitch.org> writes:
>
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > The packet parser initializes the neighbor discovery fields only for
> > solicitation and advertisement messages with code zero. The netlink
> > serializer currently emits those fields based on the type alone, so an
> > upcall for a nonzero code can expose uninitialized key data.
> >
> > Use the same neighbor discovery predicate as the parser when deciding
> > whether to emit the ND attribute.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: 7c988176b6c1 ("net: openvswitch: fix overwriting ct original tup=
le for ICMPv6")
>
> This is only partially right.  It is what was explicitly zeroing the
> data fields, but the actual issue where we aren't checking ICMP6 code
> value is much older, all the way to
> ccb1352e76cf ("net: Add Open vSwitch kernel components.") in
> `ovs_flow_to_nlattrs()`.  I think it is probably worth flagging (I don't
> think you need to make any changes) since it isn't strictly-speaking
> correct behavior.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > ---
>
> Thanks.  I think we similarly have a point in the netlink parser where we
> don't care about having the code =3D=3D 0 as well, but I'm not as concern=
ed
> about that since it is just checking predicates, and it won't
> meaningfully change anything.
>
> In future, if no code is being changed, and there isn't a need to
> rebase, it probably doesn't make sense to post a new version.  Just
> posting a new version to include a reproducer that won't be used in tree
> is excess load on the CI infrastructure.  You can just post a follow up
> email with the reproducer.
>
> Reviewed-by: Aaron Conole <aconole@ovn.org>

Understood. I'll keep this in mind for future patches.

Thanks for your review and feedback!

Best regards,
Haocheng, Yihe
