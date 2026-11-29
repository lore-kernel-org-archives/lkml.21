Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953592;
	b=BeuBXfLRFnZ/QKaGDFt4rtH2NZ0tGAZAcmolay/Ktb3n6Leo7WRjRaEHAq20cSLQLAZN
	 OEm6a5NOK/iKw6zPIoK0Nobp4bqFItpb413h1NHUjNGIlqQMp9i1cJb/fuTU7qYPRyHCS
	 jjTCJ3B+ukeM81ikbSH4p0P2678XSnfLivbiiEm0DlZJTlvmO1JP+VuEHWRGIqeCReKat
	 gtrZjr2PAnmThFszbFFhwEOtWsPw+nLI7Ig7bmisSWaKe4fjf+sTO4Q9uHm+yleNtHuya
	 1ZvOYqP96hMGw1EUJKf2bCNfAYyz+RDtP4Orf3tnf3MNwPf0FE2mC/JRbhxnR6dyDHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
	b=fd7LqDJbJGRyPru124XFKkc6YXa+W581/VYvOKQANIZEM8WaBYXRrNRPdMFsEly91imc
	 Tab4yCEAyajRqCVWYym3CZw09VLfxg1HKycN7HKyYJe6npHtgDjCG+x+rZy23JMop+BIO
	 qrF6Tly8zz3aAXrlwVdJScxvflRFHQ4o4wtwFZ5u8XOe+fpXiDp5t1m+UkbAtpiAiEWA3
	 vV4gUh/pj4q49EXCz54iHc1xGcPOXZQFlHenL2Qm8enWAewTERr6ULmylfDeZ7AUAxzrJ
	 9TaEKBMF6Aw/cCx5ZEYBvSYHpBQKz8B2RaY6re82jnA6tSL58lun8BXWOW8e6cdtS1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i61B73Em;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62755606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62755606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i61B73Em
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso6481010e87.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:59:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795953590; cv=none;
        d=google.com; s=arc-20260327;
        b=p52xxFHU3kSq8aU7/Qo9/eGoF8XjC589W3VcFaofmbj5Ly1sJM12ph0z4iJsXkR5Ek
         7vmUi9gXrLGUFSrtwRB63LRMCdfLrq685m3nIxCkCRIYT7tQ4i040Br4eeyIF7gxZ1Cn
         tFpy+WkmnWfFfozB569B9MuB3DT7BU65ff8v6+GpmH/YhvEAF3WEPcUqHWKJbBy/U38m
         d3bz4WTnk0NyNB5CGbDfaenTClixFGb2wH8Ruu9dmxCS1FMIPnx3yNw86F1XDmL5Uoc3
         gvyHmT5fW6mbGF48hvb7yde8+MkLhNWzgRR3j9X5g1X4dH06j96ID6XDYpCGk9Le5AXl
         mqdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        fh=wwzfpLb07DMLzDoXxAP873nS7s+ehfEiHRj2G2XYM28=;
        b=I/IYGUMRRQ6C3WXNfOpGEOSQChCPNjltVVLxoIfsXq2G8GhrL6doWM2XNfGcMsJDyF
         G0WYiiLhqNk+Lt14EquRdCXRgLlTjti5DavQqcbBUEJ8tRDJ86Awcr4IKyxeTMklv2EA
         egUBhSFpLBQUBASuK72bttMSuVDfya1e8m5x6/z2nEzG6+uRWraGeOaKBewpxPPXkfsp
         KEhOVJdtqTDX+6EnU18SSfUvNI5lShryuLq/AWOttz/V2Wfd89Nhqof/dD3tNTbBepZT
         i41GDx9+mzNp6PNN5tUUAPcpHjqsXZ/TW8ZfofFQjTZrFaqm6f5nXbXIO+417rB3xfrp
         1tdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953590; x=1796558390; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        b=i61B73EmDWizOJCAOhjV7lqx9LUQP/wADV6ozCaad2Sw0TJ+yJCRWnY9W/ywmn2m50
         py04A1M186B3/nf1XZS0pFHaN1Sso5tT27RNaL1wMyLCd4J+rfykH+nd10x+BxfNbjGt
         JpFE7Yi66nLF5jrM5NdtAoxSpGYEYXmP5zGqgbXGNGQAijUcIaWEzhfZmQLVmMAtoLz6
         ByM67awiuWc84hFQo/xXW0+1iayK09dSilG1rX1IsfAm58bO9i1LQm/s7d8DCJjZ2bKS
         xUycaMvOSfOeT7TdvaJILX/U7ASsTv+hFRV1qLH5o0jeNwy+XGaNAhMfbehzK+0rT1dG
         pNfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953590; x=1796558390;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        b=LZwQRUeLMya3MwfiNgksRLF4rLOROpApeEPFWWnUbvVwE5vLPOPjVc27i0zBWg/jIY
         nIZfqQOc0uTkS+bF+P/EbXXhJOfqgsVQeFNKSDitePAcB3SvdQhrTjDQQVXH2/ifHDAb
         JfWzlIkiSSPCOZZqefPXAbBczyLKlFsP5497v6Julz4+5OFCWuPjHyADKGFZn2p20JiW
         zKPwJ5NFasej2hVl2tRGCjZ2nTVafK0i0pAy4srhGzP6oFC/XVdXnGNSBkxCQdovSOI4
         /C+htzFtfh66ql6f2nfS4hVzsEhf2vPB1Gqw3pSm3ifB/nFIVozebTb6fAp7sb6/BLqN
         sLDw==
