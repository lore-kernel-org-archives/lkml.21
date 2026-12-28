Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495892;
	b=l0fTpwli8rCgKQrhpHBGuMiIK+Ng2jCjq778TMlztlSgGwWpHjHtUty+WgUaHe3tBJKu
	 EIaqqeaA8Ny2h84ftodOuMv+TcOUm68AANPJXnBnieWQxvXPcSH8tZ7kOY4aM19YtuXq5
	 C+Q/cYBgCDmDV9fImOpCJqbbk5DYMKNhuB3Mym5g4WIfOVE3klpnDJqErheUITGGZ9qHr
	 ZQLdZr8cwZCRhXwyCRdQ3Nmbm9rxK4J/wMOErQvo3YYnvmCp42sv2anYJfCnQ10laoUOC
	 iDSFL9WKp6m3H2xEfR8bKeFhC2C3FtWpTJgo/AiVxh6cqXQ3L0OB3nPRifjqAZV9frw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ebySRKIGzQbcW0efhRJz3IkcdKOy8AI/+RyVZj65ypo=;
	b=0G518YBkoRu3z1fgy+AQRpFAq6fF0P/AFWTkUMT5FvtgN+Mc3lX8zURWREhG0xLCgrIe
	 QfoNXwRBHz+DxgiBIlWJTJIK0KIfM4nZhhi3YreEBqUKKowqfcfKYbR/YgTIfyvY8EqIy
	 RoJphAXkN5Kw7a0BDnB5+mFwgdK4m88aLwNsu7OJxU6C4flqKnHFiUNjHgFXcb/hDTnKe
	 UAzT/Fqg4WtKsODX7W8jAHKak+PzoV6IZvzIK3yzvdri9CtoOlrGOVs124vCj59NjQMEY
	 ZQc4Pyg/8gYArV+JSEBnpqE491fm1HdJ01kfF3ackjjv06PxU86c4dF6338qQNrwwog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s+5lwVUX;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C992B606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C992B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s+5lwVUX
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-68215b119ddso4389917d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798495891; x=1799100691; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ebySRKIGzQbcW0efhRJz3IkcdKOy8AI/+RyVZj65ypo=;
        b=s+5lwVUXOnT2KnHbHXftevhfF5i2JfDyfFQVVPEOT3kFOcdfj5RaQxki9SpCf1zAlS
         8wMI63zDo6vgSm5tY5WWzCTDcrSepEH32AJJSPbjGvo+8VaIC60Ve5fNzHSoacHwLhJp
         ahCsWUuJPksNPcGBNX1den+RsmscohUst9q22lEhbYa6exp25Ov5RhIW9tEaPVZPEfZf
         oGWVOz+79e+55iTzRNSopcj+U5lSfrxXlVTO8E+2/Oe0huKkktUxpmyjuGLU/vSD2iPA
         qut2c++v8h8nPxvPguKYt0XZZ1jCY+ccaPV0ML3eVf3AshVd/JtdME/Agrd/tCpHdNdR
         3HiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495891; x=1799100691;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ebySRKIGzQbcW0efhRJz3IkcdKOy8AI/+RyVZj65ypo=;
        b=JCEcqqVdmUduV+feg/yQozZunowuPLQgJlNQdPo97O8svXdlrYjELGCVYb5pyCsNAK
         /Nq4GQfCiqRTuJEvoSxK1/1z7uc4Phh8ldi1zb5YxHcsFAJNt1u/i3/pptyyapddb1NH
         SjA51AnKDjqUZhKBmsaBp6mlEZOQGR+nJaTfTpQ6k1Ak1Uk3Mu8IqWKasROYJn+M7OxQ
         t3v2xIIljGNqmyYqzoNnm2+Xm/b0ASozBq9DO7eQbRGmYq8alSSj/O9fgC+mAdhjFgEw
         CRmBdUnOr+chNVRWuzg8vyPjZLgEK4YXnRRATuhAHfKxxnFu2fW9wVNNqBmxexR32GTr
         tj4g==
