Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757631;
	b=WU799JHHmudPgQ04ZMXWZMJS/d94NgcOZoyCHWayvT0uCSB9YW6HyL1QhKyiRlWFoZW0
	 4mRwKwmSJNJor8hp1aQevrIkJwxE/CCA7Bc6XLmyFBREdf0tZYoeVvkaPgs+MJ5Q+Cg0x
	 A02DQdUpcyBe4KtavKLd9cOL375ECGz4xxUoznQrCCgjc52W2aqhKr6XnXUZ66xmSNmrV
	 fkui/n2tyb2f0pU77lG/LP6be5ez0UZjcLdesyVh5DQBG7yy2eYhAE+cpXByVAO5hhW4A
	 6ZD0bdA0IIpEnj/qEHNIqnyu6IgkTqiUxkp92EntB5ORqsF7ZPtD00D/uAH1dx8bD+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8xjmAp1emmQg7tB8iwy5afEHmjEJtsvFDFIJqPygSiI=;
	b=ha7Y3Ee9GlxlWDlLOuaL2hLMEq/86SLNTTDKvUBVhN+lVm1cplPiamoTNsLPYDNshscl
	 La9Pw80PL4knqis07ZzusQL3DMUSmVyjFPfMSqQKUTXfvypNYFkKlOcFGFWz9Z2l1CqTD
	 hZlzcUnn/3gosOKClA4g6te61jl9LQMATxdBJQna4GIQ5S0l4PL4r07cP4E1mKH+/6oLE
	 V8+Cq110R3/mm1mHnky4qmWPHT5FZoqozNKZcjmfzxeB7O905roTkuWcZXGOi+fFzdQex
	 y9saW2/WRzHSaUmK5nRYe6Wkgk45URGsCm4mUhkualGN7XbV7hmWFrHMUpYIw0H2z8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZyU8zoQ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F95606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZyU8zoQ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1190496eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757631; x=1798362431; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8xjmAp1emmQg7tB8iwy5afEHmjEJtsvFDFIJqPygSiI=;
        b=vZyU8zoQ8xaWUfhzLras/B762hMiAuPiGQML63e1C+66uXRtaSf5O+fyginIeB3vMg
         HkBtXzfGn8c99ZzrHDvq5GmArbQQbj4NOm+2lPb2cUXUL33moV9fw/4K/xmAJkUr10Kd
         kY5GIJ4vYSYRkT0mFT/TyJEDiyzszn3U9qFYNJnkp3vMctEUuxMJeM0pK4paKLqzpVEp
         K3jw1gylDgU8E2opri5Bur1mvEBfor7GM6ZrTLWt7pVua4y8iZurnE3TS02369usgiKn
         BzHzoTem/uN8vUhH8fS6gHAENHgm3NmcaAH+Wwze98gAI0djrWTkX8dBqME7964PD+Pd
         mm4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757631; x=1798362431;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xjmAp1emmQg7tB8iwy5afEHmjEJtsvFDFIJqPygSiI=;
        b=Lago9VX1kfDPbUNcQo9c3XhbXMmLBHxI6QdEuKCncDv9CrRfI9KIv4XqUP6bs0mkDi
         3YtdZQN3dKlUFSLNe0CpPg4QXaKBbv7G3zO7udXCrHvsdJkZagyKEzzqhgLnPBZcLhui
         WkOwkV4VUpRF7mB4dcvCREbrEpIrc2BhaeSCLHMZF6wd6MerbhtDGL+RhjXWBDh/Q8Pj
         yxm3HqdSlHAX/lOjFDr640jfzYHGzc16xIdCW1y+AvefcyiAI0OMKY5dvPfRo4OCkSRh
         QrEnYs9QPuS489gaAB0/f9iV1RVksBwyxGVh1kGYjFpgdltfiY7U+HdZtOtmsT0SWp3k
         nIyg==
