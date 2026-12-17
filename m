Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500934;
	b=MG5H+vhYMVUfHo0+dzwO7hNO+Iocg/1LgG85JY0OgTyoDH9sa6xCMb9yFZIQdMvh4tfY
	 xytoctdXEgK5BdUwKkspaT9gN/27RKHKvgBSYGTgymJfR4wgpBbRvFMMVhwku7tCTDMLR
	 wdqeKqHnXBwJzHrl8EnPYCrZcYBchgRh3tbJHwaMv1KSfTPO2Q3LGWWVFVJXwx76kWRRi
	 CJi7KFcsYcz99qqXSjC6eHrk39+cIkLIb3FTfHbSuPUQN2GtvzfroaVDIvpMjR3W2SUs4
	 xX/G50HW02VFEjnnPjlJXrRdnQZ+wl7vS7QHk3BHOIKlrJ4k263GVrTt/PRj6a9YcLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/yJLYtoS8y2Rk6JPvOHdebhxIixWnb8fN6owXfieSvE=;
	b=zuGBzsO5yVwdsj9ToByQPZvGBxKQTDcWVLU7+teVjpu/PI+Y92jzEhwDAc8MTfaY5vTz
	 unGpx2QEIBQaA/AMjcG8UdelaDOybsa8SuhTutdje2IeQ5JRu+msnDx1Rmteu9BbGD5ev
	 R+OEhxpyE73hxNTmI538H8gg6QC1yHP8kEkBUEOBjg2Euuc6Ct+5OoLxScDT9er9J8nIP
	 p3h7hpww+DF3PJBCQjPxoc0cT/Ym+oTo/OKgr7qaJsijOFmm04+vp73jci0UVbWVQCsnv
	 IkoSErEcqmN7RLl/2bEZP3ptonOSwPj6mXwidWODICJ0JteMXruEnr2chWdodtjUt5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdnViQBN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88DA606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdnViQBN
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c559e9bf774so79029366b.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:48:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500932; cv=none;
        d=google.com; s=arc-20260327;
        b=Wqa2XIn/wxHtipUivQlqTMp0nFv8e3gcRucYyQvrfEPd2lotfz6Fev1jwokgoMzYta
         tf8+4fF93m2TUZpNCTqaopL8HrFhT1AKOCTxa2Ya/V8V8tpA+u9F/wte6SnbFq7Ezekv
         KgC56Hz21PSeYK1jNxeXLteTPOsAQjvWPgzWDbhGC4/XOCiPPd/sxKHhWcFJIF7YwB0f
         lKiDKOFLJsj+STjkHaqjvN7fBK+T0F/+u3kENZZd4bQmydTqQsXUwdK0s6aM2e0wxuvN
         dkJlCPlNewOWZunf8oFK1bMCylhYo0DLbMr7IH7069d+1sZWHpAhQNmer8Twdqi4nvhF
         5kGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=/yJLYtoS8y2Rk6JPvOHdebhxIixWnb8fN6owXfieSvE=;
        fh=x5yYZ0qn82aCJtEbCCi/+paw32PqT7WZEhWFpJzdLc0=;
        b=p0aq/FZtfWohE6Bfkint77GHji5FLhtyGHiuzM0FTb+7+5kOzSuU10jxBY2oAbU11O
         WcpeBT+M//6Bwnm9xMuatM/C621ClgXBTllnj9Vg4YGGB1FyqCDxEstAlpqKVw+Z0V4A
         FteoSmAM8/adMiyCnqel+EedsRiwW/KkoB6dyFe4Saf+73q3Epes/VKIruSB6/pYguz2
         p4m+yMdpZEoIYV4yjzH/hXDU83LT8vRfqYm6MXiUxHCWieit/rkDhRhVbL/Cf61QsdC0
         p+G4e2u0DlfhAiWPfJKZbBFfhyfMW3cfTNRT5Zyv6Hc3Dsfggjeyet3L7dMne8UQBVGC
         7eRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500932; x=1798105732; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yJLYtoS8y2Rk6JPvOHdebhxIixWnb8fN6owXfieSvE=;
        b=vdnViQBNi2Se9Namkf5rVOal7AWWgn9b7hq4XW2xePh+6lKQ8AkNxGAEyudhCWOV2H
         kpY8FgKG71gyNYTLqNZfcNVZAzYI9hegv8DnO5wJ9YR/2DQxnpZDGovuy2Az5oFwd+fo
         x0Eo9fQfZtv0Sdd3j0GK471AurjSXXnVSwitlSlDv+ZICMwCs7bpiP7DI4buZ5STpyQf
         U2ljit5yazzjitSNAM97G1g6J1WqgR5J3H9I9xY0epERqcoZlbRJfB3QqzuH52rAS2+v
         h7U9EgW+3skf179CLps5729MdWxmyo3BxPycHllmtlp563PkhBVPqtN8P8YrzgJQdmH0
         RNMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500932; x=1798105732;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/yJLYtoS8y2Rk6JPvOHdebhxIixWnb8fN6owXfieSvE=;
        b=ef9sJYVtkkqCZ2fr+DurCXJVT7rLl0ZxpL7/XWW3KklEZiwFHOy9OVEtYbkCPkaHTy
         IkTNbsGf4zDYzJjcrVCTI6EqntIl5l+B7Pv8/JFxaIMo6e4n0VSj6xPMx0aN3rHpyy2w
         +5lCD0cAJnWuWGCTq3muP0Cnbehv5i2+Pvv08yrz6hL0BW7hAPmc9b8TLcl8CFUAt6Q4
         K45yh95HpZA0ws2quzcKofT7MtdVBev+odBwK2aMi6w+fJdHZ+AkU2NmzdJ0MWR+idof
         t+IQpKlnfjzCxZmlJ36CppeLjYNiDYtjTrHT8vb1/Vx+JkZBYxAIft7ysIbD2S0E2KAA
         oRgw==