X-Forwarded-Encrypted: i=1; AL+hErG07NpfhG+7Z08waxzYAyX8amAqLiB6BskQhrY8fpGYyVcUviFq34OIwXNJtG8UsUIidbXRrXHCU0MGIi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX4JrfFUDvLVBPyLJ53l2lG9zHBe0eLh5QkWLB4JWZP/5TdEXF
	1AcNZV4QodvQ0Nvgqi/rdZPqunA7cMVZ64EU5jghG7Fr+0gBwOAlfTgVjni6lTaPDSc=
X-Gm-Gg: AZFdTZe69x0WwiDYBapYQ4PgaOPm1Sbaz/PkS0BWUZFTEhQdT5VHE674FaHO+KDE04f
	Ou9AbK6vtu7M7NK2c2oG0j37/QtunTxHOa3wGTRyCdK5t/A4PX5jpsnyk0/PMuYsW3KD/q96AdQ
	KwKkhWFY/kbJz5uJ10CwcKPZowOj+XS4d7vmQAcOjGKMUSex1N51bEpuX8eOGJHPBcQjJuLUhQy
	qYSLaSLtqqm4YCPKUQCB4AJk38a6XBKBNPYq4D9Wt8NqE+p0s6o6L6oo3HRGJzJrisVQr6m42UX
	gG/0r/14cA1ikKhJ5B4NZghOLv6QNlqRSZzAJWN1VrwnBmPx3D2iOZ/Bil39qF1JSvLTyEv6KTC
	o8aoeR+K5JiNzqU7vC78xAArRPkMSPwCdmXYnkUsYz/HEiPBArxaCn92pJVDpuH6EcdKP1PCcEE
	NBLEGLS6neTVuYWvEVl4NAH4QWoaPI/MXGbwoNxAO+MCjCK5oSqlDHQqLiTdamfQGBNCuedXQXO
	upqfQElRoZUilsVGxwTDkf3uUjsed2RO6Bu1DzzX/7FOy2DPJ22BTQTXqE6PDKJZdMr1maAUal8
	ew7hrrKZfAksDjdbvOg4t+eUpe4wr9T6EDK/sr5URvmeLUuAkPyAtWETLUHLXYKMRRzjjpP7TP7
	PEe/NH7WMeDk4Rll8NyT6EFvj8REQ9DXNvVfvvQAUXW2r0CAYJBQZyhRY+76fG7R7KVMzpcDPNS
	HQZB58xYJUCnhPVWJtD/tU5aKhK5ILFJ1kYDVJhx1T
X-Received: by 2002:a05:690e:4784:10b0:67c:1b09:b8a3 with SMTP id 956f58d0204a3-6820eb06579mr4343410d50.28.1798495890864;
        Mon, 28 Dec 2026 14:11:30 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:7dd1:a88f:852b:30dc? ([2600:1700:6476:1430:7dd1:a88f:852b:30dc])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681de0b55aasm12600423d50.1.2026.12.28.14.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:11:30 -0800 (PST)
Message-ID: <d7e39868a5fa60b58e48eb06cc35a2caacf3a05a.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfsplus: fix 32-bit integer overflow in statfs()
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Rui Yu <ruiyu2020@icloud.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, Mikael Heino
	 <mikael@tuxera.com>, Anton Altaparmakov <anton@tuxera.com>
