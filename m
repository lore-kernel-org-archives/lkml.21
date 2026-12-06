Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796563266;
	b=YqVjQbkoqnSPOaFMAGZyVn9U5Rj1nWASk2c48GEg+c04ZgW9+U4/Fu28PMeUKPXULdLZ
	 S9dV4wdkyp6NUNOuOXYGzBjjwuZhZA7mi2wG9HTgMUiqJDVvhF8/58hPViQXflIXH+nGt
	 LhnsKXT3gI3gvHyx3now1il8BKY+O0SUahSYnfevKc2SokZKIXA5rv9uRbv+10U71XZGG
	 35xR2lAHWEZteajpYvbm4J1Dwapxn/bWWeIbyvZSg7j8mXjf3gLvg25r77LM8w2xa7bJr
	 +6gJIHPMsE4RMEPbRZiF+k212rJjzTqdWLfQBt8y79JGAKKqNwV7jerw+SraJEtJTVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XhwCxto4xADg1Y8LFvEnTQWgE80teL0LCRUefDH16FQ=;
	b=u7vxF32jB8oChrKYzw57fwmxQOR4NTxGAuGLvr+oZCyxlmxX8BoTFokmDuLYbt3V+B/C
	 EupqXXGl/VoMkTqNA66r5RgPAAXgySDF6PGeV9jT0H4bmmLyu2asy4SzcQzh17zWd0ES9
	 NCrJhLLJxx2KW1ecm8iSNfIsbdC80pR0Y4uuooKIVv9pyQ8/0me0C5SkG6hDnbLSJ4dzr
	 iuV0AW2u6jOd7Kiln310kuR5btuc4TJqr/En7Z7dc3vmCJzAs1HlY0ZWVzQjazjMydH08
	 59Ps5tLnbF33IBLSH9qfwUFEft/cYVgXuscXl65v/6JPHiysq+9woswQ9FqRXIkGtqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUyjq5E2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C69D606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C69D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUyjq5E2
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-717080a2d50so2156478eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:21:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563265; cv=none;
        d=google.com; s=arc-20260327;
        b=MAhFB3+98uukNDl/xRjPbg2+BIN1PalnhkBnG2TdU5npf/PxbV532U4xV1IwSGGRC8
         BXknUL3jmLS458BOWT6iHHwV2vK/7gWyg6E3ywnbxRDks5XzlnAgup++lmCBkoA4RY7c
         TnTq0AiSKDHKwbQbFTHcD2kKLbcfdGyPercCgzr/ruHbeyp763bifidDE4mtIW8B7xrh
         xwZgMbWtgMHcSa7qSIA+izyJyuwVqq4ZVq3gZIo3vBJCKjegCW4vS6HU2FTOlTb6DKsp
         9Mqt+0lkW113ZWsK2A189+/9ZZGsNm1HHuXkYB/b3uVsHRIn6eIvzbVLlSUkCLJ+7DCo
         jGzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XhwCxto4xADg1Y8LFvEnTQWgE80teL0LCRUefDH16FQ=;
        fh=OsxpHFVO0TTWpkd9nz9iIoXNJG/cbfzAlmsmMnvz/wI=;
        b=J+LbiUnSVk5nBF0JX8QQrU3uSUtsorLTwBqzUzzMHKdCDitXnbgXZxRSMh2hE//iKB
         qy2VK10X98omaj+yM/cdGRh1uwm1VYuTtyNzjDryDV9ujoXUj92kKhTPh6T35Y0ti7oO
         PzbVNXmT3InRBVlCsdygGbJK1NXLW3NAjpdDm6bQJBPdHDSxCExprVHbbpvvyDT9xCLR
         TZfHbindvu/jhjKfuScnEhH7btWDS6qr8lbRif8O2AH086rIzjnfRv811ufwdJKseI3O
         Akkt21Ia41qo1UcQ9fet5w2FfDG4/NqDHrIuKHXqew851Vr40kFvXzs6y70sna5lF8UP
         i2cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563265; x=1797168065; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XhwCxto4xADg1Y8LFvEnTQWgE80teL0LCRUefDH16FQ=;
        b=wUyjq5E2b6VuTqdA/SHLESrXV9PkWx5e7x4PtgLXnx2WMSy8oRRikW3+/EAakfn9M5
         ipPO+Ttomnjq4bVIphk7OZmu1Jlm+iXHckjTWo6RoU6hgKl0subTdQ39wc0cM6yqfuOM
         UnEQiWNkvFPb/zkxZttrulZJV7SKiQXtnPNrQzdcrBS968I3YtFY4/GfNWCtqbaFxQPe
         oXGYJ1Dr5457eeqsyYmGaOzjssLkS810K0JWbob/T9Ihn7h5BxEGw+/RvAnBjVX0N2SZ
         SKsJmQUQb5fYRURmi/MBtb0NJvU7cpZJ8DDWhmRlIXZ6czSbG0urTUGK8osCwC29OZKv
         dKuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563265; x=1797168065;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XhwCxto4xADg1Y8LFvEnTQWgE80teL0LCRUefDH16FQ=;
        b=VQEFB00Us01cD8EDPqKuhamy2BjMPyXrNTzlEgStaHH+tZkPTwEeajDS0+upEFm8hY
         r2+ZdtEXQ9/zbz5VqgXum/cjclxefPXESab7jPrd4eU+RUnRaOc+FD7INd7P63D9XYch
         PEeTTfF2BCparR0CcnLx5uzOIgHUz4sLrSAUdHk+XW739zbtdlcg47aqqm7HxcrO8Msy
         Spw+GkfVUblCq/hM91lIh9Tya2PXHFp5/n1A/NAFrW+O3OiT+iQRSWa2D3cDTaKmhJRW
         pYNrtUMlUt3TDfGdRk2ajO6MD9IgTW7ErrqtZUlRrpzTbt77tTs2umnua2rSOatu6ka6
         8Ssg==
