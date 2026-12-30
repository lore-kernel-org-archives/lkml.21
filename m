Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625025;
	b=Q9zftaD3HQTTG303v0i7698cuzm9j22fxCYxwFTOfhg7LgwgJLC/1kLJnlJJ74NP5OHx
	 m5wvR468qAUKA/DXOMJVgY327lMwWmXSHVwIHn1Z4ua/drUwXZc+dZWh6mDYDtEoajcKW
	 YxK7LnpuGZaw0k2XmAWPO2BLqDAAOKPtRtHM9V8ExTfxKKUlsp/+hXnJW8WAwZrC/SLnD
	 dCJCG7hO/7MDHuu9WatVzApipD0hFNbWZnrMC1KBmHauFER5rV82x8yQCqH2WZfydupAE
	 Wgn4a71i8/M6ntjvfPyNU9XbAtRSLgVUYqwva8fv/q9cVW9OEGRh//FOK9OCesAPimQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625025;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y0Nls83JRfydpc8HFG8vbgb5ASfjzThpOfPHAfkLFyE=;
	b=iaoicRHsPc3FdDcG07suggQwjsHxzTbswmKuPtiIPY0ZxuGfZWdvTCYOeNusTVGMCs62
	 PP/6Ha7zZ+ndHFA6l7eToZirFZRdAApjR1BOesBj/vt3NJ/EMRdO7FntI7XziTXzCfd4S
	 fq1rB48a0d2M7Ij62XxsPRprol+444v1Lu0V+mI6TqNv23Z0d7RZExEqF0TrJI/2WeTLD
	 bWOWBGEL9T0HQQ9buxC+UiwU/K0Mm1D922iQGS8ER7YCj969UfLIKdwUJ0eMrTAKaOLYF
	 yu5mlI1c1q3sYop9Sw31Gen0oW5uG6jl559Qs8Ie2GU45yvArFdCb+nm374VF0Pch6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFDRo4dw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDA4606A692
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFDRo4dw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4181F008B5
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625025;
	bh=Y0Nls83JRfydpc8HFG8vbgb5ASfjzThpOfPHAfkLFyE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IFDRo4dwl0QO45+yWSOLj9odi2fWb5LcNEkSkd54Ti5cGR7q3XbpCKh74r1pvqneI
	 uI0cUTWD916w/Jhj1cYUHa8j5vu1CNhp7kjWkuWtm3d2hzQVwn54znYqGv9EOIGHXB
	 zkyFTr4pxxYsf2zfSqlg7DvRKsrfVWHEgUD2qcb4P4mc5aD/elMS+XpOWCEZPRnYM5
	 LFYxk/oCQos1K6MR2t/NHbMzWPydO4TKvDu+owrkJtRMBD/eAC+i16orPSILu/DL4Y
	 GR33F6H0Ezjq7Rrh7QKojBewnayr5s9z97vJXeSbLd2ObAX1gHqFkRj2ObFxO5y4bB
	 QS0GDmMzWVgog==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so10113367a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:03:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHdjXNiT8BeNYxWWIgjcIKXSI+MPBT4NeZxeCiVsK9Vtkn0ROappK3o0WhRXfEiOrs5ptLvpjswEcBptaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpMxDTZScMl+HZp+RQdb0DP3SXj6xV27mNiwOdsd+KOZy0HWCU
	fsMbm37fnxONl3brYiU7vf1cXGFlADRisRh3jEwV1RmFMiA+oMF/Y/h3QL6/p1/tusXjq8Yu0rm
	P44VnKpCX5t4hQ61KQ293P/hrRVxEB1c=
X-Received: by 2002:a05:6402:c4c1:10b0:6ce:6a8c:ff5b with SMTP id
 4fb4d7f45d1cf-6d2ff8cbbacmr8767853a12.12.1798625023626; Wed, 30 Dec 2026
 02:03:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226-ksmbd-conn-state-rsp-v11-1-bb2f61fc3d60@aclaesson.com>
In-Reply-To: <20261226-ksmbd-conn-state-rsp-v11-1-bb2f61fc3d60@aclaesson.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 30 Dec 2026 19:03:29 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9k0tL-1hbzG9yDZKm6g1HpKbDSnaPdSmew6PwGFFYJ9g@mail.gmail.com>
X-Gm-Features: Aa3M54q89ukYKuNfZsRVlQuKgTNqOdxweFm_NeVrKXtonxwnWXIMf6-w_5Tm9Zk
Message-ID: <CAKYAXd9k0tL-1hbzG9yDZKm6g1HpKbDSnaPdSmew6PwGFFYJ9g@mail.gmail.com>
Subject: Re: [PATCH v11] ksmbd: build a response when the connection state
 stops a request
