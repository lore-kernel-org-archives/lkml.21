Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026367;
	b=2+Pykq9uo/fHOEhSGSxTS6kQKRhUMikSp8oUuEpojxuD24a4UDoHvnp7FlDSk0z95qd5
	 VZsQkSdSVWTHCx6btK69mzRpILuXYL2u3fdHY5rms1BZRWNcwcc1aBanfO1IOdaE1/mRH
	 jTJd8Dv+P8c6oyBuz8UeJ20usjEp4SII62IM8yuI90PnyKrB1KEgI2XlL9vajxzBwTQKo
	 K2x/OLYrBNU5a2Goe6zGUvBBETCMplGLLGqEWO4Obxq1Amy2Cz8C5rN2/47tXlkGZfY8h
	 NM1lp4V7UtjQuoxqH5bEgrQHm2J809dseMFckPJXqw/ve7sa/uVFo8erc3rklfKd4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026367;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hmllk8KBqil14bm4NWJhm8IuZyvsbcLnFDYMqgCYI20=;
	b=sbPq5pXCThJgr3GgvXQhSu6edSC74dhwIcZeL2DeHx6C6IWLIJYHhtUxmpiUGEBJQCAV
	 ZefKsHkpXVqtmjUULaqRi0dcJtWDO1Y0zKBTlk+wbmUKjM00AJaJkx3mNTJraRSRPMyYa
	 fsFs7kM8ylBM7D3dhjsZdFDsoDd47i/rAOwZMK6cYFlbfsmBBemvky27X9Ocl0sVgl4n4
	 BeV0DG74QsYOBs/VA2lRNTTpGaPCHR0YJn5V2ZUW4vl9K78KAXpMZHbewuj+7ptWmxx5b
	 F0Q6hASum0ueo4tMuNVv2JeoAPovvfcQD5biYZtmQinpRYqrWiEHl7Zo+RW6AIc8VSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TujR8L3S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D227D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TujR8L3S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 748121F000DC
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026367;
	bh=hmllk8KBqil14bm4NWJhm8IuZyvsbcLnFDYMqgCYI20=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TujR8L3SOIkyNYHa3N8Tex4y5WVYfm5ycZB+4NTvivKdWV+RcY2weflztGqlAccX7
	 KaHewg4LvoIERrY8BMCh+aytGuOb/EymHtx1+8xw3KbrK72eXLHNxwY++N6qykp9IN
	 XzNkY6fM2ZOoKZW/kicxSyUGx9cEqIAQHfK+7G9I80KX4588qIsk58JayMtpUkn/He
	 G+1kYNwjffHw6OQJ/+b1/h/ytm7ulQNZESpHf442Ik/Hi/UPa1z+a61kFbCMOxqmTU
	 X9E+AO3/fFjp02cU3mw7nqQxL64bNY7gLHOd4HimiFDkUG17dPT/q5XQS58bO4gQBs
	 vVDnoGnee5JlQ==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so1993528a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:46:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGK0TpdkyhZ1iN/zjScd4RDrB75TEQDnQIFbUvxYYVj+RMgD0X52LHR/2zhhs4ULuFodZnd0NXL2ByiBIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIOb9jh44qu1WuKy3L0GubaTVDoqlgVKv8SJjLKED//4GfA6wA
	+6LFXVYfTchHUXf47IR7aTiZZZ6vSzZXQFXOGLMtVBQyiY579U6hi/BZUVCZyLz4BrEUka4GpHt
	h2zBpu1PJJZd2ucnE5sL4Aehg6ro/p4U=
X-Received: by 2002:a05:6402:2753:b0:6d0:af82:8955 with SMTP id
 4fb4d7f45d1cf-6d2ff4f01e8mr3289512a12.21.1798026366129; Wed, 23 Dec 2026
 03:46:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179782946959.3834726.17245384094853828538@otcaix.iscas.ac.cn> <179790806011.1290947.7545973987673546199@otcaix.iscas.ac.cn>
In-Reply-To: <179790806011.1290947.7545973987673546199@otcaix.iscas.ac.cn>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 20:45:53 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_tNsL8ZNT965SCQPf1C4oOSTv=1_EsTUganXE-TQLt2Q@mail.gmail.com>
X-Gm-Features: Aa3M54ojDIrAUG-2ainxrteQRXXoU36AfFUmRU7najywbCGNp7oFB6RmDRnIIPU
Message-ID: <CAKYAXd_tNsL8ZNT965SCQPf1C4oOSTv=1_EsTUganXE-TQLt2Q@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: remove lockless waitqueue_active() check after atomic_dec()
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 11:57=E2=80=AFAM Yang Wang
<wangyang25@otcaix.iscas.ac.cn> wrote:
>
> ksmbd_conn_try_dequeue_request() calls atomic_dec() followed by a
> lockless waitqueue_active() check without an intervening full memory
> barrier. On weakly ordered architectures, the waitqueue load can reorder
> before the decrement and cause missed wakeups.
>
> Remove the unordered early wake_up() check and invoke wake_up_all() from
> both exit paths in ksmbd_conn_try_dequeue_request(), so the waitqueue
> lock orders the decrement against waiters.
>
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on real hardware.
>
> Fixes: 43fb7bce8866 ("ksmbd: fix broken transfers when exceeding max simu=
ltaneous operations")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
This issue has already been fixed by commit 92611129a19a ("ksmbd: add
a barrier between atomic_dec() and waitqueue_active()"), which has
been merged into mainline.

Thanks for the patch.
