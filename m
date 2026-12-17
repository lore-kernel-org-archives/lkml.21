Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511429;
	b=iHhRnuCRU3AWcnJoXPWY/qoLaksWwTin0q3cUJq0z/3DuymJmLv71LqnEpHbanAsQofB
	 e8gy3aBmnklaxOUMV8+3/4lTlvf2gm/QrFP8WNjzXvi72wGSwOzTkCkfjPKp42n1msqRp
	 X+jguNs1iigp3U5TgakTx9e9dnWzrCR/X5risgDeKdxeGeLs3j0uRI4VosZdpcEjTejrK
	 nFCexG3dVc6mrknctQfJXtLKGbwd+xh30ZHdxxfWYLYeKU61MYr75DziGpaA195B+9Ugn
	 5MYeKpfTnwbaYkCZkDjWZrudhSff9Jll1TBh+kUGo9R3wYeNdwRsgYDzDD4bLJSY1iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7+a3/wS6Cm5SpF/Rm1eh2H0UrDS2unQkx3cV6+7dYLY=;
	b=U10j/PfWoiEEOgE2jg12bEbwVh/uhlWYCc4ZAooCgY3pjcorr2FVV9tzXuMkJu0yY5dn
	 sFoVHMGhAq2Jmj75B/7y7iNRg0Pz4dBEdAn3LppvkkPbJTPIvGtSbmHYuDuH6L2vOejG9
	 g7LeLxxyGOOBMcK1dVXY2hpjjc8WXj1XTQTv+cley/nS9raK9plPy1TldCld3f9/uA8WW
	 CI7Znn+GmOT8XY9hMd8Tw4a5LFvPCJQ11MXQ6OwTVYO37HZvTK9FGsDZjxeIMXtmk1Fzz
	 fMN4VWrfFrK2j6L14+wtleErj6Ydymn3ppN4yFcZgfvOfiXUbMIhHpsIFnOKX4itlIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=QqjZ4yV2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1BE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C1BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=QqjZ4yV2
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so984154c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:43:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797511428; cv=none;
        d=google.com; s=arc-20260327;
        b=iKziYYipM4ih1g8vyhEaCLU3tZOnt7Gdx+xTur9qcH6Rk9syu6TVJ1tA5LO63mB9f0
         d29r/ISHGmN1HJge9tP28a8JiiKzMjZXXMSkvnje21/vZpnJOK09b0K4VESB6ng3rvOJ
         yxDrP1fQBqbdT9Bwtz2LYK5Dr1WnnUDBe6cZ9CNl2whhnw0hGsZL+cEp7TXOIpBbElgZ
         GQMTA0p3ypuPaOImPoF8xIDy6jrbu3CrzDA8bqq0T3/O1EIHdFrFWutigEFGVZkx6T+w
         iAsYfoySW3YYhnScE9tYPCeDk2EPLOb0kobDrNDi+oheqwUQIUxxIluDMnBxloOiFgcZ
         RHag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7+a3/wS6Cm5SpF/Rm1eh2H0UrDS2unQkx3cV6+7dYLY=;
        fh=85y7lWIL3IuW9dhYNZnbmrvJ7cd1+2w1Gk7acGQaBno=;
        b=pmpS9IieBx2WVx9vSCPWxjz9fMrIkBwTm7lcX1X8rVKZf1eojOkiQJXwJvgmAK34g3
         uVUpQPk/2fZ4ykndy/0l0nSj8CIdGmwmjWMCpAUmtuMrhJR71HpZ/cPLiHsSAwO2MWom
         m5rfKe2qs4AKbtaLEobp8dYE3+IDrPlNHKzkAWid3vmzjufx0ES/WbitFFBZy6GHDxBv
         UwYRasRDZNy4nzrfgW2Mr68AkHo2uqzznKu5gWAlyGEibkPYxFg663Qd/NzqZybBCWel
         09OQjvCIrkAD/ZRHk9gI6BSQP2JXbU4IpM+t/lT7pFNAEUOmA1L5GVNcEfDcfjkALV0t
         bjew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797511428; x=1798116228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7+a3/wS6Cm5SpF/Rm1eh2H0UrDS2unQkx3cV6+7dYLY=;
        b=QqjZ4yV2Epe3BUGUCAtlkDs/stdYrLSTEnT4b3FuzsBicIHtd+GVXehq6E9NLqV2Xu
         0b9k4+opM0cJoSAD9JaqRQ6X2gkaOwhOpIIhIN04eDyLyBdQv1lQuXFUt0yIbu3BfAYQ
         xmkDI6S+am5ZSF2iD5H9A1G6pu6u6UCrryYCo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511428; x=1798116228;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7+a3/wS6Cm5SpF/Rm1eh2H0UrDS2unQkx3cV6+7dYLY=;
        b=1n9f/DUV+73RZvimXVw/wYS5WxG4lvsHm0jb9RdOIZUCUJcNYoxzWtYugNYaxOGMwy
         E4ptOpBB9VZe9iW8GRujkZ2WtoFKYeUesY5q+RZqx1wsfMiFeuyMhSaftUa73n4C11jv
         dOg/F0TovtUjCz30G6nSWD7fRpydRezan6lExkI1KhIl6DJ8zd7yUvul0AkfDClTtFc0
         Jby4P7dzW3MwM2YJhMg/n5b4S0BnSu6woiFYIWarHUKwPNBws7rlD4kPtKWPAnPGjijL
         Cs44qQQsAA3sLjRUG4McOFxIrtdu7jdKw9Y3/oRkq3MBM7O9UActpWpK18MWPG5Ehr4p
         ffHg==
