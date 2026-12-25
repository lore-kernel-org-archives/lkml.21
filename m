Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798180902;
	b=ZYv6IAEIHS0wcl4wtiqZigKL9261AcKGYPy/prUUMdf/68G35sMgDf7kuPisr4C9vQjK
	 SKaXThX2WVh6dkuW3+lrQV/tHB7EltnkCuN0dLDsZhb1VBN2jJnO7RVULfkeZI1cgtQpU
	 BCWAwLD0dCuvv1x6LmFNkBgyTwSbT6eIV36ZBX9+qpGIczd1m6e/XtNbmYKDiDLyV8lMH
	 8c4N70HegG77GybF/exEhJiA5Ux3STNSXP+Q+Y71ZF9KI6C7Z7RYheQZJGY9utmfnCb82
	 BrgmhLkkQfRAqTAT5PREODRTSCQh3ijizOucPjVSzQtMLjvAoEesji5r0rKgEsbRA6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
	b=h7LtPcIco7adONLCkzqeuREgeb6/myxo074PD2G+RTGsUnWF+TepXKw5C1uUCj+0jivi
	 O42S/RjDNDwtWqX6AfmuANF+iIQbtODT/tDNW07b9J2zWYafu85kZX6Z2U7aP8B11XWq5
	 swSfSMtnFIXFa1igLmCXH2AvLBeTJeV7iXJYEWY5g4q6yNcpcUJAy+Unexbb0OY9jyMIP
	 6Oy0NpUmgDsGPTKBGREFgTc0S9eY67dPxmg8a9XBeeTKXlU2rjK7tXsnbYVrIm45l2SW6
	 6t9Wk83N2p/msuW0xk1cNzt3xzbSn0BBSFaa9Bd9p9QPSLxcHF8pDVS4iJ26vdSXueQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2uBrUtH;
	arc=fail smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E75606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E75606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2uBrUtH
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681efff34e1so2820966d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:41:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798180901; cv=none;
        d=google.com; s=arc-20260327;
        b=NZM1PQhex8apuu7u5V4ojC0IIMZgWfsWvqQePjqyTAfM99SKJUz+hh+uCiJyVhv3CO
         a5GCifclrAKR0xPLJWIEy4OXRDCIUlYNq4VhLq22SGkOgALGtbE1Jz9m5eGvrumMNd+7
         aulgpqupAsD/KnF0xnFUPCymYa+hWvv46vaT9kJ/3ksB7A+Xqv3ecILRk0VldihAbHKa
         8g98RSDb3+wS3x3CaDZ9PnYmVECsRA9kjlb67Bz9TKM3Xi4FxcXjSA9XO9iPoPW6xqEH
         t/ENSqZPvGGL9o998x+vn7rmplCQhJXYsKKDuvIBzHiQdFRwKui/ZTEh3gzxoZ8w07R+
         shVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
        fh=xhs41kufXydI5wSD00rvr6yxVIGStd1nyqXkba0mDF8=;
        b=jh2Vggr5kUbvJD/G/ZvEnnW+td3+6eDNIndf3+jxlMtoZFRKXlBNhaaXnaVo33nRvX
         /oOEdKmJnVx+Xo5qEMTPv1XCgtBDfZETFXGXAKfn1d9grBFRVIyMKyailAspSozVj91k
         uK3ktHtRlaNW3Tdr+nfQpMXPk7E/O9HB5/x+5F56UosUIPz54JxzQdnfsoh08NyUdPAC
         pXV3ae1Ollpr0R0FxDNCjooKRh4MD7N6In0VW/WyoD0KKSA2oZGfFwten3Eznj00EGqR
         qsoATC7B9MEeZ84+E/mHcrA+pVWIvVPSJl80DtfkBbn5Dr/OmJ1NpQiPfIfF1hoia2Lr
         rKeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798180901; x=1798785701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
        b=J2uBrUtHzqKPs2IkDWJ6+cVUbIQZ1aEF7SXwuF0LUf+fK7Q/OJ28U7Ua3QjLwmzHKF
         odq9FI+GmtXSE2NeKzdUgap+2LUTkuUOcddp7d4FKIWMl6UJqZOk592bZgPaoHXDwIsd
         DhTr5UyRe9SU39+OUOEeSXb6M6HXXyPGNXi3vChsljiOw17kzCAuOOAAjgvs+1VbaqyK
         Bt6udTLTg1hKRePWLul5Wccq6RJbVnwjeKyfcYgxYHV7Sr+i1GLWHKx07kbE5LNxXroX
         n1lInjh7TTCmJzrJbnBN7yBtV9jKx4LrrWnEtzKiKZp+HJMTIIqqxkt8Bf8F9sdXd9uA
         eFyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798180901; x=1798785701;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
        b=qcx5PTrEyXU2fxtteeHDxgIWGk/m2NfeMap0mheBl54/qC27ZTNYHjVxz3172qFehE
         fwFmrGyg7Qs6lzUdZM/ZuKF4LMYjWYofsGpNYg306Pi6BUeHlD+18bXqJx1tga5eB3t8
         NgOJaCTUMsw382waD8IQdoZqG1OTMFODNulfFbMw/68UuG1VFbKxG2HKS3jHBhSbTgGC
         MOi3C+4B7/uu6vKkbTZY/G9jT6snM5k+IBwHTAcLcGnyJr3vwzJkL73YMbboC1Nn5ICy
         AQ0Iu6NKP/KCMZyTsasMJmvyMDzUyG6NpPQRzdOCWVotW+X0d0Jp2DIT/mbKz/mQSNJz
         qxoA==
