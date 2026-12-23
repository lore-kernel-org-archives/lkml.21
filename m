Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798058169;
	b=V96TwI8oilaE+ORMMY4oZCBgnxeBx1+9fDpV1WSZQrbu93eHWCIkCBMMFR8a51ZyDpNa
	 uMGSfJwzahiBj0DNXGrgeiLRBKLYXB4jdMdiodn9ERC9RCyRhCHVCN2q20Urb3NoXrz1F
	 9H9pHH+7O7A0IGlJTiErFTtFSfu76SW5dAdWi6Y2Fgh5589snJZ1T8qOzMtEs8j4OqgSk
	 H0uw92ACrtzBOVwjL+/I6zdlV+mkpsL2sSCdHSII8RyjFYsMotkUET57dNMTOlIHbcrRj
	 j0r553iAdK7O4nJ0naCYELiU8MvTKZ2gejRm9EVJnQyle7Df1u9OVsCk5OwY7LkayaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
	b=BEkpos3y76M378OrGsD43ym3ZEZkSBdb5fyzhEggaO1yw28puGgXJMiNyWNdC8N5To3i
	 W2137g20zMK2HWENRI74uOv6eRmOHlCV/XnZjb1IppItfy2PBugiR4oDygk9pdOQhHA8X
	 ogoDZYnIJeECKaFS4JrGAfA1jpyUaj7og6dSmxaUBFpUOwMvex7bKlZRYczluofO/wOP2
	 VswVxY1i2c04zsKMShobzF3sz09uBCrFB61/nKT4rX4Y5kDKq436Oitrdac6nAfXgktdS
	 Y7lYR9HbpWNKfmUSDLwL1mq7ok7tvNjancsNZSX+AagH8y4RqJmlMnQAnzagT7NVCug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dozo4e+E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9E6606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dozo4e+E
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f2468a852dso1121252b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:36:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798058169; cv=none;
        d=google.com; s=arc-20260327;
        b=jDxldXYiL6qVI7IRmg7Qq07d4xOE7Wi3yUIMN2ByXaMnP+HQRKIMrGvthhW34J7FiP
         RLbTHZMZgX3V8LYaupld4RcdQExYNnboaYidHIOKlTqmvJM0sinPRklJdjmvnrGdIPjw
         QU1VvnzoueSl1MV1Yr3+t8Kn3M6Ur+WXQgd3aJAnFFe32i2/VjzTU4vG1ejr7M1F0qJ9
         61tGGKRunST5U+Fdfmw3tP6OxqoZCtdrRdY7bXa3HYKBT6Y3banLJF5TAh0hTSmio4K3
         KvNRynH4W5bJ48iz+/VcrzEKaFG/g91SrpTrOUx328ALgOluRuq8Ox+njMa75ezus40d
         K6YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
        fh=QsG1EarWQaWxffxi5h1Tw0dFiuojQIDo+EVSRn13yqo=;
        b=rt9qnVdzl2kHIOQX5FcDM0Rt1+HVUcRRm1bk02y62GLT2Iwt/V26VKmubviIXAVtfH
         1mPHzioydQGFOLETLAVZkh2X+wKwVkNjq9+/ULTaaBC2g4AQdil4bIFftfOqSqyfZ5cZ
         omPZEZi0+JRlYuswv6U6A4VDO9vxGVunFR234BqZUplRkFxvev1U+i0S5Oz4M1elFYBs
         NKhJujg1NTk3AnxWhzHzT/sv3PJW1xd51rMI/jkmC3PADJ/lnO/2O+tfHLd02laNHchQ
         hc6fsAkh7rg/SiWyX35ko5kwr9yks0Tg4lUK1u+6kcxECz+CZwAB2/QS6Ht3nllBdl3D
         oeEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798058169; x=1798662969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
        b=dozo4e+EuQMi50HTiRrMm7+DviDkRxamM/xU1eKGXPYMYe3tiwadcf725ma6O3A6n0
         xJKjrwKkvlgHjHBirzf/YrNzlmgLm0WFTBRw2ddSGrUsZ1yC+p3ZipQekXgQDgY2J734
         L8NoZD+863aFzzlulPpq97bAaxfJ2gd6qWdC0TyJL/h9SvisZrqi0es/Hs+S7Yyo3+1/
         HTFHDcSAgclQd7zne3Uh44aVkjuXsulNe6IC1ELt8kO8DJWb0JNenHY8Cnz7nCbyBbCV
         TgIGUQFADb507MWuBN3wBz2gjTHFspN/Km2KNEWgJQmNXJ7mQQDjMrYsN390avj8GvzM
         7bYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058169; x=1798662969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
        b=OM3L3p888VQIc0jxIs17f4GCDpHryRihP5K0N9O2RDQ1exUwbhsVkWVVVBGOSJmd2H
         Ccaa79vsVpedr85ewfb4W8ytwJVRA4JmjMryb/hT8E933FceFl5XBOX7Ej7irryREJ/Z
         gXcE9N+e9tUOeLl63ldcMU7TB4P/ukpjTBSETYxcavVyKE1r6wBXF4v81k8n8K5Xql7t
         rHqHhgv+D6S6t0kLMfdeTkYZi5tbcePnRRENIjYfT+UEELE85ES4RGeTEbAtEhn71PqC
         3Eha6ma1UyqF5kxeiJ1WkSOSmss94mG/YBa2OWB0xfgw3HVV5pjI5xYzkZzxiDy4MBSk
         3BvQ==
