Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015269;
	b=dbjKLCVlQFKJ5wk8gO0qS+pYbnFd2WNTZjoaOOVFodvb3oAeQpRB0ZD9ZsjtvEP8XyKl
	 93/z+M6I5FJqenhMdmYoaT+cECvuZHcQZVrkHt9bvC1mgylXfq5Eqjbvb1V4SHKllKt86
	 pC9/gWvu6kTgOZaESVIXo9szZTLxHYmghE5cIVA1sYj/8JLN4T6W0G/G2VJMDLiPO1DL6
	 Ogd+/tFVJH0zXzdGH6pkK8olikm5wf3H9QUmxTtmqz3MucBTWvsfGX294qyGP4cjLQ+Xt
	 uH55aUsUhaFqzL6k/LvikOSQIeSEKb2PurLZ4W1dYC0uUHLztlgyDpsUIh1R2QBtnzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=I+yuCviAe/8iib145Sh5E9btxbPhqLAuZ3QBXgbxVRQ=;
	b=HNn8ZxW+U2naZNp1VdCogGPxGuClcDq0RE6bDwp4Y9mZo5DIvzsgLOZi4+lLQx/rY1lg
	 fPX6L04lmppK1eYPwERfq6rzWip8UkCkYXEvHlw+uOPjvT6b6uoH9ltaGFjmhGKe2QiLD
	 VkdFEPN3oTiKQAMxRIiNqgmURBBAgDD3WMgnG+hoI7wPWEUfr4Meyytw94qGn6MaebQfO
	 O9RxNGn6dcJrFNm5/AbWpKXI5fSTrwD+mU4Rbn1XXj/FdyPxLl0tNhMrduguEzzBOj82O
	 fAu/BJaHLlI/kgvMg11dCTryNIPMgF7Cvnbh0fE7LMyViGXAybkaYypbAUoXyF8vi1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlJbiOe1;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B41606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlJbiOe1
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so859008a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015268; x=1797620068; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I+yuCviAe/8iib145Sh5E9btxbPhqLAuZ3QBXgbxVRQ=;
        b=WlJbiOe1MtlBBbccyzBU1oCdm+i/64OHrdpAOj7VsyFC9uCKWV/UOPfCfm7xnhNPiR
         FdCO2MOLUVHPJ8eUFqTnJjaJass5OODpMWmwdYKosRDS9D/rWLfzlwRWNQrO3z7V3M/5
         5yCU4ubpqoNdYVaUupfDkcDDxCfVkpRQVPBqv6GOLGeL6SbVW22dlCXoLAHw9p5pm6GK
         /qRwQ4xgxVWhcOKwAWIdvbshDxPgBJBwZOYUGJb6l5xz3M3wsTJfZofeUOTZQ+64X2bW
         hvvL3vTSwdqX8JfaFS3Pecqs5RFK5ri3MJPFetuDy7Noej02Ppjil19TRVmikLOtoSbo
         obBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015268; x=1797620068;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I+yuCviAe/8iib145Sh5E9btxbPhqLAuZ3QBXgbxVRQ=;
        b=OlbfSUqLk3LyEshDFocUMJLBiM63F5DPxPfYcEu3Ll8M8/Yj9jkhMlkdm4F2UWKzEM
         6wZ6vufg9EiRDD1vElBU9UhyslJk20S19DMMWL68pGx2VC0R1gogj3vdamB71GaQGHb4
         Z/HV2FnuQRVRzY+wys7jyA3mUChOh5ZLbVvJqCIwJu+rcWTxh0QQ5SxmnvQXvgaV1BJX
         8rXd3WNGHKicSvII9HAsaksTvjZAslObaNCYE/a+lcXhv+2WKcePuvVA1Cbny9i8mk01
         2cDG4JJJOQyvzt6IYar/Gy8knOIGGMQ2H7Bi90t/aY0tF5/hqktu42Cvf/2xfeVewxhf
         XTSw==
X-Forwarded-Encrypted: i=1; AL+hErEG/HGOJYPtc3OjtVeLWICg1XjNX2Bxelxe4ibN75VkS6XEscm7UI3JoA4Eu08TWE21ConOWR/ACLMBjLs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW/hELBE9QtQBqArxVt6EfbFNcnA+9NpmUctPTWR7JIdrpfrPi
	pQLCcIjKDlsjM1PJAVzayo70KGPlO2xya1TVmcnQO9aYQzukowA7W+Y=
