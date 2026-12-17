Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797546717;
	b=QlqYPAxL1U9lx54JuJw3LL8fLcWTOikRiiVRc8tmUBLe7e5tq/ezFXIGl6pHcot4oeb6
	 019GC6xWBrN4yKbTXOUoKjKrXyjflvGN5ovXOsPRqCy+QG01GnVICJ8Zp01Lq7W70q1MA
	 8jrY3EjAIcbEB/nz3ikD2vFsTQlppaZjdIYUeJVnBYV+Fari/JQpslKjfGC20U8jbUXqI
	 R1TvHCfql625LfiWRWya7058nl37klJsDH07Ro/o1grG4iL+rb5R859x6442x7YnSI7l2
	 vhDxwifZdm3k8xR2MMnMJL7lBfCMZih6vqxUKeDLKH8dyGtnM1Uxh7MWDEetRrkMgqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
	b=CpbwVQ1oI7cGabYk4ChWYyXOW/sL+XOc09Jai1dh9Bp7Bk801bVYpifbMF/t/yr0BDo2
	 eHNOGiIAeLyjtKQK4Dnx0hqBfWnOI+g+CQLwR5HOmb0adjsK2eq+AEupXamaBGjzOuvY9
	 GYlvQwcDzXmvkznPCqBwN/TQWwr7faSYFp1xpnt0wU2TaqPxcbZJEsI9VX/PIZVStW5Xo
	 H2RceE4TpsrPHkrYt2oJLc+rv/C/YlQk/O6TvDqc9xUPKtwPt8LjoVCPtiGAy0MINyYXP
	 Rn0OQJCARufeAVY/bSL0jkk4J7UIZ8O+QJ1GlSZfXv/7UhXvaknYz8WgCxQ7ZeN71DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6ze8Gbf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56345606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56345606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6ze8Gbf
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1973476eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:31:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797546716; cv=none;
        d=google.com; s=arc-20260327;
        b=i3bBUya/S0UA2fOtCfdxVE07x0c7OrPJhchrZjQB4yQqClEfAgMRUxn3SbSrkN+XXn
         dAmR1ExNuOJT90Grh41wVbwr4Hr5X6WmTVFUzDqXLzI07iahviRhAApsSTDhi6bq56wk
         962GeeEZoe1MVzVkGkTiT7IFEwJUHYi+7drJYCXzPchF0kAm+zgwA9ZQmdmDRgSXHnxo
         tIiifcpnQUu1eTxmbDVTU+a3/emYd29DVuaw3Kyu7ptOjHP3hmxuM9Rv+NNWXj/rEH8I
         Ljkot9V4D10hQA/lln0HoxYAvOQbx4rxfw4kH3rWSXx5OReOvk3cpQFQnFlCD3i8QWjw
         GYUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
        fh=5NV407gvmnKQpIJR6vEU78KWU0sLjW4PA7arWFGIoBs=;
        b=Vz/g7Nv1icQrl+wuZiF15Qkg5HNx1FvVR8YOa0iLI0RZz3XuVcAEShKBwB4TnJ6ADz
         s6/uv8N+9vAUKSwHIlvP+MS4W9oul9ISEnjmachH1DZwphryO/hRJdBTOa2C7pelbQ7u
         LQb2FjnXsu2okpNFAkbip8mtIq1y53VMYS+91KfL9eSjuj9fMzUIqcXM0aWfE2GVn0DH
         EUUUJk1Cz/APhzv1VESTBZ4RW42cbQb1+uzidqjqBhgjB9XQvvnXNH6KnGJYOJ1Oe0gW
         +mZpih58y5p5boIqE2ow0BVh4aHEdJPgtxXnE9RDXsT6iumaGPZ9rhwjL/NYjBLzM4+J
         rlzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546716; x=1798151516; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
        b=o6ze8GbfDvgA0HYs0dbGWx2iIoL/ApPN2E9KIEzMLq6vIPO3QbA+56fI9ZrZNXri8O
         O52grlidjyubZNq4bTbWnzR3jvNIhwfCA9ZbG+LSsBq9xWEBc6dVZH8LD83+JVjWCG+U
         2FljB5vrHNmIrbGTJilyCGoLILwfhWF3j4gMqhG6CEBG9Hty5fs3/dTEiVVFVjNZem7J
         7kQL37vwjtfsj/DXLK4DV9iXU63WWZbYBkh9D5eBKspBt/uiWoU32+OsdJvXHHHcMPE+
         AWVKviQvpV46NS6DMErsnjzWHJRDdzW1sKbZsKEJC0J0JMjMLW7IyozHoLjySZ8X+qBS
         zcXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546716; x=1798151516;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
        b=MTFhhdsEj8bF2aeKWVM5e6eO7cCx+bAlzsHl3alU+3EtmK7QvebfnhVyFpnc5+qu8C
         93tY+FSfxE6jxwG04eRBcBGHCjbEp8RUkR3+bn7EYDobdjDkDwrzNcpWLuXpLNbaVc49
         OL8dR2WZUngiZYlfzd6f/QfsTJGlFuNHh4XICkyP1KEL2pJBPZZWoekU2wtoUrrrOzPZ
         vrLUy9sp2zGBO3pFE7ezM8X+1Q/a6T5/PekImlvElnUTgotDzXgNONYLnBPRyFl5XU1y
         EoK5S+qV4jMviNFCEntOX/LZ8eee6zjBXySl2Vg2ts7hIMxzoCBF416I9WT6lPBQt56e
         Isdg==
