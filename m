Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115240;
	b=gjWVMrv8QvP7BKA55gTNLdpVNgUA1wp1Nis+RVsIC5etuQF41B+3JDhcXK5+P1pW8480
	 RFGM+OrN4hNKdWyl3hAQXWddgdUf8IzYg7zTtAnJAEhF1clmRdQxqh0jjQhPByJeFo8I7
	 /+2u8FpnA5CddoQlWfXfHpPA6mQcABb6RpRjnzuK9Kg1hnTq1P8GD7llgtz3/CHGn0Sof
	 dUB1Sr67xz9AQIt9WvfAo0Lvg/8k7Vz0qje3sINLmpcUad9ek4JFydQU8edQ4NJ4MRPuX
	 i32Zu2A+PlDP5KPaSZiXS7Nj/9anac2O2/IO0okJw74L40Cy6yHjH7UxdAzEg06Lsrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
	b=qzllo9HBEpqTenSbxbsBQtAp+V1VMErosBcvRt5h+/6gOWP2lJEoOEfX+BSmFZQ0vhT4
	 PEvWzTK/CVOuzmvVkP+acn5fpYFOAS6iW4SieIiYc4B1ziDBWFEy69WdMo9YpapILyyVT
	 u6KizTkayYvLFaO0gpXtPL4tsQPiSsLrZEUW/mvEZzXj/XAyidDnMBsrqPFBnLSlvKl3t
	 LfXuuUj8x/AdqmRmGWAx95JgaY8ZltS3TgCnN8/z4rhIF07hZSIRUFYQQzIm0O3mhhIry
	 Q/Nsrdn+qbW8GQJfezi0VwQqbD0x9NMw5uWPaDSN0vl0E5LxLWgqa8tsAxa24MzpHLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=wNKidoCB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CBD606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82CBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=wNKidoCB
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5786e099cso11524428c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:53:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796115238; cv=none;
        d=google.com; s=arc-20260327;
        b=pJMsPmT1r8ssAaPUlsQEXBYo0UqRaq9SkWUWDY7M3syNAVhS+1P5KRXaFtBogtv2H1
         0GrE1z9BBy+2UYRwwkThECSW8beGm1+4Iy+GTjMfniOZzadw30/0WbpIGmH6p0prLlVF
         IiQWH9qYbv8nhfBBugQtd9VD6EtBeR7frnHUw+mG+J800Vn0Xl0YYcAeJrQggBs+kfDd
         beSho6oGMTSf9lqX0vo4pWkCLqBsEKb6WpTKQ7sjj6gfYCRp4KBXddSt6n98TJxM0Aw1
         SgNUK5MorGfUsS9Exz1LTK1sTyLqGCqa2Ok3tECs2RR6fQ4QOxUNwCxslLGaioZ9KC9s
         JbIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        fh=9fVkwCVGBamNIkFedY8I6jmnauyINKU8p+hKrZMurDc=;
        b=VeTGV7JiESXE6aP36fxM5ZsApjVt2oK0JseT2eRVwRRS9HfWHoEJXkWiW71Sb4shrW
         0vxxY9/e2OywIGKEAZ41HGIPeIWx+5OQgxMkawLQk7QDXoi1jMU7NcAEgjEbu/LekUAD
         XA3Bcqb4pFVHCBof2i3mYXuoDRHyLgfskWBwwxmohtm5qccZwEY3cv5DS6Acy0i3yTMt
         4ks8ZUkMMdXuxr2JhnD1ehcXcvQWcXqw2svJE3K70XEI067CpeIKRxNVn4FbURdJDfhT
         4ymH+7hNMFtlQs473PjApzYZsDugDwLuYY0odkDWc3b30qprHlyX18bF+f/e40mSqVm6
         wxxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796115238; x=1796720038; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        b=wNKidoCB3T1m44m24yxUtRQerrMgLO1Ziy9HjxZ2BNIe1vDu2WxtWZk+6c14mIENhW
         lti+L1OIbfpql0GVJV2IAB6zVCfxFPf/GakjAp2y5Yys2FX6hPbdFSAstW/MikMHZhv/
         fodEdXsnjALGMEWIDLXN3qBcKZ0qYCQS4DtRg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115238; x=1796720038;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        b=mLRqRjRhOzkMT/h13YIi3IslwxIFgwFEWmROhL9+ZbVVusVmf2T3QpHv9Yxo9Tb+L1
         VaR3s/ilVfsC6vt9j2MMGgkady92l93Mj14P2iFXt/oaBko0RN69GyEt3ii/tQjVmaDL
         R6Lw7gb1GLZdWaAD0MzaEPJXg8Ae31VT7pCUf3yfoCJBZKSF52eYdYsBYQT4bg/btEVV
         U+kPMgMlJesYK41+lHbma/j5WzPmQNjUePZuLAEtQlH9jIcHrtFFB513zSrbZWSP7e+I
         Hjpwn2rVMg0jgmEh/ri+Ve30bSM4mmaAhf9tFqcFPgd0mPlUwenLU9WX5Gq3a4oOpoij
         gFQA==
