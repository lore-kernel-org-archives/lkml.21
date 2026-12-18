Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610325;
	b=nfSKbsHwEDT3gxXXtPbyrqjm0GicoRvoK6apl35c79jM+sCRfjy1CHhs1P5eUdd2ZCCU
	 BwjmMV95HG2wze5Guu/wvOskTpMdhSiZsuDaD/hv/afFvW1qHKgAmr/HgjcpsjPqtDtFI
	 68DDQX1HPC58NxYLQTWDDL/HXEETg5/o9CXzVXvGePpVkI7PlGiMAbRWqoxsjMPOf4klU
	 upOgLFqymr7IbbuOPT+A0J68TF49zZ0lEVyiogK79Dgmo6xAWHpzqAHgW9fTVi/vjXiK3
	 jsKK/yuUzysISe3++JvaZXBMdGdz2YCe3+bwJHywi4rNk9hAdgajuikRabknh5Le2dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7S7STPVTsWVqQts3Wi1OQGLbfTgeahd9M8AiIXXkpV4=;
	b=Vj2GzUhQb9YAWTSfHI+9BYZV04i+qnbMzo87Il6sxZEDIDabFUG1F010edgMhiWJWOPN
	 ZN8m42kpbROmzuSiNDpu1iPbVXBrvYnDGNTHc++SXokj9O4HLOfLCp8Ote2SxSTBww+0j
	 SPdprnKgIZwTYuLEUZcSwsAM0v1AARxYTWWrJRwJlWCs6AApJlnoUUulpKWGhi+oAgKHC
	 4lKyx+Ylq56IwRR510ZF+33+H89qkKZdbr0NuQDHVbK1byPgG5wd4AGA8WGMD/fYZRjw3
	 ZmT52Gw6ckiBpZe3/YHRYvNc+oQwM1DZnuIHEKWs7T4kLjp/EHK+LwqDMc/xnBX11/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KPsVougo;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317C2606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 317C2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KPsVougo
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a192844so319216366b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797610323; x=1798215123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7S7STPVTsWVqQts3Wi1OQGLbfTgeahd9M8AiIXXkpV4=;
        b=KPsVougoiWVzTRa+DJ4CL3kAk57v3uEZxQJhtrohsbY50kx4matdm2SQ4YLliTtvRx
         bCsdlOZKaLrrsDGls06RRJOHMAPb2HFsIfRPgKeXHSZ3S5yWDTVnUGJpKU3bGKs5NS6C
         b4diDMbvQD3Ux3ICwVlbr4hoGWOYzpD5iesvLGjxbSqO4E8s3/dBEwaktaMLYl4WKKpI
         nxA2rj12ryqyUoPrS8J9aRARgQfWqAGa37DlAm6HT2s7UQOv6myesy0tv662YqYdQV9u
         aYEVQljSoTrNsmGScjylFsmkitR5Uw/+QsTLxwy25CmcrIGDaL9LPDd4k7Tnyf0i/A83
         ZIZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610323; x=1798215123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7S7STPVTsWVqQts3Wi1OQGLbfTgeahd9M8AiIXXkpV4=;
        b=THMW9OdD5uub+gNERDA/ZHhqEU88+QkwiIZ2IqjhYyHPv0AbITCRZB2HWH8VgmfvE3
         ibMRiHIRgvVaLTbnTKxQ+EoyKUYru6EmKxYuPby6JNpj2dxXTXHRIcBOsGi3eSeESnRe
         LfyXUCCzCaqy17kO6KXCOfmzvrixFxcWfPbJkkaZsdFrHnBTiaVh0h2u5EMAAzX4n971
         P0ypX72xQSR2xbUM50l90S9E2c2hCn/kaCRf5VjmUh+r6t0nm3K0bvgJopQizRPbqbt1
         HNmB/hu471RUrJMegWUte7zivjSK1ACGC8j6nkPhO79L5nWtGyjxw/CoXBtDc7voBnx2
         KGew==