X-Forwarded-Encrypted: i=1; AL+hErHfP5teHxwi0GHk8Tzwp5e3vet171FyUWYVkuAh6ASiYlQCEo0FmPxHAq7u8VD3w2iukLLH3NJmtBhR5ns=@vger.kernel.org
X-Gm-Message-State: AB4q+uErUiFVg/lN81mYJx1iAqT8/MQbhq93uiWkr2TyXvzQOpDRM2eX
	x1j52IPcG+w5Cl6JAFH/80J1LVK819qfz4iDmRUnuzISE7LM/FN8GoB5GU4dPGBM2mVDiF5ee14
	ZmF6gaM7Dj85OSnDOi7gkuHgivLx7u5g=
X-Gm-Gg: AZFdTZep97dfTBhCZl8vKl6xYaD+vYaWhOtH5sJmExlBUyZ1JiDfxyUNNhZmQV+UYb/
	XSizGIGl3xi9DYiFF/L7ZipJ0th0F25ASI/tidCkZwpZIJK6nEut+haLY/Eq2/dcbZIGfkDdfnD
	6ZtCNI2sG2AoPHP4Gzbx35RDpE2MpRGhMim0VeRiisiQNC5sSlzUrLOL4ave3r3dIQAUfuskFUU
	3zzqzHUxo3YUCSJc3I7kiO91o85TiyZvdcztqwMI88Uz9Ox84Y5tzICP5vsOF+QQdl0aUXGwzDX
	QSqheuX7xbNdGtzY2bO/ld5iwQazps/9/+3gniWEKClqNtoxSksaHkC7X9LuKnBCiEVINtDbD4x
	fUpXHCmWqffuPoKcvRRe1Hot4oPp8c0IwtACLmR5XYG5DZpQRuMTIlLDCEMh5WpDoJdVVtigI+W
	/ewv5XY1nzxDbv2uANK7pyETInbR6irkyAUYY5/Z7WyoS2+o0uXFp6aEwTVd4=
X-Received: by 2002:a05:6a00:4517:b0:8f2:272d:aa71 with SMTP id
 d2e1a72fcca58-8f274e08084mr5135336b3a.38.1798058168671; Wed, 23 Dec 2026
 12:36:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219191600.90451-1-xy@heapracer.io>