Date: Mon, 28 Dec 2026 14:11:28 -0800
In-Reply-To: <20261225215738.3144-1-ruiyu2020@icloud.com>
References: <20261225215738.3144-1-ruiyu2020@icloud.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=mQINBGgaTLYBEADaJc/WqWTeunGetXyyGJ5Za7b23M/ozuDCWCp+yWUa2GqQKH40dxRIR
 zshgOmAue7t9RQJU9lxZ4ZHWbi1Hzz85+0omefEdAKFmxTO6+CYV0g/sapU0wPJws3sC2Pbda9/eJ
 ZcvScAX2n/PlhpTnzJKf3JkHh3nM1ACO3jzSe2/muSQJvqMLG2D71ccekr1RyUh8V+OZdrPtfkDam
 V6GOT6IvyE+d+55fzmo20nJKecvbyvdikWwZvjjCENsG9qOf3TcCJ9DDYwjyYe1To8b+mQM9nHcxp
 jUsUuH074BhISFwt99/htZdSgp4csiGeXr8f9BEotRB6+kjMBHaiJ6B7BIlDmlffyR4f3oR/5hxgy
 dvIxMocqyc03xVyM6tA4ZrshKkwDgZIFEKkx37ec22ZJczNwGywKQW2TGXUTZVbdooiG4tXbRBLxe
 ga/NTZ52ZdEkSxAUGw/l0y0InTtdDIWvfUT+WXtQcEPRBE6HHhoeFehLzWL/o7w5Hog+0hXhNjqte
 fzKpI2fWmYzoIb6ueNmE/8sP9fWXo6Av9m8B5hRvF/hVWfEysr/2LSqN+xjt9NEbg8WNRMLy/Y0MS
 p5fgf9pmGF78waFiBvgZIQNuQnHrM+0BmYOhR0JKoHjt7r5wLyNiKFc8b7xXndyCDYfniO3ljbr0j
 tXWRGxx4to6FwARAQABtCpWaWFjaGVzbGF2IER1YmV5a28gPFNsYXZhLkR1YmV5a29AaWJtLmNvbT
 6JAlQEEwEKAD4WIQRVwwtrZ87KC0La2wQ5XNnC34RAdQUCaBpd7AIbAQUJA8JnAAULCQgHAgYVCgk
 ICwIEFgIDAQIeAQIXgAAKCRA5XNnC34RAdYjFEACiWBEybMt1xjRbEgaZ3UP5i2bSwayDwYDvgWW5
 EbRP7JcqOcZ2vkJwrK3gsqC3FKpjOPh7ecE0I4vrabH1Qobe2N8B2Y396z24mGnkTBbb16Uz3PC93
 nFN1BA0wuOjlr1/oOTy5gBY563vybhnXPfSEUcXRd28jI7z8tRyzXh2tL8ZLdv1u4vQ8E0O7lVJ55
 p9yGxbwgb5vXU4T2irqRKLxRvU80rZIXoEM7zLf5r7RaRxgwjTKdu6rYMUOfoyEQQZTD4Xg9YE/X8
 pZzcbYFs4IlscyK6cXU0pjwr2ssjearOLLDJ7ygvfOiOuCZL+6zHRunLwq2JH/RmwuLVmWWSbgosZ
 D6c5+wu6DxV15y7zZaR3NFPOR5ErpCFUorKzBO1nA4dwOAbNym9OGkhRgLAyxwpea0V0ZlStfp0kf
 VaSZYo7PXd8Bbtyjali0niBjPpEVZdgtVUpBlPr97jBYZ+L5GF3hd6WJFbEYgj+5Af7CUjbX9DHwe
 GQ/tdXWRnJHRzorxzjOS3003ddRnPtQDDN3Z/XzdAZwQAs0RqqXrTeeJrLppFUbAP+HZTyOLVJcAA
 lVQROoq8PbM3ZKIaOygjj6Yw0emJi1D9OsN2UKjoe4W185vamFWX4Ba41jmCPrYJWAWHfAMjjkInI
 Pg7RLGs8FiwxfcpkILP0YbVWHiNAabQmVmlhY2hlc2xhdiBEdWJleWtvIDxzbGF2YUBkdWJleWtvL
 mNvbT6JAlcEEwEKAEECGwEFCQPCZwAFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQRVwwtrZ87KC0
 La2wQ5XNnC34RAdQUCaBpeTwIZAQAKCRA5XNnC34RAdew7D/48vw8dfTLcVjp4j6qUH9rOuXp5A2b
 jCEPeI0oOwRdqkyiGzUfUprHM48owvvye5u1mUZnKp8BWDDsjX4ddmhdloY0+6ecRAG73xlWMFKVK
 4P5XGnHU9A2JOtRhnOWQfPTgFhy69BSYyOeG3e5J+xPyUUBeHajbMVPKnD10NMCx8Ux1D2bv8OWbv
 3DvpUNx9D46UhBmkwIfrQWBkr0OGD2AXFfPqo08c3jcJMOAEc2vBI08Fij9o1gHwP2suFaG0X6jUN
 sy6KPOKg7TVMXtMzxNsKGyFxC1pG7lv+oaEBT6TJSVs/pm71ZrOezQANRzvBeXNUixWienTdAEG8a
 x4uOf3EF5WvYUhDiY8XBJyRv2ZnKJmBxZ3jPStadSuh3Bmo4mNgRVpFXrfb7h8oJC1l1WGdJa9aWi
 xUedku0/nH+nZMTqrtWYkXoLxaMswVM5S4f3pYKd7VlHxtlZiQ95RqQd5uWYcEN6xaSvAO3Cs4Co8
 D6etTHtKPcx1+d0x6BvkBvqNJ5yCiuzPPnKE6E0ss52KKvQt3injPyfe8ffofbW4s2nlEL1s0DoBv
 JslCebuQ6+Orb/Sl6zictIsv3XMq3jGFeZcDg2hXzngOC255+b0Z/To7jINTxYQot8jCOJQOLplxc
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-25 at 22:57 +0100, Rui Yu wrote:
> From: Mikael Heino <mikael@tuxera.com>
>=20
> Very large volumes (20TB) would cause an integer overflow in statfs()
> and display incorrect block counts.
>=20
> Statfs structure's f_blocks, f_bfree and f_bavail are stored as a
> u64,
> but the promotion to 64-bit happens after the shift has been done.
> Fix this issue by promoting the value before shifting.
>=20
> The problem can be reproduced by creating a 20TB volume for HFS+,
> mounting and running statfs() on the mounted volume.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Fixes: c6d5f5fa658f ("hfsplus: lift the 2TB size limit")
> Cc: stable@vger.kernel.org
> Reviewed-by: Anton Altaparmakov <anton@tuxera.com>
> Signed-off-by: Mikael Heino <mikael@tuxera.com>
> [Rui: add Fixes tags. On a 26 TB volume with 8 KiB allocation blocks,
> =C2=A0f_blocks is 2052765680 instead of 6347732976, so df shows a size of
> =C2=A07.7T and a negative "Used". Cause found and fix tested with the hel=
p
> =C2=A0of an AI assistant, Claude Code (claude-opus-5-6).]
> Signed-off-by: Rui Yu <ruiyu2020@icloud.com>
> ---
>=20
> Notes:
> =C2=A0=C2=A0=C2=A0 v2: Resend of Mikael's patch, code unchanged. v1 went =
to Andrew
> Morton and
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 stable@, not to the HFS+ maint=
ainers, and I found no reply to
> it.
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Added Fixes tags, dropped the =
Cc: linux-fsdevel tag, rebased
> on
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hfs.git for-next.
> =C2=A0=C2=A0=C2=A0 v1:
> https://lore.kernel.org/all/20250228094133.4755-1-mikael@tuxera.com/
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 I see this on two 26 TB disks formatted by macOS, on 7=
.4. Only
> the
> =C2=A0=C2=A0=C2=A0 reported numbers are wrong: hfsplus_get_block() alread=
y widens
> the block
> =C2=A0=C2=A0=C2=A0 number before shifting.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 Tested in QEMU on for-next (2c73838e66db) with and wit=
hout the
> patch, on
> =C2=A0=C2=A0=C2=A0 sparse images with 8 KiB allocation blocks. f_blocks, =
in 4 KiB
> units:
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 volume=C2=A0=C2=A0 correct=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 without=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 with
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 8 TB=C2=A0=C2=A0=C2=A0 1953125000=C2=
=A0=C2=A0 1953125000=C2=A0=C2=A0 1953125000
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 20 TB=C2=A0=C2=A0=C2=A0 4882812500=C2=A0=
=C2=A0=C2=A0 587845204=C2=A0=C2=A0 4882812500
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 26 TB=C2=A0=C2=A0=C2=A0 6347732976=C2=A0=
=C2=A0 2052765680=C2=A0=C2=A0 6347732976
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 f_bfree is wrong in the same way when more than 16 TiB=
 is free
