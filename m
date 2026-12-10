Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905993;
	b=EefWRdflSe81SupgzmqJJbNe/8J//GmyLgHg3WvRTfJ6F8Gmribuii6BnU9uLw7fljae
	 oL4jzwWyhlHRek3WC371SWkYGfdUuDeSYPadNWIzCArZT4tk9wYpTuAUfbKBUiXfjAI9C
	 UhYFddAETRchkWA8cVaXCHawef+NRLNHAE24YZLHL5HyDgC/S+KqxCSNFDMdmberP2VMb
	 CArjOHIoPlBDf44tmiwYrckcr8YyCUSkDRdNBTvqIR/lBQdnvyKNnaLQOKp1Aw48V87Tu
	 wa/2JV8hVwwQtNFik+mwsBY1Z6X1P0ngfPEPS/W9D9uWH+vRGEazpa1jrNVmRXFVFdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905993;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=uTZXIntl6De3Lp5qVTmxRVw/BTrYemA7B1LjoUdNQrw=;
	b=DnFy8o6VEMpyMyQu4hjZ3oRijAnMsc21AEnie8jojvowXwCZVXb41SfMDVzRHKm9yOIi
	 troE26szKYdLmUDFg/QNyWWzQRXEDoo5wAYJ1uvRPuXYER6X3IRYE8+o+H+ZheDEONu0Q
	 0Eg4vKT99DobIEsNUObLNMob/KnXwBwuQzWqDLp1abKwPoJEVgtyZQZUhMHJ0Z807znRT
	 T7dJ1pQpVTBAWJOM/ynGW+CNP+InRbFPUCu1Gur8Zw0KYxTeOr5VKxlwAJ1BFV62FJfSa
	 k6+M6tGC5CawfxTtNQQ1xi4DPPOyIMMiDCaA52UFI73YBN82rvbdiUbfhF2viPR1DhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=irUJwp2E;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=d3WF99ho;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A019606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A019606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=irUJwp2E;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=d3WF99ho
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796905992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=uTZXIntl6De3Lp5qVTmxRVw/BTrYemA7B1LjoUdNQrw=;
	b=irUJwp2EKemOVxNcmL/q8BMx04SD0vPZbHejI+JXc9aecT6mIFzKBVZYym2sLUqDkvOsiB
	hDVUpER/NNE0yx4DXWFeADhpn/Dzy2KF0Bzf5kgGjbVXLCm+8hK4KHzVRf+KXdcmWFQVMU
	8kbHnUaDczGKRl6nttug1S1m+NfPZnA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-416-cPVN8-gxOBeBm2N-tJ3Ubw-1; Thu, 10 Dec 2026 12:33:10 +0000
X-MC-Unique: cPVN8-gxOBeBm2N-tJ3Ubw-1
X-Mimecast-MFC-AGG-ID: cPVN8-gxOBeBm2N-tJ3Ubw_1796905989
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso5922895e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796905989; x=1797510789; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uTZXIntl6De3Lp5qVTmxRVw/BTrYemA7B1LjoUdNQrw=;
        b=d3WF99hoeVO+gikJ0D4JLZJotwxD0FhuMrNTxSzhi9xtIDcdNqNcFCGqGxGeaPP5hE
         p51NoL25s6uOew7XfLCfbe5azf2O6hODp319dc4hxDDHXb0M6Md9GgtMZpD4wFL+78U/
         7WHYw4uTqnsiBzKgSJVdmWvY2P2D5mjIWaONkMglaI7yX+WucdlAAK5mhGn3vEHY3v4+
         I42gj+KgSJnTJerN9krETiencPYbyC1CSvQxiUlC5N2+XjX5Cb+FZUBhqpJtQgc8S0Wn
         5pd5msvH8ENnrzsQ3YQeHF7djy0Z6jst9nkankDBJtigWXcEoYhDWazPn8nnFWH4+h2Y
         bCOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905989; x=1797510789;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uTZXIntl6De3Lp5qVTmxRVw/BTrYemA7B1LjoUdNQrw=;
        b=z3zKk6Xvy7LJtNGOl3r+p1IlBUMqUyacbn7Jg/4Dn2hVlkGnq7EDUHfSRDDfJMWFAH
         5Y8SXdXJ2lIjyvGmAEAvsR1CdTFphgfQbISzGNZPWfRsqUpT2N7O3ei07770bAMLid8q
         yJqW0wygxLmCUEVbbyMRSTM2n2tDTzNG3m3ZPpYDjGlALGLCXzRkzJQ3zfzhqQIxHSDu
         NWD0jX9T9Eegxy4356j3XrdUVZLrPG1i2pYYsCzCNWtNTRwJEaRjzNJyIIapDqnYPs0A
         jfvliwqwPOTqh783i74ZPRcf+3eRbvOItmPmzKeUYBuPFIMRiUrwJ1w6nk2TIYtSVREG
         HkDg==