X-Forwarded-Encrypted: i=1; AL+hErGhbL5FWhlC+xUAkxhvknqwKq/cEA+5ZsZYre73CJ3fE30HRYustt+6zkoXxuNz5jJ7c5q9YTqCx5n+iCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgfPp8jJVsR44XWi/g0SdUfNhWxV1XX2TGjzi547SZxFNu/GKB
	MqDRuyLbuZMZ+hjkQ7z/fL5KHMYKKeZnTsQ0JQ5shr+q36pna8wTbn3SmvAj2cFZHRxbhqmVWCG
	IMztHdSsBd8GgV0TcqcLKEGmVIKmMGSQ=
X-Gm-Gg: AZFdTZcVQbkABgouS9xZMwCpTw5cL8JWou6Umw7mMXIHJCj/c+jUtoE2PvxeqqTkwlc
	eDovqQn94gguW9CTtzXMNFsZfiF0fQiUJAAKrMuO0OEaSCE3+QtN92/IcqKHLdoAIKdbeeyz+DB
	+O7qY32aENSQ+hrTM9oSC+G6iIhI9G+C1yKL1WomtoBa5hxboTlc8ZbHYm8f3jNwh68yG4B4uI+
	G+slT/gjcig6VRjpTrvBkXxPLO/juHFX85+edZK7oUhA/8oYysRwmFq1SANqwrdFm9klKVbGkh9
	+W4wYr/ddqMN0ao+vXaE1TlDX55VCbRCINB2JksvjDeVPA2X8vGI7/zlqrdL9N3HCGoJ07n1bdf
	JwN6IwAh2ISCPivPjj7kmD3n8v+B52fg2KNbIC7B/0b0ObbrsecEoop66dKmPyDmS7pLf7Q8/3K
	LWUmQthlbmeW+KUyrZITpm2HlUUPwQH/4oYD6vePzivfytX2OsibDKiY6zax5re3Zxk2UcNpZ87
	Gub9wL1csZ4jQo8J7T9W69yWWOBCGg+dqI=
X-Received: by 2002:a17:907:3e0e:b0:c46:d493:501a with SMTP id
 a640c23a62f3a-c56a35bce7emr85120166b.22.1797500931783; Thu, 17 Dec 2026
 01:48:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 09:48:50 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: radheykalra901@gmail.com
In-Reply-To: <sGMB4t6AHNdu0KLHFrY0tL3oUq97hQdbXF7I@shangen.org>
References: <20261027233512.211524-1-sim@shangen.org> <sGMB4t6AHNdu0KLHFrY0tL3oUq97hQdbXF7I@shangen.org>
Date: Thu, 17 Dec 2026 09:48:50 +0000
X-Gm-Features: Aa3M54pphX8-EQKUC8Fd2x6H1offad_jMA_YgF1LDEnxdxp9Xe8uxYEbS7s3CUA
Message-ID: <CAJ5VyXJXybza=xLOYC2AnWNcwbMfAz7MZ8Cgu4ZUY3ri89H_pA@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Clamp PWM input before narrowing
To: sim@shangen.org, hansg@kernel.org, ilpo.jarvinen@linux.intel.com
Cc: krishna.chomal108@gmail.com, technosfan14@gmail.com, emreleno@gmail.com, 
	hello@kursatabayli.dev, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Looks good to me. hwmon_attr_store() passes the kstrtol() long straight
into hp_wmi_hwmon_write() without clamping, so widening pwm_to_rpm() to
signed long lets clamp_val() handle both negative and >255 values. The
other callers in hp_wmi_fan_speed_set() pass u8 and are unaffected, and
this still applies cleanly to review-ilpo-next and for-next.

Reviewed-by: Radhey Kalra <radheykalra901@gmail.com>


On Tue, 15 Dec 2026 12:31:33 -0600, Shang En Sim <sim@shangen.org> wrote:
> Hi Hans and Ilpo,
>
> Could you take a look at this hp-wmi PWM fix when you have a chance?
> I'm happy to address any feedback.
>
> Thanks,
> Shang En Sim