X-Forwarded-Encrypted: i=1; AL+hErHFggOG7+RQKXhhv02VDAWUl0+lgwWwyzptaHR6kjizHCSmX/yQAOX9vQBcfxZN0WhLdSubYcMH23xyxQY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wsgOlLZKDEuOIQqUqn/5ejbk/GO8H8gr9YTlRuGcoLh/svVDb
	yEav161xJIYRqkZIJ+HbpyuO4jLbOudps2hIs7IoShcZRi7Ar8rFr5yHj/BOYZTtbEAN5yJwKcr
	hLmBhP45nCNzphiLkFtARYnNlMqRjMEO49nsYMQiLLA==
X-Gm-Gg: AZFdTZee1mUSa6RR72IPWEvQjLIk5t+QXiKk/KHLkNPW0unW3t8T1KO25d72xJKN1ds
	zNkWpx65gvsZEiEKNc3iVjeUApRAsjjLkGD6l2zagAbUFhmDfU0+YuBSABF0IZuuxGvYrCltfyH
	j78qps7dU7UOfOWBL8XKBH1NSJfzvo2f6Dz/ieeSjkySBUVHuzzZbwCT/hbdZD8wZ65pFqrqqKM
	3Tsh3FAdUDseEm4Hxu6sJvAbfdskCdQ7A8cot6KkN2jm/vFB3OdApio0quiinzP9pQUqShk6rzD
	1L2lBPiu8Bm06cySpuZgHqKaH7Hmprk74y/EJ8qDuygLLdR+jWe9W50Aka9wUj9U2WV5cAK/U42
	gSxc+sXU5oI37l9gFfvf+9rVFQWHoclJX4BoH+jzHrf5TJmby7vEZbpXL44+fYYJ+5rWSyw==
X-Received: by 2002:a05:701b:2514:b0:16a:c6f2:60c2 with SMTP id
 a92af1059eb24-1b55689fcb2mr34337828c88.12.1796115238463; Tue, 01 Dec 2026
 00:53:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119175002.458988-1-arthur@aheymans.xyz>
In-Reply-To: <20261119175002.458988-1-arthur@aheymans.xyz>
From: Daniel Palmer <daniel@0x0f.com>
Date: Tue, 1 Dec 2026 17:53:46 +0900
X-Gm-Features: Aa3M54qj9WuLOCmFFsIdh5Tei_yrCt5TfCHVbPec57e-lZmtnz3natJFGA79rvI
Message-ID: <CAFr9PXnVmLcbj3LS0L5aOOMZ=JQT24Vg6ik1_nuUyjpW9uih7g@mail.gmail.com>
Subject: Re: [PATCH wireless-next 00/10] wifi: cw1200: add XRadio XR819 support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Arthur,

On Fri, 20 Nov 2026 at 02:50, Arthur Heymans <arthur@aheymans.xyz> wrote:
>
> The XRadio XR819 is a 2.4 GHz 802.11b/g/n SDIO chip found on Allwinner
> boards such as the Orange Pi Zero. XRadio likely bought the IP from
> ST-Ericsson: the XR819's host interface is based on the WSM interface
> of the CW1x60, and it reports the CW1x60 hardware revision. This series
> therefore adds it to cw1200 rather than adding a new driver.

Glad someone finally did this. Is it good+complete enough that I can
archive the out-of-tree driver I've been looking after for way too
long?
https://github.com/fifteenhex/xradio

Thanks,

Daniel
