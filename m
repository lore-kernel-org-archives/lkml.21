Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544744;
	b=iP5FFa5shpM4DHX7a3baxwrXRS8NT1IdEe2ZtGTDx3DBsBNtiTfwPctcPknuP3tK0vpl
	 pCTyAdnk2v2dQHp2ytb5RPgTXsm5XCVMSiW+qw25fhyy4GecpCdOSbxNdN4hGRCkaug/l
	 Da2WZ4WMotyhOmYumjNP+xLVp3CztXiurLlhCYvKhbg10gKGFetumqXjx8Z5x9OIxuHjZ
	 iHGj4vzLipULFNpTKO2CCBsD7GgD8Xdrmt4vVbvkVxNwxOM6I8H5Ey9VE0qt4oWph8exX
	 EG7QyhohC7SPCVH1QOnxIOONWD2qKzUSHR7HAkvXh+EZr0n5OE8Hpac3j87+OMcXoWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yc0XhdZ59fs5A96BsmxaAW4zD7TEBbHvq61yCulqETk=;
	b=aRgLrerFAMgD5QCbNF96tPikgtAq/zQU3S2bEeAS6a4lHzbRd6UcdXpua9oQanVH97uY
	 ck9R6UWVsKLhF7NaR9D2qLXDCXzewO/jc7LDVJ11CvtH6Fs9m78ET+fjSatk74Iw2hpor
	 V2VOq3blOuclmdtjJ/jCAVSIcO4G5hYcbzhyyUvaKE2pArSEE1ria1uhp4Y/VtRWjDYyT
	 LTiUxMHBOyelT0Qi2Dc8/1guobdlnIoBRUcpuLUh2oNhS0qhLqh6olRT6ghVIa2WYAdeX
	 WvwLibSsP2A8dIA7+6fh7nuMg/7XECjA+Yxcd8M5biH65xTHDkIgh9h6m/CiIwPxa2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdkjCoQ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3C4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdkjCoQ0
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so63910e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:59:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797544742; cv=none;
        d=google.com; s=arc-20260327;
        b=qkaeL5HbbvHK6vlvbG6CktHejCbNN3tu6bEqeC8voi8ZK6Cni21+yvD+nDhSSTpbRw
         EArVWZlyz5srE5kogydomehw/t01HI6E0TlkfxQPRhxZwH+3OVmDi+i1o8w6OwHVojVr
         h/CSCbSNsoK/dG7CGlyQlt6s3YYyplSALm7UQb1YSAJ54ExV/0fRpN7ufdqFEsU143aD
         I3xFEked+fpW0QYSh6BoOvdckylQEbnR/4aFmyJdp5c2GDPmzxEpyGhZ2YZuMXF5UQZO
         tn3fxoPwnJz0BKIdBkaya6aNIOT7waQPnV4ISWdYfb7hiNkZfh5qk68d+O9OYzh5Qye+
         qFNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yc0XhdZ59fs5A96BsmxaAW4zD7TEBbHvq61yCulqETk=;
        fh=OixRQYdaKV/goiTFLi1lwSUX1sbqSAWY/T8h+yCm/cg=;
        b=CqMweEa6QglxsKDheKmD22W459zOzQsrqIATWlTesdkS89gTze3tL/IX73ZnNQP6sE
         gs4BKwlmbfQ27syXM8Gnag1O+e32XzZyk0N61ht/G/4CE+fYjGvPnoVgWRy5lIdEeY8J
         s97TfzI1gOCv6GtRLUWA/y92AoiEEWEyTIYFinydbgB2cSnm/5DoWaQkCkS/U5Ac1tbm
         DEzCeOhjHtRytjprW4r+nA54bGQs7uVizLcjoA+VnZQUky+Dq3TpG4JQjD66qVlmp9E3
         9N4+AiPnjGpfwbC7vJxjH7zXJ5C3xk0CBGls6Hqx3awJfSLcmv6d/At9cv/QBoVd2pbv
         mfVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797544742; x=1798149542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yc0XhdZ59fs5A96BsmxaAW4zD7TEBbHvq61yCulqETk=;
        b=DdkjCoQ0BkC00jfUfSDUtVwySkU+xw1x1nL+m0pjy62hgASWawqG17nkeUCsRIzojT
         y2cP/K354/hfwsyoxYEgHHJUQTaXb4vkAUZp15LNHiqQnjVChMSp/x4adADFcD+770RN
         ZnGHo0MqbbyO7Ba6gwVkV/EqgZhVWRII7UjyUoHUO4UvKljcNmmgxlMwaU9Wfl3Vwpm7
         QJSvx6toLpfG9gySihy6J1tn0Orj+0z2AXwCKgQLgGeniFNFnJnHSvwrQ5p/dPTS9F3C
         EqyNFfcvEflvVU+sIuSOjR9dL39KsCZJTEhbLv1DzYiZl3XI7ECW10HyXXc0mvADeI5p
         /kCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797544742; x=1798149542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yc0XhdZ59fs5A96BsmxaAW4zD7TEBbHvq61yCulqETk=;
        b=QpcuyndWpFrua76H2dxn92+9gUoNWA8Zym1Uxxda8Ao2+c18LtpgAFaVLnSbhbfO2/
         CBdguD6TWvcRtbNMx31x4BEj2Ap9kQsk4N8mZ06uwhbQsOr5i8XM3V+r86nOkLs5rsLh
         luL2xvvYtkbv3z0fD5rd6CBy79cpwz4W81+LpgGb+Dosko8QxZrEOBTh16Zgij/tN8+O
         UPeVZyTS534/KxDVKk14DDW8pGSmKgpSfZFMqushvaam111iHsY9Z3pTmGbDbBAuFr9v
         LUf3imKV8KAbNTsEQZgqh7YJ8HUCCehlrXymcp4jzo/G4hOWm9cd+Nrryn/C5pa7DnPY
         IYVw==
