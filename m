Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797800597;
	b=dOHU0o7z9/Y8uJQe7q+IzXsCluaktiFs7MO3pF+EkElsu94c7MPVPSDuqNiNjDgc0Yl6
	 njn5K94Ipx7eyOAQLsaOiN9eC0kWN9T135E7oBy+UEH8MIynx1LIGBeuLd8o6fwpLdPv/
	 xs0cThPISfHIEpOkkQ3eK6nGlqR0xaX/nRgYHVfXWZRkM7Ggs77FHYBB7Da/nE/u5cQNu
	 CrHuOTX3rTLUNtXAtqbWFzy4LBLiJnMZrWoi89FMwu7kTIUZWZ/0+rH/PTwlWI+vloxAx
	 o6yLgtuXOV97e9ZALLJ9C9tvJovIZ7b5lhov9TlZ354tW0i3hFXaMz+7GcDsZ51zIcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
	b=H1bLrrpV8nTuKTr+W0yY4bG7hZmJNJJcKRdEoi4YKnMza02VTI2IXzipjo7P5CPDPS74
	 3qodJQTx/Y/7bsufCFaYBPG9Uhom02FcHWhoF1nAWWpVXvngACVV42R8H37W5iFMArStJ
	 ZLE/HmCLP+bj3GE8i42/RkUdREsB3JomKt4uwmejfJ+uRF30nAcxXbHGuLpBagUrBU8Gv
	 cksJzsHKQw9wPUIYDdO9M44Sic0PSIfQeaSZznOrP0T3ERQqnZkK8ZIxJ4ROpBZVfARyh
	 jl0b+V/EHUXh2xIpcV+Ao/Qtee4bPSlKR+9OlPYOUq5xn0i3dM7W1M2tsy/3BUqJ6wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YHIgsT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099EA606A334
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 099EA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YHIgsT9
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso1287727b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:03:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797800596; cv=none;
        d=google.com; s=arc-20260327;
        b=BXTKhbZCTFVDlXkPjSvxVy+OfKJnwZiLEFug/ztkyvu9OrJE4VLMIfCJX1gcPkRd6S
         rm2Cn2pFxsrMz9Lbe8cSLiH8Jf/YPuCDUFAbXBon1niR0NNVP/HT7IpC0IblEOQFfpGs
         jwPpGV3ucr1SUTsAoJE0I7FIehYrY/50oW1aYd0Wc/shwRvGGAyRFo7mo2hLTZ1SL8C9
         asXIsVLNm3qE/gk+HSbSgtt9bXd3nEwojQ32C6ACN6Fe3PGHSbB61sypR6r+P++PMvq2
         imP6yB9BshtsD+ik8ub4zm3pKiE6YPQGKtLzVQrPD46OsQpB2zCEE9phGk27B5Dha93o
         SDQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        fh=WOe3ACOd2uv4e3cliPQWVyVtiF20TD+5rPcIelzWbO0=;
        b=AFaLDUXd8gyOKHGTlXvPnpnm4MuJtoc3P2d00HPQHzohMu3qTDLhAQDGKmsms2gxzS
         tTbmbO71C92xXReOZ3derhPaAa3F/4070cIKsY2Oq5ErSTfg3kXO+Ao8FS3j2vxkKCJu
         RNcAnvgJCv5ttNFYnFyRWDRPx39Gha9wmdm1oKrIgwmTM6kstPvDr3Uvh1oUUC4WwcSn
         gLmqXphclx9Fm2Fj1bsmEHizMI3kUN8cYwLbDvRpf6YLl6KCxpuphni5cdaQQWRK06Td
         LeHfYTp9eOkX0aJzvCIV8ho8jkxYHsO1sTjgaEJGezzLXyGQ7PoQscTJSmuqvSj1lo48
         wCSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797800596; x=1798405396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        b=0YHIgsT9sb0LpWTviyC7rrwyd24VwuCwgknYgVjbKorU67ZnkJCamX7EAPBhpDGAzM
         D4rAKRTSCLHFel5mPVUcfubeCJNejvwbcHeSNGgTTEEna0FZyXex8JEj+T614JPToXob
         CRyxdN7PGgQQ3BlDKlM1XVNCyOsF8JlP61FDaMOCN2GJJtu1fdZ9t8w28rl80nFqs5F3
         iXrECdZRso0b26ClNeeeeRCcfpbcunCGZa+IHhyi8BhIUxRod3UMz6jz5S7goj4u/msO
         Iks5bUQR8lfwFbhSVAxhYKP+iwk4meddhAUc2N1CmLTMx4y/E8hs8cDurqCSubvzZsNg
         3xzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797800596; x=1798405396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        b=Z8KrXBuwVI1Ilufry6RcwRtdudUoz7Gu9VO6wOF1eO+T8uHFOfudDFgJYV6lZ7AzFD
         04Uz0rSXlRArVGTzJ0zcFyoW28QE+ZSnWsJbMB3V74giDjlgD3WITn6IyXqtd2GJGg+D
         e0/L2D7m3QPB9fFCAS1OWJh3OidZCF23/lOPyhBzl1ogCp9/fBTadXQSUJpTQCoqifrB
         UCQQm6J793CnC6kpN1ls5YgQi6Sl7EAx3PKgv4wCpybtsMT13uutecsY/N+pEGe1ZwmS
         NNYwkPg7+GB3v67asktTz/GYU44w46kQ1MGfRS0fP/r6xr+W5jX2eLCZpef5GFZ95+y0
         7GAA==