To: andreas@aclaesson.com
Cc: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Tom Talpey <tom@talpey.com>, Sergey Senozhatsky <senozhatsky@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 3:10=E2=80=AFPM Andreas Claesson via B4 Relay
<devnull+andreas.aclaesson.com@kernel.org> wrote:
>
> From: Andreas Claesson <andreas@aclaesson.com>
>
> __process_request() does not run a request when the connection is
> exiting or needs to reconnect. check_conn_state() then writes
> STATUS_CONNECTION_DISCONNECTED at the start of the response buffer,
> through a struct smb_hdr, which is the SMB1 header, and
> __process_request() returns SERVER_HANDLER_CONTINUE, so
> __handle_ksmbd_work() goes on to set the credits and to decide whether
> to sign the response.
>
> Since commit e2b76ab8b5c9 ("ksmbd: add support for read compound") a
> response is only sent if it is pinned with ksmbd_iov_pin_rsp(), and
> check_conn_state() does not pin one.
>
> For a single request nothing is sent. On a session that does not
> require signing nothing is signed either, because the command value
> that is passed to is_sign_req() has not been read yet and is still
> zero, which smb2_is_sign_req() takes for a NEGOTIATE.
>
> For a later command of a compound, that value is still the one of the
> previous command, so a signed compound is signed. The status is not in
> the response of that command either: with the SMB1 layout it overwrites
> part of StructureSize, CreditCharge and the low byte of Status in the
> header of the first response. The signing code then does not find the
> response it is asked to sign:
>
>   WARNING: fs/smb/server/smb2pdu.c:13151 at smb2_get_sign_rsp_iov+0x13d/0=
x260
>   Workqueue: ksmbd-io handle_ksmbd_work
>   Call Trace:
>    smb3_set_sign_rsp+0x2ba/0x510
>    handle_ksmbd_work+0x10a2/0x27a0
>
> A client with a session can trigger this. One connection sends a signed
> compound of a LOCK that blocks and a NEGOTIATE. A second connection
> then sends a SESSION_SETUP with the PreviousSessionId of that session.
> destroy_previous_session() marks the first connection as
> KSMBD_SESS_NEED_RECONNECT and wakes the blocked LOCK, and the NEGOTIATE
> that follows it is stopped by check_conn_state(). A second NEGOTIATE on
> the connection of the compound, which sets it exiting, has the same
> effect on the command after the blocked LOCK.
>
> Build the response with the set_rsp_status() operation, which writes
> the status into the response of the current command and pins an error
> response, and return SERVER_HANDLER_ABORT, as the other early error
> paths of __process_request() do. This skips the credit and signing
> steps of __handle_ksmbd_work(), which must not run for a request whose
> MessageId, CreditCharge and signature have not been checked.
>
> If the request is signed or encrypted, validate it, and check the
> signature of a signed one, against its session, which must be valid and
> the one named in the request. Validation uses the MessageId, so such a
> request is charged and granted credits like any other, and its response
> is signed, or encrypted with the key of the session.
>
> Any other request is not validated or charged, and its response is not
> signed. It carries the credits that the earlier commands of a compound
> were granted.
>
> A single request that is signed or encrypted, or whose session requires
> signing or encryption, gets no response if it could not be verified.
> That includes a signed or encrypted SESSION_SETUP, which has no session
> at this point. If such a request was validated, its charge is taken off
> the total, so that the total stays in step with the sequence window. A
> later command of a compound is still answered: the previous response
> already points to it.
>
> If the server requires encryption and the connection negotiated it, a
> request on a session that was not itself encrypted gets no response,
> not even as a later command of a compound, because the response would
> go out in plaintext.
>
> A single CANCEL gets no response, as in smb2_cancel().
>
> Move the handling of the last response of a compound out of
> is_chained_smb2_message() into smb2_end_compound_rsp(), so that it can
> be used here before signing.
>
> Fixes: e2b76ab8b5c9 ("ksmbd: add support for read compound")
> Signed-off-by: Andreas Claesson <andreas@aclaesson.com>
Applied it to #ksmbd-for-next.
Thanks!