X-Forwarded-Encrypted: i=1; AL+hErHv57jAAku/XHb6HYRqfry2sQeevvMsTTbtMxP5ubsbzCsls1OiJyKcFxgfV+w3vxB5x4T9Mr68xqNpUCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBsVpMfEfL0vL4XthUaNph20xVdRYsc2+mRC8inH2WAuATi9U5
	55jPldsZ9BklYY9NlwvbtF/bSMphrqrVehEHiUJiDnb8YZoEdDP1EPKFixXoQTIUPA==
X-Gm-Gg: AZFdTZeV6arlXZkDdZP5EKVjs/FN+tg0YBhmIafG2PU8xPOsWn7EjFsoQUL0e3d7/L4
	6Wii9y+VW97Q+JbaiKQlAwX/fcSRc+oSXD0ZyEYn2FLAnjNGVvGQBA0+otAN5VLRpUEn5RddJ9Y
	CozljuzEnrlQtl1CMqwrXwZFcjKWyAhI8iCqhuAbEdE5YPRmGVOF75pRd3/8cR/ZxTij2R1+jVA
	bENcUMDMLCdX6Y0q643lkIEOxFuM2hkiLLBAqruqe17zdvbckOZOqKoqJrPjZ0+U1DTAv+p/uFi
	dgjRPeHhUW5kymfL1ewqPHV5XS8MkQceUMh/YIfoheOH7eyyf0TN5bLtzhID/Yhhd9kPgbY/FJp
	j40Hqlt/LVU4q6G6rT5AT/Kn36MmUSR9hTaLZ9qkeOMDBtvW3o7HOfMUBWvv3vLqCr9JSs/6FSH
	Px+1BSrsTTixUaHbmrpgwRcOYqSqEqCpjY4N18UpGAlmfBehPb4/FVoQJknwzDctMNLAINxenfX
	8rKN7tN/4cUV+7ISHOhjYj063MOrNObrJWqeaHubE2yg+y5gKGOWh2Qq3dJEkozY4aswci1qHQY
	wBeY2a5iUK3azxRGlIpYeAjzwexFfuI6sv3vUa5cQFbVqWSON3ZHamGmqfV1NP8UnEU4cXaAU6O
	RshccOo4pcpK55PYrznXQt9feFVQpxOqkfwj4U2QGBFXVxHaOHjK4m1SVyxBkjWboR8ceDsGgJA
	HoLEeZaEpKAih77NIRNwrgGohoqcbJQuaM1uYCU27a8/OMkzhaPKjX2jwwFXOYplnpjSU2802Au
	GHrDEYS1gk9hZ2v1sDTnYJdAlXEPPDTm+eA2RywLaBXWq2jwNxki/oUaMNZsShhfTKYOv+8PdRi
	iaySqqoQpvb5wrb30+LGiVThT3fKQFylEOo=
X-Received: by 2002:a17:906:c14a:b0:c54:9fc0:dfc9 with SMTP id a640c23a62f3a-c56bf841999mr215310666b.13.1797610323515;
        Fri, 18 Dec 2026 08:12:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm271695966b.67.2026.12.18.08.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:12:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: ignore the PPDU ID format indication
Date: Fri, 18 Dec 2026 17:12:04 +0100
Message-ID: <20261218161204.1403261-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128172827.1168404-1-julius@bairaktaris.de>
References: <20261128172827.1168404-1-julius@bairaktaris.de>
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

On Sat, Nov 28, 2026, Julius Bairaktaris wrote:
> Firmware WLAN.HK.2.12-01460 on IPQ8074 sends HTT T2H message 0x30 each
> time it starts, at boot and after a firmware recovery. ath11k has no
> case for it and logs a warning every time:
> 
>   ath11k c000000.wifi: htt event 48 not handled

Jeff, the patch still applies to ath-next 6c17058df513. Is anything
missing before it can be taken?

Julius
