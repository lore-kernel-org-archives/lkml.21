Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796346225;
	b=e17AjsbdJD7SztZyg2R5H37+Tuh8q0ZJZVmGUUI4nnGyRFUab4QtfRs8uQeY3yzh54I3
	 jCbs4BngyyJmosOS99hhPpZpsfAc/DYhjjHtgd9NDv/bSq0ArXQ3EHdr9LZyktpwtyWDp
	 n+OGN2TiYJR2LDTtkXfQDCO+GSqCxklqEMJDsstLsuAm4ftLZjhOoiFvlz20n6jn3Y5nQ
	 IOZ82S0nssMcx3vf7Ue4Iuezb5sRRiORzTJdinFeEQqO4yLRUoBXrSBY8JM7glJqm+gtA
	 4o7wA1TDdTsoJnNvdvDv42clqgjTCJbp8Itb7N6Y3Bf7QvgT4ZrRLSlvCguZJzZhOaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wbfCHEC3tKs1HjNjXMPIw4J/mhJdPIfdP74bgJulAK4=;
	b=SnbFZy/2EP/3HZGh47LD2aHgNhusYqQQ/vS6XK3cE5tjbJsWbTzHM+X1M9XgZoegai5E
	 KKSXavm6n0mcapyW+xShEKjXrF7k8yP+CQchzQFnDmjIZtm2b3xDgosVqJU5pZ2aLQd4C
	 5ktWnLjDL7/R+YffMaQRM6V55JQV8G+qKSl+kFAK82Rwu6ykXH9x2+Z+lICHIQUG29+NA
	 Dultrj+pbWqe5nELAv8HOXfsgvnkVuAlMC/LPi1A0jMiOBh30pE59Nl81ovvSxsqs+70s
	 TMj9LSN895MFTsm+3Gxz6b7FBzz5PQ5NND2Pi/bv2W/uGgvK4reRKI0pXHa83YG5Zxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgkijBKI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.67