X-Gm-Message-State: APuU4Z/IadKlKaUWm0ZxJsYoPJ1lWjO1sAoE9uA9/FfzRtptRMa8kUZ/
	JbQSRTPkyVyVeLJn802o6CBBXjJ5j/TbcrudzQOpJ/DcSgv1kwEhDHTAfS/nrXMG14LTldIhFVx
	NHTGBd1mG9NWV7XIpxoxdNFB8ljv4RnIHtN2J
X-Gm-Gg: AZFdTZediQGJWwd8PV/c3mftCi/lzTctTlW9vW2I8KdAAVWd4k67BJmyuCN8MvJLhC3
	fXJy0iyRSdffTw0tYoBPlm6wsZEe48ElSqhBN9eMvwg566p904rtRjIsA/PTCJNO2QlcGfq8+Xf
	H1MxlzKs4NJDtiNRzzzqBBMboqxxGX1gqVD0W7OWlWSAY+ROyQAZhnBYjg7F1JhWCX42q9GbW0X
	4sBghWfq+VflWc8oPUcTfaxb2Hiw/vQREegaXHep8iaIIqva8wuudcFdbh9f7lDr1hmusAA+uJ/
	iAFi3zGyjuAIimEQY3qTNFsGKZmM1BIRKmGWeqdMzya0IrUqSSKa4COcRgCWK7orNb9JlE86yk/
	ESA1Un4a1BXoP60bABgBjal2zOSI8q0Gnjqmuyw==
X-Received: by 2002:a05:6820:2226:b0:71b:7883:8d89 with SMTP id
 006d021491bc7-71bf208fa48mr6580076eaf.66.1796563265212; Sun, 06 Dec 2026
 05:21:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206131852.57945-1-himanshu.bakshi478@gmail.com>
In-Reply-To: <20261206131852.57945-1-himanshu.bakshi478@gmail.com>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Sun, 6 Dec 2026 18:50:53 +0530
X-Gm-Features: Aa3M54rEim6ZoUeslJ3AuQeeJPw5Hr3vWKfZcD6ubpgBI4WDqCA8T5u9nuT4rDo
Message-ID: <CAGLmz9L9qWt5eZ=5ks06G_uFzsRP_DmH_DpUerSNkDtFTK_pAw@mail.gmail.com>
Subject: Re: [PATCH] btree: improve performance of merge function
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

If additional testing is required from my side, just let me know.

Thanks and Regards,
Himanshu Bakshi