X-Forwarded-Encrypted: i=1; AL+hErG5kyitPwK0Wp8xxgT0eLl9JG7fV9ALj/MP5NOAOqJ+o3p2MeLIgIA7P34S+ZpS3uyoBy8Hc5MTWOYasxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUjmj53o2VFdkC2GXc4aM2M5t7HKCIYRay63H9HPEevg21pYle
	XMSa4WOHXiytYkQj8LeLNIX4D7RdMbcv0outh4eEkGUKzRV3mG2MMykz+JsfiWvTJLwHrzNJFvq
	wJiw8LCvuNx7C437Ndwi2lit+P0LncPs=
X-Gm-Gg: AZFdTZd3DEZPAKlWkRE3WIFfzoFG1VVJ/iYBuNWzffIoaIw4sw1cV+8rVqq5dGVZmFg
	qJUXkHjnXKFznDUIRQQTDe173eC/hsQnr+XLfVlL0/oJYiVI0zM3zy1TaogJ2G2tRCGUUxrNMcv
	yUr38w5IwFKxcg4MCbEb3OkXSNboJe6GoYTcNEY4b2U7ZZ6L8I/FfwJ3PFW1P4qNdoi6OMAcvZv
	skMxAoNU9I+4nceDwnrMI6XcaljyTAnohZjA3bxS4yy7Y69e/RKWyWqSBq9zAJH8aSzZaOksWrI
	JgEiSW2Fl6AwiyoMDP0lcyK2G5y51LTvUmkKjYQv3wv/g1MvSSAuRwZzRWu32+GdlUoMCv/KZHM
	OVsrlvMAu0DYJ5ATHLu2SbX1oMj4zPlc3ZrjbP/c3abuvYg0be2a8XRp12vdidBJHVq2i7tjf+9
	k40y3uwHXNYR43Q6TbcqifOiMuFDiv381kqQY4ts/aWyxJPbJ3GGwRtjozsw==
X-Received: by 2002:a05:6a00:189c:b0:8f2:2d23:345e with SMTP id
 d2e1a72fcca58-8f240bd8b38mr3718307b3a.44.1797800596127; Sun, 20 Dec 2026
 13:03:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211171106.2775243-1-irogers@google.com>