X-Forwarded-Encrypted: i=1; AL+hErEj+oc2rVoPDHcGgPRpwW6E//Ljj+xiwSKoAwxsnrFWvb6JpexM+Av6EdHa+PrkoewzkUq5YPOEPLo4yrc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOWqjSxnNVFEJp3hCCd1d21wbi20rsQIjCQM3K4T4FrptGGNcu
	KnxYhBmnOE8EghiciB2dynJogDMROtMIK+52/lJofQdSJ7dAcIlUAN/wv/1bwW5SUqiCXr1WXiM
	EAqPNimLr0HqRcinXSm/ejvIx3xBXdDpWDYUtzrxqtYbWYbQcFlogUyo=
X-Gm-Gg: AZFdTZcIBabD70NfutYlsAifAmJtTUiiDaNZn3uHTVRXbMYq4/jSqybuLUn6RocqPqp
	rHLGt+5WtBFcVYa2R3Ivr99on5K+XnfSNImizmGngJD0RFR3+7fhuWkBOb5Q1D6XZV1baDjZuNE
	vNFJCtigHd2SDiRWDBhfS8Poz2Tx1iB+Ud3Zs7PJ63iYQErdkgMxPYF33M9Ec5snP9ic+vZfE65
	4ZZuBddJp0moLuooBrOrqC5rwb06l8KSaipOj2PlJFQ396bIDgJrjTRwqEhE38u+n3So6YrmyV3
	TOqsEKUL40K9wboxdCJVcmFAEO/CDeMiG8yueqeDOC4fb2GBuQMFP/9d5OVxjg1do2pT0Dw8UgN
	7QNNtnNon26d1FJe0sYsDr4W9KYiXvvAczUDYQ4pLwTxHc8hIMhWGzgoTuJk=
X-Received: by 2002:a05:701b:60:20b0:1b7:7a81:7a22 with SMTP id
 a92af1059eb24-1bc058ca21amr1531047c88.2.1797511428242; Thu, 17 Dec 2026
 04:43:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217100815.4117519-1-daniel@0x0f.com> <CAFr9PXkG1-WYtOEYAaWx1kXPxVL1wJfeJ2BOp6Nbkb1d7uqO3A@mail.gmail.com>
 <df76f2bd-dbb8-4932-9374-67cecade2509@message-id.t-8ch.de>
In-Reply-To: <df76f2bd-dbb8-4932-9374-67cecade2509@message-id.t-8ch.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 17 Dec 2026 21:43:36 +0900
X-Gm-Features: Aa3M54qa-qf-0Q8eZof5Oxck1F72a7bhFK0krHEc7o2nOQ3QF6VCrv9VUzP3wz8
Message-ID: <CAFr9PXkdXQ_vzhaMBjyJ-cLPE4799tAYDdoFFGQnSHXuyXP2MA@mail.gmail.com>
Subject: Re: [PATCH] tools/nolibc: Add a subsection for the crt code
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: w@1wt.eu, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thomas,

On Thu, 17 Dec 2026 at 19:44, Thomas Wei=C3=9Fschuh <linux@weissschuh.net> =
wrote:
> > sashiko says to do the sorted part :).
>
> I was about to ask the same thing :-)
>

Seems like it's not my lucky day with sashiko. I'll fix up the issues
with this one and the things it found with the fallocate() one and
resend in a day or so.

Thanks,

Daniel
