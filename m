Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604876;
	b=0xbcEI2zEBgMcpfvq2j/GirnKfR6/Qtric5bF35jQgzoZQyOqTRqK8DWk05EjqMiGzVu
	 CYn9l3tXAoCgnw3ce9b0qDD9e8SOXzxVj78tfra1CsZgBo3BOgMfEJ3sH+swSM6GqJh8X
	 9uUyDxR4MEuM0g5A6NWJeRuC34my7COfdNVhNb/U4kRZZx8u5Jszx4e3tkX0WftXEcMTq
	 io7yJC2JTnrg9C2v7FVmL5bIco9fjmWtOO9AfF3XCZeuk8y2Tze8q35OK2wVG2SVap4rX
	 9KuDduK2ibD9gDfsWY0yWeqmYl8mnwRrezd+si6GDw2vEhLOt8ScyXh5ackg+QXL6WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=;
	b=j4/Z1msKMtfGh1gKjDC/tAY+L++GYfVkYNy49J7OdMhas2kYU5hDYPlVSiGBVcuqfke/
	 gLFJmNB6GrMsnQSjWlB4twgWVmKpFdkwLAoIAzM2tSoDA+Dk3cS+wT8OVBH85bTvWv/My
	 7yWEH31DTtY7Y9ObVQVL2Ba8IQRAOybJJoutXc13uGcTw98xOATEBTpauPuHNpUs+50gA
	 R+ZMkXyWVwijJldbxQQNyw8YoAUGfF46/BB2s4j+F+omZi1zNXTgF7UrdON4x1iaW3uqW
	 Ss6st0dowpN3rQMEtmLHO7vS+YzsYzOCCYDjU66Z5x0yZznU4BATV6Qz0bEwCQPSjnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvbjVju7;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D28606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D28606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvbjVju7
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1782683a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796604876; x=1797209676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=;
        b=XvbjVju7TaHZISqY6u63Vs+A2iVKADx+j7dG0pZtJ95cbbpVKCWvLBh+jKx+cv8ITd
         0EiMSL9PWNIp8naamDkTY241rzx7csruWbIG7mDg+OCPCrhYBwKo8UBa5/aIFqQ1zTG7
         AOHTS7GaRNEnw4peBjcSnYpa1Jtx7ySJZmr9jC07R+Rf99vRk6EXso3ed6njIm/NkD6K
         co3nswpyXMunGUaCqXoe3XAwtB7pWLLfvUnDCiRdcvAKzhNHbbOvx6nOymN6l24uMd12
         RYfuRgobubvz7gIe9PDdIhZ6y/zyKMQ2c/MQHK0aORiocgDpoHgowbwp15h2bXv34LVs
         L8fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796604876; x=1797209676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=;
        b=kQ0PGpPtG+A5J0FFPS8XhwluVyMdvEzqAkorjsVqSNUnSgRSMcN57Mn5npurT/6Eo9
         jrkYQfTvAcmFRCCIPiLjiwNxbkTQRfD9mAL4D+ELs9i3pJuLdu8KqYJvO03OAjK83YxT
         S7XrVJlFU4Ye6paJ1tyJM6ff3whK84GVm6L2PybjeSjJmovr8rB1Dqpm1gYgjXojT/S0
         KAmn2f9nEC+vlsfvHcbKDAJCVKp1jaY2lRtnkR2W54Jzi7eUk0U/HMo+YKVhSFd5h/Xv
         8iP8cge4HOcBg/9sZrg8iGSG/aKKalpV3r7D3TA1LMQDseQ8R/05rtBGbvRlQ6LSKwKE
         JW6A==
X-Forwarded-Encrypted: i=1; AL+hErENK3LWL4P6Ins0GTepiS7nwWUWZ9MC4uZu2i5CT9mrHHpqGGB86RrnozFff9J0xaINw1gTwN+V1I0BDPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9YwGFZSj6nhuCh23EFeGCFIC7QBtbejAwSuRFdLdpi0+8QfcX
	sKrBjsBjN37CAPQOIDzNH/1ElbDatLuwe39iRmIwrRZk3ceccJntAWqS
