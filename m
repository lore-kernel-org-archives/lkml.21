Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325360;
	b=OyT/p8IBP9axAMOUclJfyLb+n+niJlG5WoLxnPSPuR1hhAY9Y66ua43WtuJ7JYUjOulB
	 WpYqcQ4hyzzhWBpU4wlFDZxUhNxKuJWxUHIotDE7MgIynsdlYv4TZp75286KD5LD96Dsr
	 vmeUk1q5/kCXvZMLaLVzcUU0XtCeSHZ8AYbYkXTeDUflEtm4ssxfPurQ1+hZN8Zf4mFOB
	 1UVCS9EWWvHmSpcGV6lJ4SscXb5tPKJmOzNfS07hFig9ycHpVoSGN+Qg3AM+h+WofUhYh
	 rXyVg5DYrMNOiJSFGaH9f68y29+qxOjUFoUrJ1d+AsWvqVHLIFXdRUJXUhRjUYjMNXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KittVeBElIUAGmK1ARQlcEohnicHvgJ8EKvX/iuuJAo=;
	b=yyS/XUfXV/rNtYdVSUp3s9qJa2dPucop2AfNIeW6Vc31jQIMMNs51bAScZOfvJ6uYS6H
	 5z91A5+3iU7XYHWO+xiN4Jp54iFrbVeYuLD2b8pUP/ojg9ocupHQ9ODqqdwOjIo0Evw5r
	 XYw0cdBsCzaiA4Jo96d1sgDkxLBkXVoi4rqeGJr1KBI26gzqNGKkcA9ASZX5Yjs6dG9Nb
	 djtzip2jFHISaVLFyWdV1mzq5X8yyKAU4/mDnNZQBMBz3eaCIE479W+/kuArIg63CFuGz
	 pVE7sekAI4rMjZ8EDW7rKuv2hsNX0iLMtuD+dH/mQ/NkUgxeU2I8w4KO4UzCN49Nd1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNrbVv7z;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5EF606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5EF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNrbVv7z
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c559930c761so73882266b.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325359; x=1797930159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KittVeBElIUAGmK1ARQlcEohnicHvgJ8EKvX/iuuJAo=;
        b=eNrbVv7zzMHEkaTQs7fAAe/Y/5jBMHXeYfWLKUsJKt4Bu5eFIMcdsBWWtpejCBWpGZ
         G2kg29y0xpQTDY3YLwmceB0736oypNkVxe6YFY8qF14fGKuF6SZvb7M3weL/iNFJY8N6
         gkY03oznUT0auwCaVyxbFXfT7nNNanF3Ko3Mgqjw7Y17uSUZCZ/QuznELbLyMCJnTiqc
         lxIIyt3j76HkKl7xwFY75YATTJozdZW72322LwGrnqfv2Ywv7zp0n3weNlSec0ng9cLf
         iY2YenwraHHoWF2+ssbdYVezbhQ0nlx5gBIsgsSO7m0O2ItiaH7fB498oKLeMdYGi3cJ
         DvxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325359; x=1797930159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KittVeBElIUAGmK1ARQlcEohnicHvgJ8EKvX/iuuJAo=;
        b=Xf2EjRf9JC0nJ3obKvbS1/cDf8K6CekETwe/xZL3wR92kONmh1n978Z8YQBTffeDU2
         YTP/mKDcXUhy9VkkvB0OUiJX1TtSa3t1fRzwSBFpAxOkNmh7h+t2Uc3IXiCEqxWYSA/2
         hkqnQDJFzLm8kizdoMc4ZoguvB7/ho/iiNQX2e3YTsH5nfyH3gzMS8mUEmo+uLmmIASE
         FSOwZHOsfcMW2Lq5cGTxZWMtDNl3zA4jvRzBAeeg6pyHWsm6j5a76sjP7qQo4ZAWe9dT
         POIPmgd7hYtNacj/DuBok9dilxMlSjUAPCghZJXB0ybYPGmlVth+cCLwMEvaP6/QDWIO
         p81A==
