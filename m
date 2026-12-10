Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938632;
	b=qqM41h8yMn0UtfhowezNfV72k8M7QhDnSNovhQ4f6740zFgkfub+FAPMW3itHPZ1GiEP
	 W0r/4WMF6f0z/1FwVDkCbPy0gi2kQQx2zlAUNGX/6JtcDGTbsdPQeAhGe02tFjJsNNHPo
	 jGz0/nH/QS5rvDlaAS1oT+nm5sKXaa+gvar4aws/tfUPHhukcw7P/+skz9uqekLSoYo10
	 26tRPGohvAqXTe/o+zkzk0xCzhPaPhLnovLkpZXU0lDP/CPh+NeA3DOZizmpHT7IMBhtP
	 y4Yx5mYtjbyRozWc/4W8kSlaNdpGRBfdvAHvrYE/qoPUVBHspEcR8xar+FnMYLqQzYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=JH5zTmL0C6OEqwENEhLt4akC+5ZTZp2n/AkXd5LlliQ=;
	b=rmKoDZHAV5LCiFaKKbdS/l9SpDqpU2e4Yp/BdYhrNxgYU0hyoZgmA2dZiJWOZEV3OvOU
	 MtIcbsKIxHQPhSPorPIgYNeCDVI6l2hy91PrCvkkTkXbbX5FwNrIuH0bXT9EBcivTkgwJ
	 Ma92Eoj0SIxDS2vL+vtl55/dkf1kG6niQ5EDd67O/X9PnVNxHr8SWjg20+NoSw6HIZtXQ
	 kBm0odvxI6o9QAkDrkxn2eyfHqjVPh1NZqMRvpS0lrF4RQuaSC/kqaUI0Y/K4vd6ICXJ+
	 4pYE420T6kgHk8eoYw79GS6yM9BwzYvtuXVA3izfEtsx8q0D45FA3GPzJ92oKusEb2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=UCjXhFuh;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C798606A691
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C798606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=UCjXhFuh
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9213922de73so4029506d6.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796938631; x=1797543431; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JH5zTmL0C6OEqwENEhLt4akC+5ZTZp2n/AkXd5LlliQ=;
        b=UCjXhFuhI5sfDxP33nAF4hp1iclQS/dkRFsFPVsTAwBwD2GIK4J9FQmg3gyQ7J8BPw
         IUly42LPU/Ovw8/I2gqPvkHgvp8vfsAbgVw01P8KblY9+xdKr6Bnf1716hhrbPjtQWmb
         hb7dQ1o249QIc3WE6LaiQwqSX5E8ovP9hbG4GZYm/EY7jMHYObjC1vd8Q4PMXSfhHoc2
         yLfesHBG1F1YrUFyBwb4SNobvNUxorCywe7V/9nLx9WyAE5I8S/C6ovKM1vbjaJomKJK
         XJ6TzJR5Z7Lgrdk3bCZMaGXNIktocuEXj0C3XBnj7xELwcImgSmSwsxOFj9vpdoxMBWg
         x9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938631; x=1797543431;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JH5zTmL0C6OEqwENEhLt4akC+5ZTZp2n/AkXd5LlliQ=;
        b=ajRBuxhQHr/ajEOPSRjJXb8MaEow7JK8MjzUuDJUaBMYy/aQa4sm5FpjETvUwSKeii
         pfHTd3WzQciN+/npjYiXyfBu19wlDeOkwesb3TpKB2AzpnWwdhvrQHupPQo8PMQw2uXg
         VDOTumcp2979myXEOwMpTkZ9p/eBFkm3Dcem/XxZgR4wh7lnlJf8vvAod8fbrygGLa7a
         WKoSW7mmBmfX/zv0b99MO3/ihIGQ2bPBlbRIXmDi2BOcOSHgWc0tw96F1rcF7axDzIlJ
         1DNo7hotHjmneASHdeCgwooKVDYdShQZ0Q1LteG3Th0JkAWRcdJ83W0FPgNrqy2IFP/g
         V7yA==
X-Forwarded-Encrypted: i=1; AL+hErE86VZBGu2Qig/hQLH2mBbwJdFmmDAzDbCom+OlBwXWFkOdfRHdYauzHIR2BvryeKh0Y+dH05FogoGieDQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8e2lUMQGkUHMsBHxO5aubId+xU3CzriG/BixWEJDYK8mFnSzhR
	ynJmvuHpn4meXKei8dR+l8F5t+NTD9s4nNOGkAHQgRdg/0JUh6UNLa9bxN7AI/tR2Q==
