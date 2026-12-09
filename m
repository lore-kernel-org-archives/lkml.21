Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824568;
	b=uEi7TVB/8UYVXcWUlcc99uHwg0h/ITn6Y+H23evdiQruPAdyRcK6Fm7Z6gXCi0D9B1aG
	 VFAT1+Ks2Q8QRNthIbi3dImzMvNEqUIFI+FRjmzvKkvuuQKSaOSgYdby3Q+CcviMB2AkM
	 M2V2lv/r90w10DvT+5S31klY7YgAgBDCFTsGInnc5yeNCHQZKxCRNwA7PEsqvEm0OZgFx
	 i9JoSNZYF7ePaGTOJgMvigPana8QXh/m8Mlkkc3c5stQrE0MyL4eoNTU2d7j0DOY3kh0F
	 jnnps/MrFotaIV+gFausKh+o7aR6iyunPWxHXtripHq16UY8X5zd+qkrvzD2sS6HWKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=x4IWRBUiKbN7Yw42Z4mvXhyfv36Hhv/lGJ8YDVv5TDs=;
	b=nj0Xb1jq1NtmbMDNik3p5frKMdE1wrVp+P/AZcnZXNglgDIf58USNBInRmkkiEziqWmo
	 2wA17BbrbCv/lHg/M+kD+cU2gqDDwSVGXhPqtB22VpBIIY1j3N93to4fxmqOzR8prAdim
	 VNybXiWuxT9bnfe/NexOYn8KeJQ69F6JE+rxFsSgvyX2b+/66VVPaImJewmjQ6vg8H5rI
	 f4LsGs0n4Uzw+A7sIxvTO1tAa3AUFGitI14A1zhDHiMDxvytm9cVLxybHdOyadRrzuEHu
	 DsUEvjBO4T6MKvg+0+o2WC1xP7DRuAvglYnhy4cpn/6gvIStdVSq/Dyq4d2Iu/OejYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=etGoYgLc;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E6D606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E6D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=etGoYgLc
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so7467615e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796824566; x=1797429366; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x4IWRBUiKbN7Yw42Z4mvXhyfv36Hhv/lGJ8YDVv5TDs=;
        b=etGoYgLc1v6umGdA0WVtATcxW7+MpF9RseEPnumxMfYdV2W0/0HUhOCnBZ8vCZkSgK
         TqvpTvJ7xN0rvj2G5UGTysjlneUCAjRERk/0+vW9vwuh7N1jHOLXZJd+tZGOYQYjH3r2
         kj1X4sieId6dPW6CZeVxKPyLWGzbrDIsBF+YkVA7NMchgplPuteFXjmmzIHIjccWhxYB
         RTLQkZFF/GSncBuqaCAfjkMmXUbjRUb2fUfBVWvRvsKq0uwxFcsVyHp3uBmJRnGny1qi
         IdemOUru0lOyfsfuv7ZrV7qnXvbs8MZ+TI7ktuyGoNU74i2QJ3/obp9TnA9X4Nn1q1WV
         ESdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824566; x=1797429366;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4IWRBUiKbN7Yw42Z4mvXhyfv36Hhv/lGJ8YDVv5TDs=;
        b=iaaMG/JO+rLacqf5ECstz1eaqg6bj+VBlGitU9/sDVusUVcq8/bWV6yNDZE/oLe3PT
         C3q+JJ1TEKmo48xVUMEbIuq3zs/2sdB9hploqXqaDnok7narbWZkN7jRzR7dl74dkHVQ
         OLwbxRIwexNvMx/oWRHX0QHORDWxHVJCRbEQr66EJ6HqTR1uAmtllXGQplcgEEHdXavN
         TaHQtsGPFFGx3pGj44dLbJI9hYJaJJRPwDxgkpLdT4lm6/QybzN5QVM8CjXiPwQe8AvX
         ViPhPrZ/OU5A+OT6lj6ALzTKd1lV91bhngrCFpT/syCjDjt08D/w+q/6P/b6uTinHpF5
         E+8A==
