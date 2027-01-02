Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798861170;
	b=s01JWBzJ7hmo+gUX0xcSHY/jd01iwNysT2g6hwNpT5hZrY2NhVrAEijjbDnR/ok2S4oN
	 ZvFZridK8EjyFIdN6US6NgrzxZucq67Fl0Buh8CpsiB7L3ZwJ9Pm6e0jMByHMT6wQvNJw
	 mOwZ4rxraDKx3VH82Syan5Ca0VQ2+FeYfYe3iMAT/DaP2Mehj0Xx4jmsHTqHtJxsWRTTu
	 CWCuKhVi316YNQBS7AOWdXWLRz6xRTAacdK/UvOh0/jfxC1Nvx7NXLGtCVVeUeESLUVWH
	 3tA/B8kFb92UxnjgHMH4j+8Ayavv45LRYf5zQIjEIw3bTwLQsL1C72FZgwKr7VFE51w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=WOGf05Kg3b32Kf6l+2To+tZ8vhgE1hugBXL0v0RXZfQ=;
	b=rgOCiy0VUTWr1nolU6bx3Q5Zn3PG4WkQWdRmf0/iHtqBgO7oiIJ7/rQldWlMy7t4qHNu
	 OvFMgI56PsRpyaBZw6In0Hea+Hig+hidHDjkrG7QkyWyiq0o2SQtv66znogPwOCpdcoba
	 CcYh/ARzshTu1eo16x1k/pkky1AolHElztwkgi4tlJSp/4X+W6NNVnfRDMqJIHh4wqZvh
	 pDrSvu3Pv/GFdSC4NA9lLQn/btntmkcuhWNr1Zbc9EbqIyLilA9r+LF0oAuifwPffbvZb
	 NbeyjEb8Qg8YnMFQpgJ8mYebe8LHn9MC+GGw+EIIcIN1K0BPMpUQbT2Xl0RyZzhry5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V04cyFFa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DEF606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 03:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DEF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V04cyFFa
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f29820c39fso3038286b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 19:39:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798861169; cv=none;
        d=google.com; s=arc-20260327;
        b=pMzDNrYNNoFup/tS5TtuktkO+wNXEqgqdPqjvek1woZhlWVFFETmeo2IPTAsBNJrWj
         eowmRNKswUsqaquqWVsNuBF1l8loC9VOUdRa5iwV94HOGUX2RQ1SVACBQ32FqZNWgJOr
         ug/+cghDrFrBNPCYjewG0XONqA57YG2jTokqO/TM4aO6tUwh+H/e72gfA3jg+j9lQWvt
         z95h27nJQ9KpxNg5lxAqCT0/HjLsAm1zF48BMLEwoteI6fIpYWYgq18SPSCcG1cY6hmE
         I/YFiEQXDzstKMpD3zGZfqxoX3dQPsdV/lQAz3CMzt6IIg4OjL8k1OX5CgU6QqXHeAxS
         gJLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=WOGf05Kg3b32Kf6l+2To+tZ8vhgE1hugBXL0v0RXZfQ=;
        fh=TFhChNoEOwa+8ERvT31/na+RdXrDEBsbmGPRvyzg9UQ=;
        b=Y2YTUVhBoADRZ+/vYAOBoq/f0Pc38LTsn3rsFNq+25Yo/wI6zo0URuDHDZniKk8ehg
         2X0QOyqgESrkBZicfb1tMCZB7fvGmnxvojpT6pyNOIs6FFGdZFsjEtJGWTrQw9hgGTy3
         TxhPYW9XV1QoFYD1OIiO4c3QykEoXngSuClAW+plXclbSoHuE3vT0nyywJMYYXtWJWjk
         uGuxbqb5Bhkj5mqUz5OQtIJ1DpWWBs3alAu4QEM1B0zRgkICYnwMR2TSboJhhOpC9hWp
         JUbekq01r3+WNJ2HsXkV7SFDaRjbrW4mSFi/ckx8yISCqs8yy869WS72Hk/dqGH7UCti
         crww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798861169; x=1799465969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WOGf05Kg3b32Kf6l+2To+tZ8vhgE1hugBXL0v0RXZfQ=;
        b=V04cyFFauweFTchd0wfrzeXcdt8pCsHNubsFtZXptxrRsgjhRLfHyJpmqyCwGYTfJp
         uxLUgR9xTEhOq0z0UhZcovc85CbLDK3H4bwVZ50dOSbvjc+02DUTIV9p8iG0/rxRRw0j
         MPYsNBNyKKmiKRQDIs1vb96yVGQHXsag+oFOCAExbocd/wD2FR2rFoBz5TDpMbSfbbpS
         jaACz9mKnXJiQNE0e/pVmdBefp0Pi/bYVGSrccX8o7gR2WadIUzQLgCttmd5dppyo+iq
         hiLDyNou3aF9dYaCP7JO1dz8t1zsB0N5pXQk9Nudwn7orQ+PXTk9JmHnO+Pfn7myjUPv
         oC7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798861169; x=1799465969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WOGf05Kg3b32Kf6l+2To+tZ8vhgE1hugBXL0v0RXZfQ=;
        b=nEanp8BAj7O1WgC/CKPg8EykPa8FI1GysSNFXLTNhmcGVLp7/tK5eB2cAmjUlhACag
         1PGyqNy4cNuvlF5VG+/pvARVVC2v/1FRlRRDL7lSyTYxLJxIjdzn8s5d/lcC3OQNGPxy
         LScMz2oxEhglPqoySJwbnAebmFR6OPT6uqijnOCjZKQXjXMjzzsZLiKdKWGtjsxwn3zG
         WcPyCnFt41uhUWzNHYmaR2H6SM1RTsMRcLwGk3FwsOWDVmhIt9mn9l0++2gBwUcxms3o
         0Bg0x8ZN8RR9QnM5UMYL32cdHCRwn15FZ9vZMBw3jyfhoZFr6JA6Toat/KQOjkiCaSi2
         bwZQ==
