Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110210;
	b=WfGSldyH9zVNd2jQr6xss3X+XPfgRNHWBOhqvreA7/pnuBzuhPAtDVyAe2kbwW5QmRhb
	 RUmOwYPyeynleRqYGW373bMEINGg187Zntdq4ZYH3I/NCUjUWTiGmit8LKruBGDTWOFi8
	 cZ9vXzPuJC2DvE/dSDD7kWaBNnV3jsnuttdCOwQ9dZHdPYKm0Nnjiu2IZMa+kVWmYlrX6
	 OeXu9zQEn8lu5BY4YMuZp4dJFeWRYbfTGHtYSvIgl2fNWhhV+9LlNDnH9CEXdY5gnxIgD
	 zhwvebv9pbAgZZFRkImnJn2O5UEGvhJUlEcWyUCbzKD2UcslvDz08EEtzqVVfjPrWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110210;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=dxFUS2e/jkilpvSyewvetZeuVvDrBWsa/vMQBwEpDVc=;
	b=Bsa8vSTf0YMEVzzckWGo7zmCxedl6eXToWIwoMwZkHnwewwpdA/jLivy6rGSfEwMuBES
	 ygmC8114fmlKqAd3OdVKa9+shdpAcXbLCQC2PiChZ1PWdXVEpQClheaLxNyXESQvp+Cmb
	 G5vsE2BibBHC4DBVuE0hRdnQPEO+18Xf7WmQDuBHi2ZzieW3569Aqt5gq7at4Kpb0qe1o
	 gNXOUFbT11Fv9PhLu17CW8YXmHDYXbe2B0HNSlFZtiRlK8grtKSrSDl3d8pLXj5F6xjfN
	 qCPn6Caami8iXYoY9Zju8idKRNNsNM397Y4+nHPpHQKXwdY88uZdEIZVgudIGnAQ6EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HeqGDTxU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OumKw98h;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F03606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F03606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HeqGDTxU;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OumKw98h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796110209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=dxFUS2e/jkilpvSyewvetZeuVvDrBWsa/vMQBwEpDVc=;
	b=HeqGDTxU5xaBBBXo7LWYDxv8ggTR5A2m6eTJjjaqtQbJTKQLcpSmZ+1SCP34+b8JlfIyjl
	6cDDNIUNM7/VyRpKCCae51EVHCtfVoKjn2qqaW52g3RBvu3HaOZ52FJBJ+NY87AJwUoZKX
	puYOpsem+vvKP/ZtV+9wLpg6JRM7lGI=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-377-zhuzO4gyPRukSOrDUFjwvg-1; Tue, 1 Dec 2026 07:30:07 +0000
X-MC-Unique: zhuzO4gyPRukSOrDUFjwvg-1
X-Mimecast-MFC-AGG-ID: zhuzO4gyPRukSOrDUFjwvg_1796110206
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a80bd45e1cso62718125e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796110206; x=1796715006; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dxFUS2e/jkilpvSyewvetZeuVvDrBWsa/vMQBwEpDVc=;
        b=OumKw98hAmtRt86O0WMrk8LNkCEM8VRQNAlWszXw6fnWFGYKePNR96EI2TWtHJGRcO
         Dc+zulliA6DqwlxJ9ixzddZfZlv0CTpc26nDkwPAos7w0H8zLfoflEZsuA++ZdgIx6Bh
         aXixSOj5W/qV4wBrjG1OPpsuDPYV4AN3t4+/qkov942UYxSmt9E4WUHJUIaimlRRjSUS
         bD2ClwAAqZR0axA3IPYbfSST3Movzp9rJoQIz0Xh0SZN1lNvaPh3AAosOTef+ukl0of+
         Rf7NIpojChLrRMc964lAyYHJsBL2iKn+eFTveN4keRRo7n/y+KR+M6ba5FZvzfOLBWCA
         x9tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110206; x=1796715006;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dxFUS2e/jkilpvSyewvetZeuVvDrBWsa/vMQBwEpDVc=;
        b=ii6EsAD6Bd/en4lHxCQo2ky1alhbNW7PxIbxLoGr+vmM1hHaQSSNR4J7Bz2OT/6SBJ
         pazw5bWgolR/Em8gGMeLV3tfdXLZrdUCt3sL83EV1A6KgQVTzcWcTnsMIyJ5BwYQ+mSW
         VZGzc0uiXwxQRqxg9x5d+z0adw4To4sCO8hVnZs8kILlkuqVNnMQ6iDO6R4XXFDxRqC0
         CDCLLu0REM/MgxMjf2DOOC7zAPTzyQo9Bkv53LykO4KVK+gtuqN3S/jZ7m7saS0vAG+t
         i30hrDGFDN1agw5tPTs/sYl2REZHaQgf12zejd87Nq9JWkfilBG+iDXc5WJOsh2WWbkb
         C4Ww==
X-Forwarded-Encrypted: i=1; AL+hErFEKc5ROjq53oWUPiCuD47hAnGBhX+CeQnZ5qIvba1z6O2OgxNKUP0r3uAz6Uh7XDlbQYeL+sqTx6pxdMs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tUG4Da+/NnfIeZdtCQJdqSwI15Fp0F6PQzbLiTkJWiab2mghY
	1BWLIWl4pWYCuSY0ZslEH/ff+2jiwdSlVbsTBBoKhscWyugrGJpeFjzF8HiNIhB0AHC8LEltlOz
	5lBgJARDx40qcTQTIeEDCeD7W83ksuzgMcCE3MFc3PIi29835bxh9m5esr4MSLabEUg==
