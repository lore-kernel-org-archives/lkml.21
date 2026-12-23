Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035228;
	b=0fTcypvtrmj35DcdWc9CQ/I6o/QeZV4VNYVrrTtHHKRU+WRivFqXZDnsmgU/xWdhzXnE
	 b6ZXx/d/Lhyw8TOH9SLPNS5y4M06CBIVXR1j+mLdHiqcShtKPAngv+a5T6zGwAZMrvwvh
	 6qBkA2RuXQg0fteYi3Wx3pL+leO1QQx3fc9jXt6gTA/0Av0selav7nV2eEfaKPG9xcLp6
	 ugeJtpUbjJSAFDZneFfa/2chjPF4jYuF+q9zIGrnJcYUWIPwlY3URC7sDY/m5R0DZAbot
	 ZeAJNFrIcawQY9W087wqDpxQc0dI8dNl4ccD9OsFKdeuqTVCflK6eqaXRXyYS1OD+EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
	b=cnBBZWDp1nAKw0uzVuBb4yZIpsYs2XSUKk2vikc4BBGJVlRCnjxlso3CkR/LnkzxYrmp
	 bCEVSfTXnpFJTLTENB2YFsFSs8skmsPuTkQrkGqC6eBQMepqNBe0KDHIZYQBYdIqLwm4s
	 HdoMoQfkOGr/oaoQ6BJfGfw49i78Q7anelkqziq/9d7IlwoaUXOoWm36lWxXujKhw3SEc
	 +lt4zOLzuagUXvgzcFlhZwm+BRjnU1SvQwvzYqgphpZWzAkIGL5eSv/Apr41GGWluHxWF
	 ST/v8JMLwupEnVjByM44IMmWQzd1FdTOZrNCkwcNv3ztmX3Zyp55K4iBkI60W7Rv9mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ml7toxol;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F28606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ml7toxol
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2320767a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:13:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035226; cv=none;
        d=google.com; s=arc-20260327;
        b=FvGn063+Cd3/EcabgjvvD+u62V8AB5VYI+TWKItnXOkR6nlC/zyMkK9BBGxrw9SsB0
         gk9xfS30ZYb9xc2zFQkFbNSvmHp96u+70loDaxbw5gbbtf0vjOIBI+M8srV/m7vs5V0Q
         5XFO5tX5J8OcpKEGyDn9oqg51d6UBaeQAJhVm9eFt5c3HHkEqNO/iwR8W7WkUnF8Z0bW
         mpgGOIa/q77gz34ght+Q5vmXNFQkMTugnrdsffWFSi8uiePY2kqBYiBsKS7kOV0w0erO
         rcYEIPt2MbE+67o3O7D+iNDsx09p1UAndON/6uN/D1Nf08FVY7vAQEaB3kSwAYzVLWUX
         4JpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
        fh=41x77qhQQZmNb4CWTTbsdOfo4LdaBRyqYCTLCXdZk88=;
        b=FbtOMH80NcmcurhCQ1AJ6W7k12xKkSOUfWOu4D3bxOTK0NTpQu17Xh7S74bEiK7rFW
         ALv5ocz/fGQIM+kRULj8zQWqeT0pEOAGJnAPrIoQCeG6bW2IgYxH5sEb8dzfTZ+j+IlV
         mKl/dBIOHpLmpAC4WqywJ4VLsDRu2iYydkh/p1aUFnNe1mufLsUpIiZWUURYn2XjBVns
         QGykkJfy/br30HndfqvHOu5HPZBXmk0wjUpbhpKvW7oPs3MNSQJhCEpk4ZmRPT5Wkd2P
         Yfnlzpr6DPFi7MiiZacEbAbRfjwpVI41rdGfDaK2lQ4MlFv8H2baTO9NpuTfcOzPtRMP
         jHrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798035226; x=1798640026; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
        b=ml7toxolzThqIu1lTZLsqIC3NGqgLUSFeATe+povm+mVhIG+aOL/xO/Qvm4mNGDQp8
         QM1C2Ki5Nvtq4qv2eNCTFdTW67XPID8jwV2Meu4+b+YoYD70i0hszupCpUG3O8zdfBbJ
         QDfJL+roK4FFdQRqOnjojWV3m7IFvSc98tWd/hiHa979zMRgzzQBVhc4H04+HhM7eSPR
         g63yKPtVOodI/NxopQGFOlWB+/prgk3CxITPckvhecpxThXhPSLvuPM0Xy5yCcsfhtCx
         t8dDcu3tflWEbNNxeLLkpu4NzMP55yvs1z1kVQMQqbXE7hDZNWZ5NDHL1ltA6FNfROJv
         0zhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035226; x=1798640026;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tcFoY+Qzz8G1qU6uDQhfvSvP0A/ZJXkOyoV9a4IKJ8o=;
        b=YS29TVhqFrcybBzHw78/4Q8HUiYkzfK3/qiJyzQHLKy8ieVrdydUqKTtfetxpboh7R
         FrmLIFt6RA6klKEu0/Q5dyEt04gzNmgN+yy38uefQi+QtvdwIHPz9a8GxvMIxbsDL3V/
         mmdbbvJfcqrdbSNuucFfAY7SOjSKmxB7evCfwfAR8i9UlSmd9ESrxS0ZlnBw07BLcAX9
         tQeTXoChwZUpMVHZwyqUSSctGcycvLeIaHrq4se9D9+bVZ48NjTR49BLwJCSaHTdViij
         JaNJomZMeEdgKd8uwOrTi9ewFwhiNbf+ba1QjY8WuUM6k/BhLf/vsQqZVaTubhlUJg3v
         ZgNA==