> (20 TB
> =C2=A0=C2=A0=C2=A0 image, nearly empty) and correct with the patch. On th=
e 26 TB
> images,
> =C2=A0=C2=A0=C2=A0 also wrote a file starting below and one starting abov=
e the 16
> TiB mark:
> =C2=A0=C2=A0=C2=A0 the data read back identical after a remount, and sat =
at the
> expected
> =C2=A0=C2=A0=C2=A0 offset in the image. No new warnings with W=3D1; check=
patch is
> clean.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 The tests were written and run by the AI assistant (Cl=
aude Code),
> after I
> =C2=A0=C2=A0=C2=A0 asked it why df still showed the wrong size.
>=20
> =C2=A0fs/hfsplus/super.c | 4 ++--
> =C2=A01 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/hfsplus/super.c b/fs/hfsplus/super.c
> index 61d518559..1d34080d7 100644
> --- a/fs/hfsplus/super.c
> +++ b/fs/hfsplus/super.c
> @@ -439,8 +439,8 @@ static int hfsplus_statfs(struct dentry *dentry,
> struct kstatfs *buf)
> =C2=A0
> =C2=A0	buf->f_type =3D HFSPLUS_SUPER_MAGIC;
> =C2=A0	buf->f_bsize =3D sb->s_blocksize;
> -	buf->f_blocks =3D sbi->total_blocks << sbi->fs_shift;
> -	buf->f_bfree =3D sbi->free_blocks << sbi->fs_shift;
> +	buf->f_blocks =3D (u64)sbi->total_blocks << sbi->fs_shift;
> +	buf->f_bfree =3D (u64)sbi->free_blocks << sbi->fs_shift;

