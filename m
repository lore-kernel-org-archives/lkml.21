Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117603;
	b=5K2y/GUvpWDUN6BfIbtozV1RPtNRYjl78zQrwC/FG6UoPbVNGPUCOC0gWg3jwMLl5/ny
	 2jhT0OMdXlSFSZZD1LuDYGWtGmCmc0HqorT8KHhXPPYC66D5bGp6Iz10ZO5kWykMeoD4V
	 KwgSml7FHY/HvITMb/cqNnH7lDcxl+S3Hl/ekoUHZenXU1cFDGkd8eCbhjitK9jA2qhOV
	 RY60Hqt1Gb95x4vxiuCFi4xFQp2h4L4bSG73Mf6tw6CQHu6pPOZtFi6lBWPBTzCg/KAPU
	 9JBZzHvIXCiDXrXB1LjlvUpv1WhJIMplGi9bAQS7F2eEKdOBPcI8KGNCPiH9do+GvuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117603;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=dq+ID7FAtdcljZ4POSlCeUgAZFqcMYg/JPsUedQ4tyI=;
	b=Fp7iZ7Za5lpC3/xcglRghj1hQcaPC1t3hC5fwMqa8dcpU0NZ/zB2aoR415MghWqGQdI9
	 KrENODFelXDKaBoqCdWMB5FtrF6LrxQh+egumQ6SC1O3c+V9k47/m/44TQc5DD0wsxbTl
	 fSVXcsTHIJV3PpgKzARMf0Q3AzRwI0pnvGJxPQ1Hhhrmysec9TBwSufraOSSjcx+a2xSA
	 J78WQghQN0Ppbp3vZP/4u72nw7NPG3xv8LJkMNd+DwlCTROAcPAq88U8wBRPMgs4BmcEy
	 aL7tsypm5PL6sgoY9L4MIcniVn9ll/z8Wp65XsF5x7bZ1ezOPWM8m28UEj0BPEd/SaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEB3606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-843cf077f10so15834625a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:33:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117602; x=1796722402;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dq+ID7FAtdcljZ4POSlCeUgAZFqcMYg/JPsUedQ4tyI=;
        b=Q+ILj3We7l7T1ILndCYzUWIBP/8QZEflyWhyzB9tvBRZ0ERBSHLxo6gOzNsIpYqle4
         tujG7xy5W3ea8ncvrkBWwLmYVDOzAlZIWa7bfL4YxTSojc4iQT2hsgyglCoegT0xy3Gp
         assVyxAHyf0uxlcwYFPC8bDGazQtZf/kprARaxYHSt3TP1qji+lvLoqUihSRE/weRYd2
         7N3rmidfIKTOiS1bDaotIOyqjcO2nJs7bLqr7bm/1yVXGs87GYTik8LPy1egx7eySS6G
         4z9KNLsyVim6Zmp4Wn3J1/7V1kXZS7UpfSsA/hundN6wL5fqyGNjoEvxuX8sqqcpMeb/
         ZaFQ==
X-Forwarded-Encrypted: i=1; AL+hErGh9tXKweRLKXsFrjC8tlRBcqiI+TgrAB5Q7CmHDZp2SU6odwKlihe2SGJxQ2o1lYSyXsz4FyoQzA7ypZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9N3wQnuIZf1nkDXjECwcKBz8v6Zwn5ZbkZrZvIFiO0WnqOxR81
	VuOQV6ykYXc6GmYWSRzYN+ydDNNB4JTeheQJi6pycPEyyluleaUqSXanfQ6z1aLI
X-Gm-Gg: AZFdTZcMw9KHHspBkRplZmJOg9WMhvfG6XQ5rhjT4Ztthdz8GWe8mbb7Xwyw6m9JUe+
	kaBfWmiLL/1G5y5kpU0AWa+OYaD8QaoRd7wl5ve52v2QJ2TkvPP6ELZz1eR07Kqe0Qds8c3v1qA
	JDUiefA6vYY5C0vpJM0P6mX1mfqCFRPpnVg85v2tKuEJziImRLHpzYW3XOCFkxKIO4k8VapGHgf
	JRqePvsnmu2RLf0/u+pZsb7dbuY+3D10JsjR5uhREuII4nB23X4hFj6un0tTPvPlEqceUeodBC2
	IZPsvKwBe3wmcsvCGDZuDFG6vo4nssvh8ylX8zJY2CWsp2di4t1lK1VsTovJGNUC+34ZXAAxD3v
	ytnvCOt/L+KnJLgK6XLc9ujpbaX/MWUTj1K0PdILZT2Yq+p3Eu0F6cne8GkB3x1LQc6YxTtvGd+
	u7WL/JA6HGEZqYzWvDXPuutfN8L4Nhg6t41tTCPF1iStbTbExZP6/Nl3KgHP1L9pQsedm5YwNlT
	R/O/QYqvpQucMAE5C+39cW+Ku77eyRhpZon5S++w8wwhAu3yiOAuZZVqH0i2cOL/SHHHUuxIoQm
	mdNXPLNMZ8ZFIX+TmBv2SQsTXcObuuqLMGTysmB4gUowKyS+B04nHDS6wdoXYWoDUI3xaSTFYro
	1bQ9PQ9bGwP6CwXVPysSoSjvBiNwasT8lBTKknce73hUqe5k=
X-Received: by 2002:a05:6830:34aa:b0:862:ac8c:2078 with SMTP id 46e09a7af769-8631562224fmr42658189a34.9.1796117602553;
        Tue, 01 Dec 2026 01:33:22 -0800 (PST)
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com. [209.85.160.47])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f3964sm25471330a34.14.2026.12.01.01.33.21
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:33:22 -0800 (PST)
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-490d838b425so4867586fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:33:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEn+GNvxKbhdsHuXqbHMApeCfbCQVK+K/b7LBEz5CzU6VUaiDpdIgB/ZUIjpYIbeQxXoKu1ZD1evFwFWLg=@vger.kernel.org
X-Received: by 2002:a05:7301:c00f:b0:387:7d6:a91e with SMTP id
 5a478bee46e88-38707d6aaecmr7246716eec.6.1796117103856; Tue, 01 Dec 2026
 01:25:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev> <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
In-Reply-To: <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:24:52 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
X-Gm-Features: Aa3M54piLGfsUZiVGYRGgG0UxIZPAp_tFvd7hj2a3w5ycBdf4GzlYmKfipy463w
Message-ID: <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
Subject: Re: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under phylink
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Maxime,

On 12/1/26, Maxime Chevallier wrote:
> I haven't looked too much into that part yet, but this seems like a shortcoming
> in phylink itself. Can you look into why phylink behaves this way, and
> if there's no justification, maybe address this in phylink ?

I looked, and it is on purpose. When phylink gained EEE management in
03abf2a7c654 ("net: phylink: add EEE management"), it kept the old
behavior for MACs without the LPI operations, since those may still
handle EEE themselves and pass get_eee/set_eee straight to the PHY.
Disabling EEE in the PHY would break them. The same commit describes
providing the operations with no LPI capabilities as the way for a MAC
to say it has no EEE, which is what this patch does.

Thanks,
Joseph
