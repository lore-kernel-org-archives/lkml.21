Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671853;
	b=R5cPIzVrkjzoHCYsPVKa+e4CQ87mWwgDg1u6fxKy9hOylon8Cob8TAvOn74KqLIyWrY5
	 /wzrVV1BrBvpALA7rqTvXl2QbCYhH6G25Itf/C+oaddX9KYH9ZBoMJbYE5XQ06t1+c9r6
	 barjZHHY/9cvWdm1cmvS+X9iy9aRIwAAB2z+uJFgOGbtesfL2XCu2SiGypFY/Jzy4+zip
	 5QdfqJQl0UZ55yp+SoA8lM4B7uMaL1PNpTaflsUiYoBD4096Uzvzg1TROyftn8ScfEJd9
	 D7FabfHKVTtqVwHDzLzJcqxfAJ61Eqir5CRBrkAojiCpLLcGxV68IKHp+1DNcpCjMUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
	b=L+fFQt49NpiodzedZvJ5VBuNcKzfBvoYrdcwTQJsCCpgWzI2sWemvXneY3cPmqRB5fYp
	 ZSQJWq5ipdUIghrHfCwLxvWsLkahmnL2Dx3QTtVM/6Ol72DJcWgc0aRzGXumBeSIlEGs3
	 l2HcpDur8ldMGwEFWH6p10Vfu8Mb6w8GXZLPw6qk06zog3gibe15x/hSHoHdIDaUegjxF
	 W2fbq3dU41ILYeH9CinFIJgshRvynGonD9Xc0X2h4fwWGTOiM+50G6pVaHrPgJco+qT3r
	 Ehk4BbZ0jr06uPYxLHya5zxodtAPH2N7GAKjHaIyLkG6uZhWVNTdZ2Mfv27tAuFcwMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQhU0eCs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BBE606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BBE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQhU0eCs
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681dae74a85so94080d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:17:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671852; cv=none;
        d=google.com; s=arc-20260327;
        b=kbdG0gGNXmp2cBkcp29ILzzIKBKbxMTW65K63tEkQ6xpP7Oku9bT/fGIPFfgR6Q8JG
         wOMV5dTWE1QE2qetHxBHtq59ScawaIm5Bn6wifjh9omx8udx1npwxj6bygoUS0kip5vF
         wLRPQ4ULIaD0hgi+dCfGc1kQJi0LTxsWV2LNg25r2MiowWqIgMMtmRQjZ4UNSHYQQAWJ
         4GFvczYgCj+dv4+MmDMwkixfUMyxIUHn3gyE5jFUdpAYi6vmn/xhqsUpO7XJgfIt+vJC
         jdBC3fn/JMAP50WNUFHkwDaztbiMvXK7SkUOSBB4IJRGO9eOISFftprt88bUg8PJKk6q
         FkQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        fh=qsplN8otDp1GhWjn8Bgq5eWQGo0sJil5sMUruTOgFGg=;
        b=Fjb1fUTq15bg4qO5Y0J1B63Kslzn9Qky/AsvoJ0/yF4I4tIdLj0LigIzfp5X55RfGW
         CSqeAlqz/UtxSKL8d5Qne+Q2aiyEhz5+E2wJIMaizBqZZrnkodI6wEtSNyFMgZb6YEWy
         FVMlFMeOPWrt31/sPuMZp6AvVRg4/q9O2lIHn9qj2Hqms5pDeERTVw1IW5zMOmUzKaWh
         pxT8NhC1h1SPOzHqQRNzmphaXZHWlLFImtRxBpKQ7kQNW1esgFplCp/kJYqu0VQ0KgEe
         gkrSZDBfvwcX6qMjhOH2IkantxA0HMnGMKYQ8NwT79/CM05x9uJLYI1NF5FtETRkSrf5
         7vzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671852; x=1798276652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        b=pQhU0eCsoRw3vb7Yf+bwEM+IAnxuQeJA/VCJWPDNQdxAjZZhcO2RsveijFeeUOlm1x
         h17RFCA1+pIjtqUEyE8gFeCiBc8/5N50Vuo+DHFo9kTlHhTnRQncgzxmNm5tIPmQZJV6
         JmJ5S1j3Hz4DwaAH3Hcu1PmufMqL0D6/soBr46APThgTAczdM4y1L8bZRCAvnOde5u7v
         wXsPQaIr3f20GYR4v34s0UnsuMa5atp51ZsLDznH5AgnNwmMG98Nc2S7SLrXo6h+VfCe
         OLAXY21wymHrmrUr/0Ze+fwX7diCS+RaUZBO4FhjLwk2CJ4JYaKXo5+v3bfcLT0/y2yS
         rDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671852; x=1798276652;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        b=jWAVmuOMfsho6ggjlB5YF0xiwHLp0eldRZfn1CViZq+X1+rkjBn+ecW5n18NotHa9W
         HxHRI5et3MoPSk6wW1+IZrouOsKsylWJFdSRtsOx9mE0m2mDa+2Sm3R3E6gQiK207+cX
         nEPbhnDqHWOe6Soag3YfcogFyCA9YG6KpgK4nt81Gq737A4XISRoGxOzxVbaCVAsvVXh
         0SBcvRFN5c/0jd8HXTpkPmUMC4CvZfX18ySBKGd/IDZ3UupXjaIjfAEqBO5YeX4MbG4I
         8K0ODb19XqgjI7vA2ulMMZFpOftxXKA7FQu63crCSdKPwqEfDghBlIe75OwglRoZ5l1H
         F3kA==
