Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796935190;
	b=TnHE2KRGNlFc0Lgd+A/2yO2eWgDOeKtTCeTbx4kEbQPc7YHzeXnIMAcMzYv+DBY1Av0M
	 SRjqas8henInLBqYCv8QBdx08UUeLgJlbDqXDAe6lXaNFEP1oYNirlHzBV9kC+6l/RIMx
	 W34tblHxzGuSWFAHKcNsCx9InAvdxbhmDqDBb/z69vxmCFIm+JkTHUDiXPNxV+I5K6t3w
	 iI9WRaUVJanT3MeknBoWfHbOqD0PjsV+0r5+sBKyeTsiK6V7yrT02QSyETIdNE8fdFM+y
	 9ZlpnkM8sC8f1EkKUHxklz5Ae7wZz5wHxIWnJgsmfxcYQApeRIx+9JbjvbBKpYWiFvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d4eZNja5fWso1gG38qzXJtjK2S3CumJJBq4jh+zZ+Qc=;
	b=Dy2NeGKM4xp/Nvw7zOgZGcWCk1+O8EnKrvBN4juGrUjo6PSss83Imgh2eyFcFPanDe3j
	 zC3uWgNaaEQ3vMDIIYetwbhwk9CLcy1Ludu+9mxxnSNQEJPuDaVpLjnLblJKmyRtCaKko
	 IpE4lCpfvZIL+0dkDmpOiy6PO//gjXStEnUnWwrOfvMA3Yz+voLm3HNkGAH8ChkiMswmQ
	 ujwgcmoWTIae8IbklOmSr02hDDqXB8adktFJ5nGqWyH1x0WJPfJyaLvYV/s4CaE+npJSA
	 krN6zDZ1MiWifDfizm9F+omVMOTe7gcoiQOwYN3y4c77k0BwECVnlu4wABCmH7zMNdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaCMv+GF;
	arc=fail smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA16606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaCMv+GF
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4f4095a7aso2355887b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:39:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796935189; cv=none;
        d=google.com; s=arc-20260327;
        b=B67fHlm8Z0KjBdV3Dm9NycszmbUybI9lxxolrxS8Pu4j2ccm04eaQpxliQPtVEp+de
         8Km2WKctiP427LMgZlZblSJFvYvwdHT0ZjEGK4sIYJKLxDCBu8G7dHSn1Z2HCuyzLjYH
         zj7fReuWNPcKnnzQ7Y9VTprAkOH9qXRdGfvrEavoIkSQ+mrB3zkkuBfdioeUYDooe5ol
         hbJzIXvkHthXqAlZc+WBGkGGEYTU8Ol+6fHr5CHRLitvdnz/N+J0YunSwiLXsen/R08a
         tiGgrKyceII8heIcqr7gR8yjcyUGlz5U9oJfZbzEj067nFmngpp2MIx0zG5CeKgDOVR8
         c4iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d4eZNja5fWso1gG38qzXJtjK2S3CumJJBq4jh+zZ+Qc=;
        fh=yyjOzzPy5gBOMJPUsLtf4w20R67or7DwKdIqAclyKio=;
        b=Fn1fKF2QFVHmwXtApjDuHfIDtTTFLzx8LOtl/QZ8h2Z6W6fsxZxXdCywVwD2QQM/eO
         ensV1KtORcfk85hlM0R/W1LKYWhdag9at2qZRWD0dS+9ksVTN4SYzbV3CqF+aE6Meqbs
         FkltcqOT1q641u9KrGqLe91qLVNxFJBxY+0ROqnowas/VAzODe7xmi3pjOlDIH742iZB
         L09gDtG5LGoyvgACFEn31Wr29qAHEB2vAA4A5Fq3TQXAIWetg8ZMFnlx6BGR11wLRYS+
         vCS0h5bNufIr74EELGvD7QYV78Y1vYTQ9Una+GSmo7dnZdLnOqc3bYRxIsyImxV4kDD9
         IjvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935189; x=1797539989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d4eZNja5fWso1gG38qzXJtjK2S3CumJJBq4jh+zZ+Qc=;
        b=IaCMv+GFevbNpXZqo6kiIHtHPcC/sf4uEPf27HKoMmk53eign3UpYoLa57IeDo8ANv
         3Drm7cOAeTiNXm4wROdAM1bY0mc0/tLMmopY4aCOtzkdgLW4asnDPhDrrsWPUmYewIjC
         DFt+7Iub9Yabx7BDzMPqw4XI/awwXA1orumOf2JHYvYPAeng3Gm3YDLFqJamUiQBD4QM
         MgFZGycgZa9EW7rgz2gpnVRtYsNAXUYyGfNpSXvc8b0ANj6KT6pJVvVe91IXNppQrKnY
         k4SWJiJU/vwe3k4NJtVpyZS0dPLEO39TEAi9nET0r/Cpc7Rj0mrA+zWgdw/p7MjKeX2V
         TbYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935189; x=1797539989;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d4eZNja5fWso1gG38qzXJtjK2S3CumJJBq4jh+zZ+Qc=;
        b=k7EXcw57sPHlLdUaOYIuqAaNwKZmVr61LntYi8b4sGB4Oxgh17uCSRYoMANATFxPbW
         FCpJX9Q7iL9YMkJ8rgCmtRrSoxSRbl/zijjNp1yNxops1fpt2CCPh/LMn5SLpBAF4ewg
         Erl/CEp7TQOpJ3hPOxSKGz7yNoH2e0uhWLf5hkE0jM3+siX2Eq3fZn1isqerwgwicous
         1IjTzQ07coN8BlGLTZ0bYGX/cqbeClvj/s5n892KyAKOxYahCAcTWNwWODK4FRbCrYBJ
         fqIlOxqBDdM263pp+AcoaM/siWReroGk2Jm0vKQwbugN+UKY5tuLjiXP74mGLTcMJvXw
         7H3g==
