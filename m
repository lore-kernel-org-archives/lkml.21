Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585514;
	b=1gOIFIT28nUkcHya+e7OMNjBvbJVlHEpiN4+dVGXRvM2gMMBqdkOgKH8ZhV/aAyROHST
	 adF02o67yfo6rzcNum9uW/8Pao05JATsszs1LiqbGvJCOfw0te38B+2scUS9ctf9fjoO/
	 USCIQVDEAXEmst0To99p9RUGIPICipZgX8lQXYM6NsMy8dT3+EzgeS5Dh8uO3TBxBIP5i
	 pdUPdq/01G40VE2dKNwCaJXZ+4u11HooCzO+wO57xdW7/h1Xc+hrttWIuHqxDMQPxkKi2
	 2zhp7GffCq18fVOKm4w/Q/LPwqZSLfA+mtUbaEbwkAqtFvJAYLNU2zh2bI0luCxn1lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=;
	b=j/JmYCRD7PaseLlPa2CBToeIbSxRzho02aeKPGRkS+dOBaVcXGRnOKxo299giHFL2r0f
	 94Thkvk6TBbIhu96oL7fPPYmqNCwCy4968unFHgtLdAwMyrL38xeheqfffBlvF8F3Ah8N
	 RMXH6iHF9BFxxlDTWuSJ1lFvEAilMJpcSF3kYX86dMQmc1fKlwZdEVup3mf+HKtALCe5C
	 jhVSBiE+z5LJe9FQeTJ/yWS2ErDe9EO/TuSfp9KIXML1yCfzvwcwe0ShlIerxtw2wjxKt
	 LAYl7B/0Yo4f4sdEkmrRNFS5fp3bULcyMOje6DFel0uyOPcN0h7rjYv9QgYHjXijWuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/dGFzaO";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4CA606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4CA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/dGFzaO
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2713446f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585513; x=1797190313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=;
        b=R/dGFzaOdwt9cJrkeK4+wljr/36f5YU/7MC3BCvymLR8iT8eZ8g3RInRtE/1fpt56b
         rOhgIcbZ2K23mQ3PZ0S3z+e6lI7oFkO91nZqXwOnh9EWpv+hyFqGnp40KdJ5/OFzwG+6
         iUG5jIXzXmM592GQo0zmJzs/L05MZ/aTmI+VUC4xyrbl+5Bc/NX3BknX1CvZNXHgMoC5
         EG4LT+3i1uDxrqVMwkDyq2d/dd1aEs1io/zIf/rejpTy8mQ8UFuxfvJUKwBcr8fyyLTx
         xVkPSRLNMSx4zTPS6GjPd99CaopAks3rrviJRlK2cb3KfhVygHkTeDCqbpUaX81xFRqE
         HGdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585513; x=1797190313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=;
        b=VyaBGIcx8tBlj6WNqiHEYPUvVfKLNISd+nQAmDkOmnsWuP+VPW/CW/Ma2KLiYTwhR/
         ujILUTM9RYcSZurwlc127E30ZFvAbD1thw7xr1I7kgKi7BtJvuHVrNZKenf0OowobZ83
         HIEnOktBaWe0yB/0OEimor531cnScBspW6jGpFxuVuVFqmPc8B+lz4j9f+B5L8ChjFBz
         ++SMTVXBuyIU3jlqAJKnra1BIjcXtJdcVdkq/eNCBDKZGBDljaahRnvF6MPxZSIL6n1M
         FOs1xXBSpquC/BFvqmFMRLrYEo8jNoIAsq1RkmV+8340tjB/TyYM1HO4IhH7Fs3/95bk
         j/jg==
X-Forwarded-Encrypted: i=1; AL+hErGur4s2ypMpyWVEHIRfB0vpzy3cS9DCkIw5KFOTGB2RFI++4CpwP2rCW/aG1iNNfT+j2JL83AADlPofLaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzyPfNvpB7cTrwmDceF5VlmK3M7f6AF1bK2P/sBzlfcyx1tSWz
	CgmPJXt8pgaWsOvS2znceBpRjkjlf4j8THmRIV7NQyoRnhCibdHHvyrX
X-Gm-Gg: AZFdTZey6RqF7l71sCf0vh4sZgw/z245ExggsHLtVEK+dhwJFNrhGhmTELyYmaK3b4L
	XeDEvXzKCkRl1W3WrsLDXFuG3hoyOPt168am0khpLRICvXu7PUA/WJaYdwSdZcfE/DLmCbb8tAZ
	CavuHLj3xWvjDUGlD5CiNWV5ZWWu+RNZTPZHLHvXmhNJdc8l5+xG+sJPDJH2NKNW72bVmHRAvSN
	N6di8hhxVF2IkMm6N0afszz/z8AQDqzmnyuiDKzhl9PlTbFbepkEw0ljeK8q4Rm+WLTWKTdtyOK
	dRLi63tE2qzZhbhoxlehxIkyqv8d0IQalSdIzqTKEU5Oq43xg4CIy4zLdxdAfjiy3rN+/K1ag0T
	AALMFp+iPGtZrQNqrmgpt80kvcYG9PKCa/ukGTszcr/HVKNKYKRSQSvVxHG6UvrE2Ldtg7XKw4v
	KhaPv206eDI1/ooXMqdiBV/Tjc98C0O6gYfCapjlMXm87gCtEoKNzw9X4SHe5pe3Ayt0i0OoFpb
	MR2Pk/Iu5z2cJ5ReYvSjB8ndT8QiKLJ3lphbuIDTk3hKpuo4aBwZsyuYWJeN5Ol5ezBMGX6UUfD
	DcGtA8jrovOCsQU3uU0v8nMI2e8=
X-Received: by 2002:a5d:5550:0:b0:4a7:9630:7b57 with SMTP id ffacd0b85a97d-4d1ec16d42cmr12618507f8f.44.1796585512652;
        Sun, 06 Dec 2026 11:31:52 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm19151230f8f.18.2026.12.06.11.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:31:52 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: William Zhang <william.zhang@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
Date: Sun,  6 Dec 2026 20:31:44 +0100
Message-ID: <20261206193146.136175-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com> <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com> <20261206165727.71090-1-wafgo01@gmail.com> <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jie,

On Mon, 7 Dec 2026 at 01:47, Jie Feng <hjf3108@gmail.com> wrote:
> There is already a patch for additional CPUs, see:
> https://lore.kernel.org/linux-arm-kernel/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/
> https://lore.kernel.org/linux-arm-kernel/20261205080738.1477219-1-hjf3108@gmail.com/
>
> This patch can be dropped entirely.

Thanks, you are right. I was wrong about CFE, with the direct SGI from
Linus' patch only the target core wakes up, so no pen is needed.

I tested both patches on RT-AX56U, all 4 CPUs come up (4 boots). I
dropped my SMP patches, v2 is based on soc/next with your and Linus'
patch as prerequisites.

I sent my Tested-by to both patches.

Thanks,
Wadim
