Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798218694;
	b=04VsHPy0h8aUJ41GJXOQfy3x4vaM61mCi3risMb5yfHKYIrt6EkA7iQpRxz1iCHl0Ni9
	 KycLxj688vX117+iAfWtKq2SwSs62sGBiMp7MWcPOxWMlp7wWksekjWpaf1827ok0Kwtp
	 KYj69/nb5d4yVzvNQ6p0Q+k2aEjFpuixkfB+jJwNz07scNtd3q3LcOXwYlSsIBGD897gE
	 nnjSf639uOU1FZ/rJPCy9GK2GQmFe840q70lzDtreeO4M68cqRu9CWU+FzblFbQeT6y4g
	 9Dsg3uRAKw7vzDCfST11Y8p1M8xFsi8nF9ENpvY8do9qp7Zdk3xlZUI+R54Hd5IWs/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=FXWkB80+wfaMGC9CmOs09ejkyNb5JgTI7X1/KvmA8Xk=;
	b=3rysj/v8qKMg7hzDsdEoSiRCG3aGgIpNvHLLx8YiGlzPbqEtDQEjT/Fj5OXEWdwZvFQN
	 FHE+W/AUDc3ugGrZFLG4K5DObkmitVxw47w8LmvsUT9KXNVzRfKEB8D6yiXJd7gOA+GZ0
	 tOwv2FsGmW19plh+GJVQ4Bu2oNNKyvtFcqxxqVHcOpU/nde7hEXaptyXwutsbEVVWaev3
	 LFOIszoDkQ7EhzPDONr3JnMf+WDZ4sMr9e3dGercRv3p/X6jtOUTKMCuyPcL5/K2EmPEg
	 k6pomBwwbleB2N3CNq9JoknkjCsFSc5ZSvfLFsEKzuJpxgq8Zwoomu7m4FcDP5Lum8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bphgx0bv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC1A606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bphgx0bv
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598e30a5a8so515063266b.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:11:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798218692; cv=none;
        d=google.com; s=arc-20260327;
        b=fXSvaQ2wP1GEHdpITVRLFt3+1tOP38B4iYv7mn5T9UJEjgDwxucNDnDXEsqc4Hkl0Q
         tlozMsMtcOz1hiQCLFcF0Xd/dgpSFMHtTakiwTqDYDHKHCq+FhrHtMDo6GVjxLc5celg
         pAbySDpYiXUg61K5KD6GRfr8Bjh16oR+lzQkYq7N7NCmVSW0wPm3Ti/XX3QzKGkbwiYZ
         yl52UDT3mEK6TJNEvn11M8fA6KCYdvRuH+nbTDuWg9H+ZWrqJFcGIv7WV8IgAAKesHXA
         tGOvacokoe8Lgp9YoZmrnw+vrlhyfPOMkxNIoWMLIliPYLBYeC0eljvBnFgaVtIjDSfN
         ah0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=FXWkB80+wfaMGC9CmOs09ejkyNb5JgTI7X1/KvmA8Xk=;
        fh=Fjz9XgGSW7OS+t9WPiVKHXH4vYZMcqjJqcGKwgLwUCQ=;
        b=a9F8CekrDoGUDnilrerXiW6BpxmueR+5PNkmKFd7dZsu93ZP/Yuu8U+7zPMMgr70Nk
         72WlGfW9P+KalNMcdsmrVOeYZLjVARoAlnX2u7GAUXaRtUJcfB83v55JtYZDmwh1QBMO
         uar7HJzgpJqs9P9lwpD7Vf5fHmMP3qfwQj45XpRTtZoCorT0xeGg9UXyQcR8NavmZFMt
         YydiUEKvxp063LAvfNAFp0ZtJg7yDK8AefOPudlmYeUbtyEVBHwjMqqV7sJEJHfGz+r0
         TZOvxGm6BleVy1s4GMuWXJ+Ac1y3+dg87RPSSp0kjjemXK1ATPR0dO+3TpwS+2tzKM3c
         PCyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218692; x=1798823492; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FXWkB80+wfaMGC9CmOs09ejkyNb5JgTI7X1/KvmA8Xk=;
        b=bphgx0bvvhDDfQpZ3ewf1FMm6Fw2qptnkwuqpIRRoW4ahAr5Ugy4N5G9C19q697m6t
         +cQYK/Q9QQd+3E2Ro94CeYyTDcKeGn90+tbAwqumUZ6Y7NauhGWcEmIlz+sAFZdCV55c
         yfgAj9Eu/R6E+ZoqY9ppuUAVzJ7NtTlJnW6u9UKemyxat87pNY16XZRuVc6m0oTshwxf
         y5oNns3aKxm2jOo7ek7QUOlmga68bMsxN68HQ3BFKvtcsstJDW1JtjoqH4UaTU1hw07I
         C4RH2rh1PfnNvW1Exg1O4hM9nv3v4bgcMa8ZLZQ+4IADWmtfwO/9e7QXW4ceebwl6ZMA
         OWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218692; x=1798823492;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FXWkB80+wfaMGC9CmOs09ejkyNb5JgTI7X1/KvmA8Xk=;
        b=dGHhcSHDZvk9VRRGON7/cJkrjSgadPDgsuPUoN435GUrDo/R40l9YwWTNUOuDWnrNR
         m3LnUm4qEuXOhybQznb9tyZnU5Je1VWmd1x+mwjZOFZep2RMevd1Erk4KX1snc63DvZ0
         3EGua5webNSTgtl3JC44mEVyssGfrV1J/l9Ox/X4UDMzwFQm9cF53nLQMknsi6kB8oHj
         f81iffpi9J6B3/Px8dR2CqfVSp77rlZwdy1pAMe+7TYcSq6Fwr9kUHFsq2QObj5PaxKS
         ykHNY0rNSI9xhVEWhwCpGAMpB64nxSNo2I8Xtf6wU5Tl6xv2671umQwunCITxazt1zpj
         0+aQ==
