Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294535;
	b=XlSM0tnzscWGpG2//Oj0Mjdn5W7S3M426b8e87f/pFOTe2sVocbYSZvPNk5tzMbrfqUS
	 QTIIdtHys/NWv3w0fbxJxlqzaNJi8mKk22xHXzjiBnObFQor87mnjl1+YUJ6APovUYSMf
	 ot/fI/0lYGlzd49H6KvtSDANoua0V0ERnUgTbCWcIz1KCAgqoTcPB5L4YnKZIEwOqL4Ve
	 dLmmiSuUGOEZFMht/NKzJNdj+osFCQfOwazxGHUZ55nfq23sC/dqmLGTr+4ROgeOkQNRJ
	 ybCY953dr/RKuUVjb3ZM7t6JxsE/pI1c7z3h2I+ffUcXhc9awkCBvDW5buEhYc0Icaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294535;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=5xg0X+X8QxNRtukm4M6/JCOh6sGg/jzDeC5AAB/3NVI=;
	b=Dl6K9KsBPpqZAi+W+wCcyKFb2qJL6Ax7TGsByHGuQ8XB9Udi+Y0qfKsP7dvd/2NAEUcM
	 uOkelZMSDbTRGyOfV6ael67kcTwWOdArPqIm+1Kbty26EWfQ/avmchluhEdCPpySvzf+g
	 hfXSnkrye4J8oeesVbMt/1FrJ83PnqBhVE2KE7l3rohPAc59L3I0c5QR/NF5jXa+FuTOF
	 HEZUq70oCzzPrSfciAnDWef88l8X0KcgiqnxIN0xW9F3kfaLDqMt2RPGkqOtjOtrBn6nq
	 36Q5er2kCBs7c95iYZXQQg6U5/++JVUDKlRfYOAO8wzrOOYZstUHwBh2JIs6Vull69g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8F3606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F8F3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7d2dbe5c4b0so5465882137.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:42:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294534; x=1796899334;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5xg0X+X8QxNRtukm4M6/JCOh6sGg/jzDeC5AAB/3NVI=;
        b=meA6J/uDDYUHQf8u0o3SWXtj4GI9IixAVAU82LpwbGPFKR6c1uScBi/k5E4etcQHGI
         JHmL8OKcp6KWTTNbgU9rj/qXQpZfURj1YO2Un246vYzMdq9Lw4Dd50vvhyA7Bf8O+Fd5
         o+zR0sC029SRoRFdDjelwmvF2WJT4Zuf8/PBIX3fmwlVYwh7M7ArmjSAmm8vaOcMnaxB
         KedMIbd3B6F0y3c0k3q5sfECUl8YUM/cegqt7o/iv7AkE8QjFIx0ESbHPA4LcTUTKW5A
         6LXzmRK2xN2xbFyMC5YTIK+MWENuv8kfSTfIQp1yyxUHiY3MPXTAPMO0SpbUKHvsRZEt
         9++g==
X-Forwarded-Encrypted: i=1; AL+hErF0ugzwo7xfxOpzwkvfr3/TvRjbtJkDoUi2qM242yFgm4Ll/eSUzmAxNIHcRoZhiPlQR5x7pEhk4maVpHM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6KI/rHG/HRuprI18hoyBclI/sW0ImXvAi2hKhuEuxJz1WZki7
	+c8Nsba0sGzz5H4ViMFbf1h1/BpS5qcogbaVCSkK6E1ZhTIr/Dq+fkpBTBDpTSRW
