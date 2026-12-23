Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798025049;
	b=AOlJBH2CZEH2O1EYtNaOooi0i1roSih3M2Z5exjHKHGTq3CchaB9eN8UN7hFTantNUbD
	 djVWFuzJZfZlF/5rZvAUxBbe9z2I4UPWdkwcmdZWxPWPFXZMtMz/ujE1LNtfwyGogNxuL
	 pXZo7/1rbos3dnRLzev0cJ3pNDAHOcOHn6N6sagDGQTsUz0dV0pyNxmxxFdkGB58o9AMt
	 uCX2kUvlN2TSopzPLlCvJLZ/EDzVl373Ol5POy/92pZOA2zO4rOJ8/CiT5wUjvjrU8fIy
	 rd13gfPTYLJRqvTh09xaPCb9gqOBdsYMwxsKfR+N0eDZb3fHPXGGWm2EPy+9EcYvScw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
	b=wa3l2ZCAK95Q2kd6hBCMRlvnQ+FdF6Rx67LXItj6+lYjvVkamRlhJkld/aaaAclOAl53
	 U6ZXZRTRlsrLdaRz1VIoRSzJngU24/jhGgXaS9/9A1YUW06ijsAB/b72wyhEwqoV3DdE7
	 4sK18ah8VLYsMYqQOcWNJYvipwNfPcqxPoX2nlYXXp+qX3emWm2v3dUNMTDtlIi8vRW76
	 L4hf9yUcLYlXlYd7mBgU4ZSr08FwyVqWgzLxVtd3AR5owMtTMtgU8vy4Oim/kO+tFMa1o
	 xUSwY6vP9buyQfmGwWlBJH2jxLKXTderrcSPxGODjSYkBfe5ykQtMfd+xSCpMbnnaPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cj6Yk01X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1747606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1747606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cj6Yk01X
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681ea3db2b7so1560978d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:24:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798025048; cv=none;
        d=google.com; s=arc-20260327;
        b=LygkzoEOtShbOzZvuvQQoL8bXwNb7NKkTEH7rJHHFBYVBZGGlwFeMvDdNSq1fIM9kb
         PRAPYHqn0vaa8dwILeH9Prm8DPUnVKyhOxk9fvQ2t2vBmxYrE5q2NXeUFSvIIAlCCoYr
         JbwBOtQuthK1kCCiIpPKhXzhHvCfAp76n+IVVoSO8qYvcqFgPZ9m3/XaChZpnsEDm+Dc
         JjyZ+8mPSMvbgd1tgTojFq5b8k2n7+oBIBf5mJvlnJN8mzBFJHdTePZdTeMA016lhyQs
         lb5kgpoMQVOnhlUkHMZP0OAwVHrbW5+Cl3EqkAY+e+NlXHWR0QL38MdFBzxtgGPmLghG
         H4EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
        fh=NJQLvxpiyraZXuKypMC0t0i+3cFrrU/iWvAD6x8dBN8=;
        b=F7fo7CsPLFjxB+ZMrtqfg2eh2IVrYLemEBRvH8SGK2njJsrCyYwh5sXsqsyDW3SGO4
         zxzaj4+6MhAl2S8PwR5bEDrXrQVN1IrrrMd/9ytNPSME5bANZuThFqzSFWJaap64iixZ
         PzU7YlzdZ4qxFP8ttWGj03UqsC3PIewBMyz4sqVr+aSbyNJVkkne3/+yC489G/lf+cvL
         oA9JJ6pY6ipl0Q8suxaTvN+6Sxwj8kl0wQtkhH0bKq42jZjgd4ib8Oe3vabBpua7l4Qr
         VFW8mzSWMBulEA+003Iy9K7+Hh/u7lCCr9+oY0a1aA9g4WMPtLxNMJrgMqTgj1NBDHRP
         qv4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025048; x=1798629848; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
        b=Cj6Yk01XaTy2DcuxQ+3Fi2hyZ9xqiOSnX592DBuNwKveFwYpQzY/twDYW6vn73bVbF
         WZDroOm3BBd68KC6GGy9o07ywaHc8Xv/DXkndIy2mww8E28LYAEMm/DGMYljgIKBxkxL
         D/wByHBrxndvZU8OzwE5Vzd/Qyj8pw4I4QPGgLd7AdPNo48mNBtPURNLmBgneSmS7qNw
         t2hOmclueCXSTgs+Gj7agQUuITKaPSPZWnjJZmeycuQUT6KYOOXCbTXZ8R0IiTNX3Ry6
         FjKXANZBqembk4E3mC3J6YkdJfjBGG54aptytWpwtLr/i14lzDT99GrDaZSvaBpoJRKC
         UwOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025048; x=1798629848;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
        b=SoN4YraAeC44YEzyWjYqIYQ/VErywDJTZ0AedrSm0CU1TPlswE6hyM9sbzctxwC+3q
         oSNWi/MAfUVL/HNiP3GA4kBSFNPQMbGQP4KfelPHABeL8qEpH8NNi0gobb/DMG4vsK6t
         GTRbYs3bFhbunjUkvKYWjrmeiQFBh4az1mlbgq/IDMlSeYu8HnX4LPxizMdIGRwCA3Wo
         xFgCbXsgwJprhqKviJp51M/daB7oZA7l57t1O7QTgPInncBcx0oQoAPzmo1vDVCR5Ss6
         4LywIbXshulmAdslP90tfu/JwSOshiBslE2X56uYUkPy9f4KL4DY1D+CAve7QjQgUTBm
         zq4Q==