In-Reply-To: <20261219191600.90451-1-xy@heapracer.io>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 23 Dec 2026 15:35:57 -0500
X-Gm-Features: Aa3M54o5qnz3Fn_trIvm5ayORvYuBCs_3BCRM39Dpipp9yNPezO2zVNdi_3MGK4
Message-ID: <CADvbK_d8s9Q1VXedHHUwSvZstfH6FZ_aYQSN9msZRkJb5tpCvQ@mail.gmail.com>
Subject: Re: [PATCH net] sctp: clear stale outbound stream state on shrink
To: Xin Yi Hsu <xy@heapracer.io>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kent Overstreet <kent.overstreet@gmail.com>, Wyatt Feng <bronzed_45_vested@icloud.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:16=E2=80=AFPM Xin Yi Hsu <xy@heapracer.io> wrote:
>
> When outbound streams are shrunk in sctp_stream_outq_migrate() -- either
> when INIT-ACK clamps the negotiated stream count in sctp_stream_init()
> or when a denied ADD_OUT_STREAMS request is rolled back in
> sctp_process_strreset_resp() -- two pieces of stale per-stream state
> remain behind:
>
> 1. Since commit 2075e50caf5e ("sctp: convert to genradix"), shrinking
>    stream->outcnt no longer frees or zeroes the removed struct
>    sctp_stream_out slots.  Slots previously marked SCTP_STREAM_OPEN
>    during initial setup retain state =3D=3D SCTP_STREAM_OPEN as well as a=
ny
>    mid/mid_uo sequence numbers (affecting both standard DATA and
>    interleaved I-DATA streams).  A subsequent ADD_OUT_STREAMS re-exposes
>    those slots as already open before the peer confirms the request,
>    allowing DATA chunks to be transmitted on unconfirmed streams and,
>    for non-interleaved associations (!peer.intl_capable), setting
>    stream->out_curr to one of those streams when a fragmented message
>    is partially transmitted.
>
> 2. sctp_stream_outq_migrate() drops unsent DATA chunks for sid >=3D outcn=
t
>    via sctp_stream_shrink_out() (without calling sctp_sched_dequeue_done(=
))
>    and frees/clears their per-stream ext via sctp_stream_free_ext(), but
>    never clears stream->out_curr.  If stream->out_curr pointed to a
>    removed stream, the next outbound dequeue with a non-empty
>    out_chunk_list on any stream scheduler (FCFS, RR, PRIO, FC, WFQ)
>    dereferences the stale stream->out_curr->ext, leading to a NULL
>    pointer dereference or, if a fresh empty ext is later allocated for
>    that sid, treating the empty ext->outq list head as a struct
>    sctp_chunk (list_del corruption).
>
> Fix both as a single logical teardown step in sctp_stream_outq_migrate()
> for removed streams (sid >=3D outcnt): clear stream->out_curr if it point=
s
> to the removed stream, free its ext, and zero the struct sctp_stream_out
> entry so it returns to SCTP_STREAM_CLOSED with zeroed sequence numbers.
> Surviving streams (sid < outcnt) keep stream->out_curr intact.
> sctp_stream_update(), which replaces the genradix, only runs in
> COOKIE_WAIT, where stream->out_curr is always NULL: no DATA is
> dequeued before COOKIE_ECHOED, and the stale-cookie fallback from
> COOKIE_ECHOED purges the outqueue before returning to COOKIE_WAIT.
>
> Note on tooling and testing: AI-assisted analysis was used to identify
> the root cause and draft this patch, which was reviewed by the author.
> The bug was reproduced by an unprivileged user on an unmodified v7.4-rc7
> KASAN kernel (no kernel modifications or fault injection).  Built with
> W=3D1 (0 warnings) on v7.4-rc7 with KASAN, PROVE_LOCKING,
> DEBUG_MUTEXES, and DEBUG_ATOMIC_SLEEP enabled, and verified in QEMU/KVM
> against the private unprivileged loopback SCTP reproducer with no KASAN,
> lockdep, or list-debug warnings (kernel selftests were not run).  The
> standalone reproducer is available privately to maintainers upon request
> (omitted from the public post per
> Documentation/process/security-bugs.rst).
>
> Fixes: 2075e50caf5e ("sctp: convert to genradix")
> Fixes: a5f8a90ac9f7 ("sctp: stream: fully roll back denied add-stream sta=
te")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
> ---
>  net/sctp/stream.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/net/sctp/stream.c b/net/sctp/stream.c
> index 30037d0ca160..49d8bda80b3f 100644
> --- a/net/sctp/stream.c
> +++ b/net/sctp/stream.c
> @@ -98,8 +98,14 @@ static void sctp_stream_outq_migrate(struct sctp_strea=
m *stream,
>                 }
>         }
>
> -       for (i =3D outcnt; i < stream->outcnt; i++)
> +       for (i =3D outcnt; i < stream->outcnt; i++) {
> +               struct sctp_stream_out *sout =3D SCTP_SO(stream, i);
> +
> +               if (stream->out_curr =3D=3D sout)
> +                       stream->out_curr =3D NULL;
>                 sctp_stream_free_ext(stream, i);
> +               memset(sout, 0, sizeof(*sout));
> +       }
>  }
>
>  static int sctp_stream_alloc_out(struct sctp_stream *stream, __u16 outcn=
t,
> --
> 2.43.0

Acked-by: Xin Long <lucien.xin@gmail.com>