X-Forwarded-Encrypted: i=1; AL+hErH58t7G9fEKnredlk7EZbzHq51C1ot3U6UcN/SmF45cuGI+s5z5ECTfZjOpsRjEmE4tSh8pFMCc5OgAu5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRA4CrWx/TBSkX6vrVyvDwXvKL1K2GP026PD//iK8crDGqfYyO
	kM0EbDJFB9Ofk2StyImFAZxM0fkfsIfYl8Md3ivOFeKTv84K0gHdBomrG54VbbQE53aw74gfdqP
	pNAdxjERbtR6xiGbLqZquP4F4G14+QaQ=
X-Gm-Gg: AZFdTZfbLf6RcvXpfr1T/RA+sjq9lGwZfjtf4FNvDdHxy91zCNg5baI185wX856lWp9
	v5lUaL/w6pcATYdHoKNEjoI7LUAKm5iLc0ktq8wDVHrdpDNYlf2+COlODt58Ak6DsSLE+G2umRg
	hOiBiQ4bQ1xKw9H5kRKPvgfWP7Wyt3d+k7RvMxEm2Z5WufmuY7WtcQzd+zRweagNH+DDp6u9M7p
	nNLPDIWywDqFZ6j5gStrNf8FNigOO8kIQ1wRlIwpJVNZ/66R509sB29o3cYGE3OtWolPiYZEkRO
	MoCl8FmLwTUbAv48+zS2gvnYTVmAplQFuRmDzk7sZOMnd6D090ajcSre+k1lzzATYgZ4hrXDEOw
	2kGlTHR4YfD5XfB7l2b57LeeW8Oq8+PA40tEX9DR5PuAEbhNPdy4FjD2IROnf
X-Received: by 2002:a05:690e:1201:b0:67a:5ed4:9507 with SMTP id
 956f58d0204a3-6820ebdf14dmr3681639d50.93.1798180900989; Thu, 24 Dec 2026
 22:41:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224140550.1456835-1-congnt264@gmail.com> <179812133260.3287.123287774755421506@kernel.org>
In-Reply-To: <179812133260.3287.123287774755421506@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Fri, 25 Dec 2026 13:41:30 +0700
X-Gm-Features: Aa3M54p7gelVmGZKHCMGknfDr_RWx7T5XOQODhEpr_iL1qdu6GefHxkDFxnCU6g
Message-ID: <CAJpJ=Gs85vU0d891dWnG7wv9cnsN4d5yq8n09j-F5Fo-jx1bRw@mail.gmail.com>
Subject: Re: [PATCH net 1/2] nfc: llcp: free the SDRES TLV list if the netlink
 message allocation fails
To: netdev-bot+sinfo@kernel.org
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 9:08=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

Both issues were found by code inspection of the error paths in
net/nfc/netlink.c and net/nfc/llcp_commands.c (assisted by an LLM
during an audit of net/nfc/). They were not triggered at runtime;
both patches are compile-tested only.

Thanks,
Cong