X-Forwarded-Encrypted: i=1; AL+hErGl2eqA1/B98e5K50I5uMJGn91LYmK/sXBPWKCR7o4C+90wQys6tAgiijsUDKkJp50CO7EkjPcQKnTnsVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bkRlK0iSButnkNBgp2o1+EyaGotgqhToaoUMqMRdPkFxZiAof
	U/o59tKLmL9RCHvcgm1R9mrH4hmhi9SPb5FRunirWyopoW2nSapq2Zvqt9xy1JTbV7lVTrGMh/D
	Zr2EDGYP2BJb91zzUkSBw4ibr4iJ5z4w=
X-Gm-Gg: AZFdTZdg/p+knIIldX+JgTQ5sWEOELWmRiPTHV9S/DhsOYFFfUX0PQ/ZAETVNwPe+Ee
	j7Uv6ZadtvxLHbN5PKWiCVC3JwdoneFF+j39d5Zj8OpfGCcXq374aXtQW1wiUi6+BYXtpxVyR5F
	0gQCnz94o9mcupGd8cKSTuMj05GOU2Tu0gW+SS0tPLyJ35aU5w4K6rwlfFt/IMkOek69o8wEA6L
	Q0hUx4uLFy/xbACBrykmVazpDfhMmSF3tZW9P9cftj3gYKni20olY2ebBqu9hoygCC3CPZvMNxQ
	Ll6AoCfJjhe5q68KqVaRG4oeiG0k8zYZQZgZ1c422/BLyienl+HFDw0qdcHHdMKN6PTd5JCxjMN
	MHv5WJN9wd5Yi/9RILrOC9JF4IWRfPB3zIH/zMmKymwVfh5kHjasen6sKPybMu26a4w4/p8ZCfK
	gJn2G6G/SwwdCqDfjLp9is7MmW+BalhUSOF099QOsK4MQywoHboRd9sXdlWe8=
X-Received: by 2002:a05:690c:fc1:b0:8b4:da4e:ef09 with SMTP id
 00721157ae682-8b75e9885famr2241837b3.1.1796935188962; Thu, 10 Dec 2026
 12:39:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203053310.7542-1-shindeswapnil028@gmail.com> <20261210200640.24861-1-shindeswapnil028@gmail.com>
In-Reply-To: <20261210200640.24861-1-shindeswapnil028@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 15:39:36 -0500
X-Gm-Features: Aa3M54qoVxBus__5ZEKuRVxOa1F7s1dGT6_pajoLng4KCsk8oFjSankIKN6ranw
Message-ID: <CABBYNZJzvUqLMogz7h09AvHHWOapFY9LMXXqczyeG2Bgek52HA@mail.gmail.com>
Subject: Re: [PATCH bluetooth-next v3] Bluetooth: btusb: Fix RTL8723DE warm reboot
To: Swapnil Shinde <shindeswapnil028@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 10, 2026 at 3:08=E2=80=AFPM Swapnil Shinde
<shindeswapnil028@gmail.com> wrote:
>
> Gentle ping on this v3 patch.
>
> Meanwhile, I tested the same change on Fedora (7.2.11) and after
> upgrading Omarchy to 7.3.6 on RTL8723DE (0bda:b009 / 10ec:d723);
> consecutive warm reboots recover consistently on both.
>
> Let me know if anything needs adjusting.

You didn't clear the sashiko review given to
https://patchwork.kernel.org/project/bluetooth/patch/20261203053310.7542-1-=
shindeswapnil028@gmail.com/:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203053310.7542-1-s=
hindeswapnil028%40gmail.com

--=20
Luiz Augusto von Dentz
