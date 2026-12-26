Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262800;
	b=emYz72+WmdbI8/ZnYQtoqNT6iZOxBorQvjRPhW5z6W7MoE0J9AEgcDH/PBd85qYX/ZEr
	 YGFt+63bxBQk5V9G4MwBqAO5Xla1e7YKuwcSiCBy0MlTyRW7NSCzDch45fyCW0ylJelF3
	 9/F6uyUS3mQHp8Httnu1PUr0k8/lkVqWjGwgdr/Fhc4z6J12cIgVFjmvbEzir5pS1UbOa
	 WEsi7YtEZ7J2d2C6WjATjBCT8fz/EtXduVqFe4Kn5lLxX4LDPeBNsRwLp2oL4XWpMdkAG
	 sTfhGPrRIunGsx7R+dN6uQpWMngqcYW/YTIHSB9sXlkEZIxzFEwMz6r+wFJ+8kT/wXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=hgX0fYTygr5U6pMm0C29UMFUQnzIetLbeCO6SAwWpTE=;
	b=OsjUE+o5DnhCnJ4CB5pOGGF2gJdxQ7BPK0S4StLUOd1jFsheM7RU2L+3bLF8eR9aH6Qs
	 Z6UfSSizf+eDbhecL38JUAl5FwBxZyyncXaMj0Pklw3IB3hAoKYEkpBxD2lsYGmiGRdN7
	 5Exw5+oy2XA09mOD/tDK9Oe2tE7PP1jcaN+jZDBXEitIiVIT+Tceo0MM31u6R+kRNWxG3
	 1pINwNecySWwTQS7Qt/DmBneGP5h+g5hossCfGZZUxo5BXzcAB+yNBh/atBOuzb9yL155
	 buwSfK5kN4eM3Q/4I6Ckr6khZGcM311MoAlqUPjzj1OonBmSW8H4H3dDCumXoDyWzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocqsIzK2;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C43606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocqsIzK2
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f1d313e901so1208449e0c.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262798; x=1798867598; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hgX0fYTygr5U6pMm0C29UMFUQnzIetLbeCO6SAwWpTE=;
        b=ocqsIzK2QY92UaVCMxVfYjm9TT5WXJZxBEunFNfkvCxkL8lp+6vYTqUtcUlMOEWQJU
         wrqc9div2rspC2XR6Q/uts2jnWwWsavEqnl9Cy7Tv0ULepv59QhomzSCkSkw3FyEibAw
         GidhiaMhs0SFadJ5N52WREPxA1eju5CNgRNJHg9lk1yjqj+/Sf6MolMOGDP7ZxDqWxlA
         GxvZEVKvhYimDmBR9F7uboFu/5OePcIPMYGQ99zhgcQ66mfxWRMJVhNesGs0xNJG7XTK
         3LN2j97j4IGxWuKHamNk/uKuVvQlc1pfZDCFsSYFqhdREZcMsK6qGQFcdOKYD/JVeqNJ
         zr8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262798; x=1798867598;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hgX0fYTygr5U6pMm0C29UMFUQnzIetLbeCO6SAwWpTE=;
        b=TZ7+8f4lsOwWzQUEvfdtEqjiY98hqpxJbYXfC4cMve9i3RoT3IC7I3BWeqBle2ka4d
         VqlUNaJeJWMhLg0GDP3/z018tIpKbwAujk3CjzFx/E+wMn12UAfIqNkPP4/zmqppVVaC
         ej6PsoFLXcRLUUlWDbUW5JR+3b2Z7OUWzTS6yFoBz0AOFx9maWSFGowzqVBRJFoaU9D1
         rpzogHHxOxPRKxKTq5R3mHk3l83Yi0dnz9NWDHIuAyCSqc3aulKXjIO9Yc8Ttm9J4r3a
         YIdwNCzOcTpKUhAFE2Gv35JUQphZtcC6uZJeZzNMDGqULmN2BndJ8d2E5qYbVWD9AjSG
         NpKw==