X-Gm-Gg: AZFdTZckb92aWAmu4Aelf8R1cTaOVwIs4f2i8gdf//h8HTIE6/JZUxv4zKqldaFXyr9
	BJlgpJwDTc/+S0eg7pwqV9MVR46ep/mJaqejmoHEwgCOaR+FodSBORwHCnyo3By2yKxkhTLIody
	NOAnInPtbzmbAJTmklytj4B4RSLGC0cSD430M6LUXsWgCORwuitzY570LLAy5oG7OcpE3Nr0RKg
	RVZLgiR39Vf3PgIF5ZeFWgEXu981ja6acOkQ2Y8dc9vku2bgoMo8pjmrZYWDKkH4xbEgcivqR38
	TL5XixwqfjBpxu/tRKumKWAX588jf6pOvL1Jts+5MVN3HmyuB2bPtaFUb8f5lfEQyJJWV3g6l1N
	o8Qmk9zWjwXhJYYvcCk5zK0AgTJwbDVN/pKcB+8X7BQZ+bZzXi5UX76Gse6crvvGa+QzEPJtIJa
	9s2e+ulrVMLSYtO+H8qiM3Ws/fyiKBtEAz6YC53EqUgojtzBlIS6bV8AiWHQlYReqZs698N5/2J
	tVV5UcVNvdw0qiIGgw97SqSqXg9JRLB3ABMimTX/GHUSo9yAbFyLHE5SmChqsD6pBzURd1U8HqA
	lr+nfkjMUFNWCijLcC8L0nG9/wZWeI55KWzGm6CZaHeiI5HiXEkP6t4O1EvtSeYnO1gDJm5mM0L
	iL2a4/JN/8kbGQKs=
X-Received: by 2002:a17:90b:4987:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b5e0622dc2mr7344693a91.28.1796604875553;
        Sun, 06 Dec 2026 16:54:35 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm13721434a91.9.2026.12.06.16.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:54:35 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: "Luck, Tony" <tony.luck@intel.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>,
	Borislav Petkov <bp@alien8.de>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Mon,  7 Dec 2026 08:53:54 +0800
Message-ID: <20261207005355.2257138-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com> <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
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

On Fri, Dec 04, 2026 at 04:05:36PM +0000, Luck, Tony wrote:
> What's the use of an EDAC driver on a system that doesn't have ECC enabled?

None, and the v2 changelog should have said that this patch keeps it
so: without ECC the driver still does not bind, and it still logs why
("ECC mode is not configured in u-boot"), at info level instead of
error. What changes is the return code. The driver core reports -EPERM
as "probe with driver aspeed-edac failed with error -1"; -ENODEV only
gets a dev_dbg (drivers/base/dd.c, really_probe()). Returning -ENODEV
with an info message is what i5100_edac and synopsys_edac do when ECC
is off ("ECC not enabled", KERN_INFO). altera_edac returns -ENODEV too
but logs at KERN_ERR, so the message can stay at dev_err if you prefer
the check to stay loud.

The driver is probed at all because the sdram node in aspeed-g6.dtsi
has no status property, and no AST2600 dts in mainline overrides it,
while aspeed_g5_defconfig (which also builds AST2600, MACH_ASPEED_G6=y)
has EDAC_ASPEED=y. The AST2500 node is status = "disabled".

The other way would be to disable the node in aspeed-g6.dtsi and let
ECC boards enable it. That leaves the driver alone, but ECC boards
would need a dts change to keep EDAC, and an old dtb would still probe
it.

Which would you take: this patch, this patch with the message kept at
dev_err, or the dtsi change? I'll do that in v3, with the reason in the
changelog.