X-Forwarded-Encrypted: i=1; AL+hErGnEmU3hCN8HVYjfC9NafxHHsUsDYWiYeW1Zk9ZmsO//aHFrF+LDCVB0gnHu2OT3uCUr5nJbopK27iuMNg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CxK+L8ejLvnx80lAvlzqBwVaEP/oHQOtfFD8pr/1fHx7IIM2W
	iVtlmSzZyLvWDfI3MMR1L8vKo+ndMea0U/+VLw/cn/3CqG/mAAg2CzZ8m9Xx3/px7JK2qSt/ZRK
	DNDPY1N/rY8YjeBAGp6KDboC+9OpKRMpRELxWd5P1N7FFHpWX0TvjykhW9a3jptd5UyahHBffDQ
	EN
X-Gm-Gg: AZFdTZeyYQG7Qo8BpNfInwZq3g17b6akWdJHqKD22iXNn1iDjf+3CGO4Z68vhd3T0mG
	o7Zx+yVxY9r6ieKfNeFmTzsLxie8jwNMOVVzEHEBEnKkx+eRHdd+PZng9McBDnigpPiNTHNXt49
	KRmWMDXe6b/IoJHS/quVO5Npf5FdffFEKH9nt+vF+T0pPvyqw5ieprlaYJ7cczUgwBwyo7IaB7N
	+FvRGg8UO77Qph4AtZcEIi1CnfSTBXvXr9BXUzvdQzxkDysk2RmWolHTn5gT+9UfjLqZQI770+l
	d/K50NLs/XC3XFGErKFkQCegCnWVF2XsVCa7paCoubA5uC6TrtDO2CzufhT0j1X7Opt+DF/TyeJ
	o0dcalhQDeDSL8FEPkHZ9l14QHuoFsAquHFCxiqtvYs1T5mZv7htVTUIKJeh0G/oN3Y3T3lJkgh
	TOUHM=
X-Received: by 2002:a05:600c:e549:20b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bc0ed27e40mr73987655e9.5.1796905988971;
        Thu, 10 Dec 2026 04:33:08 -0800 (PST)
X-Received: by 2002:a05:600c:e549:20b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bc0ed27e40mr73987385e9.5.1796905988609;
        Thu, 10 Dec 2026 04:33:08 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([178.243.218.115])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f40bsm49107485e9.5.2026.12.10.04.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:08 -0800 (PST)
Message-ID: <d07a32d8cb0b90f459ed1364b63837a03519fafe.camel@redhat.com>
Subject: Re: [PATCH] rv: Normalize opid IRQ state to a boolean
From: Gabriele Monaco <gmonaco@redhat.com>
To: Nam Cao <namcao@linutronix.de>, Karl Mehltretter
 <kmehltretter@gmail.com>,  Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 13:32:36 +0100
