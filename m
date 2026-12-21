Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797863200;
	b=19AJhdXXOP+a+/6sqfdlSNeZSC8PE4/0ewrq1cTl/DKt9d4Fq7vLpO3AcglucCBlVJWN
	 giifw9Iz0Go+memeSLo/gR1RhwlmmEswXX7i+EGyVxgsPhnvuvZ6lKR0pdu+GMKVDPPRy
	 MvXQb3KO75UpJ2hcy4H99jMxRGLpti71FanD3HGY4/GZ9S/WdGa2OlVCTj3hR0ldDkyHs
	 FWyhOshpJQoeQTe2NuJKhMdBlt5xUt7cvpGNMOQm+92lXRVXOrQLT709bpQTpW2fbXWEz
	 nEeMCkwK2WlaKGHPVNVG2pi7rzfwCma1OMGEu9wdlMuT47Bkh4KdyiSOQS8yN6B4T3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1Pig3XbEmJlXsAsYH5C81elehi4OspIK3IMpHv9HnPc=;
	b=P9BeUdlONVXdOuIiYiHQwL5owC3OveFDIF+lL4YBfwqqimbGJxNmidFGr8cvQxAh2bTf
	 iLPqUftyGFKrybyAk5jxm6ypqvFrkxQwxrfM8uVV9Pg6sCFr3rd+lilDDR3nMcFa0XsJ/
	 ZSaijI6nNwIp2rIpB5Cn27eEpMA4ru78LtM5IMRmiFdkcgFWwaMPQi+jNidWDRVIZNqOs
	 a/tq+ViV6UHrT4pM3LCb4EkPzk4JYkQa+KIeB1av9Y81VplVXP0zP1W2PWWgTQzB6OpLZ
	 6YVTYttC6PjvK+qpAbmhTbOh3kNUfdKRYdMs9/Q2Xh+ZQYK56HLrWy0p0VFk027gOng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qq9Xg2I1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BC8606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qq9Xg2I1
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so5124679a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:26:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797863198; cv=none;
        d=google.com; s=arc-20260327;
        b=Rrbz9gPx/qOyXlFQ6+CBOrkLlTI+Pse+VEOqCe6jEsiZdfFHY49rBKx36oxF0a3auu
         V16PczPkbPDjIYWH/FAzbqyLp/p5WwO/NJhkqweUH3W4VqDZUgOnRVTv+o7OKBHeYE3I
         rcBQh5a71QyEqpovStOp/ZFXjbsmc3A1DHMvyHtMGPBNEujgo0IbEGCN829Z/8kGToWf
         pq/q/BgWkn5djC248K+YlzB8EQ3Ocy9wTc72Jm0qgEmrxRq057Zsn9LRHMGCVcxHds0X
         HG88hK3YaN4iabdmLpTMLRqUrzFTf5FKK2wHb+PwJHLJW2RDOC0fKApR346V6MJKSkeA
         SZHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1Pig3XbEmJlXsAsYH5C81elehi4OspIK3IMpHv9HnPc=;
        fh=1IzJvzhRkvwyF8ga8x0ZB/AAiOtWj334KP79F9JvCUA=;
        b=h0ckPURs95QF1lp8e2j8/iK8SbREm2x/Lfzcf+PuXBOyd9mucph96v2LR8QHUlOg4S
         9yuwh86GUoQ8FatF4ZOS8yhOFSYTGfi7f96Ph20lMe3OSLgMo60QM/orWS4oQavO+itM
         ym9n8whZ/YIxzDf30COoJSOxBjEJ3FaSd600aPjdFT7yp31M4pYy4lMjoV32SK1y410E
         xv7gTQS7xXPh0BFO/w1uOey6x1KokTxzUzlyFk77SOeokme6T2SuvHovBwOHfH8YkRYT
         unOp8r2G1QCPlZjc1Qmwgvl5+uf2DkImDMWoo9RiaHMHE59PvcwSN3KtSpn0QbPf5j2e
         KDWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863198; x=1798467998; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Pig3XbEmJlXsAsYH5C81elehi4OspIK3IMpHv9HnPc=;
        b=Qq9Xg2I1L1UGI6lcI0A22mEfV5BO+6zTr36Pw83YdACUMo+H09fpzCGpvxQ8Kn0Gzl
         bCxvgj35TOCbke6m9TJG0jORhs9jY49ABq5V1wqBwUYvEmuf5Ds98/EfmHlK400xbKn1
         DY/omUIpXHNgewI71DeDBorHlTG6HUyAMdT/4mdONYK91Nu6j3F/xu9/BR4TC3ykISQE
         TGDzi0+W9LIjSY8ELiX3t/7c04ukSN9YYRXgHUXo8mlnyvMllV8feptOzEZHYh6BrsqG
         2AE7EFaQ9Wckv5C0wv40dYeZy8asky1Sv0OovnhVhnSDNwAoqtRGucgZzBPIGMbzYttm
         H3ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863198; x=1798467998;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Pig3XbEmJlXsAsYH5C81elehi4OspIK3IMpHv9HnPc=;
        b=e5V0/fP2688SuvF8mdTvZ1wX5cJZlNl2MfCxhwtLzgW8RIKEM+8WaTfXp9tKRRQ52L
         FQRaD/riuIbzyMT74eW8Bwk8wlNvPUvFOYel8498RtVWxArsL/VzZZXnzMUzJ8BqQ8pr
         yktbok6t9rJIKclsokltp1bm/a4BvF7qLnIMfsZyEtDs7OQG/IhyW8P+yDfMtlQ6IcPl
         JS3EbHO46+/+nH+ialCz17Agu4s31QInGSqjVsMGBUcLbpRaLApmM7TsDF7yrgsdRop9
         t0KBHq/Q3kzMSnh9izCf0BS1NO/8aPJYUOctvlwWaP3ckbqf/I8qFtyOtadr4bquwNdB
         EXvQ==
