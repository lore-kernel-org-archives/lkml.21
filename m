Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063394;
	b=tYPyeFIUmUw5DqECwXvS5gCReLFMcPFq/iKXnz7MDVeL6VkgcrRzfFFAEzT6jxhbfMQW
	 H12QVxgA2XrLHyG0AOK69GIcz8z9l1P3GAA3JHxndg4imF784XfbVt8qMRc0L2SSkK4b8
	 yDzA/r7r/QPCtW5nVQMzb2nu1nOXoxLS7+lxiset3z59B2QIEY5oAERsdMJGiaX7I+V0w
	 8QAUxXwCt+qAnU9lJWrSn2z0VO7Uf0jO6bLAT3WmWssGClK+ZlhtqiTVWqiHH+sMbf38i
	 5vLs0neAfpSQxY1N9KPPKmRucYpgyOMib2P5jvcd2VOz5+IaXFxXqNN8xkGtH6A1ebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BvH38puICY0rrZSrfUMaNoogMsN+nl17sy7c/Defir0=;
	b=gi8k/rOEGHnx+gp1ZLrXJCv1+wwSPJYaen+wRkXXsPtpPvyT/rDf2QCzFt2zpvEM3/QM
	 iVKX8pDcaYfMyAhRQF2l1I/RkYwES0QZeHG+P1OvsSET23m+AI74uY4Dx1r1LdAXBV6PL
	 e5CRV191oKcCFol5ahkzXCmGi2BcS4T0QXqgPlH1tO25MSkXZd6xfW426A7M8AHj1jNX6
	 q9y0ZlcYAduz/OnI1RbRRXLJoolc4sGgclP+V5yUxX2oyAc4Vg80OziAc0IOm06m4JxiV
	 nv8h9kb3Pi637Atx28nwEEoT/yGxspUBg443cmj/a2TPDwxmZw6DgJOgTNLXGSLspIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=philpotter.co.uk;
	spf=pass smtp.mailfrom=philpotter.co.uk;
	dkim=pass header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D512dTL2;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABEB606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D512dTL2
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff4679153so1717109f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=philpotter-co-uk.20260707.gappssmtp.com; s=20260707; t=1798063392; x=1798668192; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvH38puICY0rrZSrfUMaNoogMsN+nl17sy7c/Defir0=;
        b=D512dTL2S7w9R/IXe1wa6tsxAX4cs+2aJ0+poaGLnsDPbnjWVntY8TAHJ1YOLkXwvK
         lhf/3XNp6LOULJfejsu/nDpVfVmvPGGpeMKEaCHEcZhxFQeSM0icWo+uXesdXyrsa2tj
         CIV6Vage1vWQZXl/LAqmtXG1bwuhbjp0u+7025fqQyeAibSBxA9+74cjWnT3V8emuegS
         NCf8YzYOanx8vBkT6TrtL+Hbv6dkjm+ANp3kc7zzSKpkui++eHP44Hm8w5kZWhteQZtY
         K2hWSXxu3mHIqq4vDLA9Gu0fusp+0TxRG7YDq6f8dOHS599KV3b1QS5W3wZAFEBxmTGE
         5Fhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063392; x=1798668192;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvH38puICY0rrZSrfUMaNoogMsN+nl17sy7c/Defir0=;
        b=OdcPPN+IKZPqiG5xQ5vQ3c2bwN6VOveSWF7f1iK6g3YjEb1dkNw6W5Hz2vvRCtFGm6
         IOKSywzfBmxq9JsLl28aCXKpaKQC8UA96MlwZHuDGiRPs9ldanF6EnoLDJteoGlcY4BJ
         bu0XlX3bshqQ2BKrr/3AuFSBkOnHTuZ/9Mfsd/HV2etzrxFXwjmh4qviKosdxmeAeLA6
         +QbzfT7slbElyJEiVOcyxz2DZ3XGexNXzdnTARTh3UQclgi0zBC9Ql0iCdKr+Dx+flYC
         gOpBHWTld/crkxRGB7VFmf1g0f2Z6s8QeU1L258s03y47Xepzc+/wf+G54xl9DPaFFz6
         ANTQ==