X-Forwarded-Encrypted: i=1; AL+hErFbh0osuM0AHxTSxJNcP0P75wIhoP0O655ZcsbzEEnb7IAR6TMyzmLTTmRm+qI00B1F74wbbhFM7TTItr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL568XeSSgoiJZt3qqRGzicFS2rKCZQzyZ0Zk/nmUdAkwYLQwS
	lWKOetLz0y2CT0gL7mtQgHral4y2RxEKs4GqLeJpb+529Hx/IOfATVl/KbgdRl6jsawOA1gPkCd
	nLHNZ89cdjCaFhaOfreX4P2N1J8TEgcY=
X-Gm-Gg: AZFdTZdy6bOT6B09RdZ5l9mpds5Bbwt/63yW/pVJWxoUSphiqolMMVg2B8fj61cMtjR
	ay90u1jUEcZK+LCScygI1zlZjaQGl/M0g0JRGjCWVbL1IUlOwDdn0YNVXtbQuk9GQwBkWy1dLmK
	XBb4yke5gOHTmFMrjj48lUl2J809ziImamjZTAN9xsRki1S/Xm+UHSmAxwzZ39N3iPd2fDlH96P
	CCRCQIh23zEhJD1NeXVKSjFVV1HKYB+L3tM/dyox7L6pXaw4zG//0Cv3mwrx0YtXCtvIaRN/Cfw
	iwAy3SHnocRr0Hh0WifNJMLjKvnviMan8R/1d6iuuBFGd48i3b8TF7gvsU6ZDoYbXlcWllicj9B
	xueeWBDqfvI0k8yO02apBBqIYIELUkO/JrtDessMhpvNXlhn8KumCG+OocwVo
X-Received: by 2002:a17:90b:4b12:b0:3bc:a87b:2db with SMTP id
 98e67ed59e1d1-3bca87b03ddmr10903580a91.58.1798861169026; Fri, 01 Jan 2027
 19:39:29 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 2 Jan 2027 03:39:28 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Edward Jessen <edward.jessen@gmail.com>
Date: Sat, 2 Jan 2027 03:39:28 +0000
X-Gm-Features: Aa3M54oPwAWbIKp_5i01IlQPMji8SL5Z1GrIoi4aAnrLORi6g0PS3WYrGaAthDo
Message-ID: <CAHh78mjoh1cf+Wv0S1ZFhCRZd4e2fHO768zxbARET3bPDbeNkQ@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] drm/msm/a5xx: Use the downstream GPU idle timeout
 on A508, A509 and A512
To: alexeymin@minlexx.ru, fabricioakio@gmail.com, robin.clark@oss.qualcomm.com, 
	sean@poorly.run, konradybcio@kernel.org, akhilpo@oss.qualcomm.com, 
	lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com, 
	marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	sajattack@postmarketos.org, dmitry.baryshkov@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alexey,

No need to hold up Fabricio's patch on account of PR #292 =E2=80=94 I've dr=
opped
that 250 ms change. It was an early 7.3.6 bring-up tweak before our
Mesa/UCHE fixes landed, and I don't have an isolated 7.4 regression
against 80 ms. I'll re-test 80 ms live on payton and follow up only if
something concrete reproduces.

Best,
Edward
