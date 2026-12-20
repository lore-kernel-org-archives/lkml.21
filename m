Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751572;
	b=AhpoDQzbqsEkM8C5aB8FrEwYD0geZxSXv67Mp+fMqgXGgXYxCQdw7kTvJXRz7Mmzhd/k
	 03a2afZH+4pg7GeC8HC/0kRwE60m/w71UHPuqvDWJNmHL8PqsNaVBMOpItMztfL57+kfd
	 00ikESdQLmEwsA2+l+I6p6QDLip4bZwMB98hGeWuE4OJ39+XRaRP73nyCUeBeW4iKJunw
	 ANV3f3ik1rSdCUypgz6lCZ+d1aE3GK3UHWrgyumjSD+BF70G8+FlE+F2ggP+GYwcQnUVo
	 8QWmIGLk+jc4brHVqLtuQyBA5oM75Mpd5ZWrtO1d3OriLH+BdCL8mPubX1T8FGHDEEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
	b=n5cw90tXK3pIKkUmYlEs+veyjCGffzHMQJQIjPs7jefz1vAnDwG+21UkmnNO9uvQMBIk
	 GaSoU27D8X3RLZmDWVA9evXBITW85MNB5tyM1tSh2UUbNe6pl5+8JWBjfwS4LT/kOaM/7
	 A0D9wPHyMiSUNfo3RZpalI58Lgz9vseBwo6vhIG8N+seA2H5PaoPHYlrCfEx+ZIYAzL1j
	 3qaRnISfBHKfmjAXOKrmTsAWAtsW7lK5fvsjgpaP/4j1xkIhXRo/Jx/JpRl5SS6IXYw8G
	 h6ZJA0ndC4/hLGzajpYm+Ijk8mrgQDVNRNfxKciFnHZXV9x0rnXY70z3pRu4NMa2p2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTK0tTta;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCD0606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BCD0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTK0tTta
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681e43fa1dbso321818d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:26:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751572; cv=none;
        d=google.com; s=arc-20260327;
        b=gG60Mw7Z5J6EGqQc75PvfdczVe9ily2nqaLfL8qFNVZyD2B7Byu5Cx2tFKbyQSMTYy
         KmYuMBoILfI5jh0lGd3+xWTsoKMryuTRGGXPySGM89MEHxZSajO3JAm6PNmFjg+LZytp
         4mhRFwBh823cXPbAjDXmGYTTv8BdRLqGxHXcLfGGMrbDEY2wacor50w4LMt6aBYRD5x8
         DAAHv58xM5J4Rscbza/kac8nsqIh3i+bQRtd3KViPmgOCGA31q8dmtfGbo6Gzj91Ydso
         5ej1Va9wUh77kWLrl/9LUAK4WpdX6tfaArI/w1FphWJjR6mcA+OyManDN2g9+3hjTAxf
         sslg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
        fh=A+6LhaKIqJJCYIU5RTcsSqb6g6aeVjaaLrc2dOb7YcM=;
        b=s3KnnhUxRQbSaUDP8OShW3rYRJ4QF0oGRPIGQRZribI+NsI0tCWWqSPErjXENNTG1j
         wTAtKpYlrcdYoaYa3cJOjxWxYs4beeeBV+MIJuCKqcQtZHqKVHOffrrCqvSmp3OTQf28
         LtHCL5G/ZwJjseznhLXlbrWtmifi7KafmrHgX+QxvdKxBgAu/8uiXkcjC2a3QwoFCAUJ
         tkInhTCPqy5Mvo7srO17pFAlnDHrpMEp/iyNvGsAT2WjC4wd+z/vwW2NFuZE0fwl6fxa
         H3y7rlZ8ltBM2BZlG70BVBUOIEBeRdpTnqX+Cn+mH0TdjFDluyLovPUgDtglaj3D2ryT
         M3zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751572; x=1798356372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
        b=CTK0tTtaHJwDNnj+vc+9pcJNrUi+LrElfrRxVHF1/JTd4yxsiY9+GOhjUxtnKPZ46C
         K7Zu+BOZ+UDn+Tc7pPp21hyprWxwTpfh71f0D348PYGnV4qSYZW4HMho/S7ASCjPXcgB
         qxfDzkwhx4QEsQwMk8TGFkLDRGzDW+LkVeBifAu/NG1pUmFDhjniSeH3au0rxCKuDHhk
         p3OaKWOJ3OiTw7niEWRxE4l817e/x5zUf1JjXm4kMPeIFD5lTd+i5+QPnVOuVHmZ9ONB
         Ys62rG1txsjKEasBJWWh31GxQOy3lvxlWg/Y6C0V1dF4UGhj8Hw1pCz1UEeOrUvL5/yK
         JwYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751572; x=1798356372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
        b=2Lq69fJj1zGD+nHwXE8k4OgBpxchnjW62RmRZHggbDZ5IbJLM3qyhbWTWLQXKCtpDP
         1QYWjZxD/PqKTmdLPKlUePcho/JWjuRNEOeeq/r7FHdeppMQwDpp41yGGKbkTjDfBZyr
         XYKWo3yIyf+eMrI2VoX85s9R1mv6OlqsHfA1D5v+Sujk7mh6/UU07IYYkTtLLm1pDqu6
         q58t/mMRqqrqt7JTOLIDNs0Uwc+jzsymF3vTcdUc0UiCEjYhabTMht50hUKLdyjiOUM5
         VN14vVeub14YjCSzcCkPWZcPU7ROf+0Fex7Sgs10ewR0Qtd03M6SbYZju1/pkto6dYin
         zOgQ==