X-Forwarded-Encrypted: i=1; AL+hErH7Q+1nw0Rd+glF8kVnvPlwxPoonTzwkdNPDvtWZwQqrelDDcbqOSZCIEuJWsj92o9woqX6Ym/GpJ16ZXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLloarZjCR74kUy7oL8vG0nFqpMq3rxuxEWZU16dZhTQqrq4uX
	e9cICSLgJ7+YDIRPtAT8r6Su0yiofTICY+FI/9dh42jkotaYNsrVpn95/8FHu4MaR5CBqPlq6Dw
	GrswnekcN+kYW/wESE8HTpxaG29bzD6I=
X-Gm-Gg: AZFdTZfkUqTVIXM/E49xO91nw/uwrotaAS/h4lzLMCJlG+NCxhKL1eiPmVHRcByJe9a
	9cPkfxrEctfVoHe1FsyEbyd2vXUMIPk8YYvVl9+Vpe6I6du5+EVJNe2icvuH8QLrJIcywkLgBe6
	8HlhjaY//UxKn41LWxYtxHRdM1dTMpQXYc0Hdc93b/GZE5jg9SY0wUbZwAYD9LulWRhh/Low8CU
	iwMkJ12hfWE98+oiyPeFTcWIwW4ZYHBvW6g2dRQt/6SZcoSxF+TJ7vZkylsRdPlCDcDPOsHfLdv
	1E8w47AFUArdwaG/cC+R+spT/UzZA9cCWNOUjXbnhmOk4TACwulXWyh08d5ViJpnMSEiNAnqiV0
	HcRUEAh9Gy+JzQqZRHyVd9SUIoEb6JDq5uu5VOAk98SKehYAk0AasC0IdGhqHGKkcE1SSGrmO5T
	Ce+H0yIbG6J8nhIvMK/3ibxitvs+Th9Y2C0bAqGX4IjVg=
X-Received: by 2002:a05:690e:458a:20b0:681:e818:d87e with SMTP id
 956f58d0204a3-6820eb83d0amr931306d50.83.1798025047832; Wed, 23 Dec 2026
 03:24:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222190603.2223-1-veghag@gmail.com> <179802181896.70096.2257902671314865134.it87@gmail.com>
In-Reply-To: <179802181896.70096.2257902671314865134.it87@gmail.com>
From: Vegard Hagen <veghag@gmail.com>
Date: Wed, 23 Dec 2026 12:23:56 +0100
X-Gm-Features: Aa3M54pRb9QSvAPoJPEwjkReO-t4d5DDHSFyv_MyVQj1YmHYp5qdOgNqIWMByNU
Message-ID: <CAP-OWdomyZW4LLne_WdbNYKMz2VSU95YMRma4KgHGwSe36XBSA@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
To: Jerome Tollet <jerome.tollet@gmail.com>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, yahoo@perenite.com, Brian Mak <brian@bmak.me>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I can repeat the same check with v2 once it's posted.

Thanks for checking. My guess is that your BIOS leaves bank 0 selected,
while the one on the ODROID-H5 leaves bank 2 selected.

It would be very helpful if you could repeat the check with v2. It also
changes when the temp*_type attributes are shown, and I can't test that
here because all sensor types are disabled on my board. All three should
still show up on yours. I will keep you on Cc.

Thank you again for taking your time to look into this.

Vegard
