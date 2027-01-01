Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829113;
	b=KOdxTp8WSVV0UURxSeMQlO9CrtvAl0x1I5Rw/rTUlc2AvlC2vwZxRzitX2qx3T90CxNl
	 2jraySUY7Uo52ztzXemDxbkix0ivtjucCwEmG0DjMI8mYcmxDLUKWGAC5GB7PvDxhvjIU
	 AlHjgubbjxpOKBUJ7xpSMHVffQn/c/dplCNZOYNjWrCGDs1k+rh1AtACqAiUH/eZkHmjF
	 tsHRqG1n9Rm8d5rJyA2ieezSvIe6qOCcvW1YdYnI0s/uNqx8+8WUFkZeNjsfkEFuKm7wU
	 HxE1XXkqCOEXtEo2exfBf5GfrCjXpfeth5Xmp6mJbm8Dcz9k7OCUyrcuYSOaGpRfC1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829113;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=5cHlLtIqEuAOfBcIRh9dYIPgifIyuVQo3ZYLGC2Z/ak=;
	b=qAybLGdJXorFxGIiTBPx9w05H1VkvyyaOBHESaLfvFCmCJs+lvVdzC2WfVXP9uw8T12j
	 5XwII+qQJrgHz0dra5xc+XgwT7VSudsycLPKViOZgPwGy/PPqs9IVRCDq25h/KwdCnw+M
	 TfLd6rVrSy4KLFms423QHihEjI6s3/NoBYuNO8XC2ErqqPWiUT8ZqlDsnqgo1bYl4zYNL
	 En3uQHYvn3YnzdvEvnSZoahE1jD8M5yQrIfzohcoQ2RprdoVKtlrH6FmnjD3MoxNMeMfg
	 cJ6kSrxqeIlEUgSOMr1ZjZQ96dUmSgEo4Nk1A6zcPtHQOkE/W0jOT7ivDhzHJTfASAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Ijnx+eom;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E15606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Ijnx+eom
DKIM2-Signature:  i=1; m=1; t=1798829105;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:oKzkmYXMq+t6IPcV3DpgiptzZSX/
   f7E3gpB6rbcddswa0M7WqfrU8qfC2edor7aeDJK5M48+fGGk4Y9fQNxbS6VtCDfOCx3Rbdh/+jT
   pUoxF+tWYlheHaBhSov/bnEHQu+n9b77tIgYBMPVmp2o14ZpC0PWir3hkOiNTOjLeAdqJo1VPor
   v1bmSh69CY0LJTSWFI9oGXFFvpwRJ8oX2oKGzTfN3VDEGtucfulVEwh+GNOXbYkuRGWakfX/crh
   bltQxI2EEYcKX+UjGsARnvaoGGJZPPstgyemrl+AkqLZPqi+7LJutftvcmAHxJ2gjlPkI8JGco/
   jLmWuK9zXr+mYQ==;
Message-Instance:  m=1;
 h=sha256:
   4MhdemceeJnkiDdnsV9+e4y25ZZVSNPYqwmEkvdkzLQ=:
   q2wYLv6Rhpu0xpLi9ymPIGlz95GrD8qwtk9RBaN/YMA=,
  sha512:
   xZ9JELGGLRFKpS2tzom5ullb04QzO0+jYifKAS2RDduaw/bXa+iafDRD6mOWVRREn7CzcNB/+GNu2vlHheiWYA==:
   t65JWw9m97PLcv8gDy+dFwYPRb4+ISqbD8UFEw2+zielekI9JAOO567aEeglVyZOqjqbu9DIWbPEl9JSshW6eQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798829084; x=1799433884; i=markus.elfring@web.de;
	bh=5cHlLtIqEuAOfBcIRh9dYIPgifIyuVQo3ZYLGC2Z/ak=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Ijnx+eomSU5g+HobZLczdixVSUPQF7QZKawKTYs+HvDYAgfj1HaGW1N1c7Qon2co
	 21FjaN6dbnt7BumPoATqR4jVnp+Ka1YyRIDPok8tQLfqVLEgBI+Mttc3iCD+m9PKM
	 SR5H1UUs+xHbqX01EwV3BwbvcJGmsNDJfSrt99iEP20lF5opK5SPfstoj2luclrOW
	 7jBYYG1HxTrYj2IW8+aYUGzG8tlYqK0YBB0XCnPPVSyXZmRjym+rflQSunPI1LrY2
	 cJl+FeQdXfxhPFmxaT8i3AHPD1E0wLLQ7fv8JSY5B4UVaa+XkQpZYO9tgHoWfjioR
	 VFTRqnIvywxrDuMkUg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MzTLO-1yVsPy3dU8-00tA1l; Fri, 01
 Jan 2027 19:44:42 +0100
Message-ID: <67a8d67e-a739-4e86-b05c-d5db380451dd@web.de>
Date: Fri, 1 Jan 2027 19:44:40 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Aaron Dyck <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: LKML <linux-kernel@vger.kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Matthew Brost <matthew.brost@intel.com>, Philipp Stanner
 <phasta@kernel.org>, Rodrigo Siqueira <siqueira@igalia.com>
References: <20270101000016.2000279-6-aaron.p.dyck@gmail.com>
Subject: Re: [RFC PATCH v3 5/5] drm/amdgpu: clear VRAM with the CPU when a
 clear does not run
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20270101000016.2000279-6-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:dd52o60JqeUbSpSNwArYXJTZ+T3Q+7gE4o6VERrxksD2IYJEaY7
 R7VHq4pVhR70OHz4qZV+xb7jnwfKwVZHwH99Q+kE8FJ8mV2X852WMi9/dBct+FKojKrH1xP
 LxHq3I9DmqqEKQI0TC46Ew9FagNgpQ0DyJNCTZ/Zpp32PROl+rImIjcsFMc1gpG6ogQdlCu
 FsNwtWRmbJq/SB59NPE2w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Ap0A6yozduY=;WDOc3vsiKdDl5gkQ1k1esVKs2QC
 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
 K7JPRzxt5J6BJUr

=E2=80=A6
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
=E2=80=A6
> +void amdgpu_fence_driver_cpu_clear(struct amdgpu_ring *ring)
> +{
=E2=80=A6
> +		spin_lock_irqsave(&drv->lock, flags);
> +		fence =3D rcu_dereference_protected(drv->fences[i],
> +						  lockdep_is_held(&drv->lock));
> +		if (fence && !dma_fence_is_signaled_locked(fence) &&
> +		    to_amdgpu_fence(fence)->cpu_clear_size)
> +			af =3D to_amdgpu_fence(dma_fence_get(fence));
> +		spin_unlock_irqrestore(&drv->lock, flags);
=E2=80=A6

Would you become interested to apply a macro call like =E2=80=9Cscoped_gua=
rd(spinlock_irqsave, &drv->lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642=
-L645

Regards,
Markus