X-Gm-Gg: AZFdTZerY6OKatZSESqQAmuyriVJ4dGdluPpZevm9EhHxAEslj9b5uEsbNufxZyUie9
	OEJLFxmYwO7HWh/fqkaD+rziljjqNSKuaC0O55RdDBSSLdHa8c0eh8j8/2wwrKfm6zeOSdpfPeb
	WVLaiVSzRXs2v78zCz+N8RljYlsFfTGT8xWXZlFSkELuZnthLNBUqCqZ013c8lD7B0FJl7Bt4Ia
	UnbyfsZC+d9Kz/GOwpCkMliqbh9/+jJc+O2l14hvqnohxXnn0T9oiGYopVL+x5m+KbFbol6I+Vk
	MvZsljZwfVeFxzXndWUCJYLdn5eUWX9eKoG5ZquFCCXVEiVAT3UTDHLlB5KNdjhRtIvecgWX7Vr
	Usa6Fw1WbKUoqjrzwukBVrpDwVuvcn6dX+p3CIPUYOL84ofq2Fp8o/ifmwjLkJzq3dHijMax4T2
	ccpQ==
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr695053385e9.24.1796110205865;
        Mon, 30 Nov 2026 23:30:05 -0800 (PST)
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr695052745e9.24.1796110205347;
        Mon, 30 Nov 2026 23:30:05 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm984228845e9.2.2026.11.30.23.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:30:04 -0800 (PST)
Message-ID: <a2ae62be718eb7401d19a4fd3b70a8e54198ec54.camel@redhat.com>
Subject: Re: [PATCH v8 04/14] rv: Disarm HA timers on the storage free path
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>, Wen Yang <wen.yang@linux.dev>
Cc: Nam Cao <namcao@linutronix.de>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 08:30:03 +0100
In-Reply-To: <20261130044335.31832-1-kmehltretter@gmail.com>
References: <cover.1793900349.git.wen.yang@linux.dev>
		 <0ab3632933008e028855e158b4b978881a2715dc.1793900349.git.wen.yang@linux.dev>
		 <20261130044335.31832-1-kmehltretter@gmail.com>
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

On Mon, 2026-11-30 at 05:43 +0100, Karl Mehltretter wrote:
> On Fri, 6 Nov 2026 01:49:04 +0800, Wen Yang wrote:
> > @@ -607,6 +631,7 @@ static inline void da_monitor_destroy(void)
> > =C2=A0=09 * pending, we can safely assume no concurrent user.
> > =C2=A0=09 */
> > =C2=A0=09hash_for_each_safe(da_monitor_ht, bkt, tmp, mon_storage, node)=
 {
> > +=09=09da_monitor_free_hook(&mon_storage->rv.da_mon);
> > =C2=A0=09=09hash_del_rcu(&mon_storage->node);
> > =C2=A0=09=09kfree(mon_storage);
> > =C2=A0=09}
>=20
> da_monitor_destroy() also needs rcu_barrier() after this loop so
> in-flight da_kfree_cb() callbacks finish before teardown returns.

In theory, yes, but I believe that's only relevant for RV monitors as kerne=
l
modules, since after return they can be removed at any time.

Currently, we do not support that.
It doesn't hurt to rcu_barrier() unconditionally here, but I'd say we can h=
ave
some cleaner and common solution once we support monitors built as modules.

Or am I missing something else here?

>=20
> > @@ -551,6 +553,12 @@ static inline bool ha_cancel_timer(struct ha_monit=
or
> > *ha_mon)
> > =C2=A0static inline void ha_cancel_timer_sync(struct ha_monitor *ha_mon=
) { }
> > =C2=A0#endif
> >=20
> > +static inline void ha_monitor_free_env(struct da_monitor *da_mon)
> > +{
> > +=09if (da_monitoring(da_mon))
> > +=09=09ha_cancel_timer_sync(to_ha_monitor(da_mon));
> > +}
>=20
> A handler that already passed da_monitoring() can rearm the timer after
> da_destroy_storage() clears monitoring and cancels it. The RCU callback
> then sees monitoring disabled, skips the final cancel, and frees the
> storage with the timer still pending.
>=20
> A local stress test with 800 deadline tasks hit "ODEBUG: free active"
> three times in each of two runs with a 300 us delay around reset and
> once without it. I tested v8 patches 1, 2 and 4 on 7.4-rc5 with KASAN
> and DEBUG_OBJECTS_TIMERS (up to five debugobjects reports per run).
>=20
> Could we initialize the timer at storage creation and cancel it
> unconditionally before freeing storage?

Storage creation only exists for PER_OBJ monitors and is trickier with PER_=
TASK
(the storage is shared with the next monitor).

The issue isn't trivial though, since there is no way to distinguish an act=
ive
monitor (where it's ok to start a timer) and a monitor that was active once
(where it's ok to destroy a timer).

I'm thinking of another solution to track both separately that would
keep all monitor types happy, it isn't exactly trivial.

A simple thing would be to store some more bools in da_monitor (there's
a hole in the struct anyway) and track whether the monitor was
initialised and/or is being destroyed.
I'm going to send a new patch doing this, I'll make it an independent patch=
, so
you're just going to need to use the right function in place of da_monitori=
ng()
after rebasing on it.

Thanks,
Gabriele
