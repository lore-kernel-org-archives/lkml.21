Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409852;
	b=asrXWYHHfoVQWtu2mu0vKTkACYb1AEJoPeXh/LLlJr03QrCtRr+NCOP0QJPkd+ioSiXM
	 4JUP4+CJNK+ifPIfkSrqqw/Yi9JASt/WC/LybIRIFLy0O0FrgN0eI/IJq5JPBRMnmcA3n
	 3dEHF3m2oPr3yC+9eKpEwim2fjPV0TUU1gWBdy5jlRn9e4k6og9gXe3O2VXlCKfr2LHmd
	 Ax4CGTYHIV/awr3iAEqbfFzROcFKpY7CnkhOYl4ghZovTnZShorPTAQ3h/ir3DRyYGmuZ
	 dRTwVArtTsOpUpcWyju/H96Lmwx7NHiByndaqcin1nUV17pdZJMOQa27A4PCPvljrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409852;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xtt1mBDamjWerXhGCSpNVM4/trMndRWIO4RqTphRM6k=;
	b=C5RxPf1MXDytwmOcNjXD/P7OoyadHB0qASntYDo+V3muGrgWw+egbfEkJTdHcj1MdslK
	 8txm2n1/An0uMLyie914b79RdSSD7iX6mFyCFVpV8MqFmmLScElnQ4LzVY/utdB43kLDd
	 A+BUgUsA7TtQsevzvk4qeb4X46osKNI+ku32LkRK1cIAf6EG3+yVgOpNohS9yEYmX00Ax
	 6l9q/03hbrEfJ65v7SmhiEhsw5oLzhcedDgaU4Jjo2HsvJadlxQySNpqDyV587SnArM+t
	 vbL9ctafpQBeq2vPqbHrMhNLsACgh/vQBV8SoQFN5s0jPTcaOYkXz7ppODhrs7XWqrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8CQz4oP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCD0606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8CQz4oP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2429B1F01568
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409852;
	bh=xtt1mBDamjWerXhGCSpNVM4/trMndRWIO4RqTphRM6k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Z8CQz4oPdfsb5mYkF2hL6pea82TEY6KTDu+R9E+DPBDGj8aZ2skE7eL6jf18HNQut
	 7LLKisOdeJPWlx3qwUM4DyrlfcSDr1m7AO/4zEmYjuQ+W3MSyo3/QqwJPW8acMgVGM
	 QIHXNLkmKuXzlUmEUSgdGK6kRsp9wWzJcgkPuMtE6mIv1va5eC+tyxbwjquoptyiHb
	 v/yWG3SeHAniEUMUb0cfKF1C62F7XuTHDzGZai3Lk7VsKRBY6wHnonVhDCBmLozFeC
	 5yB5aWyEQbGCRKD9QHvfQUHBvxSO7qLeHaGpGKQXWxPmcmzYQ3HYJC5cObpaOM54sc
	 E345S6LRa4jdA==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ace304021eso16462201fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:30:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHpV4m6HACosmwPS/C0UN3+V9zP4M9CQBezuTuK53ZIK/6Iu8QkUCUYeCBaMcGxhRkS2uLkf7Nfu1cwEjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw4Ois1pa/dlbzYpHakC7PE4+yjl8ky+c0ya/XrLKSoC+T6gXw
	w4YtoaNxaG5iLesh3/D2IqI7DHG7wV9s8I71KEea7/RZGri3E5GP+CI6H86wXc7Av/URdMzesGl
	WWugSTBtDI4qLRGuW3Tfz+F6fmdEAf+M=
X-Received: by 2002:a2e:a543:0:b0:3b0:cab:5379 with SMTP id
 38308e7fff4ca-3b9caaac428mr6047181fa.17.1797409850919; Wed, 16 Dec 2026
 00:30:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214021616.959177-1-wangxiaolei01@kaihong.com>
In-Reply-To: <20261214021616.959177-1-wangxiaolei01@kaihong.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:30:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLk-ywhXtOQ+zkjWQs-XRPOX48R47DtAUuWk86Psd23YwQ@mail.gmail.com>
X-Gm-Features: Aa3M54qOiUd_GXvBTHRMRyUKScRJdARONYAGLRdPw29YkKvi8eRR2blj2cXlXog
Message-ID: <CAD++jLk-ywhXtOQ+zkjWQs-XRPOX48R47DtAUuWk86Psd23YwQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] pinctrl: rp1: fix RT sleep and clean up map freeing
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: andrea.porta@suse.com, florian.fainelli@broadcom.com, 
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com, iivanov@suse.de, 
	phil@raspberrypi.com, linux-gpio@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:16=E2=80=AFAM Xiaolei Wang <wangxiaolei01@kaihong=
.com> wrote:

> This series contains two independent changes to the RP1 pinctrl driver:
> a fix for a real PREEMPT_RT bug, and a cleanup that removes duplicated
> code and a small leak.  They do not depend on each other.

The patches are nice so I just applied them.

Yours,
Linus Walleij
