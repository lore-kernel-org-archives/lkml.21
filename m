Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796346890;
	b=CtgHyF1rrgqBG5OY95skmuf+D7uR5xKLzWcwFtNfHxivjNNr/bbW8lmqqd6cfYIcbNQR
	 lpcIGelmMyEexkwN6ofNKH+BMJqDGVTxqqgohgfYDzCB+PymNJ2QM+t8R/6KqsI+fA5ha
	 itZnCbClSsf/ShZLr0RDau88g1W/zofKTbvI8RHMeFuXqTnrDB461RPo6mCu8KyVxXrrH
	 //Ne4eM55nnGd+z+6ph5SdNLCaxGU3ESWnqr2HV2Qq11wSPQ0g2NBRDGF0Tgt0fIGrCvm
	 3OZkIYp4C1amB/KXeDC5IOW72H3m3xY4mPN22iKJhBLIvzfVdOKSVqp5xvHkMrCfOLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Wng+z1/SelgFWlw3V1cYe50A8On2gM2LCyNa/MBkKPM=;
	b=l0Gaa58i/yrxUyCLZa5LPp0NWUJdPYni7WA4KwJVuH0VNOYsk9slC963yuVxNsgWudKL
	 XsCAIV2htWkFKN9g+OVzNRHRv+WRR6wmWlP5ZFM/a1lZTts67iaQC4pbC9xVmZZdRhj6k
	 6r2ujBddEcwZAFqgykDUkLQmc+vjAWvIXeQt9Jq5NLv660T8YSVB3ij5i72KvbiJtc7aa
	 mWhTC0jEayX2STLTvMIVje/W7dEGSKyC9xIXhv9lkZnFJ4Kx1dFCKWsaMA+MC5IPmasCU
	 z9XjG3HGcnQ+eYQDgNVwwmsbxIjqS5gU9U4O8qYhKyxVbBNmW+8cZmGaDj3F+UZ5ddA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6as8bc6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC7D606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC7D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6as8bc6
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862aa241d77so186919a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:14:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796346889; cv=none;
        d=google.com; s=arc-20260327;
        b=gYn+YcykrRXcTUahJlUzWMBz1XmyhIX7nDfamPqzmn47odqiFtY9Y0Q+4VaQ6zrpwJ
         WfN4SmKs0BDTEHSYdqf1CkOKY1L9cGV+CmH6kWDFrV7F9ricHVhAouQHm4KRljnAz7Mt
         0XXlNMAFhhFNFt9o+6BP1bHHz+NVaAmuhQnSxf4QIu6C0lidLyyvbTZ/I2JmId/dMgV7
         +zF9YiTEfTASmtcsj36HDXe2o/QJrFaPRoBWutRlKhRqO2858rrhA5RQIdvhMsIHoWCX
         5CV4+WLZ5SCDqJrVVkCgpZeul5w4ZOQg1Jz1zumy+yZOlJDQwwk+Tr19GnIqQUYj5Fdl
         LMbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wng+z1/SelgFWlw3V1cYe50A8On2gM2LCyNa/MBkKPM=;
        fh=05S7Zh740flH0YlVSiu+e9/agM8mPgoJDj4luADpzEs=;
        b=RnmRzpLVavtI6NiTPC87V0TLaAHUO0TQPKeQuASlI9nEiB7DeQVyydXnr10mN5fVdE
         ANhHDWdtA/x7e6ZF0dAdvDAZjlMr9mSZkW55LC56YZ9Sfc+fEReviN29Q1ySF+RyY/4w
         ruUbTirfLOTBhoASBdD5Q/I4AvEdzX8gqi+9UNy6g8SIB/4WkICGekOa+UMnShDeFnEP
         mKoAmT3FTSXaROR7ehtiAVeWVBCHe76eYAs0DiJWo4m2ahnyuRa4oz8284YgZj0pquCP
         moJMxxstdpkm1Nct6FmBeZyIJBoEyRdtP6CmRiLGQ7i0Vz+1cAMdQBv1cS4zGoLQWS3g
         nRKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346889; x=1796951689; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wng+z1/SelgFWlw3V1cYe50A8On2gM2LCyNa/MBkKPM=;
        b=l6as8bc674jQqbnF9xmzYqCIO8oUY2R1n3vjPKr+Ns+J2FfciKtiHXHNmNnSXKk7e9
         eZ030HgNy6lM5wIuD629DlHuYnEh3n2v9rN9qQg0HirS3fKXFWcYMnT9UnOlAQdDfz/E
         II+wzLNYMnFUFiByP6bpPweh+QpnJNduvbt7UPCQxVfr1Wana725v4J0FaJw1a1PGh0y
         X1d3n96cfPmQBoRF1DXFAaFpmBaeQZMMzHvdfK3rNiBW8wXa9niH7HHA15gOzapryq5P
         cjM59dCHmIRXe0BAyW4EX3VX1Jnj/X89cOaMtBdVPiNfHCCwZv/iORXIjODkcqy2bCTg
         nHtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346889; x=1796951689;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wng+z1/SelgFWlw3V1cYe50A8On2gM2LCyNa/MBkKPM=;
        b=bHya8fmjFqb44H3XQygFag6Yx2YjirP2sT98BJWiEnmmM+Mocqxf3Y9KOTCFCulxtI
         nFZvPmjCtlXN9+n7lRoIKQj1bkBDnCl/srzLj5pZ6SSsRJec3xHv1sBXqzh6nyggCdCQ
         ReAI44wW0BFTlkQVfctkxuyUnuR+ipRG+JAyO6Al2OEz4d7n0uVCz5jtyf0lmSo8jzMA
         53Rx645RwGbpvDd8xUZlEtMRNA76ycORUyqliT1Qom3zzEgirFpxTyZImh9KdHLgbDSW
         d6vHtNfpkZAMSEf1CIP1yoYXPgtiJOEkAkGWc0G3XcDiIkE6bx73VX8rGM5EQTWFwYwy
         ts/g==