X-Gm-Gg: AZFdTZdAzixXQVIwgQjL3cTxUP5GWsh2IO/M+F7j+TgizbVJWf25SA/uRPUuVSp/sMO
	+8BbnrShuluNRNA8A8MDk3uTKCu9ZqPv4FmbkMjkge0IkLkIhtotfSgkIxdnwwkuyH1R/7ojY/D
	IkplIw7iG8AA9TYxtGzXdHQpe4IE7XypNjwNNlCDJsoOyd1o2ve50WE71tqW86XtwcoGWE81i7W
	YZx5q0/DbSxga/cnyuWj4KtDAv+r7LgxmbdkDJHuAHx3eBOesnfYsdDja2fr6JcEpw9KGSD5OMy
	9QlYxqN2LDSvmSkP5sfL/ydvqeIc2slOv47JeLJ7jcd7W22whD5I0/8gpMMyVOD4Lih/Ru9I34I
	1A/rms1pevhd+8vDBdQdvY/qMaXX2iOdLvfmWjDt4vLAWqzJ6ooGzoguo84y6lpmnJLrYwfUpF7
	nF/GL+QfSqkUCN0nSB/d687eieEOCxdsu9vUwSMQWe0bXjpjIWXJlnbk2Dzqk3V0OIQqLpP0E0a
	stCqKQnIkVhDY0DEvH9sKaZkVNEVc+zN9KFrAy3ChjHp3/1RBPCnMAU8DePfaHrI+yAYBHoVdgY
	R84yzjB6zFxjW1myBvWwIpINAodLyb6HQ7uKfFOnXDCeAdgnMY2ZAZhm73HR9M7sP87Pa3djV32
	uRSlBcGnxnzCxGHXHqQJ6wuSUK13RPg==
X-Received: by 2002:a05:620a:178c:b0:949:74d8:4715 with SMTP id af79cd13be357-94ae6da9a13mr49763185a.52.1796938631439;
        Thu, 10 Dec 2026 13:37:11 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae5113766sm60448085a.43.2026.12.10.13.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:37:10 -0800 (PST)
Date: Thu, 10 Dec 2026 16:37:10 -0500
Message-ID: <9d81c4e101a8088b8ddad7ee5bb7a37e@paul-moore.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 
Content-Type: text/plain; charset=UTF-8 
Content-Transfer-Encoding: 8bit 
X-Mailer: pstg-pwork:20261209_2027/pstg-lib:20261209_1724/pstg-pwork:20261209_2027
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, Ada Smith <adasmithgt@gmail.com>, Hungyu Lin <dennylin0707@gmail.com>, James Morris <jmorris@namei.org>, Josef Bacik <josef@toxicpanda.com>, Serge Hallyn <serge@hallyn.com>, Serge Hallyn <sergeh@kernel.org>, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH v3 4/6] landlock: Mediate CAP_SYS_ADMIN for the admin  memory reserve
References: <20261118145217.2551053-5-mic@digikod.net>
In-Reply-To: <20261118145217.2551053-5-mic@digikod.net>

On Nov 18, 2026 =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net> wrote:
> 
> With vm.overcommit_memory=2, __vm_enough_memory() keeps the admin
> reserve for callers with CAP_SYS_ADMIN, which cap_vm_enough_memory()
> checks with cap_capable(), so a domain denying CAP_SYS_ADMIN cannot
> withhold this reserve, meant for an administrator to recover from memory
> exhaustion.
> 
> Add a Landlock vm_enough_memory hook that withholds the reserve when the
> domain denies CAP_SYS_ADMIN.  Like commoncap and SELinux, do not audit
> this check: it runs for every accounted mapping and only selects a
> limit.
> 
> Cc: Günther Noack <gnoack@google.com>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>
> Acked-by: Serge Hallyn (AMD) <sergeh@kernel.org>
> Reviewed-by: Günther Noack <gnoack@google.com>
> Fixes: 97c8386f1d74 ("landlock: Enforce capability restrictions")
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> Changes since v2:
> https://patch.msgid.link/20261117101157.2520463-5-mic@digikod.net
> - Shorten the commit message.
> - Add Günther Noack's Reviewed-by.
> 
> Changes since v1:
> https://patch.msgid.link/20261110202436.2408244-5-mic@digikod.net
> - Add Serge Hallyn's Acked-by.
> ---
>  security/landlock/cap.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

Reviewed-by: Paul Moore <paul@paul-moore.com>

--
paul-moore.com
