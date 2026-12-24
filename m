Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111700;
	b=XUa+Qw8dFJvA28Ta3O9oUiNDBp+/35QGOY/XDV7kEizDkjlQBC9s29qrUh1rO78oY4GX
	 AoS7gwUA6fhSIkKirAkaqszxwwtSG2cRt55n2dkD/8wwtmUEOwLParJPOu4U7f7RwiyAj
	 wteDTIAvLg18KWCzYs79fZol1zWLz0feymuQIU8UwPT1HbVI+XX/t6c3/w93z3kZIWk1R
	 jJioGhpDfX4vtJMh2vMdEuG/fOGuM7SM9NA53TO9r6r7wYF75fGKyizBqyhERabeYhhp5
	 tmjHuWMm25LCmwu4j7jIlHRbkruc8BCOVmUDaBPKKaWhQ1NhiLlWhu53tclWjCWeoVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Y3zHPdRkLjmptpcsaGt19/K6Wci4kGgLOaiXZx0NLdA=;
	b=Pnry2HX8SeRgIX5r79pOXq9fr2r/sX4bBo/ru3CXkIaV2bA7zxq9sxBi08pqMfL563ym
	 larvoXumTtK6nPjL3ZraydsG0rXcywvHuPpAX+S7sZneIqr6cftLOb2/JGDXEB5yfHTzS
	 tJbZSXyZC4ucwEHjIb0paeNEtY4lG0401mnaR3/G+1/siGBjZXviYgPtKEOQFP67+ajLF
	 h5E+DsT6ErloSdv7qafLT9Avk0TBQBQRyZDfaWoObMEWCwCCl9iM0lSypgfhIye1aNJLm
	 MmYTAcoBW23xXA6xrqaTjdcrjfqBQU5m9r1vEqDuw3d6yjBaPxG539UXgev7k1F+TIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leyihnfg;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E325606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E325606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leyihnfg
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38af265f23cso5464796eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111699; x=1798716499; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y3zHPdRkLjmptpcsaGt19/K6Wci4kGgLOaiXZx0NLdA=;
        b=leyihnfgU4A5nMO1whB6qWwb6169uEZarUgH0fhs22LewnPGwBmc1RLdooPdLixtmA
         oUgo7L+V3oCCCFdpjDmDgHW8dXuNekXAXAofjxoSpm95HIu/T4f1u3aJzKwanJdKNMc2
         uXSohDQbTDacJcwp+K8ESEGn8UxrU/1+Ubk8Qsjuwid4JHuphk0r2iP0TPrRu6jKYIxD
         +fj/YgeQEi2iflJbYKIs+Zcz+F6dZkniDlt6iSvIGBuzSr5RqkNFM3jZnl8zxQwJ9QYg
         8+U2Q/G4Xq2NBPuEkkVEaIL/xTx5dIdDPtnn4kfLwC3nMS9iujyTRyZuzTcs78wS2xc8
         cVQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111699; x=1798716499;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y3zHPdRkLjmptpcsaGt19/K6Wci4kGgLOaiXZx0NLdA=;
        b=grcysDBwflAlUMcTop/Ew+w6DdU0BmPZqjJtdX/YICYFmQjy5NSMJqYfJAZ25R/6tR
         OC7xsfDNKKalam1lL/JvtCqCovXG7RMH1GA0aD070A05w8hT9RYDVg82EjHcvkrgE5W6
         7Ga+cUcbbySpVIBcuTosjPMvB4qKzRPfT8bZzuaZo6wBjxZMsXdaJ5acIpj2Bhxs9Opd
         Sb1GBRPFLRzyU6APLKngDV+vZ+oVOjotWPd5P4ADu5GlL/8U++u0BIsjNYUI79mOPR63
         Qfmvww80sCHATheYIXkLP4wx1RVoa+BUjZ7lT1ocvP39VtI6KoFAcrn/v0hp7BdapyiV
         rtrg==
X-Forwarded-Encrypted: i=1; AL+hErG1PTEr064Rc/dMlEKCPMoUX91nirpjkllhGRrUJzMGK0dkGoas4i2lABvU1vquEI3ripYSjQv8QbxwsnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxU0oenfVwLwMD5PHjWvJHCd/hu1IGCnfJkU/AKlQANkh774my
	tZURBiXlZF4T41nTR5cKoyKNZSHl/oTIXUhK3ZG3/Y6MNr4nxilrLisUO/A61viS
X-Gm-Gg: AZFdTZf8slFri4WczoorjMgBCc1ASCWilcTgMpNFX1+mGF0dyPOFn0JQXkG26Gb1GgH
	V+CORInZgvxPBBe4p9FmjhF1Ust3XeGvfGXZh1a4hsQH3BLlmX9BVRHbDK5hd0o3die1u7g6364
	sl1uNFdL2E3JbuoF2qSzSyeZqE9yP0aoNYdJ3Mu1QBY7asGj4AJ5GsRvVnR3Qp5+mcCUvO+7+CU
	9sb9U0PIU5OBY7BPQHvGzdGhsyDK22Mms7CEWtBXSzdimWjYi6i1pM9Zl/U4kS3kmaWo7c5Offn
	/uDCQa6w0P2mxlcZdsKFLTkgwUGNvNrDwn5oB88MzSVnJt03p+VeBPxeFKmV620ogpSTAEqvtTE
	kPaOrijHLB5UCT77CPDw5CHFsgn5nQ8fGMoVkSRJOU6AR1fcUM8XYMUJxypdtBMlZtuBRoxwkQ2
	u0A0TuQRvyFy32JRSVxZl8uaiP3xzTChQMOk/TRRgHUNM6f5JMpoiLaLlsloWdJKWRTnHs6wMWr
	BosS0LNFrvQlrXqoWgRy3RQPlht0NWq2wPdyrwRWiCDmil5D2z47GVhn8cYF5DRSb8iXQ1sqQm9
	EyuXRmUHYgSeLXSarccitMIS4Mu+JvRIMHWAXhyYr6aU+YD5T1KLofpm5d94oH2T4ikLJWIHlac
	+d/Pd4Ek=
X-Received: by 2002:a05:7300:8c2c:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38b182d1f26mr11576938eec.10.1798111699161;
        Thu, 24 Dec 2026 03:28:19 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm52379625eec.19.2026.12.24.03.28.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:28:18 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: andrew@lunn.ch
Cc: olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, vadim.fedorenko@linux.dev,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: dsa: sja1105: reset the PTP clock before
 registering it
Date: Thu, 24 Dec 2026 11:28:14 +0000
Message-ID: <179811169418.3889237.16363408043039675333@gmail.com>
In-Reply-To: <f108f758-e243-4eb8-8bd2-4005c0f25ef4@lunn.ch>
References: <f108f758-e243-4eb8-8bd2-4005c0f25ef4@lunn.ch>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 24, 2026 at 11:46:37AM +0100, Andrew Lunn wrote:
> Is there a real world reason this one SPI transaction would fail, when
> everything else so far has been successful? I assume this is not the
> first SPI transaction?
>
> In practise this never happens? Correct?

Yes. It is not the first SPI transaction: the static config has
already been uploaded over SPI by then.

> Please drop the fixed tag, and submit for net-next during the next
> cycle.

Sure. I will drop the Fixes tag and send v3 for net-next.

Thanks,
Alex