X-Forwarded-Encrypted: i=1; AL+hErH6X5cPotuVFd+UrW1oJ3whlgXFElsxxxs1QK2XV4LGac2NhaRTGZZ6fkwhX1xDg3ogPvTZyo6Wd8nnB30=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/iYCnkToOkvvgTQA167yCk4mdTZlXO7X8q2mNwDcqOSgvqX/K
	ApLCtlRZ5MSMUQSlDPqnmCxu47dfuTGry0yQiMoyZZ7eNImg9nOnQ2GGOHkEaQxf8CEoTAqU6il
	iULJGx42aZXzBVC3js5HzpL3g8a8V0vKNZZIvoPKZbw==
X-Gm-Gg: AZFdTZds3WhhoG664IRVeGBPawVZLiQIsHK1mQi8gr8jmU66h+nKSPPS6EyhoYeAKUQ
	FVbdFXdnDPl4uKhzJgyUeZmJa7rZqs1nYea4fy2Qq+rHW8M98yjQOQB2z6jOU54I0mLEzXxLgUw
	sJQIlhnsU2UCQVF8zWXFud+i4FalVg64YYIzFfmv7TemMCx2e1r7kpRbXzfQ2SOC1577KnWVKjD
	xjfPwqqBY5z/VcbtSQJZRPKioItERtt45n5XAiMdS67ldaQ70Lsx2ogZpRMGZWeDrEOeLrGwKBq
	su6yPW/6LsxKwmQWAbIKYlGZlVDwJ6JCDcmS58Ir/o+ucqyDAZPpJBVu4cEkKB+Mjt207fPONqQ
	bADEwt3L0dOh3/kaSDZLZ24BLfx4Wm82iuoAn7161jLYkctrN6J0PdnIsSjc=
X-Received: by 2002:a17:906:c150:b0:c52:5d33:2dc2 with SMTP id
 a640c23a62f3a-c59ea5e33d9mr708057066b.5.1798218692193; Fri, 25 Dec 2026
 09:11:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
 <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org>
In-Reply-To: <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org>
From: Davi <daviazevedopessanha@gmail.com>
Date: Fri, 25 Dec 2026 14:11:21 -0300
X-Gm-Features: Aa3M54pEwC4WIc3aL1AXoJcBhd7csyC8vJ8ddtqoyxYhzhMdjhqXyxTW9Fbyqo4
Message-ID: <CAFvbL31mB5sDSjE3azM_ur-31gdARXXu9bgVFwpt-7x25CA7Fg@mail.gmail.com>
Subject: Re: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO VJFE69F11X-B0321H
To: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

I would like to follow up on the proposed ACPI quirk in Fedora
Bugzilla #2597506.

The physical A/B test confirmed that the narrowly scoped patch enables
native touchpad enumeration and physical input without external
modules or direct firmware writes.

The issue remains reproducible on Fedora kernel 7.3.9. The current
DKMS workaround also introduces a compatibility conflict with Easy
Anti-Cheat due to its local signing requirements.

Integrating the correction into the official kernel would remove this
external module dependency while preserving Secure Boot, kernel
lockdown, and the standard Fedora update process.

The RFC patch, physical test results, runtime ACPI measurements, and
requested ACPI dump are already available here:

https://bugzilla.redhat.com/show_bug.cgi?id=2597506

Could you please review the proposed patch and identify any changes
needed for upstream acceptance?

I am ready to test revised patches and provide any additional hardware
validation required.

Thank you for helping move this correction forward.

Regards,
Davi