Makes sense.

> =C2=A0	buf->f_bavail =3D buf->f_bfree;
> =C2=A0	buf->f_files =3D 0xFFFFFFFF;
> =C2=A0	buf->f_ffree =3D 0xFFFFFFFF - sbi->next_cnid;
>=20
> base-commit: 2c73838e66db9c6fd50f85cda6d1b1fc26b7ae83

I tested the patch in a KASAN/lockdep VM on top of 2c73838e66db.
f_blocks in 4 KiB units, expected values are from the volume header:

  volume    alloc block   expected     without      with
   8 TiB    8 KiB         2147483648   2147483648   2147483648
  20 TiB    8 KiB         5368709120   1073741824   5368709120
  26 TiB    8 KiB         6979321856   2684354560   6979321856
  26 TiB    64 KiB        6979321856   2684354560   6979321856

f_bfree and f_bavail are wrong in the same way without the patch and
match the volume header with it. df shows 4.0T and 10T without the
patch, and 20T and 26T with it.

I also ran xfstests -g quick on HFS+ with the patch:

  650 tests: 160 run, 490 not run (features that HFS+ doesn't support)
  Failed 7 of 650 tests:
    generic/091 generic/193 generic/263 generic/294
    generic/634 generic/740 generic/760

These are the same 7 failures as on 2c73838e66db without the patch, so
there are no new failures. KASAN and lockdep reported nothing during
the run.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
