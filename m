Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973025;
	b=foqUMRY1qg/3BlDWWmKXnr3uep/xXFVmEWe1dXrCoytKd3fMPW+INUeR+kpXXFXHzcni
	 2L8+ATp1PCwt8XP2oko1lVCFQwDxCDEtTHL9LNTWPdQPMbQuSxiuF6u+XTWn20Tb62Dki
	 LRhWodmqkbpphohUK3KSqn4SjOWbqR8XwG7khdCsFNv7KbOu2wY5t60pJBfI95M1W1c7Q
	 lAkXvM1ldxvawrupCCTMQjjj0RKwvIMVK6khSMOXCGpRfyPOIVipq9zj3sLgBvj3CBviG
	 lUDYf3Mr6hEcbJvqGZdM49QIjyOJOjF9fFZedec8YRSkU7pziVYI3R5Erl37zPATj0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=Hsdc/HDtMlfW4REZaZtaT/Qz6HhCK2wxwIDHFi0VP6Q=;
	b=2f8VLUgBvnOQbkH4LCdEH5Y/Mglu34UeaWAnZsgK5AdHEsWlCBclaq0PZDfZGlSNwPZa
	 HkjoAB14xSa7v2IwNeeoZUqWXk08wo7IyE/STlGNRnKuBx51tc4xFOIP7XXA3EETSJCbd
	 p7cbIoixYI5dWY7ngxjHbUFWX8HdGUTfUaIJPwj6Z1ti2UV+SqmmGlpuzdnRxlv97gIFK
	 TMKPlZ529VkvAVoxjxgk/rCW9V28OtWvOcF1WbcqPXoBVTch+I7GfOJEHFBIURN/umt1d
	 qFB2gtGLjctL0kcxdr7X7UzEkbR1zjHRprgtYWSxWA1q1xNu6TZIPIQ+ieyD2WdIZSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSfuvm6U;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98ABF606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98ABF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSfuvm6U
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-951589aea94so109425785a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973024; x=1798577824; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hsdc/HDtMlfW4REZaZtaT/Qz6HhCK2wxwIDHFi0VP6Q=;
        b=VSfuvm6U/R7AJ2yVfqDQ/DY84a8KgTQc9g7l40SrzNsP3E9roX/mHHvPEHg6/zzBuD
         sm6KQV55EP+6TxZq5Aa8lA2306qnDN2VKArzqis9BnyrBM4t40bo3/GEegGppTShGJzG
         d3dlgWInYRuhLgsbnau+6IYWBvStL3fvRkJ9/s8TfSbj+2W474EFRMtZZIMSQxWIruny
         fm20FsXxil233WMfymyCeWOuN1MNs0c+wRmCp81D2AL4WksqtNTJ6BJ4Eal3CGXYOq6c
         leMkgRHZMIbQWTISxrYVQDZdWdpmj7qdjdvtlHSIRAZLQNsOdN++iG5gaelY8eiD1VKJ
         WUWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973024; x=1798577824;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hsdc/HDtMlfW4REZaZtaT/Qz6HhCK2wxwIDHFi0VP6Q=;
        b=CIvqzKu0LjaOr9nR0O0pwAIxTfWX3ujTru4DlcXb5GY3AIE/Po6u4hL0Zf5/uT/KY+
         9myMJHKrV5YeKg5ESb/uZSOgAWpN1K6SVXjk8q13RZac6vtg4qtDnqlRNq0TQ/Iq+tvY
         zRzYa5tYeFtRt9GF8H0dJoiJI58eKYscOghRcGhawSV7De3o3qWV+h4C0dDFIRLjFIIK
         vlXqPuHQDz1bevC0L11duxgjoCzE4hyYX2N09nIOcAkLGG+Z/QOUWAxtUUE2KnNBYDi/
         Z226GJvLWLJ9qdn1ZJEIs7fPXVsOdb868wQMLZbK6wBZG1xsqrQYknv2wp8aazdKx5ud
         wn5g==
X-Forwarded-Encrypted: i=1; AL+hErGueAFYWAnyIqm//XZ60A72Z4RxTl8Iqa7i8E1Pu0KCpqa7YeVOm+l+2yK2eBHVIeuuaNMya6QPp3slsvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF4muv58ikj+D0NrMWFfz8DzFlnS2tadUItzIfTZ0od0CJ6kPl
	mXOyZ8wklIWoA9FJ4EfmqOvWAVMVqLZWnrvEvK54fzEJRxlDXmB6YafH