X-Forwarded-Encrypted: i=1; AL+hErEz38WbM2UhA7aboh+cOO+gMoN/1wwvLUoBnuN/qg/oQA1JgGSPAzKHafz7bpbp7R95etKPjs0XqE/d4Rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdlseu8HwC1PclAxLEHP+q2i2mx5FBPC/JgM9LYI9S68JWpTyk
	T8zQmfuMPDugDt7ePpr1nBVIvaAmUK/rMB/52DxmUYuKKCULfuHqchbKxC+0B2hZeo+B+WWNPZQ
	ristrPE9yq71QnSMcHGbzmvwdqBQ8JtL9ZA==
X-Gm-Gg: AZFdTZfbMramt/hsA+Onfry5juGQutiDZTGBOAsd3uaOdVzujhFtteVor62KAiGZ8Hn
	vWwS9Nj/Io1vg+7qp4KA7luZHQ/R3diyftcGCHbUsKly4JWXKrP3V9RMzpxmXBZ0Q0GA25Vg7x5
	/3IrjmG2PX7sU/1t26O3N+GAyedrPFSBQksIA06K7rKtpU+U26vRJ+674wVbP0vHCHM5gNlnpQk
	H2M9QLu4x2trmFUdmTUL2sebvqqc9tLgzPneHuVBROGvN0bBhfyhyNJJawB30ejUbku5ZX9lhW3
	IOsyaj9MzopE1SvSk9G+iLDeKQNGdXGfXDbqN0Lyt+7Lq5EJ2kvSXjTeeVj6VdufZ9/MTdcjxdq
	ITwc69Vm/eczhEhj3G3U4RLoqcshnLMlllHwIsXFzXSoK6vy4OAhHNYYk65/1d0eYRMzQ0xtPij
	+wTY5TDaKHI35+3IRSp6qySrXl9y8OSBa2h9iATmChQM1ypo7lhIxagyHHqsqDtGAm6sH8wacJ0
	wF5BKCyyENiBzjYrO0il/S5mqRbFtoPdY2LgFVPm0k/XWNY52MJcOPb25WAfl5HrbhSF3+dFAzN
	SVgNH13on2BrFWNwCsdDM0tRjARrtroC30qVvTlE
X-Received: by 2002:a05:6512:3d19:b0:5c3:99e3:900c with SMTP id
 2adb3069b0e04-5c55aee656dmr917960e87.3.1797544741871; Thu, 17 Dec 2026
 13:59:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216184558.GA311815@ax162>
In-Reply-To: <20261216184558.GA311815@ax162>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 17 Dec 2026 22:58:50 +0100
X-Gm-Features: Aa3M54qvryUkGIsBam1pXFzPy0mfycQpvrEZQOo-jXWXhUj_4hlreVbqImhpmmA
Message-ID: <CANiq72myz1xnCgZ4=NgmrexhWx3=8Yq8hCNck3nm92tRYE8n-A@mail.gmail.com>
Subject: Re: Prebuilt LLVM 23.1.8 uploaded
To: Nathan Chancellor <nathan@kernel.org>
Cc: llvm@lists.linux.dev, linux-kernel@vger.kernel.org, ojeda@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:46=E2=80=AFPM Nathan Chancellor <nathan@kernel.or=
g> wrote:
>
> I have built and uploaded LLVM 23.1.8 to
> https://mirrors.edge.kernel.org/pub/tools/llvm/.
>
> If there are any issues found, please let us know via email or
> https://github.com/ClangBuiltLinux/linux/issues/new, so that we have an
> opportunity to get them fixed in main and backported before the 23.x
> series is no longer supported.

Tested with Rust (including combined and standalone), works well as
usual, thanks!

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
