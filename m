Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798623665;
	b=bYhcpnox0rdVELnbV1AYFcAoNHrpcJ6da6PQq3eDK/6HQfYYDFP6z2KodJWDdmCg/lzG
	 vg7JqIRkEE0+WARgA7rbxbJd7x7axmtMPh3GKPOyHhB13iWZymZ9z1DS/YZJWWuONGxkY
	 qT7Z2u11PlzjNXU58UkIvOLNonyCBJ5BZxn7kIQDd4v65OVu9NBKqSgcbFA5pdgeMDLfh
	 /CkuUOuyVRxDL/rHndNZMHwRpY7mqNgPFT0w0iFao8unQemkNElHgxQKEuKPzvL+x5+dx
	 AAxncaWShdy+A62mAsTpLsdxHZ9Xl1hUs+xPI4jWbpjc2rtF9KL6RIQYEdgoHUThVYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
	b=TsyLmmpHLBEKsh6yvKv9A2n2Xr4QtZW3lC3ZWIsOCdf7MEWfoM3xBWM1WeDgCXFY904h
	 u4vDEsePPFZJGmj6yNxlVSfnA4wcYRKnxX7wYOG0QAoylpOUCys9N1vzg6LJ9ZncvxwcC
	 pC0DaL41yw3KlDDpfUiNLUQn2KjAz4qiTHmM8jszMqNHCdY5Wo1OHMEz7FEprEljtWnST
	 jeL9AX86R9EghPE4QOD4q0/Hhcu26i6W+6e+JAJMYRlkSDDbkaRfhvEnp/ixjWhOt9z8m
	 yFNqgo8rRFJzrolh0IodGYZlLFHz5BHCPbUK6jtD8zI/dR6g+wYuq7q50nJfVH7K6Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbiQRM2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD83606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD83606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbiQRM2m
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so8387881a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:41:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798623663; cv=none;
        d=google.com; s=arc-20260327;
        b=ho8ocyPhOvHMGc9UV64Wg+pgcDLFWLBNBiNLE7CdBGhfFK4684h4ujYES87fwWW1NS
         EQbZyJWS8oD+MU8u2+J8Qmf9iYl5MAVctUA0CtP8B+ucwvRFc6mvHC1esB2Xy93qJi3w
         Omrjr+yf7ReelD4Hy6KSGRwq1UtJfhz+ozQLaTok5dD9lfGTeUq8+0d1QCfb39fPtBjX
         flkfLJAx1AI0c3vKkY5bGtpds+OcfRhtp5Db6IXp4l74LDA471Cgv4lM1C1IunuSm0gx
         eskOT4XBFHxesmZ0jKT1/l8Sn1z3yZuQ55yLrEavjvYKlME4Pv1hDBCB8471ti+CaAIT
         149g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        fh=QtgWegm0CpCSnwH3coNiMC7Zi4t8Q7W1GkHP7EMQwp0=;
        b=iQcIjzTNpViu27PaPBykjr88n/ZMkm8YLoZvy6u4AND4J7MmAqWXgk1Myesfqc/BOq
         F5vLjub5011jiKEZ0kxvh3Oi3zjwQkVRPjOqij3gG++YFeIWWUZrrDxY9eRRn7esXVqe
         DQByQaMO7wwv5y9E3PtmP4EtWPDsGV2/m0gb7BEuj7iuYNAW05tR8LnA6hb8msEx5x4g
         KATvtpLPa/z8yL8i7Gg92ugt+e/W48+gavFtl6UdP5uoijxNJOmD54HjfPLxP2vHEsnE
         fzAOP2eHN8JCG72fsxyof9BvcC1AWMH918xybMZc84x1eSkUQSjJ0ANjWHGTyjLCW5/U
         lexw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798623663; x=1799228463; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        b=SbiQRM2mpeU8a316iSlFC5I4+Y3r46C175As4gRzAJjHS6CvqATnRlJhF+x/a3vyTF
         oRhKOQrokJP4RjO4beke6LYpOLCx0STBvx077niDRlPjByEwlaYnFRVjtmDsYnewHNCH
         4dgitCw3Nlkz3MLzJifR9MPF3TN1tm6/bn+V/1rXxzjwlrODv19aiNj5gSwVUo5xbND0
         oVeaNct5jJfC9to4PBNCFRgCa6EiqsIsXFVGK1P4jMq8REtPl6FTpib++DRdV0NkKuM+
         HqkQR4M/F0SqHheNoAbepQbjwvOdrNN2v/UEhgi+npRFQj41IAyMwneIPz59glUhg+4o
         Luzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798623663; x=1799228463;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        b=FR1Z/KbPOlev44hdU8JHfhEHBQ811IWeyFZGWv06MGdAGcUQ0g9UpP5O80nT+KWjfm
         dL1/9meJsb+dIBNJ5pIF2I24OvLocJK9fEJbj9AK1/wp6p8tL4wCaH3VqeWZsdGIh56k
         5zmh047HG7nGcP+1MPiekRJQzt0zzLS8ZzZTUJiCGh5pmNHdFcSFdln23be0gk66/xdL
         FB3bAWejdcyX3cfxVeco6FaVirLGihyfMZuJkraIP5j3Dh1xT1WYkcyBloCFnFKpvV05
         DVRmvNOLE6trEBe9HKM+tmSiG49GcrflSUHsh0Jkj00tRjIlC0sdd6qhLd1g27kpNXMN
         loNg==
