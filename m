Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240935;
	b=ipr1W8EQIWvtgCt3w4hWiR6Hp/sU3dYc4BJKGUIh7gUUlQGtiN0i00i+slQGDpQ4ky8w
	 vUdPGw8FNxanlP0OTvvjB9xFk15lC2bsZBNWbWLIM5xnsQ45ncLVGLCsK6zEpextfC4QJ
	 xXGDH1OXwzU/F/6qcemPRd3xCpAGIejzNfmtodUzkQqMBP1XLqJWdmmGlNbZYSko1pOiV
	 kwpooAnL2tcTUrlfqpRXS029kmni/nCrQ+rhpQ+0nU8ygVhHxAja2XCjpOyas748puYJB
	 Nh6m746F9A/VWFjYYyYNgDM0nCIi2sDgBi+Sw2BZgvltBy9HcvZnCCvc/PYVCGvmnaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240935;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=TOOc4ViI1qowgZ82+i6npolBMiqMyA/876dXEXMOJqk=;
	b=EM2a/bQEKjFj8a/szZnACOR+TvK4ewy5sXdv/9pr9msvp2PeBNAfEkO5mbnIMwPwCX0S
	 GQPIsOCwcsHGxe97dgByhbi36B0PTqHRjEH/d5EvWLU+dq+Ehrj5XYdN8iWA4YqCPQIcu
	 BXujGDLk7GmvjRcKqms4y4u392ubk9A8rLR1yqMeWy0Rlrd8TqVSxjWJHH0jenQPEGVUD
	 JC2sfwgFcA+aHRWZ/Vj7r5hNkFLpdVojvsSUwlnD0+eedMdOgr/o3rEkLIqmVUq2+WKVj
	 cG7ahkfHijMVb7CQqF39VD03DQGcXRaasFx7IL4gM5oncqAkIm8QkQZcawu4oFy/jow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e66Psb5L;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tdxVURuK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD8B606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD8B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e66Psb5L;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tdxVURuK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797240934;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=TOOc4ViI1qowgZ82+i6npolBMiqMyA/876dXEXMOJqk=;
	b=e66Psb5LFXUKaxVbXBXajn9GH7A5gYLwTQ+4963a8L4b9UZvKx/YWSEDlwam5fDPk2dNWr
	QQ/dAf8xxiljUWMeLPaxD/5PX/E08LcvrBX8dsWohrO5M/e87wLGnRVJAn+HHmCOF3QWQ/
	nwIq1ZPmpeEch6v+jL/VKQ3Zb0pFXIc=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-116-m7rOgbp4MU6nfRi5oG-LvQ-1; Mon, 14 Dec 2026 09:35:32 +0000
X-MC-Unique: m7rOgbp4MU6nfRi5oG-LvQ-1
X-Mimecast-MFC-AGG-ID: m7rOgbp4MU6nfRi5oG-LvQ_1797240931
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4a68703d177so1776780f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797240931; x=1797845731; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TOOc4ViI1qowgZ82+i6npolBMiqMyA/876dXEXMOJqk=;
        b=tdxVURuKC5i89Z2KXvSgHH25pkQsZGxJhhtSgJbwyJsA2RS11AoWczS1/UJJJX7+xg
         H35dIHp8tIFPlp6NfxoFjbIFNoTyuB/dzQO2G5w57x/FKhU1TDAhuM/K19AlzA0PA/z7
         vffghhpCHIAZohgOqE2Kt+jpXO2/8I7Jl/0hqwnX+F4cP+NNII0P4B02PtGl37FyV2Pz
         h4VN/PduGKimgEaA6J6sPmu0xLqFEo+/K8CbVT8rpdGOsMmiNduKQP/cV2RIKTpybthh
         cntMLXViz7t/eScsnOKEPKb5LRyxXZHuN8qbHjmb8QDLZxWvnismeJQc0gBWwXFq8Xow
         06jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240931; x=1797845731;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TOOc4ViI1qowgZ82+i6npolBMiqMyA/876dXEXMOJqk=;
        b=HrB0yFrcycah4UpWKY9HvGZ/Te6W0DOEAT9rV6mthArArzCs9flaSTrMO8YV7f1pj1
         vOHArpArp48F5sAy0W60NcZwnLWHCl/HzzXVBbxXmVREP4jLGxickXLxOsULsOWazoS2
         uzGujSfWvI98PWQrvsiH6SmxyYkenZo9t2ZX1fmenW88ZRzTJKMtpL1+t+4rPoBKDfVN
         vfh+e4lwzPu3O4KFOJSMX3WX+IPry35GeF2d76ThD7juNaXOdOsLRcLXCcldERq/3yRm
         W9gjFyfxq0EeNof8T4y6bMapSwO2EOVvKg9tmmyasvLB+XdtBWPuno3gjdUFX68E3ev3
         vjrw==
