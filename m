Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625255;
	b=YwUk9YZQqrO1kWhDaKbJi2meO1ZFB67A0vwU3fDKzzUpEFbNXceAZKAYfz7pkO0G/ncV
	 hTP0SY/s2iv4smQAqSRY/uPBulULVG4X9Ekp9RgtVxJkAfDtjiAO11wkT0Yf2h8VbrcxF
	 wJfwuKsaBkVx67/lOUI5p7rd1fU2nrlk3U4rBo6o/Ads1rT1wUxrG+wHT++0v8czsWbrw
	 LC5fOAyltYYmFcaiuYPPo5xfZOv8nYVDuksAqlpQZvvbbrd4y30mV8E0vtQ1Pj8ry2Hgm
	 r7lpkYTUmyeTe1rTCswvsE6guSDnLSYY3CFIQ4fVuIdXy8tkb/qPEqW46F2SD++sZcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625255;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u4T1s1ctWdbz7vSX12D1cFjQEW0y6Ch7blwDjY0dTng=;
	b=rN07zxhCz/+o2re5D/2XK5bh9ZoQK3OR1J7E4bfvfF2vpuobZBQEn02qWYDJ7NFuW0Rt
	 eA31CjSpITzUlFLwAk5XEAe47wBb8fpbK0LzCqS9K30Fvpa3rYEyqwKN9iq1qwS+6NwXD
	 AlfDlKuJpH9eQPTJXVu4cjSxmBpMqIDWAp0+7k0t/Ao8HXZ4McEfVlTz7YJBoPjgceVVN
	 hp4yHx5mnY8vMDfijLOAewzgfc67JtM3d/cv5acDDfG7WR3CeokhAwLfmnX8ChI4X76KQ
	 F+pg782izugDhsJkeV7MacLAW5BgwujPK4S+TsOawuok88IZq/8+WJ7/WEv9wN7X6og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFyOf1dG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2AA606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFyOf1dG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3ED1F000D9
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625254;
	bh=u4T1s1ctWdbz7vSX12D1cFjQEW0y6Ch7blwDjY0dTng=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZFyOf1dGmDz9+7oDkrNZJJs22ZvZqweS9FIzn3JgF8WW5VoK70IEClld95a9lQ9fs
	 utKrqEqtZkKAgc6i8my5NGTnpWL6+7asU5A3dhmebdVa5NnNYuw0PiVBkKGkzcJWBk
	 TbmcXd0Xis6ZF3QFXsgJk7LzPiI1mQPXTDsge3AxSfGHyjKy/SDUoZ6TJ/rivsgB9/
	 8sAlqkNKIkFFnKrPWkiaAoHooZ2wy9avfnVS0AyPlcuXr+R9iapcULH4nN9Tf7ODzY
	 STw6MijfO/F2DM9QAsKAtp0/yN7x1imzI06qwfXChxVzmlKDqYRp9yqY7M1ZQWMuEz
	 YoO5mpFzf3z5A==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso2945953a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:07:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHkkRAR2K96JOHYOF/me1nw6fk7AFLP7X98/5iYJZ85RkZsMioFk5WsKWylltKOdxjvZaF14iE6MvGqxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkqpi+Cl0BFXfn8m3YmWIsHPxXbj9WzuW8XV3e4W5FKrc5XHlR
	pXONmuIBr+qJEb9aUfv31ZKExP8Q9tZ7poxLpYdXwuXTZ+VwhTQPiZGbrNZ4Oga/l9ocl5sKExm
	+XXWC4PDJq1G+RTt5oCX7jVOh1t3NeL0=
X-Received: by 2002:a05:6402:4447:b0:6ba:90b8:6584 with SMTP id
 4fb4d7f45d1cf-6d2fff90744mr12180448a12.27.1798625253432; Wed, 30 Dec 2026
 02:07:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229075931.2862473-1-wahidzk0091@gmail.com>
In-Reply-To: <20261229075931.2862473-1-wahidzk0091@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 30 Dec 2026 19:07:18 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_Voor0njOn8U4uj5ufAbqGrfEcGnxenS8JmgQWubEd9w@mail.gmail.com>
X-Gm-Features: Aa3M54p6_3EwnTng0aUZ2ZtJ0V39nWar4T7jdReGFxqrn4IkSyRO_NM5_7I1YNo
Message-ID: <CAKYAXd_Voor0njOn8U4uj5ufAbqGrfEcGnxenS8JmgQWubEd9w@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: don't reuse an attribute instance number that is
 still in use
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 4:59=E2=80=AFPM Wahid Khan <wahidzk0091@gmail.com> =
wrote:
>
> The instance number of a new attribute comes from the 16-bit
> next_attr_instance counter of the mft record, which wraps to zero after
> 65536 attributes have been added to that record. The new attribute can
> then get the number of one that is still there, $STANDARD_INFORMATION for
> instance.
>
> ntfs_external_attr_find() matches an attribute list entry to a record by
> instance number, then fails with -EIO when the type or name differs:
>
>   ntfs_external_attr_find(): Base inode 0x1b contains corrupt attribute,
>   mft 0x1b, type 0x30. Unmount and run chkdsk.
>
> The damage is on disk. After unmount and mount, writing to the file and
> linking it still fail.
>
> One unprivileged task hits this by calling link() and unlink() on a file
> with a few link names, after 150000 to 200000 calls, which takes seconds.
> The counter is stored on disk, so it also adds up over the life of the
> file.
>
> Skip the numbers that are in use in the record. The walk stops at a
> record length that does not fit, as the records after the new one have
> not been checked. Under KASAN, the same calls then run past the point of
> failure without errors.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
Applied it to #ntfs-next.
Thanks!
