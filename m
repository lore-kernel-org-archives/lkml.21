Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457763;
	b=CE/QENzVH0bW80eMX9xFONpKzBLOm/i+e4P37mbEafFpLF2lfg+gYyu7Qf0nq0Z1GVYI
	 KzweNxjyEMeTIkp+s+BGcSI1R/deL2Xu9hiXXD00OQhM7vdBM+EjkhCkTP+KWJNmkycE9
	 kFIcdf/zc5SvY0X6PBQgkFHCYE7ThWP1e+MIQ2v77sHnaBjLhAV0LexnvVcnCb7bpeRrT
	 n4I91YvhTAwyGx4qr29lo6lpdsEwAEuB5jA5JvkI/baguVFykMI1WBwKr1HWz4e1T1D7Q
	 2sO+8w4WSml+z0v7JdcMLfRewdeEH0/6W1/Tznxu5VmD/V4fbmTGQUGdHCrReAUjYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457763;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OCY1M9ArWSnWuuMCMnO2Gpi71ubbIDE+J7X7Rtx6kZM=;
	b=0P1VfeVVFw8wKK12/yOAoq/8SNHExTDLyGDtm8g9jnDWSsgw2duNXb3o49iOnn15Y2aA
	 4aybj2WH/CE2LM58QlvRkIwvvDl/jBsuljJmYp6IorWDWU4ZUoXwzDJrCDzItgB20/xMl
	 ATlSkUxESL7IL61YTMahGPcv+Ei210rOLk2Wp+EaEC5GLkv85PbL3EC/P4+b5XCmQ0dZt
	 Ka8DDdvyC9tpApW5eTaaY8dzGRBN8caw21OUCTCXlJqadMhj84RNMo6rs7LspgboT8hWK
	 LdPTVrD7SIQ6twqkqhb+9jUS9ochu3wshMK46XSkP3BDwgUIFg9LBUE+ItvnoLfr09A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WE1cMvcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707C0606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WE1cMvcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CFC11F000DE
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457763;
	bh=OCY1M9ArWSnWuuMCMnO2Gpi71ubbIDE+J7X7Rtx6kZM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WE1cMvcH+Mry37HWynZaRVVgkiuQA9N/9f9gp3h8/0XuBB+ZLpUx+Ktnc0ZHOl9FL
	 Y4SKo4Z4hNzVMN5ApTfGdsAbGXQkXXpkz9qJnK8kT1cBAHZK0pn3qUKWRB1fUnA4eo
	 Q54OcH6FH0llN1UEni9L+BufymC+qkbXLahcxV6MOBTaZczWTF/PQMhRXg5pf/0L//
	 V8LX80nu7fnfPtZYLzx2HnCFZYTiqmMQtwjjfkxAg+D0S64cv4+j3aVBpbmZ1t09D7
	 +Tt2YSvDLoIb4Hqieqeq5/+wClwhF9aNoN1YLQtTEciLnbvMllUeJVobsEXAIJP+S7
	 qQStp58gv8+Bw==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c526cd606f0so669741766b.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:36:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGltk5HRXwYuBcMKm4PctEhrXMhHlbY/bEgseyd6JtxgR2zWvrXBKfGmqiaQlerUWZ3HBSqVG6k68jP0bE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5So0yIKmn0YUUdjKmd19oJAiumJOoX5z/87VE7EM/AfHcqDNF
	IHFgUOuXjOo3J3Rqs7GU1RQsoiHhCLCrTft+ThY7ar/4HQUkgKbClBG1BoBaqj+MlMQ9uRhXoMm
	AdXhhva8AwSAJT9BEyF112U9DbZ+ooUI=
X-Received: by 2002:a17:907:8690:b0:c52:4f39:534d with SMTP id
 a640c23a62f3a-c59ea807cddmr1207972666b.21.1798457761644; Mon, 28 Dec 2026
 03:36:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227102438.177048-1-congnt264@gmail.com> <20261227102438.177048-2-congnt264@gmail.com>
In-Reply-To: <20261227102438.177048-2-congnt264@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 28 Dec 2026 20:35:48 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9YbNwP33_-_7FQE5Zg9BQh40UdZY7ycZ_CBn_4LG5NDg@mail.gmail.com>
X-Gm-Features: Aa3M54pyYdk_mehPeW4LZDE8RZsIvsJ1nuByYmrs-xPqG1FUlK3PWYA5n8iCio0
Message-ID: <CAKYAXd9YbNwP33_-_7FQE5Zg9BQh40UdZY7ycZ_CBn_4LG5NDg@mail.gmail.com>
Subject: Re: [PATCH 2/3] ksmbd: unregister genl family before canceling ipc_timer_work
To: Cong Nguyen <congnt264@gmail.com>
Cc: Steve French <smfrench@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 7:24=E2=80=AFPM Cong Nguyen <congnt264@gmail.com> w=
rote:
>
> ksmbd_ipc_release() cancels ipc_timer_work before calling
> genl_unregister_family(). Because handle_startup_event() schedules
> ipc_timer_work via ipc_server_config_on_startup(), a concurrent
> KSMBD_EVENT_STARTING_UP request that has already passed
> ksmbd_server_configurable() during ksmbd_server_shutdown(), or arrives
> during ksmbd_server_init() error unwind while server_conf.state is still
> SERVER_STATE_STARTING_UP, can re-arm ipc_timer_work after cancellation.
> ipc_timer_heartbeat() can then run after module unload.
>
> Unregister ksmbd_genl_family first so no netlink callbacks can run or
> re-arm ipc_timer_work before cancel_delayed_work_sync() completes.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
This issue has already been fixed by commit 30cd94afaeff in #ksmbd-for-next=
.
Thanks.