X-Forwarded-Encrypted: i=1; AL+hErFhBvzOhv/amA0VX4nHVoSKmgT7s82SLVCBzNcrR/tm2Pt8k81eimrNnpNse9HLPMpw7QRSmogfhNtUNfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIDlNojarFzrxIS4azD9oG+NzcGRlSV5b3oT+9FUSeoh1/H5YE
	5nwcdxalhXKYyDxnjoQLoV8kZZ85FUK++TtwbumqyUpzfemdUjIP+JSdI1YFqlMkM2qVNsh72yQ
	dfuzo7u0=
X-Gm-Gg: AZFdTZcN7Iwu1jSHSQjaCU4t3sHnQhsM7LOo0AuaKo85lRhPVH3sZ4ssmgd6+aLHIq9
	CVgueiziTiVrkGNJNYtSOxX7r9+jlpXa0Xm3x0nOH6P1FoGMcCrHBJSq11KnZozSR30sL9+Wrpm
	wMhJL5nzPMgWvHokG9fUg9EVdw4sp7/q3kF1hSkwS1N/FqNCuY+3PMFqrh+x2WmFjuaJ9zMjBYp
	/nhTxnCf/8AKu6bR8vSOyqOKmzUbV8X3socqFEpdkATiNxN0LDfPCO7n1flGstFJbZyRvSE21Ad
	21cdKGp2PxMj5ZVUD5n5h6oUbb3oVmsFh0HU+MTt/0fAxtea+CllQT121Ala3oI35XqssMelLae
	qRoo3rf0QPxChmTONkEBVSDwq7W5xB5T5ZMYYnySmUsEORpTZ08VWj2C8MxnISlia7sjOcdupGM
	BDGXU5Mtx/GrhpRY13XkNRu8JCDl1nEhC9evcr6QiKUFcOJwXBAmUGfluvKeJuzNoWzlldrnLp3
	7WLCuNnuVmIrZhFKbZfNeqHCjFzKZXx7inmTEkwI08QoV8gLMjND2eg2kJMaadigsO9NC2ig9VK
	yaW57Y3LDiCCU0h4LE/l
X-Received: by 2002:a05:6000:2307:b0:4f0:3520:5ab with SMTP id ffacd0b85a97d-4f03520060dmr10604014f8f.46.1798063392097;
        Wed, 23 Dec 2026 14:03:12 -0800 (PST)
Received: from equinox ([2001:8b0:df16::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm25454937f8f.37.2026.12.23.14.03.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:03:11 -0800 (PST)
Date: Wed, 23 Dec 2026 22:03:10 +0000
From: Phillip Potter <phil@philpotter.co.uk>
To: "Hoa X. Nguyen" <nxhoa96@gmail.com>
Cc: jay@artiphishell.com, linux-kernel@vger.kernel.org,
	phil@philpotter.co.uk
Subject: Re: [PATCH v2] cdrom: bound the device-supplied offset in
 cdrom_mrw_set_lba_space
Message-ID: <ayxFHjM1wJ_kp_vt@equinox>
References: <ayHFX-yYtapk1wov@equinox>
 <20261216015647.25184-1-nxhoa96@gmail.com>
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
In-Reply-To: <20261216015647.25184-1-nxhoa96@gmail.com>

On Wed, Dec 16, 2026 at 08:56:47AM +0700, Hoa X. Nguyen wrote:
> Hi Phil,
> 
> Sorry for the lengthy reply. I will keep it short next time.
> 
> Thanks,
> Hoa

Hi Hoa,

I've looked things over and it certainly makes sense/looks good to me.
Additionally, I've build tested your patch and confirmed it stops the
issue. I'm happy to pass upstream, but wanted to check you're happy for
me to change something: chiefly - the Assisted-by tag is no longer
permitted by checkpatch etc, so I was just going to strip it. If you're
happy with that, I'll send it on.

Regards,
Phil
