Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619833;
	b=u+1hdGCDaONjzQUvAzowUFZ27OIx0C3LEpPi8lhS+kFFWjgL9Dx4vh6SV9Or5S3LsY6E
	 zh6VATtLKFHbVRRywU87fYrL/78bRnhXmvNFDSSUVqhQmKbj2Q5nlCZUwH3bKdojFd4vy
	 dFvdO3xsU+1b14mNRjDhsioIE/FFqB9JAJlPUffQicYZ4vApYYBIM7tOzqaEgDamgH37l
	 HOV9XUYoLXnKofaf+VXcVJ3zpzjPMhGLh5AVDIyBUEWkfsrQ4rkACyPrYWJb+11R6MjCk
	 SARSsM3Jsz5i/SjYGmhPiCGUVu1mcGN88w4bTYucMMTNo04NwcFBc6tBSfcXHVuEs+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
	b=10J4x7zAh2kd4tjjdMBJhKdrPp654uxhwEnR0ulKqFoz4jg0CpuWFTJnGIbUnCcPKSEP
	 ybii31UgAYHUPYn7vbv74U65YblzJJe/iff6GWE2j5GcMWuuH9NJLAK0ayG+5hSFz1Py+
	 LyMcW6/xzQ99KlC7DExWr6mZVM45kskrZtinLDxpsHSAS/pif+ezNgDJZyK4UL5mWHwFQ
	 OCX715jrYnzozs4UNvrcf3g3a4qQ1VlYDEVXVGTE7d6uafWuUcGMNeB71LMo5Km2OdGEL
	 P8p5TI+yvvkmDy2nJtw8cQpyZ6qQUYB/ioO6sauj7h51eGEER5iqaKZVgGUI/ubNSvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPn4n4Yy;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D781D606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D781D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPn4n4Yy
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so1181143a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796619832; x=1797224632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
        b=sPn4n4YyDWuggzXDEhf8Tw5k832cKCxZH8e3d3zQoho9uTxlOAShcOWP1jGIMM99lQ
         WAzEQ4RTSqyFQk5ZNXHf/eRmgjlfuKAY3OhasZ7ylO93wsLLItPbf4LlEGOv2f29eaUo
         HQULTY6tSVQ6Eetp77B9DWwH7n8oAZINgADEwc0QX1QuHUEmErLkNj/AfuXx97rt3S5z
         T594o2XilVvdgTuTRZ4hCEVVvBPcTxoqP8QuJ/M0mTBnGCMGtz8sVTY13OBmmlKN7+wB
         iWwMk0uGeMrJzpyMd1UnABpUMKUfa2m2y9gltujtygcoAWNNtWuEexBUPiMa1wXGexh3
         u3hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619832; x=1797224632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
        b=ZE3kbzBNjWRfeUuIoyKzZCC3Kpzq9VYKoaP5MsKQX+FmV1oEJIIGG7vYpfcLblxGeC
         JANshfEsNKqmyezeQNowPv7HKlsXnCFQ/r52m5Q4ibrKMpmfkfxW7MG6Ywbe5CoVpZHV
         3OIO7yzIwlkqvDGARWF0r5a+9ACYuywMARonLRKJ2kfibEVbME1lBNapLYCvPF4gHrw9
         yKcWJ7V6RZGp62uRRq18uQPaXZ3HiImxOhpnt67ebUO+wzq8ms1PTzLRD97yPqDNNZi3
         rU4VganmDCafYmSmbJ5d00ibDKPbAaq17aeM4KW/eNLTDF3+4HtQp+ZInE4iijMGRk4W
         LsaA==
X-Forwarded-Encrypted: i=1; AL+hErEVQxqMwYxBLJYVks3qB2z6W9fXb9LCg1/xGk14QxJsXnV6Uh1PRFg/cwT4K1HupSxd6eLax96t5Lkg9X0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlJuT+43SzhfieOtqMTD0KoqMNVb0rRZNUX/SW8cxaS5Jl3xPV
	634dNFgkk+y3APUzJhLxLPx5J89hOyi4+YSKSyToK8GRLhGofi4dmQea
X-Gm-Gg: AZFdTZe43EWra9Z1TmuMHu+quwaj3nakpirWnaz1q1Mv+yrhxykW3KFXBzsZd6OIEAH
	NbtOfVqFDPPod+1zjBXYQ8MY/WV6+1CLYWpm/dQ5MwobgoGfvlMlZvsgh4laVMQNIQVEP0kGfrQ
	fwg1gUZBK/9qvdzsBum+W12tEH0xNQ036hWZMXNYh7fJ7iFrJnJVbql0BJz+wzuUNsM0XLxczvs
	DdrR4/2IMO1GEN3Oq8PglB05MbnngkSfxEIm+dY1LhNNYM3Z2g2NyKtIppA+hEwu22U2K5FDZhC
	aJJgMZoT/HOoZPRq+xApztyZnWBlU4HxvmZedZwqtTAFrJcy5CJ0kihzc5LfFGGHqTKdIMYghnh
	0FfB/1J2Noa5c++2tvq0+H+lq7drbK1xiT7FiacS+pxQyxecf8kKiZyh2jRzb0Sx607RuHV8/ET
	31ltGJhKViz7PUs0l22iVZLEmHJUA15hSDv6+XvjykNvVPCKCVNCDxScHD9IZH6Tpf1+SfZ4Zky
	6iW74F/be7Cx3ZjkIA5QfxOuuNLJpV+G8V8B+muzUjr8o/GYgTdcHc5Q0hNUQ01SkMrDMMf5YxG
	7bvFiLr1stpzDygc2gqrCYwKjP6D4GI9h+BOHqpA89O5RwLl0+f/PARMnOuAp5rIWSFFw4BaSbP
	0zznrhQCaPY04AtxiQj6EXsZ/LzMvDOp1WkiadWjz7yBOn/jWgf+NtOIbyl9x614f+YMR3UMWoh
	5LKAhk7YG7JiFM1r/M43Bu4W2kS4xq+VU=
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b5e069afa9mr8908694a91.60.1796619832180;
        Sun, 06 Dec 2026 21:03:52 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm20456871a91.10.2026.12.06.21.03.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:03:51 -0800 (PST)