Received: from mail-oo1-f67.google.com (mail-oo1-f67.google.com [209.85.161.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3136F606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3136F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgkijBKI
Received: by mail-oo1-f67.google.com with SMTP id 006d021491bc7-71ad2c6491fso983396eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:03:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796346224; cv=none;
        d=google.com; s=arc-20260327;
        b=Mq/c/Jhgh0wfpwS0Rk4bvirQ8Nmvt0hlSvs2r3g1IWbkAOMytMhKdNczzBey2wXWQy
         KydR1SxFnVhV1QhN/ID+eIuxNy2OmrgV2iB4cWHxnmrzy5/gtsNblKyXtqmIGKYMSgbh
         QX52ZBUb8oF5g+22uAWgwj1yRXJcTOP+XAveBfEEhLCi2z7hBWX7Se9FFdKtnCwIqiM2
         Lzkr8CoxdN4voGHmFQN7G4OE8H52Gu0kqLgoTyI63n7zL9pqkfcD0bO2D37l+vZP8pm4
         CNh731pMRYVbEOGqybe97fCZKKI1dzLKRVASnVniUnWIwS2o6YnTtBcI3NlESCsQNTje
         +Eaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wbfCHEC3tKs1HjNjXMPIw4J/mhJdPIfdP74bgJulAK4=;
        fh=/OTy1ChDG7NLC3Ury0swcM3LNeIEn9DyAHeaeMMNfss=;
        b=WYudKFOnCWTplqLX9jhOEdtx20Im2Nt6YPpQbbSaqZtXmXY0hiTBaLPBPCVM8ZKDU5
         Sx3xzc27FXLWuNDi/hyCOK4JWpKHJGXBQXKmMDR4UdU066wK27rjXR2ESACI16Di15kh
         /N3JGqyXU0g0le0C+o/zJIgtLg98jreuw4xg1/yDaBqYZftOVYRjGDJjU+9cGQoWFPwt
         eyg2lASdw3FH2OiSoKy3s0eEvm3a58wbn0yCd+NrFbc6LtGk+Z1UJPJ01Hwhq5dFGCm+
         jO63KXtDtq+UbyB3s5KI4ZM204sMkBl4uWgjxVlE4Oi9opwmcgSIRK3sMa82/9XOO5+m
         TyYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346224; x=1796951024; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbfCHEC3tKs1HjNjXMPIw4J/mhJdPIfdP74bgJulAK4=;
        b=BgkijBKICvKvSC626mMYmV6t1hOJECXLim1Xxl8YCsEopzXESIIArM+1lK2iiZ1c3G
         bJR28JJx5HvW6F0tPoCIPsq+60Gh5xcW8Y6mPwoR7TF9hn0HfgHep2D6MWZCRPPdGXgA
         fFW8UYYtmKyAzJiMG5Wq38j/52j3FKvj3vm3jVIlp+xHXw/zExoKQJQ83qg8xtPWi2PP
         lA6+EVCQxGzUWFSMaECJrjZKudrBZO7HjvIhtbK+QpVObL2rkO1LTqHEPPu/1Gfp0XZX
         /rtxALn+/5Zdt3rc1sUVcRYw1L1yCfG1vOOyGfVXzvdU6GazqHbNDZgnSV9snJWGlMRQ
         a6BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346224; x=1796951024;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wbfCHEC3tKs1HjNjXMPIw4J/mhJdPIfdP74bgJulAK4=;
        b=ZOCt6RzsQDaDwjghk7/ow+qgTB4i+HRRI2L+gnOe5DqazUs2/IjvVZe3bpU2BOm/sO
         vFjkchIMrZMDUIiL5jc+du3Fz4zwDjHHsqcu+mFCkz0UJ4rekZSYtdD5OZ+cySL/H6eP
         1zU5+1RNw1NBZrxe3qxnZBCoVVZxis38RBNbkCTaLwQXU+1JHnyn78lrX0bTDjIzZjhs
         EZSWEczTXIH5uaff/KsYwIAje1QwPjEyT3uIPXrGOVe2uj5AI8LCdWPb3Q+iLg4QqEHY
         JCAcOCryIKKcHqWZkWH+dJw6G+xl6nP9AqZIKoeQdCnGj8OTXxS2S/PTUB4N58ltl2oJ
         16hw==
X-Forwarded-Encrypted: i=1; AL+hErFwu5bTAYyRYgdnK+xF0nMlZZPshBs0ozQbwcW1puiX7woBpSOJxn1ocLW4xPl4SF76DW+af2H1FB6ZB88=@vger.kernel.org
X-Gm-Message-State: APuU4Z8L1pa8to2RmA7U3vBnA0uWfJe2lpl2XKwQWCJwxytd8ocw3xPL
	5zW9IWLNRXpcn877nRTB7rmYpFSxv8QlsOT6cpc4aGn3aUnRFGZzt/LOkJj6x3MIwKE5mBP+NY+
	LgAKKWYQoT5pDEvCQY5H/PKjN1gR/Ba0=
X-Gm-Gg: AZFdTZdBGSx6mkPt95AYtY2x08pCQABtQ4fTIkYR7/l34fH4wLkYQm8M+zjQ6UVo0Ux
	LzBPHPAy1Ajv2L0+id0XWfgA3kSC4SfCa14wHhCcmzhvqZhO1lf/wZSB7d/F436B5WpDnWfLfTX
	ZOVVj6Oozyw1jUM82qNMIA8lnrYtCEfEXp4oB6h/Dma46mIUayrsqJxLny3QKaUdXvt+GmjsfJ7
	7kkTDfnXEP4Fnq5jmSnagQ1V89C5XlB2nFXKaAoYjTSaVpg+Jv8lrUw4PG1klbJ9LnYVmsaEfwk
	AGKFyVrmD0t7r5gMMPgs++Ke5kJddWR3X8Kk9yfEWE6E42HbsM1Z2Lfh3014scu3XZCkwgfAmTh
	NudpghUimSWzHC6bvuWOmKz6G/qjMo/wCAn/SDDau7VrtLtxf/ZeI/QNZyWEWVSms/kf0GKfqSH
	vn37jyWQJk/cDGOST5AR5GSdSJ/B3BCXWsRjq21RwVdGAwrn1mwfPimw==
X-Received: by 2002:a05:6820:1353:b0:71b:d841:8ff with SMTP id
 006d021491bc7-71bdf72fb7bmr3329417eaf.49.1796346224167; Thu, 03 Dec 2026
 17:03:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113090758.87172-1-dennylin0707@gmail.com> <aa4fecc0-60f3-4888-8a78-64e3efb7e096@kernel.org>
In-Reply-To: <aa4fecc0-60f3-4888-8a78-64e3efb7e096@kernel.org>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 17:03:32 -0800
X-Gm-Features: Aa3M54rsPRRQFnj1Xs-gqyxnuQoiZ_bRA1CkW8WeFvwDNPU8bpdifnr-tL1i4GM
Message-ID: <CAGEkeHeh8sQ6FzgEtDoNeqVtEqadDZJSzVOmOCLTJZYkm9eK-g@mail.gmail.com>
Subject: Re: [PATCH] virt: vbox: Do not report user namespace root as root to
 the host
To: Hans de Goede <hansg@kernel.org>
Cc: arnd@arndb.de, gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

Gentle ping. This has a Reviewed-by from Hans. Could it be picked up?

Thanks,
Hungyu