X-Forwarded-Encrypted: i=1; AL+hErEnDCcugFJdYvE0uhLCR8D13tLVeYMqnNznOtBORjiXT4r1i+NZxEvaa/fv/tkGZ/q+zAJXCaJb1gtKaKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2EgF6Cjq1l7qcASXEO3FfdoVjudv3hCRub4u8yS0KLTIVvGk7
	wpc4ScmFjEHuziqzQZll1GHoduTLQ3o8faU5jw5fh+wYafc12a50wVpo
X-Gm-Gg: AZFdTZePnaDML01Irtq2tEMm6PBGMKhUGY6cGBqCxU7GUqtg2ivVQWdvMAVBLX/rAux
	38rMYz4cIeD4Rwy0nsnAlZ5rzd5eHMMnwcX45H8DgVH62NsxUcb9B9r2+HgvDdbGKGZ2ajclJP5
	QG7MR252+6MTwSaQX1HwrcHNDQMcfplaEUWX2IAktAqCqfzZgs5IsT7udaOsOIguZ0Vvg8+LXCw
	G4EC9Hw46LSbQj/WwWV7Rbep6F10FIbrXZQObz4ziGgg8Jv1YMH5fBrnJappzKpVc2b0j39N+S9
	ANYDN8tL7v7zrUJAwZ4+acA4RzAlir2rtEr491S367CB9A+S2IKdhn1opmY42FLQG9Ccy8tctvF
	FFCKsTF2oFRUbogaVsgeEnCMXtZqpL/Tb4BD4EEg9DDBaAbeMRDDvO5VXZbIUCzJK9gzq9kEpwh
	GmjyeRwSVN7ywJA/alMB4RKcDuXiLaBOYtC+MSq7IJoaDtJ9Zzvni/JkOzletMcItBXnsrG684R
	qVGS4fDpB2TtPury3FkNGCed4mjZRcegMn1nJhLl662mZo5P9IZUfqqkUsEKIVnLXoRnnv4RzpW
	eg/kLANOJCPIc2tCU3pifpYEl8TocwkFUgb9NDvDEwXIJZwO86IpXTmLyZ4k05ykyoGIgq/pHDi
	RDLclVFfpJg44rt9zr5v4MUlfkSX6Ty1n92cjXg5r3KDwsLEbHfXk1SmymrAolt7kLs7nTHspUF
	EQBfcg8JLq4FbFCetoHzg=
X-Received: by 2002:a05:6122:e26a:b0:5f0:3994:6311 with SMTP id 71dfb90a1353d-5f1f4bfb8cfmr4043984e0c.18.1798262798350;
        Fri, 25 Dec 2026 21:26:38 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9012763sm5859288e0c.4.2026.12.25.21.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:26:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 21:26:33 -0800
Message-Id: <DNUEYIZ11TUM.1D38N7MAZT1EG@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] bpf: fix NULL name passed to snprintf() in
 iter_destroy_kfunc()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Bingxian Yan" <yanbingxian86@gmail.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <CAKoTxXOxxhoyP4WLdRqheXURumq3nq+uMaxd6NPfLzqJmnKpVQ@mail.gmail.com>
References: <CAKoTxXOxxhoyP4WLdRqheXURumq3nq+uMaxd6NPfLzqJmnKpVQ@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 25, 2026 at 09:01 PM Bingxian Yan <yanbingxian86@gmail.com> wrote:
> btf_name_by_offset() can return NULL, but iter_destroy_kfunc() passes
> the result to snprintf() as a %s argument without checking it. With
> W=1 and CONFIG_WERROR=y this breaks the build:
>
>   kernel/bpf/pads.c:223:39: error: '%s' directive argument is null

The build is not broken.
Looks like you ran 'make kernel/bpf/pads.o' with CONFIG_BPF_SYSCALL=n.
Pls tell your bot to stop doing stupid things.

pw-bot: cr
