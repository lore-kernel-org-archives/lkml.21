Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851436;
	b=r4hoizYdPSy8L8HRQPRwGOeB7u0FVkXb6bkt/7qYezpdOPmlIzvLV0JrQWqtUIlA5sNy
	 70PqT2r4E9mGNheWYE2O281MsGLJbZRwuyX6eIPnYoGX2suZXCgIuX07vsmpqouzOY9bw
	 MDWWMepT0I/APBfAR4Aqf6Pjxh2n1P67QTkStOVqu8qlWwvRAFOFVjQQLHf+mESwEUk6G
	 QiLOEa71sFv73VMuq9wbbXrEja1W75tsnY1gt8D8poqYrtCYR/YNTPRpLaD6Vr8ZIup0g
	 8WwsqsNEJzv2sw/m7NoIhmeqCP1WDTMHmO8y92EtCEKpKwEarfXwCyQrIWQKBxebjJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
	b=J/DnWhx74Mt/s3C0PnfLkQ8fUgMQHFRFBIoM5vFhbU1YD26WkTP94k5crkRHds/XK7jv
	 ZZ3qxmstwwvUDOI6Gpe1JGzWi0yAbJL5BVXOOGvCIxoNUZdatz50UDF12SrV0si3hz+QM
	 xh8pzD5SbCjKRoN4cUYX8ty1p3Q7tAqvlbNuumg1MBo3abcTks8GvJkLbNJniqtxt7F/R
	 24W0QC14UBMMN/u/ZGIGXu/BCYDiUqdkEBBCqI7x5KRwB+KstB+VrOH1O5ZQWZEV5Ps+j
	 7RNvSrQolU1bFg96kQzQMAbbdxaYgHbrdOwxtDp6yOst4YbphUocM6TBtol2k0IFz2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qipyj7HH;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64972606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 00:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64972606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qipyj7HH
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso6660640f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 16:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798851435; x=1799456235; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
        b=Qipyj7HHBUBOzhuKzpxptpGRl3SGiRRgM9pRA3tbGhEcXP5mY9ruMns/qyAS0efUqB
         gT85VmbxiU7dr4FGGLv97Y80zYONgQirAS4ypXIKNvBPjZbisHC/gHDi1ZPb9mnd5/8K
         NUVSPuVieZwHNLJVnFZhYhpA7yaQrT7vdZ1No6Cp4eOv/sEALhZ6BgKdX9I/pztOYhWT
         hBnvKenhzGVijTvf6JXMG3zz3kVKAIYYHSNAEZHfuIEtJO05IIctGpTGdsgC3W1lE7yl
         iUEjJJi2nSvKb/K7AwyRkDvDOL6OuwxRbysmmWgP8rduixqjF1444eBwNc/g/paAInuY
         ykOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798851435; x=1799456235;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
        b=X61l8xTvKZMzF/StC4t07ChtAUtfQ3OAgS7gKJf374HL2/ezl6FN0ZMonww2D5Nhx7
         XIcrOk2PTZP370qo1CMT3vlJ/4NWkS8yVkycefTTg1EzLVRz3FVTkKALivrEgpQ4WBms
         KpMELcx+E/T2LljfgN4TCqwRSzF+f/pIpt00tssKVdf9x6+d9GcsA4HPr6ROJNNtOHmB
         92gHTNlaqvZpTfo7MOIR2B2b8Eiu+xjLfSWjzdXDKsKl2T1CejDcr/cCnCUyPigciz24
         4jJ2XFlR5E33y6PXKZ/Y+hwzG0ct7GSfuT8Uvwqb34pFeB1rc9aykAmtGoVmUbFoxodt
         dTkQ==
X-Forwarded-Encrypted: i=1; AL+hErF53S4tlAaQyy4rQdXAPucxbdQxzNmLBSw86vutqhwsMnKfL3l0pV6Ugx8pc1to61+aQPmHypsiu6wlBDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+fTLf3+4pO7vws6Tv8tDmJQ9Q7lO2KCGtDXTtMFbeQEMMiy0W
	hWd00PFWwaJos5+Ik15WpgUiMVZtI1Y+c8YT5YSpxbu7byyo5XaYTGff
X-Gm-Gg: AZFdTZfCWVM+XelsG0/USGTu9hj/NJej9o5gGigPVLewazP2IiDwf25+gYcTLUcf4fo
	l3WfeAihW1x5pwk/+rjlbnJkyKCGiTcliSK5HOxDOmFnRgUHPS2OyYbUUcct1yW1DVr9QCYL0lR
	zBmhb3zBdWshG7+c1q6/1qpgzsuqXz0kjAoT4szxZJPsOvyb1pk+IXwOcUcEbOqmivNVLbW4kb+
	cdNWQUTgLXvNXOFooLozsfO9a4TeInqKnQVioA4NfJpzDJVdaIKLPIp7Mwm00tToD7axRdbHQgn
	Y+Jr8NbkdQNlviwyPYL/E/+pQIeyLoK0QkTdoJWxzZ6vYLBazwBzEmg3KRn8h7NPJiRLUL++24m
	MKqdSeAxhY0UqKNGPX0QmYkvEBgEwq2fwXm3mL9XJVjbFAj5xqRMCGTW1MK7+jsAI9WyJ90RqMB
	vK3aoaYS5aoRUeySO8sSzFpSHLeggfNKTEfa6vqmdOotUjGxkB1N9t0eLCj+Gxpm334AfhH4BfJ
	Au7T0EWju4Nj4VJKUn34pFQNdSy2kQnRqJLcwDOiRrJ7ipfn61cMrGvqGkyhC6n6doDECvebsvi
	9dbj1XrETC/qO6MXJTirOrvaZwkXbVi/72foB9PdNZDlterN7tpLmKode7gr06j3qac+qfaGEDG
	RHYq6jcEdRCcklXO5vQe6zI3NAaOdGWe5VBKh7wyEv3PG8rfMleP2St8QRazo6bYaBxaZ6nIWpE
	zRNBo9iUF4M9URuducdcMbTEgI+lFZhnWt7CkgnOh7rA/AIE8gnyZRYmzVKD7af0G1XCXaaJvbr
	bY7WeuhyhQ=
X-Received: by 2002:a05:6000:4402:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4f00deef6b2mr41771671f8f.36.1798851434617;
        Fri, 01 Jan 2027 16:57:14 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm85226326f8f.19.2027.01.01.16.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:57:13 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: fix stale and unbound offloaded flows
In-Reply-To: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
References: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Sat, 02 Jan 2027 00:57:11 -0000
Message-ID: <179885143186.1368188.13283738655713485273@gmail.com>

Please do not apply this version. Patch 1 removes the flows too early
for blocks bound by tc: destroying the filters then fails and their
offload counters stay raised. I will send a v2 after testing it.

pw-bot: changes-requested