X-Forwarded-Encrypted: i=1; AL+hErHUgjvEE/NUmwJb/eKuNYuIBU+QX3uYf5SFTknGRzRQH34X3q5EjHDzyX0KmMSKL1OdB+D0/V+DlzK7MF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9Ih5zo7hXS+VwUpGEMlkPxLiPbQxGgPCax/o0/Usweln6W2AT
	Pfosuwax3Y1T/S4rijzxxTT5eX1pxbgWCViMmUJOD2UQHCcjbM+WY6XAT3mjPIaB4zUOJm/cAY3
	RsKzQyYzOJMYPaa4BipYGOZQlkOZZES4=
X-Gm-Gg: AZFdTZflv64zqfXYVDXqOfsVGCYVkyQ6xaeTn55T3iqMI09ZMEYlc1JYibBLfxdrJSy
	B1/+Ui9GhAX3hYvu5laZ83F8PfK49D4j+x0m2bzuWmNm81/xG1NKoxgnGYDDqmvBh+sqNRs6kMf
	FoMEAnxiDygyRwmTRKV3UqSDhYr7/hGqs5wOF0YSXYOEW7EkqeikXPDaFJwWxPbiwBHMJ3q9AzP
	YDuNxqsSCLkF6AgmDsfNZCKLitbXVmKdP8xxNqye5CZjU30p1I95KAevB4/KqSPnkkkkLJVzvlA
	4ejCWef1JVO728IKGN88bJquTaRh/dGZzKZRY77oxUBVpbpws6W+K/ZBdvs2/ZS+O17T3nr0DvD
	3vaREJLA5VIB4x7bxQ5hF3pZlXDxo6YeTKy4ECdIj3rlI/Y3NZjDO5dimEw==
X-Received: by 2002:a05:7300:cd93:b0:386:b429:fe0 with SMTP id
 5a478bee46e88-38a725c3ac6mr3968135eec.16.1797546716349; Thu, 17 Dec 2026
 14:31:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213063400.1522688-2-oss.patchbox@gmail.com> <ayPBxr2b7C0olw8S@gondor.apana.org.au>
In-Reply-To: <ayPBxr2b7C0olw8S@gondor.apana.org.au>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Thu, 17 Dec 2026 17:31:44 -0500
X-Gm-Features: Aa3M54rRB46s3iruJ7O8wBH2IjNtlZimD39fmGWWlnFVmly6HXAZPO2C28uQmr8
Message-ID: <CAGG=RgD7TW5wcAksyrz=WORWqsX_V5vxczuRunV+6fjXHFYFxA@mail.gmail.com>
Subject: Re: [PATCH] hwrng: virtio - use the virtqueue passed to random_recv_done()
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Olivia Mackall <olivia@selenic.com>, Laurent Vivier <lvivier@redhat.com>, 
	virtualization@lists.linux.dev, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 17 Dec 2026 at 06:04, Herbert Xu <herbert@gondor.apana.org.au> wrot=
e:
> >       /* We can get spurious callbacks, e.g. shared IRQs + virtio_pci. =
*/
> > -     if (!virtqueue_get_buf(vi->vq, &len))
> > +     if (!virtqueue_get_buf(vq, &len))
>
> How about adding a NULL check on vi->vq and treating this as a
> spurious callback?
>
>         if (!vi->vq)
>                 return;
>
> Who knows the host may be trying something funny on us.

Thank you for the review!
Your NULL check prevented the crash in my test. It leaves the used-ring ent=
ry
pending. Using the callback=E2=80=99s vq lets the existing ring code valida=
te the entry
and report an error if it=E2=80=99s invalid.

Would you be OK with keeping vq for that reason? I'll also drop the stray
prerequisite-patch-id line in v2.

Thanks,
Yuho
