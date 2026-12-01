Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796165671;
	b=lSzFAguAitQpDWc5+7AdtCBnF8mdxRy39wD2xoQYJ/M8LzP55e0nNSU6oklGYoqmBfsI
	 Lx1MgZ6HYM1HnLIMf2tsmXJpwzviQv0b9MkLl9P6sbc0PeslwIsZ64HpK8NZOMNe+6BGj
	 ynI4i0anXyl/mzZc5mGYQzZgDeIjm0N1absubINruR9ErfVSJZUhD/y4qrpojkRmsf4NU
	 R1cUYX99FUraET3bJhxeuAa3EcjAqDt9lXvQVV2a7M0NUu4iBxWfcr33fzwJXjqCNmznR
	 KvH3W20mCddpEX1SQSFESc0S4Pbhc/UMnMJ7BYS4LFj+IMbFgGunp2loDePhRsBZm4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
	b=k3+zwKVTwZW4zGzD3idaUvJvRpfm+OQVXocqlZBUkoO2CaiJCp5ui+5un/7MdpGV6JGN
	 IpB8Aa9NkQTvLfgDVCsShCSiMU21RJREOsUSSMMjagioY9kJOJMWPg5bs89VUSz7BQN6s
	 6oTH0FdTrY3ZXchNzjxIsQwAdFdj19b2M9sEzOByWHEs856bq8gCNmApV6p9lkrsLqMLj
	 YBRcpeCFBoAIbuo629r6Actt30GjZS2+NGF3oJjAamQ3o/Xnf72lN2rVtpsb6o5wiHYbL
	 SEajU6ahEowlquFAsgJgRwdSrbrzwFqyP77xyK3VNoweoVKt9EKdOBPg3fYLRXz63WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvCn4cOE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D208606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D208606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvCn4cOE
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so7881336a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:54:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796165670; cv=none;
        d=google.com; s=arc-20260327;
        b=o5Z/sePKKuAFQ2/7I628rzWtUhxGsLeI0oFA9pk9qKIg5kIPUVPqldE4vVxOxVOnbK
         QAj+IlToW5WRGJAIvnWeAdHQgT36eHWL04JZhKN59G9kktzi9/odSbexbMHBy4bqigCc
         LlqcC65o1ois01mLRvCqud691QjIi1pcpNpIgB+IsCPC9hvDM46g9Hauf0xvh+Rb5eXd
         fdHdWcggNyZ5voxn7IBcSKZUX42Auwt0yTqm4afDe8gL86ZM8twTApUqFe/BOxYM1gxw
         ybx6yfQm0QDrtAXP4KfHmFvWUXvFLtZHRD+poVV1jQNOgUMbWPd5eAS3DBtVudFAvm3q
         +DwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
        fh=PF/K3m67N8rsTRBXrIbXw/EoT67h35qJ0x0fU+cIkqA=;
        b=UiBzs+jmNxWMSZzF6H3ZT0JjEm/4Zqpz/aGWxbAATnhb1AVWirJOSKo1+yPpZ1ZuuC
         O+YMeWDIKnX/RsillR5ukCkmNVYLt5ZUHVcfYZz1hVER/aUljYzeHv8OVYiFkY1H6DCP
         Dzfz9s9Xx7yjlBqpw3sdWquVecLcwEPydhC9GAnlcerBNboy32mOPEglCaQ5uI0u32t2
         mmKKf+6NoHoUDvst9ERvtypPi4FUIK0zGudHvB7lq+0wJfDhDSF68Q7oHc5IS0Aa/Aih
         Jo9GLTESu1P89QdvyE5h80+veQHUkT/g0cVbm895lRgExRpYnfp5ujEeOLzbE58bZz5P
         iPoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165670; x=1796770470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
        b=BvCn4cOEU2PdljOY4NcMI4Z/PNSJeG+AGV7d2PYyEt6YLtwg0j/j1eywhNkO7Nmgeu
         /EtysVxiqpK1kZ7Wup3OL8t3yxr084vZ4iwnPzXuLdGUoDIza8cmn1mWUYwNpU5pNqSj
         zt81xqHIUSzgqpLdIP1Fu5/B1eU8EB0dQWO8AsH3Pwm/j1+Cao2hT7x7zdbn8pgM3ALV
         WXux8tnv9wt/c0j6kyMZ7Bu35KczbNtVsjJBLEZBGSAyVRhiiRQmSiTyz2pQ6uhlHRPB
         IevRVy2874ykVi58FpDZrB/6ErZnAJkJM4QqWo5Nx//g+RJtrjUyOa8Gx8AySNhAIcoG
         Mj/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165670; x=1796770470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hWa2uhi2EYk8tNcOhxHKZbhpIqyIrQ+yp4i3lrhOXs=;
        b=AUbNUczazkxB517hFJgRsLxnzZHWGFDR59i5d/yMrB+tZBtVFEyEiBITNWcTy7TRMH
         pXGR8/2cGvoTyInKV/UJIYYRnRC1JKX/ojSvGRHPNaVkuJ72ngXrToK8hjzXxK9TIhYx
         iSGeNtgoQvVCCIXzIwe1xCbJLlBGr8I1FLoNVUJ4KClOyfp3poaLakuVptBLRe+fojdM
         9KSzojZ0Hx858imHhN0iwbl3jcKNQEsXr1TvsSOl8QsgsIdtGN7gCoaL+uRMpBuu9org
         W7SQz+DpXTh2alIEq9hwCB6UOKhOe5jRrwSJQKwsDx9lh4NzPEvWQUsjVwdUqtTZ+o/w
         Zv3Q==
