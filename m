Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135704;
	b=I816YNLtptX3a+N/Po0JWLQVc/SKFyeZG2vZrorHBnpF+7IRZyhzWsDEwYTWSu/9p5QG
	 oWHdFIBX3pFpIpD1MIi53Jm7pDzYPgbIdaOj6/xZxgWrzcsWNU6vjkG08XSK1lxd1son0
	 xTDykik9qqPEhQI12GXr16EtH/FF4Xe5BCVv3T9vofJucp84i+bjolG4nSpqFrAywO7v5
	 03Qls8x90E0V/yJVAQM4rPoTQS5oHHT59+8yk/GhvUP/SbCZiFdOTXKjxar7pDBcaiHLL
	 mktMsnqbVBADzm5vZSd2DDpI5ojPuQLrjiGvy0i2+b2RvHzVAVTFA+hM/pFTKXeXrhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135704;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9fy1LKTLSSDpKkpTnChAeAhgPVD0aNxv4QZSiIxBmkc=;
	b=t8j+AaKYvRfxLWij+zy8vIYE8zrT6hvy6kMtF9K8y3cePAHl/sl+mP6A1U/enAL59w+D
	 xbVmSEYcxHjXb31vx40zQwSz9T3ikQLrX2peYnBmFRNofFuW5Vsk4zXlGed1IE5RAfz2x
	 yArxU/HBgwUlWsAk+/MmQDb3QsvQZPXCAvQ8FV2jVixNydVYk7QTrN8LEcmVaHDWuMGJl
	 fYgwp7UiEOJwdh90yS38bVwfqWn9iaQ3IJ8AJlc84FRgNT/aeXPdwMPDCN5JaWIZab+u+
	 Bd52NKjOXBA9chiXly0dX2nB8yk5jCWtlyS6hO74GmuP9e7xN6T2GN6EgDgoiTVB87Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYDzVTov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46A4606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYDzVTov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0EC51F0089A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135704;
	bh=9fy1LKTLSSDpKkpTnChAeAhgPVD0aNxv4QZSiIxBmkc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hYDzVTov9fJWVKc1Cz9Nxzk0+ABItk7vOjmmuBw7jj5alCJOlqE6AIVTnMwmhIMOQ
	 UDhY+diPHvdnKEj0vlEg8SaSiG0c6fefyZFYJktBtflKNsoW3mtSukx8+5aZeyQYFc
	 qHUNQltSutc/F/L5rYz7Bcrpbr3M/GHDjr/+eJYB+L9YjgQM20CxxPrhlQfMPEgejd
	 qdZPnWlmrSSQZsCwIk/kcDfCG7WbEIgro+DgpwfvVLBWM7RBXI9i+c+sbLO6hdDEGm
	 bNmB6rRobK6s7Z/Irsl0hRs0Xs6bpu4QzItOa9upeflYb0Ta0DZiBz+rsQ215DVm8U
	 dfTv5+2VKp70g==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5188e17487so944997466b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:35:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF8d454tXbLaCuU4gk7xtcLlbx2G4c5XujfBttvsUUDBPMpWgAMoHDNCWkkENL56p7wIJxRyLlDd59lR+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QvrQ/QKqdXCAFojDhkSGTXq7szfichiwSbsE5604FMESyZzlB
	T/C+OsXXY3jNJU7eK3kxXUJRwFXyVtHhizN4bvrok1LVJEgSMT5L3zUs5o+xgWyXGJMrA/7j5c3
	dSGDLqpA2lFJHtMZ3kyeyhn++I2oJga4=
X-Received: by 2002:a17:906:a099:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c513a99a637mr2380726166b.9.1796135703242; Tue, 01 Dec 2026
 06:35:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201041029.2181504-1-icb@fastmail.org>
In-Reply-To: <20261201041029.2181504-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 1 Dec 2026 23:34:50 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-Hw_kA9mQ4iYcwvqxEXofS02gkwkDVeOtBHJSV8Vh+_w@mail.gmail.com>
X-Gm-Features: Aa3M54reRB9lh78BTjLIJXWyqoGqkyVzuK7bZsDW36VO5ilYkKyw07dFgQeJGPQ
Message-ID: <CAKYAXd-Hw_kA9mQ4iYcwvqxEXofS02gkwkDVeOtBHJSV8Vh+_w@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: delete only the stream whose handle has delete-on-close
To: Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	gael.blivet@gmail.com, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:10=E2=80=AFPM Ian Bridges <icb@fastmail.org> wrote=
:
>
> A delete-on-close open of a named stream sets a flag on the inode
> instead of on the handle. The next stream handle of the file to close
> takes the flag and deletes its own stream. So when another stream
> handle of the file closes first, that other stream is deleted, and the
> stream that was opened with delete-on-close is kept.
>
> The stream is removed with the credentials of the closing handle. A
> user who cannot write the file can open one stream with delete-on-close
> and make another user's handle delete a different stream on close.
>
> Record delete-on-close on the stream handle, as
> FileDispositionInformation on a stream handle already does. Deleting a
> stream never removes the file, so delete-on-close of a stream no longer
> makes a new delete-on-close open close the disconnected durable handles
> of the file.
>
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
With this patch, closing a handle opened with FILE_DELETE_ON_CLOSE
removes the stream xattr even if another handle to the same stream is
still open. The stream should be deleted only when the last handle to
that stream is closed.
Thanks.
