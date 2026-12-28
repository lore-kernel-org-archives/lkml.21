Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457801;
	b=0/5IU1JbBNLt2DMj5b6KJwYHnpouuQGgNokqFntk7uTVZfsZxl/YAOY6OYoawCt7uBov
	 vD40vRy/PyW4qz0+cYGbGL1jjJdKDfgTDzbHJo1oLz9poG7c5cmlILxo4VGGF5DpgWyH+
	 z3py+p0MdpLpA/JwSfTDS/Fc9m6OVu0zEy2BIjWTlHePSEC4VAzwScMqBtOSRZNdwfthC
	 7cz9nsjyHnRTP5kRCO0DVZpplJQf7wgOaY08ZeOeKuArmjyxdrur1aqlUzTd9kfdFy0Y1
	 Be9KCpuPcdF9ZE1ANBs7qXphsh2bB6qjQ9Wb6XAfvbbkO3/LKeF+3spTvfBae0UTtrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457801;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X+Y5IQ5EtjCZV14lH+RyQokTRnU5a0ivmja8f5Ksr9c=;
	b=c2uIIGXcwrD9N3QD0V06kd9+3AqUqkz3A9+j2oJMDPeXMoCKqoL9+cKcbMEwp+PzuqOK
	 Nmm/NmFWWPOmvpmIZHNb6Nk/JPlUVEeWp/TtMl2A2fdho4qUa3JrqbujYYweBB+Ws/Xjq
	 reuJoHeudGLZO5p0gbK2JJouw1jsNqObK39edOk4kViPCmPAdirtusHXoudggLyL1plAv
	 eW1aDXGMr2VRfuKBQJqOKAZPnFSyzJ1XLdqk+0M8AaofnohEZ1OfCIelAk+/BN8mir0si
	 1B1OvC8AQoIbdBw2ob/I/1S7eUNEF1vk6aoBR/1C991ckQoV8Ze9E/hS2CWWNtdnpaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnsJOglQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786A5606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnsJOglQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F69C1F000DB
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457801;
	bh=X+Y5IQ5EtjCZV14lH+RyQokTRnU5a0ivmja8f5Ksr9c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gnsJOglQBzUqdXjmuYw+mLL6lPViI5CPXEE4Xz6DV1u5hy6KCYwlP9pVlUiu77d7I
	 2fsEjJcjri3pLFgj6VTnf2jx/hUyr0GEdLcd369lxBP6pQpHFIS/RcaGZJruQ4t39z
	 kM8EtYZUIkHVEzIyLWE13zP4UyxrWokQyJ3ILdHjQ1l/GaByLEjQVCbTnhVh4FTfdS
	 NsJJqhUACDSibVqzpE6UP292eGOMbJ/s9x7LlUeTmwphLfKYpnJvPM7yL3ROCy1SUU
	 b8litu+Zsichfbfu5GO/w6oHFFWTJCaWPAhtw4UTi/dYcO5hLWGjzDXM7xylMghamN
	 DVPKeMnR+i4YQ==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55abbe80d3so753717166b.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:36:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF5qYGdGllgO/yC/k5aam4wUuJOsplWsNsLJothyBkGBVNgK4O/gg67Nlhl6Xv1AE4oMg5QBeWJ8v6xin4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBnVj1vM1118U/IRpxj6bB+FcVs66nqyGAPG6hHNifY/lQvnjJ
	wofJU7u1t6F3ecC4aF8muhrf/ePcWjxM0SguzO+97eVSsS8S8aGI5LP6vtN5DK4F8iNZk79eP/k
	QeOc/JNEfDWTT4vAYLmK8e/32vpYue10=
X-Received: by 2002:a17:907:7ba9:b0:c42:2f4e:522a with SMTP id
 a640c23a62f3a-c59ea81a03amr1185268466b.25.1798457799836; Mon, 28 Dec 2026
 03:36:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227102438.177048-1-congnt264@gmail.com> <20261227102438.177048-3-congnt264@gmail.com>
In-Reply-To: <20261227102438.177048-3-congnt264@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 28 Dec 2026 20:36:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9kQZ-qQYRG5k0DoRZO5M6SVrruwcAqXyUXWQ9d4Ph9cQ@mail.gmail.com>
X-Gm-Features: Aa3M54oFd_Vz_AfNcz1CLN4lekJ2D2avfCZLoUa6BhupEZm_rOjHX3ID1cQQuuo
Message-ID: <CAKYAXd9kQZ-qQYRG5k0DoRZO5M6SVrruwcAqXyUXWQ9d4Ph9cQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] ksmbd: avoid leaking ipc response on duplicate handle
To: Cong Nguyen <congnt264@gmail.com>
Cc: Steve French <smfrench@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 7:24=E2=80=AFPM Cong Nguyen <congnt264@gmail.com> w=
rote:
>
> handle_response() unconditionally resets entry->response to NULL before
> allocating a new response buffer. If a second netlink response with the
> same handle arrives before ipc_msg_send_request() acquires
> ipc_msg_table_lock and removes the entry from ipc_msg_table, the earlier
> kvzalloc() buffer is overwritten without kvfree() and leaked.
>
> entry.response is already initialized to NULL in ipc_msg_send_request().
> Ignore duplicate responses once entry->response is populated.
>
> Verified with kmemleak in QEMU: sending duplicate
> KSMBD_EVENT_LOGIN_RESPONSE messages for the same handle leaks the
> kvzalloc() buffer from handle_response() before the fix and reports
> zero leaks after.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
This issue has already been fixed by commit ca360c9fa254 in #ksmbd-for-next=
.
Thanks.