In-Reply-To: <20261211171106.2775243-1-irogers@google.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 16:03:04 -0500
X-Gm-Features: Aa3M54qcJIvVJLzmvuC0KAHRk6gECdW2U9UM2PZhYgn1CSHoCkpL2SajMZSF6ZM
Message-ID: <CADvbK_dnLKzjrNqTk++CDsw__s0YhJ3dBG6zgD+DzVLqf-QiAA@mail.gmail.com>
Subject: Re: [PATCH net v4] sctp: Fix uninitialized new_value in custom sysctl handlers
To: Ian Rogers <irogers@google.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:11=E2=80=AFPM Ian Rogers <irogers@google.com> wr=
ote:
>
> proc_sctp_do_rto_min(), proc_sctp_do_rto_max(), proc_sctp_do_auth(),
> proc_sctp_do_udp_port(), and proc_sctp_do_probe_interval() point
> tbl.data at an uninitialized stack variable new_value before calling
> proc_dointvec() on writes.
>
> proc_dointvec() can return 0 without writing to tbl.data, for example on
> a zero-length write (*lenp =3D=3D 0) or a write at a non-zero file offset
> ignored by proc_first_pos_non_zero_ignore(). What happens next depends
> on stack auto-initialization:
>
> - With the default CONFIG_INIT_STACK_ALL_ZERO=3Dy, new_value is 0, so a
>   zero-length or non-zero-offset write silently resets settings to 0:
>   proc_sctp_do_auth() sets auth_enable to 0 (disabling SCTP-AUTH),
>   proc_sctp_do_udp_port() passes its SYSCTL_ZERO lower bound, sets
>   udp_port to 0, and calls sctp_udp_sock_stop() (tearing down active
>   SCTP-over-UDP tunnel sockets), and proc_sctp_do_probe_interval() sets
>   probe_interval to 0 (disabling PLPMTUD probing). rto_min and rto_max
>   return -EINVAL because 0 is below their lower bound.
> - With CONFIG_INIT_STACK_NONE=3Dy, proc_sctp_do_auth() stores
>   uninitialized stack bytes into net->sctp.auth_enable and
>   sctp_sk(sk)->ep->auth_enable (leaking them on the next read), while
>   the other four handlers return -EINVAL or apply stack garbage if it
>   happens to fall in range.
>
> Address all five handlers without introducing data races or stale
> writebacks on ignored writes:
> - Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
>   proc_dointvec_minmax(), which validates against extra1/extra2 and
>   leaves the target unchanged on ignored writes.
> - In proc_sctp_do_auth() and proc_sctp_do_udp_port(), return early on
>   reads (!write) and hold sctp_sysctl_mutex across new_value
>   initialization, proc_dointvec(), and the conditional WRITE_ONCE() and
>   control-socket update so concurrent writers cannot desynchronize
>   net->sctp.{auth_enable,udp_port} from net->sctp.ctl_sock.
> - In proc_sctp_do_probe_interval(), return early on reads (!write),
>   initialize old_value and new_value via READ_ONCE(), and only update
>   the sysctl with WRITE_ONCE() when new_value !=3D old_value.
>
> Converting other readers of these net->sctp fields outside sysctl.c to
> READ_ONCE() is left for a separate change.
>
> Discovered via Clang's -Wconditional-uninitialized on an x86_64
> allyesconfig build; Gemini assisted with triaging the warning, drafting
> the fix and commit message, and writing the QEMU test scripts. Without
> this patch on an unmodified kernel booted in QEMU (built with
> CONFIG_INIT_STACK_NONE=3Dy, no kernel modifications or error injection), =
a
> zero-length write:
>
>   fd =3D os.open("/proc/sys/net/sctp/auth_enable", os.O_WRONLY)
>   os.write(fd, b"")
>
> corrupted auth_enable from 0 to -29894, and the same zero-length write
> or os.pwrite(fd, b"1\n", 1) returned -EINVAL on rto_min, rto_max,
> udp_port, and plpmtud_probe_interval.
>
> Build-tested with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialize=
d.
> Runtime-tested in QEMU with CONFIG_INIT_STACK_NONE=3Dy,
> CONFIG_KCSAN_STRICT=3Dy, and CONFIG_PROVE_LOCKING=3Dy: all five sysctls
> preserve their values across zero-length and non-zero-offset writes,
> reject out-of-range and negative inputs, and pass concurrent
> read/write/ignored-write stress (including multi-writer contention on
> sctp_sysctl_mutex across auth_enable and udp_port) with no KCSAN or
> lockdep reports in SCTP. Also ran tools/testing/selftests/net/sctp_vrf.sh
> (all 24 IPv4 and IPv6 tests passed).
>
> Fixes: 4f3fdf3bc59c ("sctp: add check rto_min and rto_max in sysctl")
> Fixes: b14878ccb7fa ("net: sctp: cache auth_enable per endpoint")
> Fixes: 046c052b475e ("sctp: enable udp tunneling socks")
> Fixes: d1e462a7a5f3 ("sctp: add probe_interval in sysctl and sock/asoc/tr=
ansport")
> Signed-off-by: Ian Rogers <irogers@google.com>

Acked-by: Xin Long <lucien.xin@gmail.com>