X-Forwarded-Encrypted: i=1; AL+hErF+rlAEGvUuRV8xkjb6E+qAMn7cA0pk2KnRG4piYvZhgDu1QO8UCgW8STfoxcQCGqfx3Pwo8oMdwxiLB+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8EJ8xTOoNKvkzHv6gzVKR34T6rT9sUk+P8UT39xiwT1Rg78px
	YewidEUOM66QIPWVaXYrv0xOvxiN2tXzsRdFUBpYUU9DQTeJYFCyrrPZsCcpFZaRN7CvDlmNL+z
	88/wUdTYF7zFVD89FzOAY+mKq+NKlYwQ=
X-Gm-Gg: AZFdTZf4aLZ+QcRtCpn1M+Z4jUlPa34DddGe5Zu3pJbAbbuK1omNMNL8FMtjnkn7Id2
	Wn+5sI/WPsFUhIq0+XAR/WXulwpSIXUKrKaGM/UPeqehzt3/AgFbaJFmqrynKaIrVmJYj53CXvz
	LWO/H+9u7iwK2ZMpXhvtuLKP/AmoMjYtPa3pqLtdEgiPPCyarAK4Hd5W0dl5grxx/V/LFjiXqEM
	AA0xn0F5AfPpGLqY3/FdNTIQifipJPZKvbNbL23A/IaOdJFgNEZoYe3B8theI30EXr9an/D+9BS
	0UJm/B0RLgeyhnN2CWIj4OIOH8x7iEiBsZG348cFNxvfDrVBVMRSxBdVeAQ74DKma2gRddkgb+S
	ATyDY8diaTzSJhEIzTWqD9qqLY/0C1ifWj2DqJ6epEdtrHu/csGAq7yVK+Xg=
X-Received: by 2002:a05:690c:c95:b0:8b4:da4e:ef2f with SMTP id
 00721157ae682-8b8e3396335mr9962847b3.30.1797751571670; Sat, 19 Dec 2026
 23:26:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219043310.3857143-1-l1za0.sec@gmail.com> <179765524472.382735.10746955999223823198@kernel.org>
 <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
In-Reply-To: <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:26:00 +0800
X-Gm-Features: Aa3M54pqeQyFqSUAH5wu6ldDfTvyvdNDctEm0daVxwQ9cIqBHphhYjsO0VsvuB8
Message-ID: <CAAwbnpds-iL92051dNibgr_DXpobiumbQ78yR7Qr+w3h2tqzNw@mail.gmail.com>
Subject: Re: [PATCH] net: openvswitch: only export ND data for zero ICMPv6 code
To: netdev-bot+sinfo@kernel.org
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:40=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wr=
ote:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