X-Forwarded-Encrypted: i=1; AL+hErFH9n6EJztNH93gxUNftYce7c6a4LesVaYdmOl304ctT359mtXSW28w8y5UMOmxUsCsIUCrkhXbdPbzC2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ4cSOnkYH0/NoekVoB4E1dlPVkDSMZ/eSEqPjitK8EULfVKjy
	GfSCJVQ1gnq/gBkAr0JCjcff9ApJ91y+AV2Oa54A3s6XGyvBrhb0UvAsNnPgy3csVt1NNeJo8qF
	h8dNO8rmtMw3ksQIBeDq/h5Lje8fkE6o=
X-Gm-Gg: AZFdTZfFhXvPJj1NQ7PpZa33t0hunNMVkdCPKsKj40P4zLI1pUTUMn4h8CgLjwcfD7C
	oXC8RRWBaHIaClcmmcGExNDEUEIeee5+Ert98YzdvFU8aQQ/2dIlDPaIMAi1aXJC6X2smWCcZuZ
	BY+k5S7C7hc8e2y1bsOdU+iJcx+L/PglfLEV6oM8QcVwRm+Qqqy2patHklWr8PXdPATh/wjV/Gd
	UcxOXFmqxo59f05NWtXwuRF84dfedHkaQzteugb3F5HolEQXzoa4TCoTw5Sbp58pkoCvnNSpwdt
	37NN6JGnc0jfTf1Q+fvUVzG1m975eT1j2xjxbSOpWmb0WIlE6oPH45j/LCO+TMpqmZcHyb+hQZd
	3SO2W8wWbkMqNvJZpFOWIhx7m3Xp1E1oIb7PWi+AjZuDUP95v0+mcxtaJHw==
X-Received: by 2002:a05:6402:1ecb:b0:6d0:e82f:de08 with SMTP id
 4fb4d7f45d1cf-6d0e82fe121mr1656087a12.20.1797863198324; Mon, 21 Dec 2026
 06:26:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221121140.36526-1-matjss3346@gmail.com> <20261221132715.34498-1-rabenda.cn@gmail.com>
In-Reply-To: <20261221132715.34498-1-rabenda.cn@gmail.com>
From: Mateusz <matjss3346@gmail.com>
Date: Mon, 21 Dec 2026 15:26:25 +0100
X-Gm-Features: Aa3M54oe4iJhehurSJM5cRGTKbvYUZ028yoo6fI8bLSmuLSSY7BFgirU6yCqYgA
Message-ID: <CAHuHQG3qqjXc5UXfNTsSnQtqYFM+0jFdq52ecdodj8613cXmsg@mail.gmail.com>
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
To: Han Gao <rabenda.cn@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	guoren@kernel.org, qingfang.deng@linux.dev, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Han,

Thanks for testing this. How did you test it, and was that with or
without the patch?

It is easy to miss here. Only about one of 140,000 packets is bad, and
nothing reports an error, because the Ethernet checksum is computed over
the wrong data too. It needs data written by the CPU right before the
DMA starts, so forwarded packets do not show it. I found it with
software IPsec, where the receiver counts the packets that fail the
integrity check. I had 23 bad ones of 3.4 million.

Could you also send me the marchid and mimpid lines of /proc/cpuinfo
from both boards? Mine has:

marchid : 0x8000000009140d00
mimpid  : 0x8a000

If your cores have another mimpid and really do not need this, I can
limit the patch to the one of the SF21H8898.

Thanks,
Mateusz
