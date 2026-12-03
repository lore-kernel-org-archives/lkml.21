Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294124;
	b=yd18858InYsenOGl5WNmgzC96M5VwJZExwBtoTj8v1PvPlLdKr1SCgQ+Sidif74T9Cdr
	 BO8CYCghUtLXW3iHlIruV0yI2AORL0DvSe8yvpGCiMYlWxSJ6zTE5kLvUxdsy9nrPlB+B
	 go8df/aw7JXINVuDbyQmWr8+Fd3n6yEppbV9fxcFwyrWWAb7NeT2645USpWjrvpO21LEk
	 J4plT6lCirKGLdnr5cBt/dkACfxRQisMR6xicnCO33sRjsJ4oh7/xQ1RdD0q0cvBFKFNv
	 +LRlcpCEFYYnvBgFdkN2mxrvcbraMioezmPl559N0JIIMXP232fxF0/GdC9XKkjCPEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294124;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=UGyEoB+YHvp8phf0hFnFP44hk4qxJHUET/dSS9e/nI8=;
	b=GJ16Cz2qSDMx8+N8XOt2GFiJxiXjPL8EwoerRlyihpKnbwKvrFIcp4Vn5vSOF3qqACXM
	 zehaDUXEwA1do7lQQIL3jYJDhdbVYdx8/W5xhzi/xYgsb2hCG9z7HlLxAqhLD7NredbCL
	 8qYlo468B986m1a3Zvnax5icXNRTk6PeUS9Vzjlp3XENoG/N9ZDSMdoGqEApKf7UuDUuL
	 Oansd+RXeVyOOX+TBdngMZQWkZn+BVNaPQIIvF9b4kP1ZiyAztPsy6dt5hTrM070TPvOC
	 iIdMZBfmD8lucSSTeu9ytp5CA1gDQw3J8YYSlSgmgvA7rpbRK6Ns+vAxW4m/886c3FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tg9xFrma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4748D606A322;
	Thu,  3 Dec 2026 10:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tg9xFrma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EA821F00898;
	Thu,  3 Dec 2026 10:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796294123;
	bh=UGyEoB+YHvp8phf0hFnFP44hk4qxJHUET/dSS9e/nI8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Tg9xFrmaJCZyrKJJJfW9N6v5ipg4tTKg/ZyGhTjJn0nATImW97PFJcWGLf1++I8CF
	 w/VeFfJwx8Fe/4d2GeHGVjotGPbsoNcWiSAAvGR3ln8C/NYqhxc/M52dmM1Xi1C+63
	 Msp7AB+sPnk2STqdtgWd8W313hgpA1ShNQeWMfrcd4Fd4mUuFiyYKEj3k1Lq9nYIK9
	 KMh5wiGAmtU4YSco/iU6X6itECN+Rdf/eBXqg9v17JDFc/Vo4s3mbbuyWHJxp6jd7S
	 RoQjtmtm/X66yglTPTxiS5KYypTD019Egy49liOagIMrP0kqYyXddmoH3k46xDmCAP
	 FSyKTfCX5ZXMA==
From: Thomas Gleixner <tglx@kernel.org>
To: Charles Perry <charles.perry@microchip.com>
Cc: Charles Perry <charles.perry@microchip.com>, Radu Rendec
 <radu@rendec.net>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Romain Caritey
 <romain.caritey@microchip.com>, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] irqchip: Add Microchip PIC64-HPSC/HX NVM interrupt
 controller
In-Reply-To: <axCZtXnNOrJlH01G@MON-LT-C78453.mchp-main.com>
References: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-0-e87ed786dc1b@microchip.com>
 <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-2-e87ed786dc1b@microchip.com>
 <874icwpzlk.ffs@fw13> <axCZtXnNOrJlH01G@MON-LT-C78453.mchp-main.com>
Date: Thu, 03 Dec 2026 11:35:20 +0100
Message-ID: <87ecbyodnb.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 02 2026 at 17:20, Charles Perry wrote:
> On Tue, Dec 01, 2026 at 08:31:19PM +0100, Thomas Gleixner wrote:
>> > +	 * Clear it, then dispatch only the sources whose line is still high.
>> > +	 */
>> > +	writel(pending, intc->base + P64H_NVM_INTC_STATUS);
>> 
>> What happens in the case that there is only BIT(N) pending in STATUS and
>> that bit is not set in ENABLED?
>
> That happens only with PREEMPT_RT.

I don't think that's a PREEMPT_RT issue. That's an issue related to
threaded interrupts. Just add 'threadirqs' on the kernel command line
with a !RT kernel and you should observe the same.

Thanks,

        tglx
