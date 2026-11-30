Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042562;
	b=HZVNxXcLYUs5z4tvnm+kprKXg65JaWQnVtRTCndyHAevBsTB27RguOwa9LstmBmsHfk+
	 iS3OyZXvNGIWRRiE9FI5C29AzsxjA07zxsQDkS5oIFIQ19gXpwrMZXLwh8P9gq7Ul+SFE
	 TQOrBxIdTDBxnK59RZhxOLe5QqaB3y8QFq+OI5g2aFRHCwuHXVivUPBfC64BZCTJFaJPx
	 6TNO5EnOajyzyN2TvtMm3l0tC2vLos2clrMLxdQPEsR2u32R3jpcyUyayM+tjhg49klT6
	 aB3FIAq0mNkTOA2f7W5MXHKbu8XhmQmyJOZWfsEenNXcrAw3KjJvBG49/FeCAOuzXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042562;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0nC/jkqGjF1uYIwK0kXRqr2FfL+GIxYjVnH1Ytvw2ok=;
	b=yiGjE1pa1vHSiBW8UCNev442shiXLoer7K+KW1bAmcNkhoBUzfS+q/BKHeiXGYkCI/Qv
	 g0DK2zyQ+cmJxlV5i5hPjI0o4wWCXlv1AMyTVV9eFnh8vKLkmO421oT6kw1xTwMTnNseF
	 Z7XjV8s3oAeL3+iQwrdK0Oc32YyU48vD6+8CPzZGqypfq2eA9cc6fyyu0OKPk7bRjCwCh
	 zxhxaeifoRCjy4BhviP5ZJU8VIG8uKwVlV9ZLJlzssZ3rZpCsQs3fY/Zxis1bvCjaLIal
	 tfUsfmTqr13bUH0g2sq9YkVANlEYB+tIUezJSb5zGYTlDAnZKLjzARK0IaWZYYDAu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJOrTptv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E2C606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJOrTptv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AD071F00897
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042562;
	bh=0nC/jkqGjF1uYIwK0kXRqr2FfL+GIxYjVnH1Ytvw2ok=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KJOrTptvz2dyQWCHv0wBBWv+pz597Am5nMadaKFvYs2jRYuWxO827tKg/WfwsJcI+
	 dnndmtsK5GeS8bHmfLYPKhbaaqEaQu6HUPau8W4iHZeUAKBKk1LQhTAh1UgUHzESii
	 OW89XImdf3aBKi8ki5WfCxbPjFjYxlsx9ZqmQrSFwIfqZTrTMNZwBtYU87nJdCMHe2
	 wh44XxPrg7DeYoGCMAMLsgk6/6IHKBModMgyas0ML7f0NK7BWQrHZRDgwGK0zrxx/N
	 sWUaMXgcQwBa3l/sLbaMObELVrZYpJWEgW1hG/XMhTzToOt/evHC1oX5winA52GxTQ
	 bRC+bHRS14EQA==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c51d016c75dso493332866b.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:42:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE0Yx5ksMjp7+5ScXq+qJR7YWB7nNRemjbxoJh7JWaxaXqIzPJw4aDpJZwrCiXf7j8ic6KqMVwPP6gladg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y660dOtISp6lxYhkdNH8dLcqJEQE41iKhWCNdRN8WZQUO18je
	ELEtch/PNsd0TH8FsZWJ9E6aKmfz8a+4hDIevC4bBNMi05EZKLt4uZZSJBkuTyGuS9jjL+DFCyO
	SNWoEhT17uTbV/SeV4WRHvK5JEhUgp04=
X-Received: by 2002:a17:907:d8b:b0:c51:1d9a:1510 with SMTP id
 a640c23a62f3a-c513a420152mr2932756266b.6.1796042561058; Mon, 30 Nov 2026
 04:42:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796015315.git.icb@fastmail.org>
In-Reply-To: <cover.1796015315.git.icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 30 Nov 2026 21:42:29 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_KiX1usoE5zQoV0PKCoJgEu0SkFVUFMjrtPER_ZbMA9w@mail.gmail.com>
X-Gm-Features: Aa3M54pu3Zp0bUwwJkVjvsW2kM7uIhABR2jU0Cl1e4sAicAciVDPPgBcjE2pm_E
Message-ID: <CAKYAXd_KiX1usoE5zQoV0PKCoJgEu0SkFVUFMjrtPER_ZbMA9w@mail.gmail.com>
Subject: Re: [PATCH 0/4] ksmbd: fix the checks on an open of an existing file
To: Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:14=E2=80=AFPM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> These patches fix four bugs in an open of an existing file.
>
> Patch 1 stops a delete-on-close open from deleting a read-only file on a
> share that does not store DOS attributes. Patch 2 fails an overwrite or
> supersede of a directory, which ksmbd lets succeed. Patch 3 fails an
> overwrite of a hidden or system file that leaves the attribute out,
> which ksmbd lets empty the file. Patch 4 refuses write access to a
> read-only file.
>
> Patch 1 adds the attribute read used by patches 3 and 4. Patch 2 adds
> the disposition check used by patch 3. The patches apply in the order
> shown.
>
> Tests
> =3D=3D=3D=3D=3D
>
> I tested the series on ksmbd-for-next b572ec503ef0, on x86_64 with
> KASAN.
>
> - Each patch builds with W=3D1 and sparse. The series adds no smatch
>   warning.
> - A script sent one request for each changed rule to the base and to
>   the tree at each patch. Each request got the status that its patch
>   describes. The requests that are not meant to change, POSIX opens
>   among them, gave the same results as on the base.
> - smbtorture gives the same results at each patch as on the base.
>   KASAN reported nothing.
>
> This series was developed with LLM assistance.
>
> Ian Bridges (4):
>   ksmbd: check the cached read-only attribute for delete-on-close
>   ksmbd: fail an overwrite or supersede of a directory
>   ksmbd: fail an overwrite that would clear the hidden or system
>     attribute
>   ksmbd: refuse write access to a read-only file at open
Applied it to #ksmbd-for-next.
Thanks!
