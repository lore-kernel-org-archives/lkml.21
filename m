Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447790;
	b=rjGaAdjM63bUT3YKHKWpkkgWu/T2RL3/DZSsYiqH+SpggHG9Wvw2OICdC2U2Ec97kjti
	 DOF3DZZivH4SuEY4bhWQtiKVwwdK+d8k1U3z1DGr70pKdIWE1W8c6yG2z9RRkzJdDGDhz
	 l8pu21LR9jv4DRfP75z74e5zuwimXcHzOytfk+6fvwp0V8ErYOfmibOwmU7oKrhGXuD8f
	 Se842unVH9wf0bjPG5f28hp/BJyH14HWSsZthj+24U4nNjgvTSCr6YY+fyKMfK51HJES7
	 FQSuE+uRUGQugb72XhMu4/EdzUI5cJ27sG/AwZWhAyAtoSh20uZMFHhVSVAdbAZjtUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=hBBkALZ2lwvexZj8r78tt+JPwvQvYIIahF9IMTGPSSw=;
	b=whXSXaaa5cEox+h5tbSm9BjIUCcfEQ7hjPDb2fkWFiNRsdBY+g+7z8DwqKfnuAfiK5a+
	 B2dRQzEFI5ApILS0F8e8jqjDLGd66bnxeGnJtLBQN5wem23BXoBqei75XgZugiy7XhTYo
	 rA03wgtP6hl5nK/b46cKv81gBq+3S42VVbMEXoKCi7DyX+cF39nuQqwyRxyg97W/slHvK
	 S1sK/fYmeqtPg9PFF2Ryz6k/9kthYrvgQr2cEd4Eop7GZ49YvRD03vc7ceAfhbvhYpDtY
	 xY1pB6UN0agu3B93OMk2eDqK4m7vLxki5InnCRu4KF81toRjcg9d1ReQOUxzgT5zALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iasmk2CU;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6E7606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iasmk2CU
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1874643f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797447789; x=1798052589; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hBBkALZ2lwvexZj8r78tt+JPwvQvYIIahF9IMTGPSSw=;
        b=iasmk2CUmrcxNLV7+X9Pbc0VWyGCQWPYWGnqtYhew9foy10pUcQq0JYs9ufwOwSuYy
         i/FBsII5voS4Y1QQR+ku63dsyK+F/dbVGYUMBs+t5S35PWj4+Z1HjeV5jg16LxTDEVVb
         mjCfJ+WMEYyDw3DkgG91VmnWNbe1ou5ek3860=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447789; x=1798052589;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hBBkALZ2lwvexZj8r78tt+JPwvQvYIIahF9IMTGPSSw=;
        b=ncLQjEnYInlVo0fEiZ1xgFAujlz8tls8ickO5yAstVRc0T/BTLSGcqFVbA6Tltzsir
         sPg15JwAYSdQkAcu8nMP212cfV12N4O5+mXJ24gXXgwl9ep36PTBY9G/tAfPeIMLicDw
         t7nlQNRgAM4HRFYCCCaa7T02ZEpmAi/YCEzc1+1OPop3cyFDHZj9NuuS5kRMpt6XY34G
         alIvSKzh7piP6tCNeJwsx5QrWy0LiSixJddMznUedNJctLLxv6UD8vBlkIXljuSqQl93
         E+XWC/FPw7NRTL69KO+ZBVJIMLpca3bULPp5BKSgMKfgLpw3HYrNJGjq49AyzD/1DDdw
         z8ig==
X-Forwarded-Encrypted: i=1; AL+hErGHcn/K2YXZCx0f/PpKbuab6k+UMBj/IU7NXz/KtUC5EhnCFszwB5MeeCApcF7Ejnvs7ADjQiWwu34atpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw58xYrt+mWAyZoCbrOyOeVTmniBTRRey66NNneD6VQEQ6++c2
	ZNHlpeYq+dYFBeOHxTNUeBxR9y7NV/y0ii+A6fXkOscl2UitNVRqjG8uDrRT1ulKve8=
X-Gm-Gg: AZFdTZfaOUlSpsgv6PhDHj778A9AHs6M9XgyPFL8PhZRq8Q1ViXoVaF9VPBBgoYoE39
	zqkB1v4atKHYkEMBgjiYe9HbiWC5+IcGo5vEGVTl2Bw3gq8X4ZLVA5BuFAhM0slu6/Q6bg182X7
	OdItwFp0AQf1bryyXZc59z15FdT9vCPwHf2ss3CfD+p12utoU7/jvFJAM+3enFVDwQgJnbwsZVT
	YS6boJvXZtm+im9wkcRgn5Lf40XKi4DAWIZVGElBXhhmoZ1LMVNLjy29PDVnQceBOYAznAvVZkj
	Y6T0kAo2qJklyF/CzxV8nN4PkK2Q23A19KZeWmDyndWy9tfGy8ZYU5QYCQHAEa+XrWWrySIjWUB
	Sybf3k2j4ldivi+6pYo3BvOfZdWg3XKEeC3RLqhkw3KIzwXFMrmKRlXiWe0EG4W/yTfHDPBKEoj
	hvnnKCxgEJmZ2losh73Lf0SEN/Fv9mGny7jskgB8pHrqwwbI8X7RbeWP3h1efUlLCjSYFBly2gy
	rC2dPbYP8Vo1cdtrYyr+DsG/jX0YVgRvKdJ2OBIu7RFSPnesXt0XxLqgjn9KtQlZlWXDscaoDv4
	RcF2TaSiDQwT2Mpw7u+SseTXgtXJ4DwUaoaxJOJllDexPkKCqHfTcH4NqHUE7wuNookK4pVcQ4P
	uoHZdfT3EuvrdONB4Zhkp3pmODLvn78dOhkO5RMEwTYFiZqcija3qIXTBLuzW23xAK0mIAL7NH5
	TaORH7JBcgrU/jQRdVy79f9ElZ2/UFIut1H9VMBKz4F33wKknA9l60UtCmE3hWGM7Qiav5drnUh
	/DDQEFeI2mBsysNy6IswzA/yY4WRFc0iVH4PaE2vwqccfwWtIc=
X-Received: by 2002:a05:6000:184a:b0:4eb:b895:f01c with SMTP id ffacd0b85a97d-4ebb895f0f5mr916841f8f.53.1797447788384;
        Wed, 16 Dec 2026 11:03:08 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm7714856f8f.53.2026.12.16.11.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:03:07 -0800 (PST)
Date: Wed, 16 Dec 2026 19:03:06 +0000
From: Chris Down <chris@chrisdown.name>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, David Matlack <dmatlack@google.com>,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] liveupdate: Serialize the number of files using an FLB
In-Reply-To: <20261216010411.1220204-1-skhawaja@google.com>
References: <20261216010411.1220204-1-skhawaja@google.com>
Message-ID: <ayLgasbsQEZZdj1P@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Samiullah,

Thanks, I've reproduced .finish() going AWOL in the next kernel when
holding liveupdate_flb_get_outgoing() across kexec, and have verified that
this patch fixes it.

But that said isn't it basically the same in intent as this patch from
Pasha [0]?

Chris

[0]: https://lore.kernel.org/all/20261118212845.2855249-5-pasha.tatashin@soleen.com/
