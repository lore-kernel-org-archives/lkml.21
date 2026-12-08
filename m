Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738269;
	b=ei6ahG1uyguEqy+JVzP59rIOgyIsuxSwc/6uokS0b9ipjTDJSPx2Dr3h4xyF/nXI7aVz
	 D5/DGZ1jztzudX5aCjZ8tJU0AFtDCi9G/6e26EqaMo4bXRePbW2PnPVtiuSliKr3IgqhH
	 b5zCy+YhZayKNRRAKK2ZpaDNqeUY9d2gmkkMPls1oHi4YygbINHTvYssSjoRc6xHYt6Jm
	 ZtF4rlZigNfXnkJCLrK7H3gmWD664oVLv3grMuPc35oGJD3cFSWdhL71C6Dj8Zm9t0mQ/
	 XQsKmpUIjoTTUIj6bPp0qS85EiPMMOd4uaOO8nQxCcFvz8Bp1QDfjBciWzrAJzHEmSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=32dNuEggNxpVHQRU5tF8AjwkPE4CuYSbVaW4ZgOZNOc=;
	b=1wE9NtKHmkF7heC+MgUJMJYjXb9K44AvBl+vojOOYHUD/DEjGMMgwfMi82FElXIQ8JQU
	 Xl7IyK3OEKK8h2aJ+VoEHjVivXeY+cNTmHuei/PqhjvXeS+2pYmVFu3L1vnfWEgdnTFGh
	 i8Bm4ZtYABYpQxj0dcZpyEGDikxMO146mwqJz/Cn571+U2VIqiNG/3+ZpKgFHiF7W9jtn
	 0sTFCkVuthbGeAvAkPbDHDJAqSfsLL5zmN3AzVLp959kqt/QC7nCEpaiDMhJsjqSHLL0A
	 F29r4cONQ9KgYtmDP6UtehsmY2y/iC4x4g9cTnOkR1494I/ELQLLC+J77RPuNKO1lJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftel1GeG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD18606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftel1GeG
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67ea52372f7so865667d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:57:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796738268; cv=none;
        d=google.com; s=arc-20260327;
        b=N1a1v2jC4dE7UBYkHQq3/xEbqjXwAzs8l/0QYU+2ouQnaDPAGIHFM//f+N+DYXjyLc
         H6Hi235iWqGqxnRp+JSiOSeFNcn6w06Re790x8g7tWPAFDT3nqADbuFcUl3bZmpyA4ee
         dd2gEzNo8b4ukWJM7/hqWfCZIrgpptF9/DE16EQJYTAUtTe7PBMDalEuA/kei9XZx4p1
         vu6KDw5XJTEF2k/uSPR36VxNx3cLe244bQ1+sXP5eEZ66gV43k0hEedKVXtsCF6wHJv0
         UpdktMqesCHw9m4pUCJY5EKzz9hyvapC2UBh8Gpdbj5EpjbWNQ2xeY9RNPq7gdH8R7VB
         gwaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=32dNuEggNxpVHQRU5tF8AjwkPE4CuYSbVaW4ZgOZNOc=;
        fh=felnXyKtZpZijby88CeVotPsAaA2EhGjJbDQ/pPZTuA=;
        b=eU2nKeFY6gsI56X3kflwU4gaOzrP7LkbTCzWu2j6kLXmY2R1/1jFMWIEu4JIl8vTNw
         lGp3/7mJYd8LkjXdAADOrMc1YihoVQVi4ROZoKZiX+GRXM6JMCnmzrMOvaw3k2tGcUK0
         6KwQG5/03ymMhk9DVLKyRSpzxMnlvCVS/Gxde7qYZnlZh3IvxiLMeb73tNZI+qTWNT12
         i88vPJToLJBqZKQ3njHMJaWl5Y5e7yGD2z4SnC8Ie3bGNv+hArdTwummE+7hJbrdvedH
         MA72CNI2HX4Q+gDC0a18Al7KmMiML5coPaEf4lQP9SxCn02ddu8eq+yh8QrsLhr/91my
         wHCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738268; x=1797343068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=32dNuEggNxpVHQRU5tF8AjwkPE4CuYSbVaW4ZgOZNOc=;
        b=ftel1GeGm3KcTaHy+HUx8yj+CIyXTLZV1I7mBm1RBhZSaZN3Cpad/ig5E8i89qgEMh
         Lbl5Vknf1Qz6/yf9IIpxgf1+UBsqXRJ0tBYtE82T/EwChuEJfs80wZBwGfUa1T1F7rpf
         6mbzjz0c79DsSeXpeKYQHRFO5NQwm8bHvMPOMZ+kAKW0ccjHzKBNMUrMp82karj526Fw
         xLddqKlIO6VYIK7RKp1Nl3PWqUf5uk9aK0AYDlq4TIYrOno++K/nEqqaojzET52G78at
         cHJ+ExSf2k33n8GLv2NMekgRlSKLpCoVsee3hWAsgOhrE5+ZYBXTeDi9Rt6dK8ryrYCd
         d7Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738268; x=1797343068;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=32dNuEggNxpVHQRU5tF8AjwkPE4CuYSbVaW4ZgOZNOc=;
        b=GTJoApFdsFlYmQbnZfvjnnuiTnVC/G383NWLyrJ0jq8jeHYk2pqFaorjdOLic+uUpr
         pM5OP3L3ggYH6FG9jVO+YunvTNds9jxjPg8RthLpgEJQiS0QCdQH25j52M/vUdwAbGnf
         re1w+9T+UVd07+37HPFYH6+dy+DVaaEoFiOyTElgG3jUNy7lHF9o4JishRXsAEE95wKA
         cGu+ZL/rxksLxvi7WIjbeFb/ayWi2u/WkUFmG/5bDLuvGaqKiSsgUXaxjloN+IJZeFQH
         iphe49Rr7lOTusn78k6ZALRVPpQ6l6tPG81yMH+VudiuGinJfqrv948Rp7gfdlGVshjl
         FVMg==
