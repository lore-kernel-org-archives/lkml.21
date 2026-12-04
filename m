Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.156.171.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427620;
	b=Wt1hu6XoehKxVGa7jfU4QOtGzTG3FhNyASCf1tfGMVxOOgGutdsGJcUBsBarcNXjUt+d
	 QgTmicAUqcNW70Xr2yfx0aTVQajkfgqIpanZMxyOU2Clw/YEeS6xxjlT70PUW6QtDojnd
	 ZlRTfzIijcwmQLkwDU4O3vg7jv92tQZHNujKYcFiEJ/S430k1XPBR67J7K3ri0QULlZpe
	 8mZfh1j4nC5Y0xA/zFBpfb8vS1CCYOb3toPUGX1SNTDTlBEHpyvLQh6Bney/gPDQAxZjB
	 Hew185ywHS2LGMv14vnpAuC7I0bloFfaYCtzQfoQthA0LyFIHIfb5ZYDfW0U5HlM73A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427620;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Received-SPF:
	 Received:X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-PPP-Message-ID:X-PPP-Vhost:X-Virus-Scanned:
	 X-Virus-Status;
	bh=7Rpst0npO5EOT1iAowl4RsubD9DwcAAqZY6t8XoDma0=;
	b=gW8yeggwSH1sbL4jOMaoO8xfegOOdjRhY9jtiSD6ShB1ssPUojDoC2AaUGuPqKYuXd66
	 M69mARTSdniCutvUj58pZAAB4ymJfFouZPJuxzmWenawP2JtR8pBsmDcnRJWM145dUzkD
	 gpm3FCGEQnLsYu3Lkz1Ws3Y78xAzO4Cv4JKNiNOA9eqYNkspIxXPDLvaHguiaQkieun6c
	 z7ip2Cj7LE3Iw2r7NsGav569gRaZJS2ugshZdTVdWGEryODaIvX+CZiggSsL45A9HSF4S
	 AKciH6JnTBgsyi5PEyfV0j1OFNjNdx9WvEWXJq6LmEkEZkmqu8mVwcppJmzSDNdjojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=antheas.dev;
	spf=pass smtp.mailfrom=antheas.dev;
	dkim=pass header.d=antheas.dev header.i=@antheas.dev header.a=rsa-sha256 header.s=default header.b=YbZPuZNA;
	arc=none smtp.remote-ip=178.156.171.147