X-Forwarded-Encrypted: i=1; AL+hErF+z1IGdxkw94mBcM3n3LgMozsgOUm0yAI8Zzl8YPus+MFlR5ZsFW+7EdsuIWFRPadjhsGO7cUk/9SfXhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMKTx9UIG3F5/9UsSDYdiEG+0yiHGVSZtpl6PKmHpob/EUN2Pi
	pQemaasG6Wlf6NVMtrsipRcg1pAQQYivqNocnBkrAYMB9jwo6vU7ZfcMHfxRCr+YRIDzGtgUQJS
	u3pwY7ohkwchRP2abLKDfEeDFWCqH6YI=
X-Gm-Gg: AZFdTZf/3K/0y6zTQ5QOT37HDfczE7seITBmhxeEWgGU0pxg/SOc+SdktMSHLK8S8Zo
	0X/rmmPX6B5z6hl0orqdTAqjPNFzskFJNigGLpMbkOcz74gpI18kaWvwsgC46AWlWS+BNMTOIDH
	uLnVOqApdqC2SJJd1UzxJqOjWzdA80DeqDTk0MCh0jDcmPh3PtXckjb/vn/EMu5GREFPgrOF2Rj
	uO5lbeb0h2n5PR8vwugPjfG30PCMGDk2MmlmipAz9SscRRErMi8tDxitSWfL6w1zBt8bCmsnOEm
	9psoFtj8mxLbI97gHnvz/8gLnPAFzem4TBR8RZ7zlRRXyAo5qvUtpV2bweMpa9YIj9s8g6CWbfd
	w1mGRzbjqoZrw263mS0+F0/ReQlxQsI8pNBhX+WdnP9oazPafFNy3H+gE7nmVuQDXkF3Vma7eCm
	meqQ3hLx7XV3iRwAs=
X-Received: by 2002:a05:6402:2113:b0:6d6:38a0:9473 with SMTP id
 4fb4d7f45d1cf-6d638a097famr8245121a12.30.1798623663088; Wed, 30 Dec 2026
 01:41:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-hwmon-da9091-v2-0-d6c624272a9e@gmail.com>
 <20261119-hwmon-da9091-v2-2-d6c624272a9e@gmail.com> <d31045cf-389e-42f3-b894-e2458e39ee64@broadcom.com>
In-Reply-To: <d31045cf-389e-42f3-b894-e2458e39ee64@broadcom.com>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Wed, 30 Dec 2026 10:40:56 +0100
X-Gm-Features: Aa3M54q3itKnGPd7Tz2S900m-wWTCDziufI0L-J94eJCnOdUgh56VE_rOxXuTis
Message-ID: <CAAOJLPHcitw_O_-kMBnuCa9NF2H14qWMgfhj94cstrmot+TctA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Guenter Roeck <linux@roeck-us.net>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Florian

V7 is already merged in 7.5-rc1:
https://lore.kernel.org/all/20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com/

--
Sander