X-Forwarded-Encrypted: i=1; AL+hErH1PO+JF16eO3PliFvMMESNbK+0fhIHHshSkpahaAb4Zz2rwa33lF8Ian7ojl4hHREpkrQe2tFDdFR6uuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWRzbCWwbWm2+JXj+GlA0sNEssu6lRbTI7hZgbA5sZUR4FfHu7
	FMZRELJbIVe2BcqnMSvwoItCmjPtPQ/3yBDrNYpbRUV3xQC68ZZVdMWT
X-Gm-Gg: AZFdTZd81NE4ajcszx/XG1ulbCXRcyWo9/0C7TVJK++QIh73mXprm2sDsWZWKRicL1s
	WJoKPswTC9sJC9A1cXXgppgdNyPiaOmCtoZ/Ijl3UZFAk5vg1sEnjZBOU5avU9xSF3GVprZzvVF
	mnpmu6RSNwmkXqRm/CTixpnNK1fB1GvaTXcUX4C6kD1CBpc3sV3oP0WREWY6vA4R1fPlVFhxlHS
	MLw9n+A+IatSj+bs5dPiWAgLjehs8q0EsCZocxBJv6NPAJmTIKF0C6Kn+b2k21l1yDwetFJtJ/R
	bcxC3VooGl6IKgS3lli6+6Cu0LaKgHfLNXrUU1ucYwPibQwUi9IhGC/+ZzKGIBiuGvCHzWx0f7r
	a6Grx3t6wXUVqNRgkcl9Ut9bQD3v3dTsXFpg4rc3myMsn3sAQLXQvxpJ2KNwc31DnQNTDCNI5t1
	A7+jufYouCtff/9hIuS1bEQEjsYaKvIJ4IJ9HXFu1quXGt1D2ugMaidY4d1MZPJai+2xFHFajMr
	+DkfUNtM36dZJdoe5DGO9uAhzqC4MS/DzYNe1mGcjLXJtSCi00R4DsX/iLJJtRtAw+yYAm5k4qU
	A/wYiFy+g95n+M/Et9qvUo0DOki+6lCyvIzxFV5beGfOgu8=
X-Received: by 2002:a05:7300:a14c:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a9a0d4ac4mr6498757eec.9.1797757630485;
        Sun, 20 Dec 2026 01:07:10 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm12987779eec.0.2026.12.20.01.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:07:10 -0800 (PST)
Date: Sun, 20 Dec 2026 17:06:58 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <veoeubzircyuzsoccr6xmophe2buaoggmmqmrzbfmin2tjswg5@pviyyqsg3ffv>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
 <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>

Hi Iker,

Thanks for offering to rerun the load test!

On Fri, Dec 18, 2026 at 10:03:03AM +0100, Iker Pedrosa wrote:
> Hi Jiayu,
> 
> On 16/12/26 17:59, Jiayu Du wrote:
> > SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> > calibration. With bit 26 clear, TSEN reports temperature. Setting
> > bit 26 selects an internal voltage for debugging.
> > 
> > On my COM260, bit 25 was already set and bit 26 was clear at probe.
> > For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> > TSEN. There's no need to toggle them afterwards.
> > 
> > Would you mind repeating the load test when I post v1?
> 
> Happy to repeat the load test on the Pico-ITX once v1 is posted.
> 
> One question for v1 or for the SpacemiT thread: does auto-zero need a
> settling time after being enabled before the first DATA read is valid?
> Is the 1-2 ms channel-settle window enough to cover a full
> calibration cycle?

The 1-2 ms delay in get_temp() is for channel settling. The driver
waits at least 1 ms after each write to SELECT, including the first
one after enabling TSEN. I couldn't find an auto-zero settling time
in the K3 manual, so I'm not sure whether that delay covers both.

The downstream K3 driver[1] sets CFG bit 25 and then clears it without
an explicit delay. In v1, I set bit 25 before enabling TSEN and leave
it set to keep auto-zero enabled.

Troy, is the 1 ms wait after selecting the first channel enough for
auto-zero to settle? If not, how long after enabling TSEN should we
wait before the first valid DATA read?

[1]: https://github.com/spacemit-com/linux-6.18/blob/7d17e358c660f1046eb1f27f26eea33955813afd/drivers/thermal/k3-thermal.c

Best regards,
Jiayu Du

