Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632251;
	b=3g4z5aEXw0RMeypmm0VqCWPgAWU/xdUz5BQaFgWTFlA6p615aG7LfDNX0KjZcPRn1+MI
	 Rc/b/LL/giPB+PyiUyRfMiWkdPwSBjfSw89oOKyYVwihnFHhkh6KG82Ll6shUxx31mqwB
	 DZyKeR5S3/yzbB6pvbWlIeJkwjrl5gg02zFqrUnnzxPVbm/yEMj7n5sUAikLeytVtaLSX
	 OdwLU2su/1xBKjpTjGxDznCS7sIPtEbPKW4me28RZe4tdQk3BUT03Th6JK7j8DrA70a7R
	 Tkv3ewzJVNSmLCKozY0OUj4IpGV/qPRXKUjDsQVB+cgjrCYhyMD2qdhn2WvTgDlsY+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dMJJKx3d7UaHd0zC3LVlSxt6pxrqGrWT/4nnlPW5liA=;
	b=vf+5C7ugy4qfdrxwvgK2k5+/zuU1iXFzCOxkJLnTIJi8gkaJ04Ow31CDbrbvT099ww8J
	 0sNRXP3tttDhmudW2OsS0fU46IjT56aTZVc5MDIg3sEoad33K0vWFo7B9tv3RbV+Jnwi0
	 bSKEADCdlhutiil54vis68SQ9HYEqRFkZ/iM2PE65dA6Lm1rveOsRkIwuOf95Vx6pCtMf
	 UoYG5EUozqYg6xvMXSTkgp2Ej+A0c+sFn7/rJiQNTH4hikJMzTOIdSuZpYiRAVdssP6tn
	 AinQ0RRaiV3x6pIcc5VLK4bZbQorFGDxkFre/w79cgddPrAITXc/rOGOUMNpM+G9WqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uU+QGtOe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4055B606A6AB
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4055B606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uU+QGtOe
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598d65ffddso95295866b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632241; cv=none;
        d=google.com; s=arc-20260327;
        b=W3cCH1XXED5pN8VFQspsaGuPvYsUXgIrvUbeHemp1ej1YFKEGOUIabSGABScfibTNq
         76iJBkU5Fg+Wc5K0ePqoeQ0giQNRUhj41p7upexgnaKkXMWQJ5+CZQTsXiqdVAO53Vug
         88oTashrgCABkM+tZ64S2dx+88Zu5cmpM/prcNUNnfqLLst0BFwub7j6L5gQAL0yvRjP
         XB+XIrd+RWJu6uHrRg2VUQJyZ7MFLsSLik2YtPouBRTds3ulodwmpagTO3joi/OAu2Qu
         hEzdTUpkyEbPIXx4GM7VSkmrmTfNBTB4HcHRrHMh3jDAN/nSu3axegfnDUJy6/5ms4mq
         QElw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=dMJJKx3d7UaHd0zC3LVlSxt6pxrqGrWT/4nnlPW5liA=;
        fh=jLHSgLWQ+3LxU2Gm/g+wdtJPFBeKDlhUpm/079XoLbg=;
        b=O6NhPWvdhBZlmSmvIAIxwU6VSKJF57pthsi92dLpVdH/696XtdkJvYOjlkZTFTHVMo
         lYwhDH5XJ+cc1aLX6coth+wHDvRYkYbZCnIzizDUkOtp3Hg6lHdXzr2BQ2UFzAP+LYI9
         WCycA9T+CwwvhFO1m/hvDk35f2MiCSrhjicPgaohhK/DxJDOSt2dCG6/jRXqt8FLm3/C
         hw7yMj8Pomz29Z6V3T2qhf615pftpbmW33b6TW42Npqj9/ssD7OBOLmXjeoD6yGP7D/s
         wEls0IDo2PCm81XHpetT+pBShniFa6huaQcQelc3E5QWj8sWvMWKiTqLCkt6t3GfIJn/
         AcNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632241; x=1798237041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dMJJKx3d7UaHd0zC3LVlSxt6pxrqGrWT/4nnlPW5liA=;
        b=uU+QGtOeJv9I11mBjsbt9qiaKizKeN35KHYVE2hu5m6tMgbTCgyh5IYbbq1oSAiX9z
         l/rVaxBP6uD+25EYB9epEKprW+FPkyZ3CaAJBeKSTtcheJ7td4tx4AcQ4GrfRNr4CQqM
         RmpHYwGnyFHy2K9eYs8Wsr5WNSaRo0ZrU+znW0jwYi1igrybheG1Pfv7h2vGxFbPdaOh
         jHTiMIny+awP6gvjqzeZjptRJfue90rRZurJyDl7ZRlmV+N/TidclyMLU+68wW/1Pu5Q
         ytWTnAdvY/nKVc8MR0ghRE6AOdnWL7iYaM2gJaHSdcdOaFEpOJ7Blp4c9nP3bXDDPAz/
         Z+Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632241; x=1798237041;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dMJJKx3d7UaHd0zC3LVlSxt6pxrqGrWT/4nnlPW5liA=;
        b=TeqMkPKvXZYM+HphyWTRn00Qqyy6zjC/R9e3wJSLNBDfdv3AYq26QJKCAuJF5xrlE6
         ywuLYr0GuPMvS/Eiqwa0xXXMHypBsC+vkZDLLJFt1h4Wb9iWY23JH7qZmLBi1PNoBwwO
         ciK7S6rPBrSiwfKI8gEptJppaqv8sGwQeRHRzCaLS/fqzZ1LhyH1tSn4XhNMP6vqj+E7
         yd/LGxz5200bxvVfRdnAg6QpPeRF3rl9llFhOpb7fVkf/alrf8iXwB16bYRhdzccap0f
         bxK3eWAtX2erOSbjkBWxvri2AgUGfweGz/lRTHaCzi94e9QEa1kBt4cjj2bmsIrsjqB9
         oZFw==