X-Forwarded-Encrypted: i=1; AL+hErGtOZE8pY4GW0JcjfmU5qBa+jQ7+3T/nog/KY+TaIEv1QJVJG+Isc3vaCnTzx+r5Rdth145C3GTGIuF6F4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN5013dQEHPbG1TanPrwI62pi3uaSGG/k4B6quR74CqFEgdgTx
	j0pgAUo1StAd43CroZBTZGCYbq6LI7n9gNm9xcGkvB3pDqWSm/20BpV5OJFfVkzwkg5oq0eYO4z
	o2H62Ek7hDHFbIrSeMZPBK5nMo/uSxwI=
X-Gm-Gg: AZFdTZeTeY5Ihhok6gSjXZDxhc6VxrZHFOuRvNz048JavY4nmUv+1eBmrh2Vgvt2abb
	MJoSm9gOYGiktDvdjMoPhs7bda/j6zDdVDE4nH0eeXSG4FrwiOit2el4pNmMkhwMmKbhoy63+RB
	C430i8zOj1KFxe4FPa+87ghjeb/03AXUzvBj/iOlsrUGkSd/fWgB2J8Aym6mJR1RBY9nACMVYPs
	EMn8/eLYilmtctszjsE+AeQOWWjNlWoAv5WkiguYv7+2fKirGNHtd54iTg3DwEyn8pae4rtaQVj
	SL+4tKyC/eiH3n9bfK3Bbk2ZiaO6D3Ps94lBqOZjSNTQgCYpmVVlf9V7qBHnisWHsKYoO1EyUlm
	VDCtNrZFyOqSKgYHOuQkidAuGW8xpAUz2ZZVG2pW9vNosxaDtOElRjeE8MGaxzoz45OvDiF6g6T
	amKYnDh5HipLO8zee9o6a6rXdRmBDmJ52eLSqLswGQgIVt9Unkeex1S2oAVVjY1h+tKm+7U1bkD
	pthVNU=
X-Received: by 2002:a05:690e:4809:b0:67d:c255:9c0b with SMTP id
 956f58d0204a3-680182f3114mr1007024d50.18.1796738267918; Tue, 08 Dec 2026
 05:57:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179667071635.365795.6134294516477600043@skku.edu>
In-Reply-To: <179667071635.365795.6134294516477600043@skku.edu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 08:57:37 -0500
X-Gm-Features: Aa3M54q3Jr2sedu7XQQ0x7rTujz_6Tlno5N1YS0m1kd2XAvuQPgIkWGAAmwcj44
Message-ID: <CAEjxPJ7+-TGqbC_T7WJJ+hEQ8O9UQXBzP2aC=bJLBQ_Aig_mEg@mail.gmail.com>
Subject: Re: [PATCH v7] selinux: validate primary symbol count when loading policy
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	selinux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:49=E2=80=AFPM Kyuwon Cho <kyuwon.cho@skku.edu> wro=
te:
>
> policydb_read() trusts each symbol table's primary count independently
> of its serialized entries. A malformed policy can therefore request
> oversized policy index arrays and trigger allocator warnings.
>
> Bound each count by the remaining policy size where the format guarantees
> at least a u32 of serialized data for every primary value. Exempt the typ=
e
> table before POLICYDB_VERSION_AVTAB because type attributes contribute to
> nprim but only version 20 and later serialize a type-attribute bitmap for
> every value. Exempt the role table at every version because role attribut=
es
> contribute to nprim but are never serialized in kernel policies.
>
> Since class values are represented by u16, also reject a class primary
> count above U16_MAX before it reaches the later GFP_ATOMIC class-array
> allocation.
>
> The input-size bound can still permit large arrays when the policy contai=
ns
> padding. Allocate the bounded policy index arrays with kvzalloc and
> __GFP_NOWARN, allowing an unreasonable request to fail quietly without
> requiring physically contiguous memory. Keep role_val_to_struct on kzallo=
c
> because role counts cannot be bounded by the policy size; this preserves
> the existing KMALLOC_MAX_SIZE ceiling for the two role index arrays.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
