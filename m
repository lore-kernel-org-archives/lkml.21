Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228405;
	b=S2VqfVW19UBdWpMR4NjchBfqYDCbomfIq8ZuGLPuQWu+/bChuQfFXfNSqAzyrsLqF0Qm
	 lExoevxo/RrgEgqU9scB54bemN9UrYOK6k8aWaSsYuE0hnt+rom9ZNPtmMeRWju70jAES
	 BWa2eNtuKCWEIH6a2gSbKvoP874cjAaNnY8h2z22vcN3yMdHvC46M+YyxZZYcxgUUqinl
	 stbE2ZohLkxQmDSw21LFVBAYXWEUgMWBVoBvdLcnBCc7S1WKjTPVOPirpuCWpM+K/QgfV
	 YCOxNwQjr4D0HrCxJTNGUNHLXDuAAA8DKelAXPD7USJURSpRce1At6wfK6MDbHBPeAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
	b=AzniVTrRcz/iDQJqU7zK2Gsij8KEuUwG0brVprr85JbAyXrWZxXhjl8w/kZQZ98EtlhX
	 F1+Or0k8OsOeZoTovCa4tCj8NypzJEhTBajfseH9CR7UfQDY71YiS0gRNt0kyqi7lTr3M
	 z8avySThRPbqKqzRLjqpuvO18rWBeC6BL0wi4eq7L44lHmHVA4B4PgwkqtXRkpcjNzpXC
	 UTEPCGRRudJMZ7/tp25Je+rO9uqwBtrKMGEtVhadcV5cEvCF8agx4LQ+mI+I3xsvIEKTb
	 1d0DLbhMTdsknVqMagX3UxQqJJozACIf0e+ogZDrWIMsKH+I1CKfDdUoI4V+fDRZ0gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="POV9/Jgj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6377E606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6377E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POV9/Jgj
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b3938d98so6415106a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:20:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228404; cv=none;
        d=google.com; s=arc-20260327;
        b=ORm2TvmoVpPriwRWnvXjwgwCs6kuWrthdkeIv3nhQX7MsWNpSa/yo3LX1rxWQfaUnx
         PKXdXT4t7ztSKIED752F9vO7OS2SehGtej11Muf19+txynJtyrZu7ziQ3Lc4My/ojgK/
         CyQRGv8W1GBWJxIz8xls7w8y7aRbD2GvoC4sXYdaigz1e+3vmi7JS3tMKqGvhqXDR0yZ
         9iCLubEMLy9txXLvGDLlq8E6D8lVPaOqxiz6xSKi6he5EWA/Jjo9ZXeSem1b3++dr8P4
         hBw2ffDDSAurxeUFjQQp5JwzBR9yYeT1VeeD75PNyzeoVWUF6Wb+i4aKcWSksgcGOR2M
         g+bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
        fh=2TRXsJ36iVgQR0QijNbm1Enwle+S58SZlJTJCxrcQWE=;
        b=ka+sZyB+s50CKmtU8o8OSyd5k1ClmGIbPe5wwlLn0ibcfOZe85grrvzISy2Z5NXhnt
         SX9wOGD3L0bPWMo3/QZZ99+M32hTE0cQWrbr+1sqDuvZ1sjwgfONwM5D8pWHK7vA5j+T
         UKzm2GdOhR1/jcBnUVhs1CuTVLDygsWE0tjr+ghRj3LoMlI18oJGE/YTYLTyhdymOAzj
         J7zZjGgz2ojEUcpV8QOufpCchwvwJwz1Ph+Q/sKF/OYgzm40YpIeadkZ+RdAXOjcdGvv
         g1Xv3xFmeSIcC9fKQZzvRBL4rYYKDDMtxNHG5SI7+YH/an6l9B8bjmuf0fi3YCq0b8IB
         7GRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796228404; x=1796833204; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
        b=POV9/Jgj7IMNI/O9l2pm2q9J1iTAZ8kTP3egy5J3xM9FsBSTkkiMPDeRsHOo0DXUT+
         74SgwhrsODWXTXScxNhYCd0rB1vqNuX6JWt16sLppe7dLzZiziMyjcG0AS26Zq4qrs7v
         9GagvKJKKp9CqLMbJxBlsE0uxj0QjQDjhrHmiQmwFpwck+EZbJK8BghQk+YtWOKexdVg
         XGRh1Si6Yj7zb/k4fZ6BwMEpnZ8Ne1OsvjJfJxGuAm9suLFIaiXEcmmZJ98yxRTwV0n1
         k8oNg2pCAGak1nWJXbZiISzg+uph9FQ0L/WYx3mB3AejgfeAVoUZPQJQ4wvB0rjzBMOb
         rbsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228404; x=1796833204;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
        b=JJSvn+ve4uYmnv7Z+Lm7X2cDz/i8521X4bresJtQMwcSyupBOX7OWG1X8fEeNwS+5p
         KBs8GVYnq6mhmaQOZEHzVYi3iWsa46KgTo3oIeTDlfmpZxYAWMBr4Sfc1xtZkX5AsnrH
         NNdCY6Bl2P3ZHC13/vfMSevYjHWusfuSBk1cVectSVSATVRmmWYJwDbJwx0kKA7tT26Q
         85WFWOI0STsVYhPY6EknUmJD76i9PqOr0kwXebDL6eOYM7frCQ987axk2NMunsj22cZ/
         1Rj8xe4fy+nZDNi+mRHe1B5ioOIQzdKluUy7x/a5tLPRU/4/EeDG0jxPp2g6bj4zgDfq
         4QzA==
