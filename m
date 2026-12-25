Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175036;
	b=QbvbGbYQ1J3Z8Z1vyJ6P+hoKtSrwwa8wytEj2z5x1Smy1eqlExEzMlQ7RbkwqtdPcWg1
	 V8UIPhdKHAs6jMyoB7x4eHbXhdlXIDdpXZVHBSUA8d+rlCvtzBfyTsS0dy5YPJgQpIq2Y
	 f9FNDZMiW9YntcVWVkVYg5pT3qz9L76dcSLc81NGa2Ew15NTtyQdMsD29Yr/XEfd8eMT3
	 MOB0eEbVuzpZ2V4KXHRLOxd4FOHnIhue8+z/5apXVLLVpCI/ObjW75p3dSO61zASAfQeG
	 jxmraBsIBx9Rz5np56pWGNFqsTEOwtyD3JgrOZYwc4QDl1yKiORJ2q5Mz/irWQi3N7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
	b=j61rUoD60LP4/BRnmS1Op9iLfXCyoLTI0bk3iBpT9ZuJl0KaZZxIecrpnXqCFOjKPE9i
	 acHqGMmELScddnZMs3NM+eQjBzQPdWCpJvfEP6uTPNPIcN6lj8kt7gzhmbIYSKj+4JLSh
	 pR/jxGk/DjJS/ro3bkQM51pAej//n58aYOlIIifrq5bCvsuQ4X+fdg9Wx1jRL2hI7NNML
	 yM/x2CFhhKmzrt6s+V1VILldAmNnnM2jONY7b7NVDgTXLS+eSaKsSx+kZGczCbeHdxoRb
	 tzYdljnnIrOy5699IAezGEL0pvM28G+tWw2ZNQZotl4UdDqtRvEVy5Luy4UEcy0InfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sfpOgpTV;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46738606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46738606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sfpOgpTV
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so4116324eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798175035; x=1798779835; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
        b=sfpOgpTV640acXZkia/74j41LUki94QpjCtPEu/aAdW+2bQXrFrkg/kbeMXgvfIR7+
         kGow0ekxdi1GHNMGFTE+p0/p6eK1bbLvtEttYbPz0oY6lal7RlK/zz+Q7jTToO2ACnX+
         2SO3k9e8kAHvarDFwB2ZDu1inpdklrtAM3Qh7ZEzFnzzdRwK0Zn34Hj9IRgTAkaTFozI
         xZfu3Q+StrI/ZOCOr61YYxCbEEFleEO/12Cg5E3JeiF3LmUwLPqAJhxkbAP/K4iWpCog
         2lOkq1a9E3VSqENIuaR3fG0zRQOa3UM9WJ+nrBlr4JfVNMKvh+zyZv9mznzzTZoDYCFj
         b24Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175035; x=1798779835;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
        b=Q+OaFM3q17B+cFk/ufaYCXUJRtVXMoqUP4wwjram9scqFezYg+lGAtyfO4lunVdPPm
         rzh6nDwzbCCnRh0BgPIreWuDjhHND6/rxmlyNHfX4LIFrGUjkYVlgC4bNQPGqIk2Next
         BzHmhTZdHAjMYPEc5xW/I7VKNFExkssGeZvuhZVyX5t/ecb7VPxvO/QP425Iovm1bQ1r
         h6ET2C6Q054ZzjaU6dSL8qcqeTUd3/pLJT+99mYwGObWWc5kgpXTjY+NFLvf7q974aUf
         78auWLd+tqrG9cLJCTyQRFCznv9XhatvX0Imz3rWFzgl8uYd0yyH+fIiBrbPJTdgtI2J
         FenQ==
X-Forwarded-Encrypted: i=1; AL+hErEDr30ffT43GKNEaDGwIFiUZiipdhpbxMTFUyuOiIjnL/dfGuhPrTVtx2CvlIpgiCwmo0BtP88YnZ/DzYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFI7jFz7eyn/hxblkrxxkO5deEMFPtOuZ3ocfcYJPjBTunjfI1s
	v8BkZYEu0ICYQAjqzjJJtnUxNNi0tWUssn5UcXEz66cjZVJ13sdKnwv1
X-Gm-Gg: AZFdTZfQTw/h2i4TFF6jKWm1FAW/H/qp9DmO2aKI+aRVmXYuZ+6/2p9g6Yd2b6u5EMk
	RDTX4j96x+tarZBGdKbCsllzaiS4djIZi7Vy2SR0OXuaGtJQDX+CnfHrcul7wEnnb1bVTQGAwSb
	grWJTzvswJZcrolojX1UqGyOkFoWhkdanrszWapxFQtP8fianms/M9znUAqVBPvaQW9u8Y2FkHi
	oeoZPFgDD7m4j0Ak0YWGb4KRrxtJDNkoIR9ESqOwz0OvJ3ts1rIBzCCTsSKdTg6p+puI1HkWpO/
	wdrw00MdLpss3/6K6bLkwhaWOsItb2qs+Hz8+jhF8ublCumaeYiiB1pXpHlj1LNhpPcWwdGW32e
	faUcSaSwbabV2Dop4iEB7ek7JX/prNegJ51bO7XQCnuNgMlsIeYq3rrlNElK8UV0ur5HfVyBg+I
	00yHH36BQCUkkIo/MGqn63S54oiwxnXquNIauBq9wLeGNKP89+blld9dtU1PVlqkcOjVNMXeseo
	q9zN73f5b7QsrnJgOxu9nar6GvsCm0FpBbvSclzoUsMiEKwUtjGGZWcNQb+dQFNLF4FU+L9kYGO
	71uq4IOSeIJs1cHYUFrLGkaqyJ2dsOrt6IY9NashrZukYnABlVTTEE1+5VkRS/N1vE31
X-Received: by 2002:a05:7300:2d07:b0:38d:1765:c190 with SMTP id 5a478bee46e88-38d1765c3c2mr7559432eec.28.1798175035123;
        Thu, 24 Dec 2026 21:03:55 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm53721991eec.4.2026.12.24.21.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:03:54 -0800 (PST)
Date: Fri, 25 Dec 2026 13:03:29 +0800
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
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
Message-ID: <pfpe3625k2auikn6yvm2cyvtisslmo4d6urx64hxktdtivh3ub@w5btukyo4yay>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
 <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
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
In-Reply-To: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:55:45PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> > +{
> > +	u32 val;
> > +
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
> 
> Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
> glance, as it reads like enabling all 32 interrupt sources rather than
> masking them.
> 
> Could you clarify the intended behaviour of this register, or perhaps
> add a brief comment explaining its polarity? If the hardware behaviour
> is not fully confirmed yet, it might also be worth checking alongside
> CFG bits 25/26 with SpacemiT.

SpacemiT confirmed that writing 1 to an INT_ENB bit masks the
corresponding interrupt. There is no separate global interrupt
enable bit.

INT_CLR is write-one-to-clear.

I'll add comments explaining the semantics of both registers in v1.

Best regards,
Jiayu Du

