Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796741032;
	b=0yyNkbRJ3Y7QsnHqJ/Bepzc/R1ZWjJIb9sbZ8M4R+B6LEZp915stpD3wCP60L7O0ustW
	 0xdcPV5HnRPIme5F8wDRwfw3jfk/YbRvD2xKbfwwPkX4/wB6xvngFnx/VPIPh2GTrGB1f
	 X4+OfSMqHyHW5U3eA48Vv9Idv+WB6iEX2jfLIfnX8RlJFwbvkgf9Q3RpQi2O4Vv6rtur/
	 1RNMn5+JUsWxvcuLv7ks7eLRb6CTWsjLA1h/Fl1bkWXjtvEFp+eKXiXIXsSe8beW24i3R
	 Xx/TbrTMDZyA8PsuiY+msJEfp8GyiUDBbKw1Pgoxq9AfIe7nJp8ApmikJs8xwye/7pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
	b=uW506TEExmF2gYYgoxo4co8J4nsFK8UEwymHCx6LDw4/iAzouRN6jCymWtYd/7ixR7br
	 kEJ/dTLxi86JvWSfUbiXyIZICH5zvxsg5Yx1dY6PSJCFoPdnO06qqxD3N4c77KjNFlUwG
	 gjYU3H0LPco7bkCI8mzxWnzpsFMcu31GJ5pKXhNWHZFupoziND1/KMFVMdXyzd1BPsc8G
	 Slrqn3TpZ0olVlTA5Ew8BBUhtzCcgbq4TgZnVm/VRDuKvIuRvYI2QOr4ea5jH2LfWQQlC
	 ODBNP7fvn0pvKw7ET6MKK3EY8TA22mIq5gYHR4yrzpz0J+4fz2Tqwd5dY6EUHnURF8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tZrRr/3l";
	arc=fail smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284C6606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 284C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZrRr/3l
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8629ef8613aso384714a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:43:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796741031; cv=none;
        d=google.com; s=arc-20260327;
        b=hWeKU0OJnoT2/PqJ9hQi6esYM+aFt0P19QpT7r9TX+vAsHS0UGx0fJyjKnxqLpgZsz
         GsxU8vgFMPU0K5sgZuqWENVo6OP3LwCaqJ8ewybVtlV7HzcrHUAbHe0tbuDh++fZCUrg
         Wg8uOhsO59IAhxtcJwI2tTp3z1wO/IAaUij64Aynkqnyr+bWtj7z6AZkr3Y7aNfHzJFM
         SAh7+sc9/D7kANXeKsemkWRVybsXddPsk5zNN+3baHB1UP6t2PtHDirN3Rhx9T8GzRbV
         hfM/uKv5Y+2jSdSoplWU3oXIlqY1ISZunyti2bV3iJYE18ulbEXMKy5yHs437jFZYgHC
         1t7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        fh=efA/7KwMOOM5NgC2aYscfdgkZcTb8yQT2bkhJxFP99g=;
        b=W/TJ2V72OK1EEHzI+XHLaoTBOdKWaeT4m4H9p57L9/30ORWV8v2tMNC44kVotoN73N
         p4untg1leECoPCb0+GRbxPuH0/S+D/ezQSfp8bpQVQOF47YAa9EHLduvcLXTxxXXahNG
         FlL4tL24yzv7yVA6dqxEMEYwU0FZ7UVtOGXuAm72FOWMW9fA5/0L/b5n+mDw4EMJa2ws
         NbXsE3tiS8H5mqRujH9CD8vmuUzZYLPUwY7j/J3eLKwHx36XoilaQBYiwk2vZrXrCEJD
         /PHazq8bzgluJlrTeLqx20AQV2vfvk2RMZE0vsO9sLcAWCL6US7H//DC1hJaRMjokMwC
         E4iQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796741031; x=1797345831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        b=tZrRr/3lRY2XrVGisdX6Ztjoomb+S4wUbq2qpQ9dL6AmaYtm7Ci0e9/CRh6UzKi6ve
         6NFf39/mDWkxzE4EkmNcsPdxn2JQsKqS/PTTPt06J71MJL42zrUY/KOr/FwFUKedum2q
         1q0ai1nz7j53rNkSYTNFcHk5pgFeY28fY9m2Hm32D05yQBrehujOYZCgSS/lCwR0oita
         6mTw3i/kEDYIua8A6/ysw7nRvLdBpH8sArXlqjXn5MfyUgpN34jqBCTCEqrNNPRXqVSG
         h0brHILiCGA+og7lFTXth/IMcPdpMJYRTod7Xb5H3f7akLjigsNPi5660ePHAJ7YHaWR
         oi4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741031; x=1797345831;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        b=BuCNpiFFNz0G85eMXABN3DMgmQx6dum4wBt+zP3LWaJXiNwctFxpsTxDJhUkcnOSEi
         4HnKDPsY94Cc304vxuPYD/tOJCJbR3UTmtkGclbaVvtuWA5/53MKLBx9EUu34hSPxSiq
         88mo20nZQ1GJmmLcXJnvNJBsJg27PFc1VajZfBirNOztDcdcAPPyspZdyqKrNMXh2hjj
         gPUtyd6MNaTpEjMwcPjW19Rfx57x+W8aI+bJjaJuK9X54s8/Z3A5exx38XWoZh8PZmcO
         CTVCs/MaFsGU5KcTg3amREOxpXrfKW8dohN3qlDrBP8HvKKllQXZjnryu2vYBB986Kix
         oELA==