X-Forwarded-Encrypted: i=1; AL+hErFk2DmA6fXUM8DzHjQ04TuWLGnSpm0BpnnGaQ/4ND/mzPmArh/x/X2B95b1ww3dpJ9lA9QeNZ6rus1xPhg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0rEuD4GdsPjuhrPHKlbXw1euqSqo/Hb1oKw1nH4tMT1kCaUC3
	+G+4eXaNs+m5IXijphy3BD/5RoaDRuBCjHTEFKohuu/brZBUCdtRk3rya3jhV614oQ==
X-Gm-Gg: AZFdTZemWHcfyC4JUljD00wzf9dgsXmYUBdPJUCUyIPKLU/E7fWAf6KcLQOjIz8d+mD
	NNtilO8euy5FOwuDSu+D8S+fU5Rf0ieTmhBm4RPIu0PgdIrIu/PMgUaNHp2Su7UiC8BTJyE6zlA
	MpiFHpp6GK0dnd9GaSH6PdrGjvrvPBK7LWM6gThWh1GWyIFFvSXdHqb010eactkgIGWJ9Y6VaiK
	JIaey0DGgJcnBlCThXrK0m7HSCiQ/+tg62G4dT1PAEcXzWa3YNkJOdwaXyInCbt4IfB5C0I9zTr
	69N97beeC28iqdsP4NNP9ZVf2712WJ16D5Uev+CPD1Mcrwt6zMOXzDi5M0UZzSEklRyySZm0qfh
	kRCRCWPdyfzuQACnMF3OhqA12NUahfh9JRsFObnWRKHBHiqECCm5zG9JB+qVa3HgYE+g2hglrWU
	IFGBIUMvHgGprDGWdrjproT/OWIpX8ub8TghNfpUgutPZFAq4urQdTKHER1I7UySeNb3kudSzGF
	N9Fyg+oP6sTGXm0hXWJ/trsk0G6QyL9F9sMCJ6yhQCRdxY3gm8FF0PsyjC44rckTeSxULm1A0Fx
	7BkZ3/ySdkSR/EZd7j8mdpzwOtGl+3HY/A==
X-Received: by 2002:a05:600c:19d0:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bc0ed48d1fmr50505435e9.28.1796824565902;
        Wed, 09 Dec 2026 05:56:05 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d8ffd9sm37284655e9.3.2026.12.09.05.56.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:56:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 14:56:03 +0100
Message-Id: <DNG95D3ZS947.AHUB22BVRBN@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>, "Michal Gorlas"
 <michal.gorlas@9elements.com>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, "Georg Hackel"
 <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next 4/5] net: ethernet: add HPE GXP UMAC driver
X-Mailer: aerc 0.22.0
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
 <20261205-umac-v1-4-0796aa6e51c7@9elements.com>
 <d5596001-c5b5-4862-b42a-4e5abd3d8a02@lunn.ch>
 <DNEJBBJAD3BQ.36602C0D95YF9@9elements.com>
 <facbff24-b14d-4561-80a9-a14e3926d0ad@lunn.ch>
In-Reply-To: <facbff24-b14d-4561-80a9-a14e3926d0ad@lunn.ch>

On Tue Dec 8, 2026 at 11:14 PM CET, Andrew Lunn wrote:
> On Mon, Dec 07, 2026 at 02:28:41PM +0100, Michal Gorlas wrote:
>> On Sun Dec 6, 2026 at 4:26 AM CET, Andrew Lunn wrote:
>> >> +	/* For phylink ops */
>> >> +	struct mutex cfg_lock;
>> >
>> > phylink does its own locking. What is this actually protecting.
>> >
>>=20
>> Thte MAC configuration itself.
>
> So please correct the comment. I _guess_ this comment is here because
> of checkpatch? It want the locks documented. You can list the
> registers which are being protected for example.

Will do.