X-Forwarded-Encrypted: i=1; AL+hErEBB7wH4iNl5kDh6U71OI0IYirlAb71Fgi/RzTf8fMj3cOJmAXnjwNxPW+4ckpOdmCRbNbRXjT5WvcAXlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT/NKBZLy+LqDdakYLGbZgeyfwlEvPFAPhWa9uYsfHyXbNpJxW
	CD+t7+254y7BwjvQY3gTK0vUM4/GrkcjPPXRWk+3RbdnTXQxtLVMqAvEKSpCrHqN+Qx6DXz3owo
	9YK5k/E2Ez1WDZS4EzhGfN8gRNBviYHY=
X-Gm-Gg: AZFdTZcVIwHHIfzQIrbyr4kM8KEgl4oHokmB0sWVYDUrFIqj9K+AkOfHKwdVnRxsNmf
	JV+lSb1XiaoleNXSvc2HELvUf/zu1ojSjA94KNCbWQbVt3Lcc4POYsrk2b27ZMdXGAT82bObJZp
	BxvKXd960W1L/0/I3oCoi8vvbk60spOUKb4WOlrweqLJJJobkR4FF+l7hHf//3PNfkp1W/Fn8d+
	QCoZCzrxLCGEApslEmbNzYTeRDKihYq8VRq2AhSG83BJ3Mt6iwFCK2DFElEjYpTJaD2hfX34FsQ
	ZkHDBGrZUP9p0MkHs+deIr/mKDdco55DFYKLcrBowJc/8LyruvXGR7uqZeUdVTae1e649ebnBlR
	JqeDRiIB1qNQ+IivLTNhyjoUDbdpabzDRt+EL5maN1SXDzdfh4Z7f41Nhqw/+gRQGez5tWC+FfV
	rzOyY2iscr93GcQnvVMvjdz5FgZBSbLFFgFOZqNcMZ7QLM8dlYBYhBjnhi8WyP0zW+RhWBJA==
X-Received: by 2002:a17:907:658d:b0:c55:8c17:379c with SMTP id
 a640c23a62f3a-c56bf445897mr296706966b.2.1797632241352; Fri, 18 Dec 2026
 14:17:21 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 14:17:19 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: tokenjunkielabs@gmail.com
In-Reply-To: <CAJdSjCzo_ha-xSSHyekDxwHe8Q=F8O9vKGgZn9bZ1x2a2C1vdw@mail.gmail.com>
References: <CAJdSjCzo_ha-xSSHyekDxwHe8Q=F8O9vKGgZn9bZ1x2a2C1vdw@mail.gmail.com>
Date: Fri, 18 Dec 2026 14:17:19 -0800
X-Gm-Features: Aa3M54oiD5-FJnrxHhDtrNOJ5Aj9ubIz_h42QrLAnAKv7Aq7hfe9laJ9GgT0W0E
Message-ID: <CAJdSjCyWiuMGQpHJmzyg3A6g=LxHzywfzbxrrEsoSjNPNRAQfQ@mail.gmail.com>
Subject: [PATCH] dt: dt-extract-compatibles: prune all hidden directories
To: robh@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

For credit, my GitHub account is https://github.com/woahwhattheheck.

On Fri, 18 Dec 2026 14:14:06 -0800, tokenjunkielabs@gmail.com wrote:
> The extractor removes hidden directories from the os.walk() directory lis=
t while iterating over it. When two hidden directories are adjacent, removi=
ng the first skips the second. The extractor can then report stale compatib=
le strings from the skipped directory.
>
> Filter the list in place so os.walk() prunes all hidden directories. Expl=
icit file arguments and the existing symlink behavior are unchanged.
>
> Tested with CPython 3.12.16 and the in-tree leds-gpio.c from f9a8dc781b30=
. Two recursive CLI cases failed on stock; all five checks passed with the =
patch. The controls cover visible recursion, explicit file input, and direc=
tory symlinks. Python compilation and git apply --check also passed.
>
> Fixes: 8f51593cdcab ("dt: dt-extract-compatibles: Don't follow symlinks w=
hen walking tree")
>
> diff --git a/scripts/dtc/dt-extract-compatibles b/scripts/dtc/dt-extract-=
compatibles
> --- a/scripts/dtc/dt-extract-compatibles
> +++ b/scripts/dtc/dt-extract-compatibles
> @@ -98,9 +98,7 @@
>  def glob_without_symlinks(root, glob):
>  	for path, dirs, files in os.walk(root):
>  		# Ignore hidden directories
> -		for d in dirs:
> -			if fnmatch.fnmatch(d, ".*"):
> -				dirs.remove(d)
> +		dirs[:] =3D [d for d in dirs if not d.startswith(".")]
>  		for f in files:
>  			if fnmatch.fnmatch(f, glob):
>  				yield os.path.join(path, f)