Received: from relay13.grserver.gr (relay13.grserver.gr [178.156.171.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F89606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F89606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=antheas.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=antheas.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=antheas.dev header.i=@antheas.dev header.a=rsa-sha256 header.s=default header.b=YbZPuZNA
Received: from relay13 (localhost [127.0.0.1])
	by relay13.grserver.gr (Proxmox) with ESMTP id 7D0F05DFB2
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 01:40:11 +0200 (EET)
Received: from linux3247.grserver.gr (linux3247.grserver.gr [213.158.90.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by relay13.grserver.gr (Proxmox) with ESMTPS id 0B73A5DFAA
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 01:40:11 +0200 (EET)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	by linux3247.grserver.gr (Postfix) with ESMTPSA id C2FA81FDFF7
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:40:09 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=antheas.dev;
	s=default; t=1796427610;
	bh=7Rpst0npO5EOT1iAowl4RsubD9DwcAAqZY6t8XoDma0=;
	h=Received:From:Subject:To;
	b=YbZPuZNArS7GiHEFzwVg1eNY8y9fHKvf7hUECGRn9ZIhTKJhDuMpBxgNjVxUeDPNP
	 F1ed8lvVczLA02v5oJmrvnVS+7bAkj1QEVESSEN+0fWSuhV9VMkorGhPWCkQ2ayB7N
	 YVZoxp470E1eWqK5cRuZQe22ctQkdPIv4O+N1IONzVwIjiIPE02vFpSAk4uRwJ7u8p
	 MbFCHI7B9wS8/RHt+2+p7vw1tdW2fbAwkRxU9TxTHoneavbzat0DPBEZ+PGTpYjCUx
	 Uee9CccndfHDL82JwulWm9ILCJzrjzIO6B+6BSqtIwPMN5OAc/xC8Qx0sxSbY/9TLU
	 S/RjKMVex8VBg==
Authentication-Results: linux3247.grserver.gr;
        spf=pass (sender IP is 209.85.214.169) smtp.mailfrom=lkml@antheas.dev smtp.helo=mail-pl1-f169.google.com
Received-SPF: pass (linux3247.grserver.gr: connection is authenticated)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f1d18fbb98so6668325ad.3
        for <linux-kernel@vger.kernel.org>;
 Fri, 04 Dec 2026 15:40:09 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErHrPQvlGld1vNIgv6AxE11Q9NFFerB4XIXQGc8nkrRKSNq7BfD60L7J4ylxwOvRainSNIdTcRLdI8VrVGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkR+hl1DqokgNcw10La59GiRyQ10Q9yQ4ZPEjRn1/DdYS/MWSs
	GnAVq1NP0zXGCSaOgtnlQPx9SHSj7OgtrO9ucU2wOl1e/Lwr9Btjfiu71CgdxFaHtTbL/GK4Rg+
	Mpz9RQLv9kRY5LJ2xaGDmXXHuAq/CNao=
X-Received: by 2002:a17:903:41c3:b0:2ed:379:159f with SMTP id
 d9443c01a7336-2f1ba139d91mr30999485ad.20.1796427608403; Fri, 04 Dec 2026
 15:40:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122184337.6551-1-mstoretv@cern.ch>
 <179642739300.1649732.12686872861267546062.b4-ty@b4>
In-Reply-To: <179642739300.1649732.12686872861267546062.b4-ty@b4>
From: Antheas Kapenekakis <lkml@antheas.dev>
Date: Sat, 5 Dec 2026 00:39:57 +0100
X-Gmail-Original-Message-ID: 
 <CAGwozwGG78C6kzss_BmPLkrm-0hGJu20nABFoocNh7iKnT9Y3w@mail.gmail.com>
X-Gm-Features: Aa3M54q_jUrblvrUoTtX7ao-bmooPt5DYKo48FU9GM467mvpQWAoR7S5m5XFo2w
Message-ID: 
 <CAGwozwGG78C6kzss_BmPLkrm-0hGJu20nABFoocNh7iKnT9Y3w@mail.gmail.com>
Subject: Re: (subset) [PATCH v9 0/3] Add initial DTS for Samsung Galaxy Book4
 Edge
To: Bjorn Andersson <andersson@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	Maxim Storetvedt <mstoretv@cern.ch>, marcus@nazgul.ch,
 marijn.suijten@somainline.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, abel.vesa@oss.qualcomm.com, johan@kernel.org,
	konradybcio@kernel.org, kirill@korins.ky
Content-Type: text/plain; charset="UTF-8"
X-PPP-Message-ID: 
 <179642761000.3485045.8032196296880843686@linux3247.grserver.gr>
X-PPP-Vhost: antheas.dev
X-Virus-Scanned: clamav-milter 1.4.7 at linux3247.grserver.gr
X-Virus-Status: Clean

Hi Bjorn,
if it is not too late since I spent time reviewing the series

Reviewed-by: Antheas Kapenekakis <lkml@antheas.dev>

Sorry, I have been busy lately

Best,
Antheas

On Sat, 5 Dec 2026 at 00:37, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 22 Nov 2026 19:43:17 +0100, Maxim Storetvedt wrote:
> > This patch introduces devicetrees to support the hamoa Samsung Galaxy Book4
> > Edge, and includes the X1E80100 14-inch SKU and X1E84100 16-inch SKU.
> >
> > It continues the earlier patch series started by Marcus Glocker, and the
> > previously submitted v8 [1].
> >
> > Supported:
> > - Keyboard
> > - Touchpad
> > - USB C (as init by firmware only)
> > - USB A (on 16 inch)
> > - Display
> > - HDMI
> > - WiFi
> > - Bluetooth
> > - ADSP / CDSP
> > - GPU
> > - UFS
> > - Suspend
> > - Touchscreen
> >
> > [...]
>
> Applied, thanks!
>
> [2/3] firmware: qcom: scm: Allow QSEECOM on the Samsung Galaxy Book4 Edge
>       commit: b1e89add14cb737362e6ad117544495d73d71af1
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>
>

