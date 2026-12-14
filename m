Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.86.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250914;
	b=BSAxJYRctaSwZqIMVwha4Wz+gejzv0cuUIIaftAuSAtFEyRbkE7m2Kk87Oilz+33IOMu
	 d1SEvczRk2sMZnuklnp9HoDceW35clon6v7e7xwZT0DOjTHpINxHD2Ybh9xVnE+c+BHeZ
	 IbjLEd76R2FOHlDqh6ls21A43R0ewx7jpFR+AhiorlTVnJJjiFKaLt7CQcXUvvPJeoHs7
	 kM7UwkVjw0Hlq6SQQVZaDy+gkEkdN7zqtag194z+e7wdODJBlI48ro6Q9YriyAQesKv20
	 xR4E9Qpt2W+ryokjHqRmm5kN8yzFk7ntCnX0wXMPZqDvlMu6393DMzWZih9LIyvBE6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250914;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Info:X-JNJ;
	bh=J90qyJvskGAN3PlZoMrTkv1ZNGXH+iK8WIgOznNwtFQ=;
	b=X7UfgfRjAwcrZgOK404w4nvkrvVikuev0dDSuPb760w+0mv5WhtVkdXGPGxaSpUtjzRT
	 W7Agc5BhdkC25WxnLIHvmae1vCKrTQQT7MpeF42aHgWFq7/LMOBNdwmiXpxKcAnNvMPUg
	 UfxvSiEc5bR954BzhH++D0w4q0DyUi7xw6B2l2kijOwOAggXLiUIW9owrhLsGFstQ6Lzx
	 j6kxQx4uUOVyCsm0hJUt/I39K96ZoBlp75DPSCTfX8rShGbikKG2KZPY8xFhZFZBnHNsT
	 IlRgtJ3zmd9Z+PLu7wZLnj2l52dUD1oKC5PlyCXsxiYd97VYgxd1HANjqDEoaumxPfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=JMt2ybXh;
	arc=none smtp.remote-ip=57.103.86.113
