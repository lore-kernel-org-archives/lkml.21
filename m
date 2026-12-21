Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897570;
	b=2gYtNWRmGx/ZNx0sWCA4MpZtA2yjOVSgYhut+KFk49QAsRWvn88Xf1TRScVbJkVNlF0i
	 9ZCsyMPTFTuG7CtcUb2GoSlnTtj69oxvaR+EvconSQuqhTXWsNzoDhC9nq4TRlVRYkZxJ
	 BzLi9dOo1sAAHUt+OPtr3jpDy0jkueu1nmjptNJEs3A/NxfwxV6/L27w0oT1KN6RxRpRX
	 I+JhlJKqz5k7wOIhA4dC6i0+9ewxzFNGNUJ1F4XCXaHtQJvjUNtG8pZQFJ5m8InyDMEp1
	 9mJ8a7VxUlr5DT2keWCDPpNN3Ux6jKigP2DLsH8Mgy/H3tsLaNjm4HFo4iDpeAO6Xag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897570;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nrhm+H+n5Yfop+HiKcOo9t35uyIo6m2NSVnXxJzV6ts=;
	b=GGxFHiihsHLM6ti+QWT3UET8VBMb+QaMjwyCVbxxQedetH3QLf9/Xjbm6+XHeC3Z/MZn
	 mH6qh4BwJ7AcwzPhtIoY1RXCG+PcS5Eb7sIYbyYxDFbGNW7nqBIgpaofMX3IMH+jnqbw8
	 Te9uylvjSrO+yDvbdF6+gzjodqIS0D4SQDzo2qT9TxWic7fY73rLEJM4GvFGymBJQNdLu
	 xTlkkAg+AzrOv3WHDDMkzG0tAp+vqAbe0mk76FfACVBSltRl9wawqoZyvfTGaB9ga96Vr
	 mA78jak9kcvCAzAhHLXK4z9IQyp4nevhyDzjxto0QlSvdrLjCdBcl8a0OpODpIxwInQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQrpLcO1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3914B606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQrpLcO1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2B6D1F000DB
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897569;
	bh=Nrhm+H+n5Yfop+HiKcOo9t35uyIo6m2NSVnXxJzV6ts=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TQrpLcO1gSxXK8abVb3qtoVqhZFipxud9ZDIUVGtJXpfYbAwOgqJObsCB9ZZeDjAZ
	 OIXxH4OQ6C0UVtoDdXIRT9348fsV6Vn91DJ1mHURoBXNNavT8by4TGnNk5UG0Pmf+B
	 llRPepiAQDU+dWCgMTB05khvZKb4JgqolfJbD2wOcrFf00itHYw1/r4TrXyehdY8D/
	 KeuPbCa82ZxLVzwb42KPFbOQK92CSbdRxIf4zud6JtzpUAP3/AtE79/zDjZgbYVjkB
	 rhbwcBtdejvWEbbeOCbmovy/zFP0GV7TTpn725runfmZwIKahX1ZvHgqM+YZNC0XJ9
	 O5QnrQ5cyURWg==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4d28f75d62so44537666b.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:59:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHzBqiyLMfydcUJLorEOPJ8VEUnS8C2btdCCLp8iXdtlH7Ae91Vw1C7gZQqWvvbpQmWvt36x+YcHzt3zH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8DRvaL51a0hVa+v3+86LTP+LdjlxI4//r3PlV/pdWo8XDFkEx
	fnh/L/dwp9Y8vDAWy0I79owaQFlQhI7mw2hj7jD+cTOGPsISxc6vz6k3uZPz3qfrNy/j7BGYyu6
	1UVMAjQ0qx2ClDr+X3TjbX32e5AToyL4=
X-Received: by 2002:a17:906:7954:b0:c59:aa6e:e4d1 with SMTP id
 a640c23a62f3a-c59ea81d294mr5678766b.36.1797897568475; Mon, 21 Dec 2026
 15:59:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221220001.46608-1-evanfengff@gmail.com>
In-Reply-To: <20261221220001.46608-1-evanfengff@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 22 Dec 2026 08:59:16 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9mZXtTipSTNYmjqh9f8hTqUko0MPdxaGZ8JEHOKZm5gQ@mail.gmail.com>
X-Gm-Features: Aa3M54oM5uYrEXe90wr42KiESe4v2ETqVHc8xlKjf4To7rYdWdCqCKHCQwDwWHc
Message-ID: <CAKYAXd9mZXtTipSTNYmjqh9f8hTqUko0MPdxaGZ8JEHOKZm5gQ@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: check the new name of a hard link against windows_names
To: Yifan Feng <evanfengff@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 7:00=E2=80=AFAM Yifan Feng <evanfengff@gmail.com> w=
rote:
>
> With the mount option windows_names, creating or renaming a file with a
> name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
> call ntfs_check_bad_windows_name(), so a hard link can still get such a
> name.  ntfs_unlink() does call it, so the name cannot be removed again
> on that mount:
>
>   # mount -t ntfs -o windows_names /dev/vda /mnt
>   # touch /mnt/PRN
>   touch: cannot touch '/mnt/PRN': Invalid argument
>   # touch /mnt/good
>   # ln /mnt/good /mnt/PRN
>   # ls /mnt
>   PRN
>   good
>   # rm /mnt/PRN
>   rm: cannot remove '/mnt/PRN': Invalid argument
>
> Check the new name in ntfs_link() as well.
>
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Tested-by: Baolin Liu <liubaolin@kylinos.cn>
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Applied it to #ntfs-next.
Thanks!
