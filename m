Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892563;
	b=eMrZW0QKqG/GtUIc9Cwm9EHMOZkjO4+ZD5FcWR9trSvACOrW4mn+hSNp2u+6eMzA5jp3
	 y71QCMKSjPfqlii1OousWvtr8nr2z0x/Z7+JKjHJwYnm+FM1KA0w6adZQqVyFw27co4hX
	 bVdy7n519auXFp1WThXQ6AEh5i0UhGveBg0AieitIQEWhD0BEW4lh5cfEAnEM2mJzejWD
	 fGUC8bCmw9Gge8Y+4LPZrblWYMZK02ieXJTyhl6aEpfLGgGBXluKyvS/3i4GySlF8UQq1
	 h6OgylffOZ8zx7itF7Wbkz0XhgmQ620ijJcgdLY0EA5XucGMh2q3pQi88ZnkvrvbgfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892563;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7tjIzp5Tg5CmL3clIqYk2FltG0a5LSriuwcAc4PZ47k=;
	b=KOO41zGNAoJi3a8qxJye70zygWoOYkQxYRXuY4Rz8MQpA52CA1eeOcGci3VCKAHOg5uB
	 I9556ofr0oZ7j15tG2uvRcYS8/ZDWUiUeK2RGnh4yi6aHeXN3000LzJWOx4s3BSaIC/RI
	 s+gMzH6HAvq+JTp7xfBYQJDiO/BcAmCw0Ws93iG5DX/fXUJ8lowmgVZsN1WdN1qKBoM2I
	 An93d5QIaqWd3+bHVD271ows5J8w+dLKv2kTbPHR0f+KpPf1LlEtium8jc5euQ9dcjT8h
	 O+hAtBj21jngbRDrGXa5JBGnVDcWpfA4ZO5ipK+rZaNRiZv3in57FUZGx0kIjC8MrmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFP3OTzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487E8606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFP3OTzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D82A1F000DE
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892562;
	bh=7tjIzp5Tg5CmL3clIqYk2FltG0a5LSriuwcAc4PZ47k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OFP3OTzw56hxorLoHshGAGCRaoVGJcgQ8uX9hw6Kyx8rl1cf7rRzO8zwkbqxil4pK
	 rIovT9cd7Nu8CwpknB25kgcoGeQ/yBuPp5p0FuCvGOEnZVc4pOei6QXLPyibOM2Z7B
	 gVGjM+GJ9AVvokX6rPzxprUaWGvYHwkKZBiEqa8Yfqn60h07WZ9jrXZT0pp7eXQMWy
	 z1Wm/53fjsG6cl8+FKIJJA6wlc+TRS04jl+PybZOyBeher4EMEKIENA/jwlj97DOCP
	 zYki05hqoInJI/UfcRthrAhwpnMAdlKj3/1s2MVQPGLeTiJzX7lHb7aVsmPLuGfjV+
	 9IqRBl+gJ1WEA==
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so191924a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:36:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE1hXhlP+G9T3ATM5XE5W5hx/yy6l+5khwXFuFLaZy26cfHK4IC30HjxfETgUEOedbWUiEbpuxaUILPinQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUwOpHA6jb8HIVtuAmtxeezh8AOb+FSMmi3HFc7YfKc39TJE7s
	CMM+XLtUl1PHRYMw+kKxMCAIUf2hcjWR5wCZpIlvVwf3864a7dE12k5dBktwhpQsZMbsDptbeK6
	dpzDVKVDD6eKnZyShgykuP7KJeRGox4c=
X-Received: by 2002:a05:6402:2343:b0:6d2:99f8:987b with SMTP id
 4fb4d7f45d1cf-6d2ff8cab53mr29936a12.26.1797892561291; Mon, 21 Dec 2026
 14:36:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179786425054.243262.1650776070432167337@whu.edu.cn>
In-Reply-To: <179786425054.243262.1650776070432167337@whu.edu.cn>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 22 Dec 2026 07:35:49 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8RwfFto3Us+9QN2CPMrbHZEC0CVKban2QX4AQfhauJcw@mail.gmail.com>
X-Gm-Features: Aa3M54oLo1msdZjN1MBRMDl14zCCI7ad7swuO4OVM6Q8QO52-PiLpVioQo60LDo
Message-ID: <CAKYAXd8RwfFto3Us+9QN2CPMrbHZEC0CVKban2QX4AQfhauJcw@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: avoid cancelling ipc_timer_work synchronously
 under startup_lock
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:44=E2=80=AFPM Keqin Zhang <2024302183046@whu.edu=
.cn> wrote:
>
> ksmbd_ipc_soft_reset() acquires startup_lock and calls
> cancel_delayed_work_sync(&ipc_timer_work) while still holding it.
> Meanwhile, ipc_timer_heartbeat() -> __ipc_heartbeat() acquires
> startup_lock when heartbeat checks fail.  If ipc_timer_heartbeat() is
> running and waiting on startup_lock when ksmbd_ipc_soft_reset() enters
> cancel_delayed_work_sync(&ipc_timer_work), both deadlock.
>
> Ensure server_conf.state is moved to SERVER_STATE_RESETTING (if still
> configurable) and reset ksmbd_tools_pid under startup_lock, then release
> startup_lock before calling cancel_delayed_work_sync(&ipc_timer_work).
> Keeping SERVER_STATE_RESETTING prevents handle_startup_event() from
> re-arming ipc_timer_work until server_ctrl_handle_reset() completes.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
This issue has already been fixed in ksmbd-for-next by commit
bacdcd4d4664 ("ksmbd: fix deadlock between startup_lock and
ipc_timer_work").
Thanks for the patch.