X-Forwarded-Encrypted: i=1; AL+hErF+DQezwaifI2WbcJfw7IVciz6ZJ7FEpbMI/Hq+HiiwTPFGPPThBNwIbHzNof8RCP0Nmrdc1hFep+KR/SM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HMzjIjTCieZ4OD79rzmi03HD5htoyMiWmbXVHYaMV5YgM+L/l
	9RuzMyiufeCAcMmBw+eZ6ae08PILHuQVLVkxD/GLoSx2rWCppyckJtM3JUmHf3mSThRJE5XbrM0
	p1dAm00RzPvMHOx3p+mipiZNkCMeUssA=
X-Gm-Gg: AZFdTZeRdnrLcz/cmg0mwf8uLely3G/fi7wjx3eHURub+JnEk1mF4uK5G3LEDo49qoF
	LQtDY1Wbn9ScMRpXujA8eirgx9JQPrej0U4/skRdaEwlGPSEmwc8A7ZQDYSSjCx1a2ihep1E6NU
	nVPxEZ5lEfd5qbVoCYzu6UauIYPmdhYcW+vJYufaOTYSdpMgVkShATZCfUsJD2CDAikLdlbtS0q
	+bDbrKZXTZKcp1OCfeK6refidoYOffS4LBr6B/21zB7oFtvNWXUWXh/q0V1fuEB6jkbWlb495J8
	2eeVQSte+I4YdHRaooNQYQf+1Z2nL7KaE50BBC3Siu67vlMolmp3GHsWoMB0RT72NgQQZDoqyuX
	TaAVYnQy8ZBzUnlWrqBmxAUinhiw62Top4TNd
X-Received: by 2002:a05:6830:4c0c:b0:862:f05c:2fd with SMTP id
 46e09a7af769-863f891bad9mr12650284a34.3.1796741031085; Tue, 08 Dec 2026
 06:43:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com> <179673647489.3307.14211419385270325265@kernel.org>
In-Reply-To: <179673647489.3307.14211419385270325265@kernel.org>
From: Zhi-Jun You <hujy652@gmail.com>
Date: Tue, 8 Dec 2026 22:43:42 +0800
X-Gm-Features: Aa3M54r8LZ1RJgz9z8tzbGEdiCKsa8mGreZ5fgJa6zpoKQxdD6lfEoAlMRVsBMU
Message-ID: <CAHGaMk9Cx39n=7Z465u7c66txmRLEU+dq+n5HaU0shXPn39VAw@mail.gmail.com>
Subject: Re: [PATCH net v3] net: ethernet: mtk_wed: fix double free with mtk_wed_free_rx_buffer
To: netdev-bot+sinfo@kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Sujuan Chen <sujuan.chen@mediatek.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 9:27=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

It was found by Sashiko but this is reachable.
On WED v3 this could be easily triggered just by issuing SER.

>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.

Tested on mt7986(WEDv2).
Don't have a WEDv3 to test.

Zhi-Jun

>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