X-Forwarded-Encrypted: i=1; AL+hErGCM/DqjK3QgorQnQGAQ9Zq17Lkkdr9S+2WbixMsNu1/rr/1YjhmDgZFqTVJcMqrPiVOY4zsJrNtCTfivs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8i7WJpiXmSqo0YCZ26uktJV+iz1pInOn4WlJ1oW/bExEhCxSIp
	KMqdCXW/ocscY8dD1jUCe3VG2WLl4ij5hZcufc67zlLbmm3ghAAgYDSb
X-Gm-Gg: AZFdTZfa3fstV0ljvTYTj79Do+sbXOKiwi/kWn1C/i55hRhbrycyzfMIq1eDNDaA//m
	QRYjp/7lDIux5vy1mRb3rUfBv88ZvVXe0m84VRTjkYXVZt6YspYKSq2SdO1ZUozkXetpcqucML5
	u86SNHY7RxvCzsCnIGPtNccT9qBIjOdw5fcUDxeSwGei72S6DlzsZ3aEAQqp7zLBllfxsuDm44+
	GZUdSAUgwdZDLJkImt/sNVU+LBoRVsWDOagwLgn4ijTqkWiKlu8nwUi0wJSQ189h5Nmb99N64sk
	P5/Z29dxzDp2duU/Fccm6GBM8YgcDVk5WdG39NLKpnkT/nmrsQbxT7sZMEA1QMsYoAWDPNgJDNv
	PwExOYdSBaW7+l4scmJSqKjJ3F/5YT8tLvBg+hXxYPDByjK+TbYwcjomeTBGaxNNqcCbKeD4aKN
	n4pdJMERHbp/HVZFW3nF/YLP6mNN1cSB/+Ili5Oc8scZmgqyg0CapDNnBlLKvcan+9VTbeL6UYU
	9nCv7l3VhoPKpf1Zo32E/2tPG0dObNqSt9yPNRm8TYcsIdeqTdLQYxwnZfEl9L2N8XpIG/xrsmt
	80hbnqIlTyepRfuuX/B7L3Dzn1c=
X-Received: by 2002:a17:907:961e:b0:c29:3c97:c994 with SMTP id a640c23a62f3a-c55f3982dd0mr614830666b.35.1797325358112;
        Tue, 15 Dec 2026 01:02:38 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f89aasm34630166b.18.2026.12.15.01.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:02:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Tue, 15 Dec 2026 10:02:33 +0100
Message-ID: <20261215090233.3679843-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7E7mrhaTwvOh3x0Y-By5Qh8Ak7havM2xyi5-XCr88xA-A@mail.gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-2-wafgo01@gmail.com> <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com> <20261214-prophetic-debonair-ladybug-5f5282@quoll> <20261214125309.3215135-1-wafgo01@gmail.com> <CAHi4H7E7mrhaTwvOh3x0Y-By5Qh8Ak7havM2xyi5-XCr88xA-A@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi William,

On Mon, Dec 14, 2026 at 05:21:16PM -0800, William Zhang wrote:
> The reason I suggested the enum is to avoid adding an extra entry for
> a variant from the same chip family. There can be many variants per
> chip family. I don't think it is a good idea to create and duplicate
> many properties for each chip variant.
>
> Understand it may result in invalid combinations, but  it will be
> obvious mistake.   To enforce the valid combination,  can we do
> something like this?   Or any other better idea?

Your oneOf works, but for the schema it is the same as two entries,
only the description is shared.

The file already has a pattern for a chip variant: the BCM4906 boards
use "brcm,bcm4906", "brcm,bcm4908". For the RT-AX56U this would be:

	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcm47622",
		     "brcm,bcmbca";

      - description: BCM6755 based boards
        items:
          - enum:
              - asus,rt-ax56u
          - const: brcm,bcm6755
          - const: brcm,bcm47622
          - const: brcm,bcmbca

This shows that the BCM6755 is a BCM47622 family chip and does not
allow wrong pairs. It is still one entry per variant, but each one is
small.

Krzysztof, would this be ok for you? Then I will use it in v5.

Wadim