Received: from outbound.qs.icloud.com (qs-2003k-snip4-11.eps.apple.com [57.103.86.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E04C606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E04C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=JMt2ybXh
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-5 (Postfix) with ESMTPS id 14D993005DAC;
	Mon, 14 Dec 2026 12:21:50 +0000 (UTC)
X-ICL-RepId: 01a27480-89f7-70c0-8959-c39e9e7e0b0a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1797250912; x=1828786912; bh=J90qyJvskGAN3PlZoMrTkv1ZNGXH+iK8WIgOznNwtFQ=; h=Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:x-icloud-hme; b=JMt2ybXhN5uTWXiz1nHWe+idW5JktQMNDj7WwdMrB9eQF7B4CXzzIpS1uvz1Y8pmICmu8Mn49tcG9meU74dAQ2689Ytjfl/CAZMySA4NKKcnVrGGW1zcJMpnpZGDuJB1LeSX9IYQyDLONcv+IucFBA5q+2PaIGWaVJRkpCuaOQkqefcHlXeD99iyV7WXSBEmfi9xupKgDHuo3YRkw8cnSBePGx+5IWL9z6ZHifEj4dFg1h/iCKTWCGRA/7/U5tE8Sj0qvpidUidiMrIx6Q3pJ+X3bKo3+0mrmK9tA9RxnVPNYM9bM+Pz6wWhRJ/aGgRCbkQU9hyuV+yFnf8aWngi1A==
mail-alias-created-date: 1621344842221
Received: from localhost (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-5 (Postfix) with ESMTPSA id ED7E1300E20B;
	Mon, 14 Dec 2026 12:21:48 +0000 (UTC)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 15:21:46 +0300
Message-Id: <DNKG9WB2AG2G.4FAQY23R786F@verdict.gg>
Subject: Re: [RFC PATCH] mm/ksm: use checksum to speed up page comparison
From: "Vladimir Vdovin" <deliran@verdict.gg>
To: "Vladimir Vdovin" <deliran@verdict.gg>, "David Hildenbrand (Arm)"
 <david@kernel.org>
Cc: <akpm@linux-foundation.org>, <chengming.zhou@linux.dev>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <pedrodemargomes@gmail.com>, <xu.xin16@zte.com.cn>
X-Mailer: aerc 0.22.0
References: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
 <20261210101704.54507-1-deliran@verdict.gg>
 <7ea683d8-7286-4c68-9184-34cff78dc0ed@kernel.org>
 <DNH2J5HH2W1C.19FNPFNCNRBBJ@verdict.gg>
In-Reply-To: <DNH2J5HH2W1C.19FNPFNCNRBBJ@verdict.gg>
X-Proofpoint-GUID: q0nR6-iepaixDnqhLMDpDS8SbjIUEuul
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfX6jqr9ehIH+kl
 h289wV5+/imvaoh0K1M7/3sA2KXlDiaWEVlB8vK/yxIE2DVQuLbr57ZO90Hfjyt10JA3dkivXLW
 dbBeblJBjAVGRk/ThBGBecFd0k//4fYsZpNy/MJdi1RLOWTayIAU0bCimsEycLqnA+/FAnFq04K
 75Hh96wGD3BXvPaXYZAO2DmU8MUFgBLHI81fsrp+QSR5pRAQ8MrRBbXJNJogFoev1mt4HvfPs2Y
 7wlz0TLc4QxeCXYjSTZYmd+7Z4gbXiBC3HFWHuWDLoMAeKjHvpgouW9Jrahz4cgTK7/DjogQuQa
 dXJoJrpsZqHx0Rx2QAPKQb9ruliSw2RrqPz83lZpi0sOtmFMwPhcwD0SCuuVPg=
X-Proofpoint-ORIG-GUID: q0nR6-iepaixDnqhLMDpDS8SbjIUEuul
X-Authority-Info-Out: v=2.4 cv=S4lMU4sP c=1 sm=1 tr=0 ts=6b1fdf5f
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22 a=M9Sav1zvfn_GK7Wt-FcF:22
 a=atr5RPRqmeMRhrVb5FsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfX2JmJhPeimZGa
 rUY5sFXXsfaWHX/Yphq6IAeyWNdBVpQld6ynpE8wlyogwYRI55C3L1EmZticRR03+41q3eWz2n1
 ApX2PxffAXtkwCDOVUOg3OOC14oAESE=
X-JNJ: AAAAAAABxsgsM4ihz1g5zGeeICc/qWjNiYcxmcCdyJwVKHAqgysPcKKeLipA+MIIYQOwGx
 FlOeAd9rnseHXfcl7FSpp+FlBYFIjeYFBuuYPZABXX8D1CKdu/kHvfiOVF2/DIHAn5lj/2
 In95kXfGNr5F0r5iMXGDOErTEk/0odRFQMwd24LGXC6EoWJol7KYSbnW5QLz0aPaYEsPSC
 c3GbfU9bqLk7FenV8W24fYbYQMs/ozGrc/KIMtRmJgkFHRZoULe6JDenamRSyyJPky0Jm8
 AaGe+q6/m9UpO+4P7fAZRB/4nzk3oLg80nah5tmu7RGbHFEEVL9jnpUtFTY3kQxohe1X5w
 SaOB55zQmBw5I6A8/02ibp2Mm4HQfdLwDYZeoWKNExMWebP5p7Gc1xgbJkuxZxuXcKiswy
 DXixN6I3k8TPIZuR4Zdxyt7Lvkd0nQpvqz8ZcUow0yem8a8rU+JwXIzhefVTmZYMnuG4WE
 PhlGkxHkqh20zWyq70lWdBLpbgUHZPo6MCfs3s9n4CDGkUG3IrfLyX1mWFOEpx3PAt4N+R
 TiyNnKnwEoMzT0dSMoXYguQKH3t1gOEDze2RyvMHbmC5A9lG7+IqkSR/g7e3fp2ORwNCav
 ini+vJM7cr9ImgiP2qqXQRwjZZmP1pJD8OWEbhjCTU8MuNVqigCZvgpu1t8I8pWac9z9Zi
 dkivnlQ1Db+1UahGxUOxbkGh79SgWlaejEjo0gbaS7EUtEmNN/kDerldgjOVHkjt0kuaF8
 2lbQQ40BpWOT6YwKZ/5Hl2qbiapq0N+u8A/+fQrzEcUvg4IA4+xZLFfZMJxMPfZBmG3gGA
 HxQjrUpxl4NGR3IsxQiB0OaiqSTpDyKS9tzsC8HMjyTRxHEikQ2o9AeAF0UIb4SYaRtSM/
 z48MiFFkba12akMizLf/k0u/r1dld96wE+uoZpPPZFjFzJvp/43sTsOyYXYeDScgzNTO8s
 IE3eLGEgT6u63GBxk4+/5N0Fd+dFd2LOV88MsFPvNxBi0MjViIE+l70LL88ZFQMI68LiGI
 fjgUXKqhkaxndqdj0McdJCMm7X2PetYESwWDKl13Ebg/nxQxcsTW7kVIndfNjr/62XXBOn
 3VH+f82/BgRChjmd6kmKGOUzXn3s3UnthZsniQGfIdkXDS80VcVOW5usR5WXaRHEONB1DE
 FME+pIvZbeO1+4C0xWCPBuzZEfg7wC3bQj5De6OWe8NiD2xQgFDnqXGCwzTC0nXXaTXWCm
 bzIaBGIglkiRdko5bj77zjCp7D3GQqJzQRkBesGpj/xVPFRKop1yCdHSnGs7TjL2pUFx2g
 UF/oQ9

Hi David, Pedro,

I also measured ksmd on a busier hypervisor running the RFC. The host
has 128 CPUs and 755 GiB of RAM.

In one hour, ksmd made 210 million page visits and completed six full
scans. That took 400 seconds of CPU time, or about 11% of one CPU. KSM
was already saving about 33 GiB when the measurement started.

Thanks,
Vladimir