X-Gm-Gg: AZFdTZeCiEccaw8umX3fl2soa/aLQzqJ958bwbdODC1mebnJ9Tn4ZY+JVVCm/yrB/tR
	optQl0N7Bfr9C9uLmKBY14RCLxfxP8FMBfc3NTV77Y+Q/QQY9WqUcBSy3AbDBC/JjXsAtMP2DxU
	wvcO1cpKm4rJ8uu/IL+S8zzBhxJkej6NrSmFRExpOagp79NRfsiEEXnswoVzy0xbD52vsU2Sidv
	jjSwcEotEJ8oty8paK297eYKDBY9IigZvcm6T++6MIn5MIRP0IfFKJLia5dAqRwO3cKTsHJtL3s
	g9cp3UG4s19w56ZxG7A6dUa8lTzu3XgtbXaINOIyGNhemJqtXYl1ovw+ipv7lbUKjmM1BlHdGp9
	i4R2nL9FrNN5Idg86ksMwxPddqF7l/4D8vpgbVunHGv7K5RGXvM8yj2K99Mh6KXMO9XA5K+kFkq
	1ie4vTaD8LklNlyx1SbItl9W/Btj+Uq9BqobqmSthYGkqlXOERLYRAmuiMbKmMMB5TIMQvQOIFa
	kwkEjEzN3awAKqzU/+9Xvrd4FNkNgDSogYpTeHhREeLBkvVK+8HhBdbp8yGEc8Mr9kAfMNknXPo
	jWMeruFWRqncFcIA1+hy/YdmPelluEN5ERdngvWDAbUTB1Nb3EulfhNyBZ31iMzho0vBMKy0i5R
	6+8dd5BKnhS6fjUJ15ixffO14KQ==
X-Received: by 2002:a17:90b:2887:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b8ba831287mr2823806a91.66.1797015268359;
        Fri, 11 Dec 2026 10:54:28 -0800 (PST)
Received: from localhost ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee53affbsm2429002b3a.7.2026.12.11.10.54.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:54:27 -0800 (PST)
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
Date: Fri, 11 Dec 2026 15:54:22 -0300
Message-Id: <DNI4QV0FUTYZ.LUS9X5WHCQF2@gmail.com>
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: "Miguel Ojeda" <ojeda@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>, "Alice Ryhl" <aliceryhl@google.com>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Benno Lossin" <lossin@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Boqun Feng"
 <boqun@kernel.org>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Tamir Duberstein" <tamird@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 <k@chaosmail.tech>, <asahi@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] add platform device registration abstractions
From: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
X-Mailer: aerc 0.20.0
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
 <DNFJX9J4AOCD.822C29P5VZYQ@kernel.org>
In-Reply-To: <DNFJX9J4AOCD.822C29P5VZYQ@kernel.org>

On Tue Dec 8, 2026 at 3:10 PM -03, Danilo Krummrich wrote:
> On Tue Dec 8, 2026 at 5:09 PM CET, Nicol=C3=A1s Antinori wrote:
>> This patch series implements a safe abstraction for platform device
>> registration (with `platform_device_register_full()`), following the
>> `Registration` pattern used elsewhere where dropping the guard
>> unregisters the device.
>>
>> This would be used by the Asahi Linux AOP (at the moment downstream)
>> driver [1] to register subdevices. The series consists of two patches:
>
> Is there an RFC of this driver? What does it do? Why does it need to regi=
ster
> platform devices? Can't this use auxiliary or mfd?

I thought it was ok to send this with no users in-tree yet because, as
Sasha said in another responese [1], this series is a step on the path
to getting AOP into an upstreamable shape. Would a new submission of
this need a RFC of AOP in the series (since it would be the first user)?=20

>>   - This would allow expanding the implementation to use `Devres`
>
> Please use the Rust lifetime model the kernel has switch to. Please have =
a look
> at auxiliary::Registration for example.

I saw the auxiliary implementation but avoided it because I thought it
was more complex than needed for this case (I have to wrap my head
around it, I don't fully understand it yet, and since there are other
implementations I thought it was ok to go this way) and requires
modifying the C part (adding `registration_data_rust` in
`platform_device`), something I try to avoid if possible.

The registration data would be great to have a safe accessor to
`EPICService` object in the children.

Thank you for guiding me in the right direction, I'll try to rework this
around the new lifetime model for the next revision.

Apologies if this submission was incomplete.

Regards,
Nicol=C3=A1s=20

[1] https://lore.kernel.org/all/4FB8EE79-0D4E-4760-9F8C-FEB6C7C869D7@chaosm=
ail.tech/