X-Gm-Gg: AZFdTZeqFnuDnb6N0zfFCIi9DLuMOKz8vVeHrrYC62sZBfad+Q6CeuvoDbDfmjWtFvQ
	EFcc/icEqJmZB/gkSwjpJ8AwW38o4C0YuEgPWHctndk73953OI2LW8yMCAt1DHOKfjnWm8rL2AM
	fI2XQIAncfPS+y8FQaLINnOA7wY+xtTjdMOK5/VWoTTdn7lBLnqPDD0X0tFj2p8fCmTTEPQEZp9
	1CFl1jY3dLgdKR+GTrVQaz2pswGtWbuWgyxmT1x5q6sfNz45YDcLSF3adRwBR24cog0a0wUxIas
	8+EMwjN3cxwT0XfDm++xC3ZlRPRgwC0ebQcZr2nD5WEMYQCXzQB3RFx/u43csenFoZCYSxo/7Yh
	TtqIKtPr1wANDFdBujH2DZmUBGpwm/8xjsXzdB0kO6lUAVAD30GcncProEqksFvyWJDof9lNF8S
	PnzQ/OuKPiiI0VIl1EZ5Vbo+cRnehRw//V4pXlgYA+XB0+lSNYAPcwItVv+/2oek9kH/1jN8Ks5
	9A43lwgKt3/X6AC4OeIHFxzixYsG3X/F8QgRLGV9UkAtB9T1uznGpOB0HFWiCxhyUtQ5naNG2Zp
	UbE9pFwj+zD7HdfTWwhha63t0z6BSKA/PZQa
X-Received: by 2002:a05:620a:2a0c:b0:94b:fe90:86aa with SMTP id af79cd13be357-9562c2ecd41mr646276185a.14.1797973023374;
        Tue, 22 Dec 2026 12:57:03 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm831457185a.31.2026.12.22.12.57.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:57:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:57:01 -0500
Message-Id: <DNRK8RHB8NI5.3VJ0SYQYR1LCD@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 08/14] idpf: psp: add support for psp key
 rotation
From: "Daniel Zahka" <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-9-stani@google.com>
In-Reply-To: <20261216102331.1525250-9-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for PSP master key rotation:
> - Introduce VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST (563),
>   struct virtchnl2_psp_rotate_keygen_request/_response,
>   VIRTCHNL2_EVENT_PSP_ROTATE_KEY (4) and
>   struct virtchnl2_psp_rotation_event/_data.
> - Implement the key_rotate PSP device op with
>   idpf_psp_rotation_request(), which fails with -EOPNOTSUPP if
>   VIRTCHNL2_CAP_PSP_REQUEST_ROTATION was not granted.
> - Make the PSP device generation follow the master key generation of
>   the CP. The CP owns the two master keys and also rotates them on its
>   own: a function may not even be allowed to request a rotation. It
>   reports the generation of the master key with each RX key and in its
>   reply to a rotation request. The PSP device generation advances when
>   that generation does, instead of only when the PSP core rotates, so
>   the generation of an association identifies the master key of its RX
>   key whoever rotated. It advances by one whatever the number of
>   rotations of the CP, as the PSP core only compares generations. The
>   RX path, in a later patch, reports for each packet the generation of
>   the master key that the key phase bit of its SPI selects: the
>   associations of a master key that the CP discarded stop matching.
> - The PSP core gives the generation to an association before the RX key
>   is allocated. If the CP rotated on its own since the last RX key, that
>   generation isn't the one of the new RX key: the allocation fails with
>   -EAGAIN, once, as the generation is updated for the next one. An RX
>   key of an older master key than the one already known is refused.
> - A rotation request that failed or timed out doesn't change the
>   generation, nor does one for which the CP doesn't report a newer
>   master key generation, which fails with -EIO. If the CP still rotated
>   after a timeout, the late reply is logged, and the rotation is handled
>   as one that the CP did on its own.
> - Handle VIRTCHNL2_EVENT_PSP_ROTATE_KEY in idpf_recv_event_msg() with
>   idpf_psp_rotation_event(), which logs the new master key generation.
>   The PSP core isn't told about the rotations it didn't request, like
>   in mlx5: the associations aren't marked stale and no notification is
>   sent. Document the limitation.
>

The lack of true support for external rotations in PSP core is a bit of
a gap here. The gen sync machinery should harden against the most
obvious exploits of getting bad data past the policy checks at the
sockets layer, but things like notifications for key rotations are still
needed for rekeying. Do you have any work planned to make this more
supported?

> Signed-off-by: Stan Iliev <stani@google.com>
> ---