In-Reply-To: <87y0a1s35m.fsf@yellow.woof>
References: <20261020035158.90190-1-kmehltretter@gmail.com>
	 <87zeuixj7t.fsf@yellow.woof>
	 <2ba80e37f3e5c025e5c0fb61a1a8d59c2859e741.camel@redhat.com>
	 <87y0a1s35m.fsf@yellow.woof>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 13:09 +0100, Nam Cao wrote:
> Gabriele Monaco <gmonaco@redhat.com> writes:
> > I think I would still send this patch in the next pull request, probabl=
y in
> > the
> > next couple of days after a few public holidays.
> >=20
> > Do you believe this should be dropped for now until there's a clear Ack=
/Nack
> > to
> > your change to bool?
>=20
> No, go for this one. Waiting for that will probably take a while.
>=20
> Although thinking about this again, I think perhaps we should do the
> "usual" bool evaluation and not compare to 1, see the diff below. But
> I'm okay with taking this patch for now, I will think about this later.
>=20

Yeah good idea. The grammar in the theory probably doesn't mention this but=
 it
isn't a big stretch anyway.

We can think about integrating it later.

Thanks,
Gabriele

> diff --git a/Documentation/trace/rv/monitor_sched.rst
> b/Documentation/trace/rv/monitor_sched.rst
> index d3ba7edc202f..27b5784d9613 100644
> --- a/Documentation/trace/rv/monitor_sched.rst
> +++ b/Documentation/trace/rv/monitor_sched.rst
> @@ -355,8 +355,8 @@ constraints when processing the events::
> =C2=A0=C2=A0=C2=A0 |
> =C2=A0=C2=A0=C2=A0 |
> =C2=A0=C2=A0=C2=A0 v
> - #=3D=3D=3D=3D=3D=3D=3D=3D=3D#=C2=A0=C2=A0 sched_need_resched;irq_off =
=3D=3D 1
> - H=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 H=C2=A0=C2=A0 sched_w=
aking;irq_off =3D=3D 1 && preempt_off =3D=3D 1
> + #=3D=3D=3D=3D=3D=3D=3D=3D=3D#=C2=A0=C2=A0 sched_need_resched;irq_off
> + H=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 H=C2=A0=C2=A0 sched_w=
aking;irq_off && preempt_off
> =C2=A0 H=C2=A0=C2=A0 any=C2=A0=C2=A0 H ----------------------------------=
--------------+
> =C2=A0 H=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 H=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |
> =C2=A0 H=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 H <-------------=
----------------------------------+
> diff --git a/tools/verification/models/sched/opid.dot
> b/tools/verification/models/sched/opid.dot
> index 511051fce430..04192f709403 100644
> --- a/tools/verification/models/sched/opid.dot
> +++ b/tools/verification/models/sched/opid.dot
> @@ -5,7 +5,7 @@ digraph state_automaton {
> =C2=A0=09{node [shape =3D doublecircle] "any"};
> =C2=A0=09"__init_any" -> "any";
> =C2=A0=09"any" [label =3D "any", color =3D green3];
> -=09"any" -> "any" [ label =3D "sched_need_resched;irq_off =3D=3D
> 1\nsched_waking;irq_off =3D=3D 1 && preempt_off =3D=3D 1" ];
> +=09"any" -> "any" [ label =3D
> "sched_need_resched;irq_off\nsched_waking;irq_off && preempt_off" ];
> =C2=A0=09{ rank =3D min ;
> =C2=A0=09=09"__init_any";
> =C2=A0=09=09"any";
> diff --git a/tools/verification/rvgen/rvgen/automata.py
> b/tools/verification/rvgen/rvgen/automata.py
> index fd37ce304276..7d7a42329ba4 100644
> --- a/tools/verification/rvgen/rvgen/automata.py
> +++ b/tools/verification/rvgen/rvgen/automata.py
> @@ -215,7 +215,7 @@ class ConstraintRule:
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 OP: "&&" | "||"
> =C2=A0
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 condition: ENV CMP_OP VAL UNI=
T?
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 condition: ENV (CMP_OP VAL UN=
IT?)?
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ENV: CNAME
> =C2=A0
