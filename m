Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796485376;
	b=LjT4jRqOjS+yZRkkw1xMZWWRz7zY6UptS4weEQuLf8AG2MpD9QWciH57P97EXQ9NNgaO
	 uyH1ZAnq18sIsSKjB4s1F51/uXvzFgO1DLfiL7eXa0j0T+73vTwtiya4TVOYJBL5LEJ6T
	 Om2HBu27zFRPXQGzyY842UlOarQZAiEQ368StgtEID+T1GG4A3eu4GTbndfUktPIwc0z/
	 nyBJTI9oUc/nBhIkLO3lIwMj/mflAHJK/kZWDTkEPYM8S2k6oG6KYE+lY82blhpebVVSU
	 eQ9v5nnxCdLLyS0y3ZK3P7mi9CYYTomNiXBIZ1a9ndzLchjrgq5gcaNvHWIpOVNzTKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
	b=F9ml2+dgnW42f1i45eGa0ELymSrUvv3rUYGnwFIFtwSXvVc99/zm3zsV3+MRuet2A1Ow
	 tYrITy9m0vcqpc69KNeYajrbXgr6368oy7GVXdPPk6bWIchR9gS8Kp9YNPWPM4K5Vz8HZ
	 f2k8aO+2aZ5ojD0/Cdo94pNhJu9SqJm37m5WvqwKLQdJE7+WlA2VSkPYNf20Sz2ZOkmI0
	 nwxTi97timLbIrgeTkqn/MCmus4EopV+d7vkUebWXuPb5GJc4mJNxKcdRBrk/VcPgXDsk
	 nXo2V01P7Y/XzDX4TP1MZ9NsKsvfe4c9H1MxY0Cs/j5HhymxgN2tjEmLKmQLo6iCDhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTySCn6M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C82606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C82606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTySCn6M
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3766adf2fso66139e87.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:42:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796485374; cv=none;
        d=google.com; s=arc-20260327;
        b=SJZbOWUZ3KjD1q3eIsRzEQGPQ5WzhvZDgcQhArGZpTl8jJ24fbPA8EjawoxiusnxZ8
         xCUaFGwVDYiRKZeM0vhURjoXu34w/yzSTIsOC3TrxkK2chhZeTUiS6dwaKPqrjIVy42T
         CFxTMPkDYzx/L+vYQ6P46d6/a/OmPidjYEUQccxQ6vIaXB2ZJXKRa427clFJizPVNtdj
         u9qTanj8chCLGzd9HLliOvtWR2R95WYzTABh8dsxENLV3M1QqUnigjktuFCu1wkLQrOg
         O9hH4bNO35TytaVhrv0A1du2ajaIUriYR2EsJwi76Kz8zoQkjMQLHVOCQrC+FJnScfZ3
         z8VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        fh=pYFzdULirpjcQ4WgKjcJZWxQC5deXeIxVlL/3+urQZ4=;
        b=Rkc6k6DjodT5dZKkVp3n7Kab7UOmN0gtPscoNsxm02Cxm1BUMHwmzdY1pPdCmOjcqe
         BHCURoGB7oNTkuM5maTcmfNm2eZGzBHPsNkf35MGGz+2PiCKbg2Lu2x88iQm16jdBMEo
         1YioQWA+v+mU+Fbhnz/7K4w2KzJvOs3gxwY5b6JOMLWLu2wePXztf4xcy0QOi2O7tqq9
         sm3N8F9BtOJcepMLq+q3DVI+PdzsoAKGqWBniq8SuKrIwZd2RuphfWF5lSFfnE6VkNbv
         zuoIA5EHNeP7xWrn4g6rpIzD1SD/PXnHAsSD66rR3AOiIZxzvB6a9ok9JhGkEs9nEpEU
         dlMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796485374; x=1797090174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        b=pTySCn6M07I1xfUHDaTTClHu7Xzxe4r7/t4zLBjSaJUIOPv4kBW3grt5hMcQAUjPDa
         der6fTt8uzKRgDUqxo/I1txbTwNO11yAH/8S0/ou9uyig4yBzXpf3ySXyRYGFIoyTpPS
         aF0aGpBc3G8cFQ8/xWlxPhzGGhnjkMOHMPgWJW8NFO5xxbI09UZkvg5WSlImNNpqNU7j
         iMU7QD7loN87ISQNDO+2mzO5rlwxZCt3Xu6OefEf97TxOhKvSx4soNxZ//oxooD08Ec+
         qu946/SvfSW5Yuiz55/+7SqITOQoVq6NmqdrU6+AXghg6pBPKk2akKNdMARQuhFzFDPs
         Jccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485374; x=1797090174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        b=IWTqRaOTTm0aCYaqxEY4Kxbv/DfGb2LT2b5m1UJet/yCNCzNB+j4prLzWsCLVoYxJX
         /U+VQIsFLzaJwZDtLkoH2FIF0LN+YMMhzJCLAeRRwnxqgt2V/zpAVxhM2oJ9OdHTull1
         GgZFWBAc1M3mjHHdOKeB8zaesH29/0/laZc8y+A2jTfAjQwA/fnNyMjs90ADV471OeAw
         7Ae8PRKKGPfLG/ou+KFWCRQoHu8o0Qgq1u33rYhGlOgYHb03SVgRyAvsmDmkd50OgmUG
         sgp9n2nUob5ULdBlwpvY5jHAULg9p6WJ837KRh2QV7sbtusW3PMdK+Mb0rNZcs8Pm4dN
         dhMQ==
