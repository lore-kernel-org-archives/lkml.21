Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796414381;
	b=m2R/hpRb8sb0qfhpPM+XVt7kjAoMUFgYQmDtTLyORwdG2aTzMmaKHwoqEnjsCoxCwFC2
	 LobMExb7i4sahrLGHIbo2kfgcMeNTTmiAHW9qH1Mgsg1mNYZMJL08lzhvVayRIJx8hKT4
	 qI+PVo4+RTWKb7qNFGRLjm7P1oWBbyNMexdI9V208cXYyDJ/3/LBQAI7lPY1ebWgUv0DG
	 Ck2ZwGIOw0hRDwJ4CtL58XLCQRpyY4QFlCCHGSeBKNDUSV1316QRTtkJU80kQHu1IlbUM
	 wfryDm3BiNbNWF9sWUQYqiOWyE93oDTjqcg3BMM421W0XDzcKK2njROxZe541hzJbJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
	b=WwbEyux/ekraItj3AvG/or9L3i4SEOxxFYlJaNRAbOxiZkfUPZ0C2NbJlL20nmuxmC+9
	 nZYSA0jCsXwO2cK5mm4pdnC2wV1Tcsp3ZLQDOL18WztP1QGafK6B4jikUkLBdNAg9MmcF
	 oQsxf+mVV9+daUTnri8FyVOX6MyGXJIB1NYsEKrcftr5kjlLnPquT3e/9IzMdPzDKJiIZ
	 2qM2K2GAkZa7bhvsmnqaqnEuXlFfR4oxPpn8gT8KPAaYVL7dhKg0yJkIYmWoEjqTXR7TF
	 7xjE4SPNG2XORD4BJTYDsgmzUTY3ZMgSs9SGWzPLbaD0zgb/fgQBhCZEl9J8KqgMhGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHacypC;
	arc=fail smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA289606A696
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA289606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHacypC
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4e18369c8so9391057b3.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:59:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796414380; cv=none;
        d=google.com; s=arc-20260327;
        b=TxuPtfIRGzaT/R8VRZHCscJaaVYTzN/vzBHc1/ZeQ6TmEK/fbjJsMo4G+mcCEAwOj7
         KrpCDEnaDQxDVJry9UAaMdS5ubIdR6dYOXPMCBf8yx7q9FNPvOSNwXJeC949lrCn4I7p
         d7jjHl/xoGibRiPqgq4KiXiuw4Nn05wf1YkX6V/uZ1kXBx0s+aamNh4Gx72bvg2WoJcq
         7ZWfAk9Zx7jD5Ot6ejReCFNfNvZk1QUDQzZN4kvyH5nMLBrrCZm5+EBIufuVQAnuQcAb
         /aEdtuY5LV9hyndRaZ65FaiIRZfvHZyjh06baPzA8vBO0UTsdYmJdNFgP7xOUENMSK9F
         +e3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        fh=nZ6FyYW2xPk/hpt3f1pi96Z07wpj2kjutm2aPvsiMe4=;
        b=E8o2KAXHITGZMIXHe9JEs14E/a+/lu1BzrC6n8Ua+he3KCmh4iwMHjWCY7T2AYDQfQ
         obR+YjUW1wJ3XgsSZkeRbFSPDKmqFdlbQYR3AkPK1dw9EkaPp9DXiVRKVvdndvzIFv93
         NudfG7fwiLoFR1tQtGsdOQwzeq7fv++INqB+a4G+7yw4B5otVWrazx1DtAooRp4RIWn7
         +vcx+9jBLnaQuExdWXXxKsfYwY3VXeySt2aA1VvxuF+d1cOz2lmMXkXZJpqRlo83/9xW
         fhfDjruR0NwY4CXilEbtsebkBxdcq5AHdEEtbk7Gdu2dV9zKmNdR61ImBaXQ6BwTNPNT
         46SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414380; x=1797019180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        b=LhHacypCVZPWDPRjWbpMnENGHj/EFkZ15qjmZF+vrc7SbW+l0yHrKLNpAeyNiYTOjs
         u7I1EEh6DX0pp/Ul1Ogbhj9Z+rnYGZ/NdcLrcfJutzYaEYGRQ/aNK3W5R2pbwwXmQoxT
         eGsh8NWek6EQooGLAYu4rJfGd6Fyh56J860FWktfGy+VjEXVY2UC3OoTUAxFgI0cF1DQ
         Kp01dwj2TEvX6vHnS+W5uHQRaXkbQNkPii3vI6dIQrLT8r/KBBC7Dk46ftrwQSbhMxTv
         F0Vbfp9HtG2Ui7hyNPEutDeCCtUmfDdf8RUcFPKoDSZ/VDkVuSxGL3oVoUCyAEQJuMTB
         ps1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414380; x=1797019180;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        b=UdELgBM4pOHlbkRn/GKqvfU5azFEPYQGaikvlCGePay6jhyz00l84j5OeL8vUv0e01
         TpcD1pVJVRmd0/mqsSQodJIVeOXD5Bjw2TdPv9KNq3r77Lu2ZVPRNXE+sPUr3Z5ugMMb
         /6Eh55oqOy/o9634rwG6ptD6dhv5Qv4wyL9q0bfCEFms5JFlqVbcHnq7QYtlFjwgKNfX
         r+SYhr+bClLc3d99HoYgGCz30fHjoq7RGnesCSXc2/DHBwnyO4JZytSd6m2owv5Span0
         +h/AwRneO5ztTkx6MTxLUk4GwMCwM0gcFotBQ5Vr1nQSNuwyMZuWV7fCS9iskNV2D5GY
         +Vsw==