X-Forwarded-Encrypted: i=1; AL+hErHulO1aTfr9JBW+I784x91rOLHQBKuk/xeDCrdJqs7xjLxExkTJPpFE/K2pqFBgFcezdkJj2zDDMqzc9qo=@vger.kernel.org
X-Gm-Message-State: APuU4Z82DbRGQGKi1ZJyrS2XAOjCuMMKUAXVmxuI+XU8SxgxsIDYUr6a
	Pajwt394YFWy77voaD1wYLWl3Nr8z2asnA/zfWjzy6SzlKxe16MCJBVCl/m3mb+foV6fyMB7aSC
	LtQAVll83sUimDfQ0gJvRhxmheVeswvE=
X-Gm-Gg: AZFdTZd/jzxKDm68NMHBTwW68vaJSInEFCcmUXX58OlFajsJvAXKH7TDHkzeiBMWXld
	B7qbFKoZcDsdMWY65ndZN3HgpM4rw0tllfzaO0wLKPmlR0rtzMt+yx8QovZOvb0IJHqFseJ1fmb
	1hkFhlgScwuzUEuKIRyDe4VpslaXI+pE/zj+yHBNVMvocgpcjyNknNN0BILKebWFwSlNRGavtPh
	mAgfrZjwyuhFza1fhgYt4ZARzpF/XBGxAEV/ZvtA2fiY+d+c1cMKCjPZQkPLBOCl5JrBq+6Y213
	WP48nBkSaDy8td4lnQCc5B6tYP5zoo5tJfqlDOTclsUijStl72YJqzwduhtiUeWVBfHk2OmfXoZ
	cZQi4qQpKS4z6qDGYGze/fQ8jhLUEM7oO7Sk=
X-Received: by 2002:a05:6512:400c:b0:5c3:3a8b:9e8 with SMTP id
 2adb3069b0e04-5c33a8b0b9dmr2673718e87.63.1795953590261; Sun, 29 Nov 2026
 03:59:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-regmap-kunit-val-bits-v2-0-81db3b79cd3f@gmail.com>
 <20261125-regmap-kunit-val-bits-v2-2-81db3b79cd3f@gmail.com>
 <awbk6Ah554O_Nxg5@ashevche-desk.local> <awbncgC-qNTtr_ID@ashevche-desk.local>
In-Reply-To: <awbncgC-qNTtr_ID@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 29 Nov 2026 11:59:38 +0000
X-Gm-Features: Aa3M54pJNmGL7GNHYqoU5uZCBv49Zyhh3_DEdTI7G-WK454LKrd__T2-LMUzvRY
Message-ID: <CAJsKa+5dvApyOapLg0BU2mBiyoOpNUcK1kSJift4ofiu0j+Mew@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regmap: mask values to val_bits on write
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 13:49, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > no? In other words, do we have cases IRL when val_bits > 32?
>
> But this question stays for this check
>
>             config->val_bits < BITS_PER_TYPE(map->format.val_mask)

No, I could not find any. Values are passed as unsigned int, the core
formatters and regmap-mmio only support up to 32 bits, and regmap-sdw-mbq
rejects anything wider. GENMASK(31, 0) is also fine, so the check is not
needed and only val_bits == 0 has to be handled:

if (config->val_bits)
    map->format.val_mask = GENMASK(config->val_bits - 1, 0);
else
    map->format.val_mask = UINT_MAX;

I will change it in v3.

Best regards,
Raffaele