X-Forwarded-Encrypted: i=1; AL+hErFxQXksNmj8o6G+bh1SW+KD76PN8OhpYoCbxovXjBsldf8vw1aPCs8Tao6+jfGne19P6jpaDW0gQK8g8a4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KqPl/jLFBqNi00BH6bXWKiziEHy3j+jcSMrjVeV2Df1r0x7Qh
	PIaTV3RG3dYOPZaYujAaCspgzsBYmD4oNyS4mxwba2g0BnhA9KIR/IpKfzNZ+gee/rWdWk2GJOq
	wJj89nEikjRLH3EqhbrvL+ZnCzK5WKak=
X-Gm-Gg: AZFdTZfuQJB2s5jmWBOpV229fS/Kw4luFKBieEHk703Q7m+DvjunJJM3rN25sFNCU8+
	sy3zK9NmPIi/NxceU4orgI0sSiqWjalqDpvmIcRTmOJsfVpJqwcTMf96zCdbJBbrLOkFG666NRV
	kpE1ZQKG0i0r0vMvSmQr4DWd2j5aeSYqLBMZgnAlMnNF59c4J099m3nnYbdugH03hWc2LYZvski
	hy5yeu/SfTDH1+UWp+M7c2hV7TDh7iv1n7lBVTanrEczINCxD0l0Gr7hf/RrTdFQ9e6MZ/bYlnd
	QcLWda6oObzcUt04g/KrmAAXwRv1c6MxihSZzCXNiqGE2MumwFXu9GJSFyjHTjshFuK83kGU7A4
	uI/VdcQgGxRQeQxItbn744Z5AzkxzA74NvJUgG5RKe2sG6ZH0KhoSNAa6eKYvo05K9bpN2Nz7o0
	WK8Jzi/3Qbuwt0r6cA/mjJriHcin54IVAikBDac5NFkrqHzBFt0OJePvxJ
X-Received: by 2002:a05:6a21:39b:b0:3dd:a195:fa25 with SMTP id
 adf61e73a8af0-4014ca44b53mr35590662637.74.1796165670629; Tue, 01 Dec 2026
 14:54:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179606760834.392646.8338794156534192538@gmail.com>
In-Reply-To: <179606760834.392646.8338794156534192538@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 1 Dec 2026 17:54:19 -0500
X-Gm-Features: Aa3M54pwlLsF4SuCVKnA6aMVCewoCSCBCddnK83tosBftn9Y9Csa641d5BaGJDU
Message-ID: <CADvbK_fZu4_q0bTWVp+qYGWO0F4+gFsOnvfp4dzoFnG3o_2=iQ@mail.gmail.com>
Subject: Re: [PATCH net v5] sctp: fail the association when the INIT-ACK
 cannot be processed
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Jun Yang <junvyyang@tencent.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:45=E2=80=AFPM Kyuwon Cho <kyuwoncho18@gmail.com> =
wrote:
>
> sctp_sf_do_5_1C_ack() queues SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKEY.
> If either fails, sctp_cmd_interpreter() stops there, but the association
> stays: with the peer marked AUTH capable and asoc->shkey still NULL, a
> chunk that the peer wants authenticated, such as the ABORT built by
> close() with SO_LINGER {1, 0}, takes a reference on the NULL key:
>
>   BUG: KASAN: null-ptr-deref in sctp_auth_shkey_hold (net/sctp/auth.c:113=
)
>   Write of size 4 at addr 0000000000000018
>   Call Trace:
>    sctp_auth_shkey_hold (net/sctp/auth.c:113)
>    sctp_control_set_owner_w (net/sctp/sm_make_chunk.c:112)
>    sctp_make_abort_user (net/sctp/sm_make_chunk.c:1016)
>    sctp_close (net/sctp/socket.c:1564)
>
> Process the INIT-ACK and set up the association key directly in
> sctp_sf_do_5_1C_ack(), and abort the association with
> sctp_stop_t1_and_abort() if either step fails, as is done when the
> INIT-ACK fails verification. This also aborts when sctp_process_init()
> rejects a peer that is ASCONF capable but not AUTH capable, which used
> to drop the INIT-ACK and leave T1-init to expire. SCTP_CMD_PEER_INIT
> and SCTP_CMD_ASSOC_SHKEY have no other users, so remove them.
>
> Fixes: 1b1e0bc99474 ("sctp: add refcnt support for sh_key")
> Suggested-by: Xin Long <lucien.xin@gmail.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Acked-by: Xin Long <lucien.xin@gmail.com>