X-Forwarded-Encrypted: i=1; AL+hErFycnnx2rQiEd5jwkjfUEaWTwsK0Lj17VN2hoEsG1Zl59V6PeeSHq3q0ZWiujSB5R7vCltmEqpwGkRF+6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IfKYTVM4IwncNV/Rrll7wX77lSG+OARlnsmw4kSGuLzWk/hKD
	eRwNYAq/hQS095se/LMXcy1LgOrmW2ZTIuzW5Q7N9RKaHXT9vQpItygXP5JSE7oPBn3ZhEP3YVf
	CwdtUDWdqcxi6DCZpwARh0J1hDtDXcvw=
X-Gm-Gg: AZFdTZcsVSa99cdJ03WC6AObL3JW8vFnrkjBHU2gZ3TVvmlPUHzPfbSNkyLQ8c5ejrm
	YvWZZis3BXRdCSxcZBYLQTUu51DifkrjEHCxyBrDJfmetuF9wPV8HrQK8F5LEBp2CkN9VkiXCHl
	6KlFk/pNQHYYGfHtKu8R5R0j4eLcCs6zrkqTHwRQLii1Mj3vCiNj3U62j8tLPEAdTNyFPqRzW5U
	O371XdADrkd9AR4OyfQnGLgV30EGfbMUDIrThZDceWproxtoY9VFoxBP5VXZ8OXtfzyHC2ceKhK
	TKssCJvgDcXHavGE7w0pV/MVBRJnUXnV8xMQEYX1S/NU4UhWqw82/M+teENJTYZuDH/QEoSBkCZ
	2vQXxGTurrQOeENQkr5uN1lxY0w9AfbpGBVGBjDylIrboL7Ob3cKJuI0cABiuXMfQfZMaJU/W+j
	GwFIuQCsFs59gY1m0mRBY/3MFRUkUYXIivP12mXLEVCvDM2rtdvj+n
X-Received: by 2002:a05:6820:a746:10b0:71a:f082:3c88 with SMTP id
 006d021491bc7-71bf203dc57mr272057eaf.15.1796346889232; Thu, 03 Dec 2026
 17:14:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116185810.82581-1-dennylin0707@gmail.com> <ikuv23k7bxucr6itc73yu3xavmzsgmlgxzbhb7ialnvsydvoru@irjhteshrokf>
In-Reply-To: <ikuv23k7bxucr6itc73yu3xavmzsgmlgxzbhb7ialnvsydvoru@irjhteshrokf>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 17:14:37 -0800
X-Gm-Features: Aa3M54q3p3A-Nh0m0P2oJO73bACyh0-8MH3uyrJPxDXa7Vnxy_CT0ErIxPfcxBg
Message-ID: <CAGEkeHcU3ho5jjRaXw=7M8Zs-V0VzvqpYaQAeZbj2rc8yA=g8g@mail.gmail.com>
Subject: Re: [PATCH] ext4: check RLIMIT_FSIZE in insert range
To: Jan Kara <jack@suse.cz>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, dingf3ng@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Ted,

Gentle ping. This has a Reviewed-by from Jan, and Ding Feng posted
an fstests case for it (generic/810), which fails on ext4 without
this patch:
https://lore.kernel.org/all/20261203105330.65937-1-dingf3ng@gmail.com/

Could it be picked up?

Thanks,
Hungyu