X-Forwarded-Encrypted: i=1; AL+hErEydYe6UykaRo1lHCEAVh+CuwoAmjZ0l9aQKUwIojlkm17Bz9TUtiCPIaaCa6Ydp18fJO8RcpMRyCQDhy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg2mvl+9O2/si/F4tgNM38T9OSCCIU+1tlL4/aqOxXrsGzZAYw
	g0ruYlP7DXGAqBUh9tjCVVojtDhmoDU2Dx79kFxv04QnpOgPMd2AMOMfmj3/46vxmKLo/nO+Ou5
	fvgylOQlkmZr9s9AyrtQ1mL3x4pZ9w3/7LxL0
X-Gm-Gg: AZFdTZf9Vf/Wd1qSkZqzpnb26NKLKnkI+C66vXHuMSAv7vU2xKu2q/ZlPaWul4BHbtM
	61pprTnwa0vZiiQGlrB9Mq1YzMAx4+UMZ5rK1lr3WdGIZ7RZP3F6qspcIXRgrFyYyyRz6ZCwBw3
	0UcyI213+D3sEBsG7lvhWSXks/s+nczl9x9MBIkUlXuuR7BZvUNTfyUMCSiDEDpHGmUf26FMCkD
	Kaf1LWTWr8ocw9CJRmXuEpFr0zLaFvsa+MDTi0NndcCf89evbpcXspPBrgVAY17aHHdoZ1UJVMB
	paM3bB4cm1GdZiV14V/pYPPMjL9WSSTNQqZR2m3qwUyXnx73Jds/qEv9RS1uj99LPKSTG5bCiu1
	+yleeUMA+p9lfwNR9sYEIxm8tYL9HkiYKcV/X3iJn0DR6j7Fp1s99wbY48Qbrko0ZPtfBntrZDw
	AVLG6dN1gon/S3Cisr8LlEzAqZnjmf/4kzxQ3BUUz8GxbS0sSw7e3EkgNshY06eCt1Uga3Q+J02
	AHx4hdMILydpl598EgVy1pk6njdA2iP5YzGpGyN7GMGQq5l9LLXFlxbZZRa4Qej07bzSw==
X-Received: by 2002:a05:6512:304a:b0:5c0:465:3fc6 with SMTP id
 2adb3069b0e04-5c38baffaf3mr765913e87.4.1796485374109; Sat, 05 Dec 2026
 07:42:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106164521.116168-1-atomlin@atomlin.com> <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
In-Reply-To: <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 5 Dec 2026 16:42:42 +0100
X-Gm-Features: Aa3M54qoX6ytJruWtQR89rMYCyC1i_t3DgjZqQowipRcc7xpsm3JSxEWniqhJJ8
Message-ID: <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
Subject: Re: [PATCH v14 0/3] module: Extend module_blacklist parameter to
 built-in modules
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: jpoimboe@kernel.org, arnd@arndb.de, mcgrof@kernel.org, petr.pavlu@suse.com, 
	da.gomez@kernel.org, samitolvanen@google.com, peterz@infradead.org, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	akpm@linux-foundation.org, gregkh@linuxfoundation.org, mhiramat@kernel.org, 
	neelx@suse.com, da.anzani@gmail.com, sean@ashe.io, chjohnst@mail.com, 
	mproche@mail.com, nick.lane@mail.com, linux-arch@vger.kernel.org, 
	linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:45=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com> w=
rote:
>
> Since v11, this revision has also fixed CONFIG_RUST=3Dy build issues for
> built-in Rust modules (moving struct initcall_modname outside #ifndef
> MODULE for bindgen, adding the Sync wrapper InitcallModname, and allowing
> non_upper_case_globals) as well as handling __modname_ symbols in

This is referring to issues introduced in the series themselves,
right? i.e. the new `initcall_modname` struct. If this is not correct,
then please use a separate Fixes patch.

I am also not sure I understand the "MODULE for bindgen" bit -- unless
I am missing something, it is simply that one shouldn't add the
entries to the sections if it is not a module, just like in `init.h`.
In other words, it is unrelated to `bindgen`.

Thanks!

Cheers,
Miguel
