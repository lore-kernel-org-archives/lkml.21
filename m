Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620349;
	b=bmHimf9EtSgKyuc1jMWibVSCFFJKCdbUGh7kmKFF77p6uCSu/o6KPayPasjNqu9aBP/0
	 6+A/pxNHiIDniNoYslbd39h0M//uxmDG2bZD3zuv0Sk+RrK4r0FTKxuOb8ez6BLnQ+P6E
	 i0eAEUpkYQzAth1hEdtdIMwdCUtDOb//jXmrkKyvXPaF5PYFtWzNF3biCh0oHyCTJxhCj
	 q3ntHp4QevM4i+DOC0hq2fAzxvg6nwe32VtFUtPthdM3PHIkRA6BMQA7Qt2gaUhUGtto+
	 uo+X94dVdpT/tPbfbcUyQ2G/z+J6SGZFqGT+nax8F8z6Kwx1XWCE8Z2N/MW5KyeozJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
	b=N/fegwVNDbvs7bpI3PE9a7pt+bocH6a5R7cGbpoYUqJkQB0XHmZiUClAba0+kwBfLPBX
	 a5hWAKbrxA0fqsNKFWbvZjxJn/EtEwlwB6ubaIzcWacsX2ojZTq9lBf5vdQuq7knhk6Aa
	 BMKHOdiWIMRP3SyiPEMYCDp+lI448TOtZ/JM/UhgPCBu9z7rYt094h+VPimTJPvULSsKo
	 /YqG/FQCT91UgJkFdBmhtqxOVaEpZcShFb+aeumAz25ElQkOozofHpVUhSCWCAXL4ug5x
	 OadNY1V24L2GKpW9o5HC7fhXY2+ecWB6E10LHG5y75qX61aaPiS0n1OQ4z5VU62m6eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFW6cqAF;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAED5606A685
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAED5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFW6cqAF
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b3fa8df5c4so1340918a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620348; x=1797225148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=YFW6cqAFXWqhiDEqCk/ZB+n7cYC4ZDX40+03ohZz+Gg2kEjOZ1YqCsaCOQTg9YzM4/
         ClRfsa7NaAGho+Qzr5a8kjHQhazuptK9gu/ogEoR57GSuDp+UPm3vQ4adFraQ2bDQ9fR
         +hNVltDHhB0ztaTTnuCbetj7njg6kwi0zNq3zbFITAivy0wtNhmaiwrjtrliC6sQwnvy
         HzawAsqmtv+RjeN7fN3ECrmmMOBeFji6QN02nCiKlH1Bu48Gp+p9JUWX2JFLjZTv86wt
         EPMbXSrYCwYJ3kPR3rB4V5kuNe1GVli6rdHsC7LphSPDcY7d2O2+s632mkvFYbhwaQSr
         bVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620348; x=1797225148;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=gtVhHynsZ0NGcJN6FuJtWKkEuJBBRfk8su43GSvSkVdOX4nilIjaDrD03wxvYtT/vZ
         Ylvgz+u1HC0r3rjbexeZN5aFomnDcUvYb+xU3EVcuthJ04MXv8pALKDxnzuMKbvpkEfV
         X7JXy0cRuuRC7h1VSnC65Nsd1pqvW8soOyNvmL5yaBljKulrnIINF16zYkgSYPihxZK3
         NibQ7oIozZR1EwtqmLwFOR/IkWVDPTxVpwRgiUD8Y9QYvx5AXueQspMLx1+/OjZl518l
         NtGKr8Tw7HjbDJUmTtizUtmkU4Qui2fro5eQIuDe9yTy5R4FJXjqPQRmuKU+/kMfTN4S
         nOCg==
X-Forwarded-Encrypted: i=1; AL+hErHXZ+apUiZcLalqZAUQ8qhdae3pEcBYEcZvdU0QIguBThNDsYKobjQgDOAVbpLzaVUqGlpNzN+J5h5ZMfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiKLTLYsmc4Cwu0dcLsGgm/R4sFnGfFmrl12f5cdozRTDkvti+
	pXKMIOV4xK4KJz7xMdqARSP05mFHXzGUvfw+1X7SrP3i/NUHMU5Qhdfx
X-Gm-Gg: AZFdTZfRcdF4VGV7wvypLrFcqd14Wtgbvd+dgV2/7vaa2ej9x6OJdeiuwiAlYFDeYjK
	xHby0VwGPqI8td+wIoVtq9IvkVoFZEmgpvR5CRVyejqb5+R82DPtCTFQN2Xcq7a/CYQ15y6luN7
	Dn0HDTn5cQ9rUyySEiJSCrnUO10yNv/rhr84TNFlwkpMPwaJwVNlADSmkjf1Cz1sXb6BFE4UXQL
	osjtN3LireYxB49SPLBCtcBcgmKO8bw9+sKIaRQ1OvXYnkV37OmhYeI6OuuwDMzClCTUot7AFBp
	5bVhOogiXj/FSL3CV1jH8ktIuz7JOjAJSiiqQVZiTLksHh7b1qkvmE/j6l76iI4bdW5W3bDkuqb
	0UaUkF20M2yG0hocJMJAaz+K4TdAYwIxuAF3hYrFGv9z0mHLamipeFhd5Ntfyj3WEJdl08chbH7
	+U3E59tLuQ3bqX1+nRNx+omOKPCBRSqiDO/7+m1gQtje1kW0/nkcXi7dCCwgoXpGbbjFl9HPo1h
	Hu4mLOuERMQe0jR3jnT0S/s1V99aHAj++kM9dccXElgzZkbHE2mZeWi64Jfhy7vqjnM+dlJFy9m
	9JgjLiwGkhpKY/MxzdVTNJUgQzB19dEH2TLHnbwqD+XJahN6ZybMYrCiKSfe1U21k7jSGM6eyGT
	j7rKqxIYsVAvpxahGKATQmzwQOb9ioxicqJqTWh0lO6mgGDn1qiMvMXP34/ebSIoXwLzpSAiVKB
	epLTeNNO+Iyg==
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr8533113a91.40.1796620348168;
        Sun, 06 Dec 2026 21:12:28 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm6507188a91.2.2026.12.06.21.12.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:12:27 -0800 (PST)
Message-ID: <1fd5f6e4-f065-4bce-a6bd-9e8a5c2cee38@gmail.com>
Date: Sun, 6 Dec 2026 21:12:22 -0800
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
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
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
 <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Language: en-US
In-Reply-To: <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/6/26 21:03, Ethan Nelson-Moore wrote:
> If you fix that (just replace it with "Deflate compression or MPPE 
> encryption"):
> Reviewed-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

On second thought, that's confusing (MPPE uses the compressor framework, 
but adding it makes the sentence seem wrong). Just remove the list of 
compressors.

Ethan