X-Forwarded-Encrypted: i=1; AL+hErGLr+Kk/Wq5inR52bEE3iJfBCnvhdBfobzXyP6c/XGK5Dml0Et7A5DHp8dbngXkHcmFyprrJ/wNcccaHzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGvInbErxLH4XJEVPimCGJrFiC31GzAh3FR63lE6E3/BeoYBfR
	/o6sa7T0JP8+tFfuk6+HkG8sIgnKKBghiGEKYpjsJPcZ+ZVbCi8Iw+YSmOSiz5UijoxFd0ggikk
	ZtFaVt4VXtDWC7Iepfghqpjp+6S5Kg5kkM9A95iBSp2lP5nAlDlLy/86cj3+yLmBX1Q==
X-Gm-Gg: AZFdTZfHwHq3xwhlc7HBSxS32QNOho2PE2GfoCYSaz4WjGE4vlaXqMyQm4ZMIJ6DjOs
	kNbQMKF1P5onae2rirCZnmIarVz7Hu0ZqevptGJBQyGmyAdWt0Xlovn0yfMB3fZQvo7giHyvNz3
	iSMfLPpTXf297qgKrZvxzgmDYmhbMASci+5LjawLYG9Beu7AK2OZ+SYK2zc810dNRRR7gMwiHmW
	V3CVfNf9otVpAWWSGKAKv6L2IIcR5zx6CHK+eX48gL5YDW/14n4wdzAJB2jeeuLhstbz6kAcU4E
	YXixu80SVJZDh7gbh+gieE57AiJZALcF3YLPnSdStUsK+u0SuELdjKcjwDhW6+cQ0546OoXNo1u
	weAsyc2LlCxoUg27yqRZ9AciZfxIptrt6xjLW/811Z7P7PvnFdgfzoFrgVbEVH10bCIqoSiAVdb
	qj
X-Received: by 2002:a5d:64c8:0:b0:4a9:cbb5:803f with SMTP id ffacd0b85a97d-4e4e78f33e0mr11562434f8f.37.1797240931385;
        Mon, 14 Dec 2026 01:35:31 -0800 (PST)
X-Received: by 2002:a5d:64c8:0:b0:4a9:cbb5:803f with SMTP id ffacd0b85a97d-4e4e78f33e0mr11562403f8f.37.1797240930918;
        Mon, 14 Dec 2026 01:35:30 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2fdf75sm9359518f8f.15.2026.12.14.01.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:35:30 -0800 (PST)
Message-ID: <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>
Subject: Re: [PATCH] rv: opid: Allow self-wakeups with interrupts enabled
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>, Steven Rostedt
	 <rostedt@goodmis.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>,  Randy Dunlap <rdunlap@infradead.org>, Masami
 Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers	
 <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>, Peter
 Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 linux-trace-kernel@vger.kernel.org, 	linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 10:35:28 +0100
In-Reply-To: <20261202021108.32564-1-kmehltretter@gmail.com>
References: <20261202021108.32564-1-kmehltretter@gmail.com>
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

On Wed, 2026-12-02 at 03:11 +0100, Karl Mehltretter wrote:
> On non-PREEMPT_RT kernels without threadirqs, the opid monitor reports
> a false positive when a task wakes itself from an inline softirq:
>=20
> =C2=A0 rv: monitor opid does not allow event sched_waking on state any wi=
th env
> irq_off=3D0,preempt_off=3D1
>=20

...
> =C2=A0static void handle_sched_waking(void *data, struct task_struct *p)
> =C2=A0{
> -=09da_handle_start_run_event(sched_waking_opid);
> +=09/*
> +=09 * try_to_wake_up() wakes current without taking pi_lock, so
> interrupts
> +=09 * can be enabled, e.g. when a timer expires in a softirq on irq
> exit.
> +=09 */
> +=09if (p =3D=3D current)
> +=09=09da_handle_start_run_event(sched_waking_current_opid);
> +=09else
> +=09=09da_handle_start_run_event(sched_waking_opid);

Mmh, so essentially with threaded irqs, your new sched_waking_current event=
 is
the same as a regular sched_waking, but you're allowing a new state that
shouldn't be expected (irq_off=3D0,preempt_off=3D1), right?

After a quick check it doesn't seem you can get if a non-PREEMPT_RT kernel =
has
threaded irq active (force_irqthreads_key isn't accessible), but at least y=
ou
could do something like:

=09if (p =3D=3D current && !IS_ENABLED(CONFIG_PREEMPT_RT))
=09=09da_handle_start_run_event(sched_waking_current_opid);

Or even, since that happens in softirq context, couldn't you check the soft=
irq
status instead? (only on that event, softirq on PREEMPT_RT is pretty much t=
hread
context). Something like:

  sched_waking_current;softirq_off =3D=3D 1 && preempt_off =3D=3D 1

or

  sched_waking_current;in_softirq =3D=3D 1 && preempt_off =3D=3D 1

Thanks,
Gabriele