X-Forwarded-Encrypted: i=1; AL+hErFV2SJ8fPu0kRWs6wqC2RLRWGvrMa6oLIb+QIe0Br5bytdMsPtg1pwKCJ+uHI/7TX1zFNDn8tp4Xta4FFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3sIN6vro/bxbiloy5Z9CtmBy5qMjU8Uos9fk9Yc/G0oOhQYBB
	Nt2kQ7XBQmOPAOm/l2l6uvpFZsBGZG2ucGqfhMrj24kHpfT2PT9rsR9oLbwHYx6Zltu2Dhsk/0Q
	bt/uSn/BhKgOXEu77VKEibISyEGaPeOA=
X-Gm-Gg: AZFdTZdICrJDir5oZ2QG/kH8aKHhLG3mo31R/eqoylDvQFW0P/Nd5KNz9BNxW4Wnvpo
	JUkI9XwPBcAfvvawykheewb2nSykcHuVoG1NevWHlOT5M9SEGZZHQan5CwoFFiG1duJ6dvHwYBT
	yOKwRFwHZy2SFfJ5YuTHcGfF8GG3jnIw4naFbHxmitVi4GJIVuDEpLq2lzBKJBuQkwfbFwFULlY
	EU/mb1IcmL0oZU3ZNMYaYHxuRKM4EHtGzdGcKCXHBiqA8cVlWPkzzUcvJQ/kZWFI73ePYxizoBB
	puwsQogBQ1QPlCSSNEoujpGM1LV/DzMgMwyWByIaARcbfhqzXODC2kuwmfTDswVFwjYFHcik0fx
	C5nqqNfL6RhsBui93O25bWtn+FD4UW63IRuriTg==
X-Received: by 2002:a05:690c:60c1:b0:8b4:e2be:7a6c with SMTP id
 00721157ae682-8b660d39e42mr13684887b3.32.1796414379735; Fri, 04 Dec 2026
 11:59:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com> <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
In-Reply-To: <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Fri, 4 Dec 2026 20:59:28 +0100
X-Gm-Features: Aa3M54qMXqN5uKKXqAqg0zv7x9U-qB_gOckYrJw2J_BfBdoYIXyvzgBYL-0867M
Message-ID: <CAGn_ityzrRzgYShoaHiUUn_2X3sryVaZ9w8NqukfcWKBD41MfQ@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/6] bpf: Use the xattr kfuncs on six more
 inode hooks
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu <roberto.sassu@huawei.com>, bpf@vger.kernel.org, 
	linux-integrity@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:48=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri Dec 4, 2026 at 3:54 PM UTC, Anton Protopopov wrote:
> >  fs/bpf_fs_kfuncs.c                            |  55 ++++++++-
>
> Pls do not respin due to bot findings until you get an ok from Christian.

Ok, got it, thanks.

>
> pw-bot: cr