Message-ID: <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Date: Sun, 6 Dec 2026 21:03:46 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next] ppp: remove BSD-Compress support
To: Qingfang Deng <qingfang.deng@linux.dev>,
 Russell King <linux@armlinux.org.uk>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 "David S. Miller" <davem@davemloft.net>,
 Andreas Larsson <andreas@gaisler.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Alexander Sverdlin <alexander.sverdlin@siemens.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Ryota Sakamoto <sakamo.ryota@gmail.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Paolo Pisati <p.pisati@gmail.com>, Kir Chou <note351@hotmail.com>,
 Jan Kara <jack@suse.cz>, "Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
 Catalin Iacob <iacobcatalin@gmail.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jes Sorensen <jes@trained-monkey.org>,
 Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Carlos Bilbao <carlos.bilbao@kernel.org>,
 David Christensen <drc@linux.ibm.com>, Ard Biesheuvel <ardb@kernel.org>,
 Niklas Schnelle <schnelle@linux.ibm.com>, Mete Durlu <meted@linux.ibm.com>,
 Halil Pasic <pasic@linux.ibm.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Julian Braha <julianbraha@gmail.com>, Breno Leitao <leitao@debian.org>,
 Taegu Ha <hataegu0826@gmail.com>, Norbert Szetei <norbert@doyensec.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-omap@vger.kernel.org, loongarch@lists.linux.dev,
 linux-m68k@lists.linux-m68k.org, linux-mips@vger.kernel.org,
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-s390@vger.kernel.org, linux-sh@vger.kernel.org,
 sparclinux@vger.kernel.org, netdev@vger.kernel.org,
 linux-ppp@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Paul Mackerras <paulus@ozlabs.org>,
 Julius Bairaktaris <julius@bairaktaris.de>, Roman Smirnov
 <r.smirnov@omp.ru>, Sergey Shtylyov <s.shtylyov@omp.ru>,
 Linux Verification Center <lvc-project@linuxtesting.org>
References: <20261028063452.25812-1-qingfang.deng@linux.dev>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <20261028063452.25812-1-qingfang.deng@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/27/26 23:33, Qingfang Deng wrote:
> The BSD-Compress decoder assumes that accm is 32 bits, but declares it
> as unsigned long. On 64-bit systems, consumed code bits survive the
> left shift and corrupt the next code. An x86-64 PPP-over-PTY loopback
> test reproduces a fatal bad-code error on the first compressed packet.
> 
> pppd normally requests Deflate in preference to BSD-Compress when both
> methods can be negotiated. If BSD-Compress is selected and encounters
> this fatal error, pppd disables compression and logs:
> 
>    Lost compression sync: disabling compression
> 
> The link remains up and traffic can continue uncompressed.
> 
> The core compression routine has remained unchanged since Linux 2.1.67
> (1997), and the decompression routine since its introduction in Linux
> 1.3.33 (1995). Later changes have updated module integration and
> lifetime handling, kernel APIs, allocation hardening, metadata and code
> organization, without correcting the decoder's accumulator width.
> 
> A related problem was reported in 2024, when review suggested using
> unsigned int. The decoder still uses unsigned long. The PPP protocol
> drivers and compressors are orphaned.
> 
> Retire the optional and unmaintained BSD-Compress codec and remove its
> Kconfig and Kbuild entries and defconfig/selftest selections. Remove the
> unused internal DO_BSD_COMPRESS definition. Preserve the UAPI protocol
> definitions and generic compressor interface. Deflate and MPPE support
> are unchanged.
> 
> With the optional BSD codec absent, PPPIOCSCOMPRESS returns -EINVAL.
> pppd already probes kernel support and disables BSD-Compress negotiation
> when the probe fails.
> 
> OpenAI Codex assisted with the commit message, cleanup, and PTY testing.
> 
> Link: https://lore.kernel.org/netdev/20240812084312.14127-1-r.smirnov@omp.ru/
> Signed-off-by: Qingfang Deng <qingfang.deng@linux.dev>
Hi, Qingfang,

Thanks for this cleanup. I wonder if this is a record for the longest 
broken feature that went unnoticed by users...

There is a remaining reference to BSD-Compress in documentation:
Documentation/networking/ppp_generic.rst:(Deflate or BSD-Compress 
compression), as appropriate.  After this

If you fix that (just replace it with "Deflate compression or MPPE 
encryption"):
Reviewed-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Ethan