X-Forwarded-Encrypted: i=1; AL+hErH7hKv1QzksFbDhNtpx6Tny8+5HU5ilVZvrhbb/4AYOsOC84kXJsQ7CefkSQlUDFqAPrHs4waaEQbOgAPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJOKuElJCC7R6epxyLeoe8cfKfMskbfXljpRC8AaPXViEXmaW1
	PCJI2M13TqvQRcGSFfNKVnbja+Piov62XReyRAxIKlFHYvm94IfdchRY9uMqi0fA4FldKzU8lb+
	z2mTNoJlYzBGXPJ7Zjx7VeG0yAFQUAEA=
X-Gm-Gg: AZFdTZdVC1xs+IIEsfc2iNvca61kSzrzAUbzN9b5d3D7jenxM1W5AxZx0fKqSJ31Uf6
	OwGFaEolOEAE8o7+UY4mlMDGzUwGzUTtA4D00YR5vAzgiu4ZQ6Zrry/1Zv1IruGJjbvaaXVtlZ7
	0jdHgq4c9Ts5qfyxYj0AzdZuRRAad3fsCF++xi9Cv4emvuHtgdc1m6wpPO4Hlpwkxr3rSiE30Pp
	AoVvfTrZbwpnHf9ZYy7Q2xs0QH3vOv4pLFFas4sbZrU6rwbqG8N5zP/RrvuuXbeQEVONfX997Su
	Feal+n++Xp4y9i+6z9q3dOSZY6eGIUvI72OCOMtujwm6w/HIAwrZQYAzntfc9sMuxtGHLFhjo6Y
	D4Uw3zXp5NJ5OzOxaQbr331opdy4y8YA5qV+zfpX+XyRB3rOGstClZG9n+QkTM7mwdSClgbPfLl
	Gql0Vn
X-Received: by 2002:a05:690c:f8d:b0:8b5:6e9:2175 with SMTP id
 00721157ae682-8b8e33c2b07mr5081477b3.33.1797671852219; Sat, 19 Dec 2026
 01:17:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com> <179765572588.382735.10520326073756202851@kernel.org>
In-Reply-To: <179765572588.382735.10520326073756202851@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:17:18 +0800
X-Gm-Features: Aa3M54oghxdKWKC-6PU8nXfa8Lx9FmvCeShVNSGzOI-q2gBIlW_fOpzd76McjFM
Message-ID: <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: netdev-bot+sinfo@kernel.org
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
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

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