X-Forwarded-Encrypted: i=1; AL+hErGA5zsBJ3j8pqvog0WTisLuZjwhPbcHr2qEg0KSu//TK3GKLccTKWzEc0yazxKAQ8mtPvdlh71yRK1v7tc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjH58+4DEEEEm6fhhgLVXTS9uD7bX8n0KH+/85ROba/FBwljsb
	leuvikCyPmD+JKQZOKwm0BNLypT3Hr3f/3SUPm8pOwBRow1ssTtFd/W3gHgFWY9t72L5ZLP7r8a
	8RuodVtoAlgA5nQe/XCGSPsTXadUHx+CdMUTz2MQBdg==
X-Gm-Gg: AZFdTZcATbDfWm5Fqz67TXZzCK1cWZQt/z8IlNAVgAbc7ex04HFQM/Q9QgaBAqqRcXE
	q78BaQ3c/g9EM0gmnUhM/Z5YbITcgv1spg/wlr3OZuYYo4fcZgK17ulSbhKh0udCsgxjiIroY2z
	7Sm2I/pZK2SQVlv4wJQiQsBIz0m8GBEYqJMK7p1l1bbl1DjlTgVGmxoUDSpHlbAVoN68W9qXmqG
	4dwmUrfCA0y08K6pyhVJw//Hn6wgc+QIZxBGmTL8u41zpZMdu8UsmDiie0fKPDhM4+bkTpPO37p
	/vnSUwtTh15ch3KnxGziZWDvaQF20mz/tDyzpYzNu8GBvfZgKUu06UwmJ0iPPn1ycxovqG0TKcD
	XKnBJQs5zcV9o/BSVylWn9xVBrHWKCQb9f0z7Z6ApIUy6P3svO/CiywXQkYo9bLPF8SxkcA/G9R
	1v9+NfBiJNe8rHCZGIViZ+kbDuk2eY82CWVnH3Mp3I
X-Received: by 2002:a05:6402:c54b:b0:6c5:4786:5794 with SMTP id
 4fb4d7f45d1cf-6d2fef25aaemr2348990a12.11.1798035225949; Wed, 23 Dec 2026
 06:13:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220-kbug-l3346-v1-1-fc81d0684e8c@gmail.com>
In-Reply-To: <20261220-kbug-l3346-v1-1-fc81d0684e8c@gmail.com>
From: Philipp Reisner <philipp.reisner@linbit.com>
Date: Wed, 23 Dec 2026 15:13:34 +0100
X-Gm-Features: Aa3M54odzDwFigq9kIDXh4YOZYXtnn_sGatE1CER6V8NES-Mp5CWurKt1pYCnWI
Message-ID: <CADGDV=X6K5v17BwZ3BFJA-Nmif406bnFCEFyMJQchRq6M24=NQ@mail.gmail.com>
Subject: Re: [PATCH] drbd: Free unused csums/verify tfm in drbd_adm_net_opts()
To: zzjas98@gmail.com
Cc: lars.ellenberg@linbit.com, christoph.boehmwalder@linbit.com, 
	axboe@kernel.dk, drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zijie,

Applied to the out-of-tree module, thanks. It is commit 4f43aa8d6405 on
drbd-9.2 and will reach master with the next merge from there. It will be
part of 9.2.22 and 9.3.6.

https://github.com/LINBIT/drbd/commit/4f43aa8d6405

Best regards,
Philipp


On Sun, Dec 20, 2026 at 11:37=E2=80=AFPM Zijie Zhao via B4 Relay
<devnull+zzjas98.gmail.com@kernel.org> wrote:
>
> From: Zijie Zhao <zzjas98@gmail.com>
>
> A net-options update can allocate a new csums or verify transform that
> it then does not install because a resync or online verify is running.
> The success path does not free that transform, so it is leaked. Free it.
>
> Found by a static analysis tool.
>
> Fixes: 0fd0ea064c30 ("drbd: Consider all crypto options in connect and in=
 net-options")
> Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
>
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=3D1):
>   drivers/block/drbd/drbd_nl.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/block/drbd/drbd_nl.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index a1db06d6e0b9..97f9d013fa0f 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -4632,6 +4632,9 @@ int drbd_adm_net_opts(struct drbd_adm_ctx *adm_ctx)
>                 connection->verify_tfm =3D crypto.verify_tfm;
>                 crypto.verify_tfm =3D NULL;
>         }
> +       /* Not installed while a resync or online verify is running */
> +       crypto_free_shash(crypto.csums_tfm);
> +       crypto_free_shash(crypto.verify_tfm);
>
>         crypto_free_shash(connection->integrity_tfm);
>         connection->integrity_tfm =3D crypto.integrity_tfm;
>
> ---
> base-commit: 28528f9c58dca69b99afa308e9e0f5b64693d7a2
> change-id: 20261220-kbug-l3346-8aab558fff72
>
> Best regards,
> --
> Zijie Zhao <zzjas98@gmail.com>
>
>