X-Forwarded-Encrypted: i=1; AL+hErGW1WYKBzIubl7Bu0OyAithAOxqymvKY8eap3oZzTWVyV/5H3d1KaHf62FDADHTs0KQ9ZpW+dOJR+ybJoc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Fqd+Zs6RXtKfObOQ/swiK22S1Dnxuhaegvp279AJf9MDQyIKM
	WqKGYsrtu1mb+NIt0V8B5sScDufK/oEnU1MIsZPtCre9Hl03rsdDYfyg4capVwU70AID5IURw+I
	k3R1TEx8P7pSETC+JtV4XEJAT/D6LwuE=
X-Gm-Gg: AZFdTZdxPdpuRLpvN9NzqY6M/yvcawLowtgjN/1sT7SekwCsktgukY8bTvJWRwHZbW7
	pU75XaujwgL1R0p2VibCqau4x5l4KRDw4adh/F/8f6kd4yOuF9vp5Y1q2i8/gwaIspP3dJ7JMuL
	fdRYcVyLeone8RjUvlxpVc3tCdsDBquZDCQJlsy2hFnseqxcbBsQylFp0DoQA0hfgztmXrZ7tCH
	F/HmoFkiCAKVgn4sge/ho4t827aIq8+kj5RBRALrY2XiGOLA+K1A2eNbmTvnXn2GFTHo5wzWjiW
	MeHD42qUpoo5jArUSI/6WIUinG0AlNOGlk3phc918R+E6oshHOw72+FNISuJCfuVzGXfEh5TMDx
	MtvgNzfmwd/3nYu513JmkVK6+clliwGXBQ2l1iw==
X-Received: by 2002:a05:6830:6f0c:b0:863:acd7:a73b with SMTP id
 46e09a7af769-863acd7b22bmr13946420a34.22.1796228404384; Wed, 02 Dec 2026
 08:20:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
 <axAzp_ANsU0bbCqv@stanley.mountain> <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
 <axA5HMGKTQ-xIi7z@stanley.mountain> <CAGLmz9+zqiY61xpuft93RzkH23r74U7-QGYjkzR-3ZKZyMGeag@mail.gmail.com>
 <2026120205-visa-storeroom-eb7e@gregkh>
In-Reply-To: <2026120205-visa-storeroom-eb7e@gregkh>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Wed, 2 Dec 2026 21:49:53 +0530
X-Gm-Features: Aa3M54poZFuriNtmPJn2oSdE1JKii5a5GbCBjvA4DQtbMyXoNN5x8yNXOyg7EzQ
Message-ID: <CAGLmz9KbLABoJjQvTDvSW8MQqdGzXGHe8UUcjVMxnq8Twxhoog@mail.gmail.com>
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Dan Carpenter <error27@gmail.com>, sudip.mukherjee@gmail.com, 
	teddy.wang@siliconmotion.com, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

Understood. I will hold off on adding new hardware functionality until
I have access to the actual hardware to test it.

Thank you for the guidance.

Thanks and Regards,
Himanshu Bakshi