X-Gm-Gg: AZFdTZd1WGO5Q0IBkazLe6QsZbYt5JsO1OGxX0goA0cWiZYTyoX+LRcJiuNglNL1Dn8
	myDD9Sh6tnvCndPRs57t2g+p5barGZ4p7nJVWxhOPVlvIIK7w4+WPxGJdDQ5hbAZ7J5/rj+osL2
	igecLY+tXT5se/w2bysBoeGrnX2aqzDlKGwWIbCIJflF7jPMloK0V3b3Er3r+isJp6BMfkmhsnw
	HeyrN/zRIu4TPphyPU/T/n/g+t/iyHtraKr2jHpykyeEZQdfCHswEJjx18uddkwCRXnDMTo+RU7
	yRNhNznyZW7CVLjDLUmoZDz9aDo2Z6DdLaxWrCaUXCBjf/bPDE2TLZXyyWlPmtR8Ng2F3D/1OtY
	DEJAsLPpkRAqRyDu0kYzQppxuMrzYwRWRtjlQ/e+Wi4VSFGbaCwFQL/1yoQz/tIgp2btnlm0VeN
	JH7aj+Lhkb6a4MlCRWbeo/KpybCAwS62nWA7U/WfG+DrVLaR19cIgTCuszxaaOq1STV9h/pYEoT
	w5i7b4NcMI+A1Kpjd/X2MwL6acjXEa/7UFzcnYIE/vs2i01Am6B6TfTUSQ27XdnuvCMwksNcKxM
	nGBWzyGova4XOeFVTJQTn4mu1+4NuDoWLGnG1VFdfcpl3eF8yYht42ncHaIZVPCZ7DeldMjZRJz
	8OEpYKmdxgnI=
X-Received: by 2002:a05:6102:292a:b0:7cc:9f01:1378 with SMTP id ada2fe7eead31-7d7392a493emr27180582137.1.1796294534436;
        Thu, 03 Dec 2026 02:42:14 -0800 (PST)
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com. [209.85.217.44])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e8219b2esm43775032137.9.2026.12.03.02.42.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:42:13 -0800 (PST)
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7dad1e3e649so225792137.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:42:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErET/xoHCsIdFODjkzQgUpWGp4Y48+BsdSC5WEQVp1DvWEHERh3fdGL/5TZ/sqFNq+kZHLLcw+upc6Ks/9E=@vger.kernel.org
X-Received: by 2002:a05:6102:580a:b0:7cb:288a:b68b with SMTP id
 ada2fe7eead31-7d74432e4a1mr27076060137.37.1796294533397; Thu, 03 Dec 2026
 02:42:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261001094041.135697-1-biju.das.jz@bp.renesas.com> <20261001094041.135697-10-biju.das.jz@bp.renesas.com>
In-Reply-To: <20261001094041.135697-10-biju.das.jz@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:42:02 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWPbhTPf-bcs_92jUtBHXvJEmCSCe1R1oZ47ANU3+sacA@mail.gmail.com>
X-Gm-Features: Aa3M54oo8SCWxGHLQ9sdwLEMZFUr20enBsfEPnFpSN2DoB-jNtNvL6QsU3blF5c
Message-ID: <CAMuHMdWPbhTPf-bcs_92jUtBHXvJEmCSCe1R1oZ47ANU3+sacA@mail.gmail.com>
Subject: Re: [PATCH v5 9/9] arm64: dts: renesas: Add LVDS overlay for RZ/G3L
 SMARC EVK with ITE6263
To: Biju <biju.das.au@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Biju Das <biju.das.jz@bp.renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 1 Oct 2026 at 11:40, Biju <biju.das.au@gmail.com> wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add a Device Tree overlay (r9a08g046l48-smarc-lvds-ite6263.dtso) for the
> RZ/G3L (R9A08G046) SMARC EVK board to support LVDS-to-HDMI output via the
> ITE 6263 HDMI transmitter.
>
> The overlay enables the LVDS controller and the display unit (DU/LCDC),
> and configures the ITE6263 on I2C2.
>
> Update the Makefile to build the overlay as both a standalone .dtbo and
> a composite .dtb (base DTB + overlay).
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> v4->v5:
>  * No change.
> v3->v4:
>  * Updated license header.
>  * Dropped reg_1v8 and reg_3v3 nodes as they are redundant.
>  * Renamed it6263 node name from it6263 to hdmi.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
