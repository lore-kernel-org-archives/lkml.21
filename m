Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659136;
	b=WVuc3oeGaS5wighXMpnvFp/W7VsT3IOhNX9VwqlLWcrtCVUIGemTykYFXoznvSqPPhWQ
	 37D9xEy2pL96uUOjfnK+43CeydjRpcwErE7s0txVJZT1K+UW0eaPf9oyInbMeBN1uQ1qX
	 WFNH5F3BnLd5cS6l66wsJft5aaEZHrmtzGq7pCuAROiLnsIsXi3qZP1LaxUr1OnUotECv
	 xTDM4/E/liL5fmS/sXJEe3dDasMhaq0vSg3CZOfXC/1julhut467Azq2wKwU213BWwBAe
	 06NZliNE8Cb0+6pmJHB9rU+9tZH+nMhIfX2xkqOMmzsj3AHqyAF9RQibAFtUf+MrIiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659136;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=wfTbvTVdtHjnTmP/Kn+ED0Xx9Nz8SEkxwcGrvTIQnnk=;
	b=FCicTZlQ0wIqEy8LId7f29wT/8QWn7iTMsy6wt4u54aljJoWX2hOf20o7k00kZMEWx81
	 32i4kmOgRNb5yp9ahlczcMdbonjeAerZKRRS6esLyo2zgNiOhAEKB1mpMTBLzilEBk7ve
	 38JtE50RE7PgfMuKPaf+46OtCqFzR9ncpvFEmGZYHp1I+fNHp7xMBrr1I1+EJWS9iAjXH
	 T+54cIRbuTAMlWpdCHQIrIB9mbU39THnXWr9vNzEiz0haqyLLu85CJPb8iJXzqSBVkP2J
	 dKSSF+Q+aIrK827LG4omQoAeTN2FZ+EkrKxWdUaZeZpHn7dcX4GiAcU6XM5XjOwYJdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YA+I4xcq;
	arc=none smtp.remote-ip=62.149.158.146
Received: from smtpweb146.aruba.it (smtpweb146.aruba.it [62.149.158.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63102606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63102606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YA+I4xcq
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id ab6vxbbL5yeI3ab6vxvay2; Mon, 07 Dec 2026 16:58:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1796659122; bh=mYeHTnKAVL5Hfk56zQwJIDRr6weaHcx4s/OV7ejWp8w=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=YA+I4xcqnxzuj5fwPf2FFe+uKM2FSGphUtJ5lbBke6NBmBq72VU8T1lrK2rzF+E/d
	 VRq+mrC2XLiMU8m6prVh9ATf0QVHMAOXojUOdHHEQNZ31tiU+kTvuLjmBoyXUxkWsI
	 2AMZ2X+Rdxb/1Te0U5VgAto2+9reWHtCZcsGlJdlfrbcPDSmfJOR+i5rW2OR63csPn
	 34mGppIJqFNisuejSQs2oIAdjI/0rxPz9kYqXbGK0ycSrH9aoFFYxFQ2vJDx9AOwoq
	 LIYAoHjGAv2tpjTgcfJSkYTGi9TUm1pw6ASvM0SbNokZXw+VsLNeQ8PzJGuoT6Umzp
	 oG4phbL+KnKsA==
Message-ID: <c5b4d267-4b07-4f04-8592-1036de1f1389@enneenne.com>
Date: Mon, 7 Dec 2026 16:58:41 +0100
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
Subject: Re: [tip: timers/core] timekeeping: Apply extrapolated ntp_error to
 clock snapshots
Content-Language: en-US
To: David Woodhouse <dwmw2@infradead.org>, linux-kernel@vger.kernel.org,
 linux-tip-commits@vger.kernel.org, Miroslav Lichvar <mlichvar@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Yuan Wang <yuan1.wang@intel.com>,
 x86@kernel.org
References: <20261106030856.2538039-7-dwmw2@infradead.org>
 <179658360242.2286038.15053600888074730832.tip-bot2@tip-bot2>
 <15610dd793ac1e25b60b2ef8ca547609620aacbd.camel@infradead.org>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <15610dd793ac1e25b60b2ef8ca547609620aacbd.camel@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfCX0dg4oSV/BHWsAcvK7pDZGSAl4mtjBWlBxE5qsfzAbBTSupUn9N2BfXYS9kb7j77FUXObZmD/WqORgnqL1surfusCkaqMbFqUvDBYjFpzGDc5VK+SM
 rRwiRsBR1FsYVIMDODXuEouIin57/mf50HqHAyrDZjikAhaHe1tkqU/5zUuq0UhUx2WIbZV16SB+8Odn0y0q99QNjTKsu32UalimEhkeb6Jumoit7l09FWEe
 +QQcKZPfMUmC1L+z4orRCMsbr24RxIMS4/TI9BUhQuXbbIz2U6cq0QQGBi8tOC2i7FETRE/fLGosFc9wJ7ZuegT19opA4Me0U8tIx7BvY4ejhXvrjTFDURGL
 g0l4r66McMreULMAHA8zpv9g7hvNyFPwv/OPekcDU4lfRSG02+M=

On 06/12/2026 20:16, David Woodhouse wrote:
> I had conceded to Rodolfo that we'd sit on that one for a little
> longer.
> 
> That said, I think it's technically fine (although I might have
> bikeshedded the commit message a little more) and it doesn't look like
> we'll get any answer from the ntpd side, so unless he or Miroslav
> screams (I've added them to Cc) I'm inclined to let it remain.

No objection from me: chrony gave its OK, and nobody from ntpd has
spoken up. Let it remain.

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
