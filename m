Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087665;
	b=3GuncvdYe1wso2KAomnlMG25KPSjJEUfgOkBzxRhnXpYuwidErsHrflGGEKKQPGkHen2
	 xEhIOemoXSlV7qE+m34jnqkW5XwbLXLDEjL801LB0J9UlPJqS5OnrHRTN6T2b5lpYiKbO
	 mkm5NgfVP1ROFVNPOGherVUsZJ6uTJ8KERCAM9uLBU3gIZQTXKL5PS6KaykO4lWkxSDNM
	 xJRqv6CpChsoS9dNkvAd+jjyFAzLEv3hY8IiM2WyXGh5NVumMpd3QE5Fu2APodoCvGz5g
	 f2ZxYail+cBNolM0yQyFuFPxrgBvPDvpC9NZiCyYPo42mog9eU2b9baEEB7ICa38oZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pGPigXTzwkiLKGYz4VwH8JCmZ2UAeRplxu7GyWxhgT4=;
	b=WsSuKoP/igvembIaYTjHu9OJJq0nA0cgyUhTThiCOhPPf585aRUlzhhr7BhG09egQ4Hr
	 3YE8Jc0dtHBdF8ou4CHTMl5orfFpcOhWssVs/wBS3XtlL3ArsHcbA0KZgIkGoOr1EL0Ra
	 nAMVI2oVFCLeAUXK8K1fAhrOxzg8MZpGU8MWWocoO7xB44zBuaJoC1L0PNBcKZ9eJLj6R
	 Ng0q7cXXoI7zTiGCHKUy9E4m4m3uvu6L3Zo6k9ro5ppm2/L6VyNwig1YgIr0BZpYtoHnx
	 OJHWBiXEunTdl8jkqULA4/TJoIw3WVEUPHWtIBCNca7d45RGH8oFGe7EQY9QRYiWiYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEk8+Tk8;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356A9606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356A9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEk8+Tk8
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f75a56b914so179695ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798087664; x=1798692464; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGPigXTzwkiLKGYz4VwH8JCmZ2UAeRplxu7GyWxhgT4=;
        b=HEk8+Tk8Dm9Cf2MOh3ur0cX/xbe8kFFt9qCXMx1Op8SvzlnesaFV1wc6FvMJsLEe4R
         L6WdJva3i9zAIRCC92n07za37vVjSN/9WQxPgwqQEkrwIGSNb/mm7hScFpg607duXE36
         F9yciLyGHdUtw/3C/9f8ZnFKmwLkTG6qDSPp9NFWnPGpOhzR0ji+9+bRg7/WVUAixiO1
         T4tHD7WffysUpxRtHswdM+x4wkSupNJj9UHbCKKGC6Afaw8RtNv1Vlf3/WOGUpJn13Iw
         Fsv1fnhQLGvTVcD7KLpr0XcSB2/3bEtFJ4lrL4uUhwJ47IHV2dEjE+kwWk2i+mvFQNZh
         i3FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087664; x=1798692464;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGPigXTzwkiLKGYz4VwH8JCmZ2UAeRplxu7GyWxhgT4=;
        b=gYDxpa+rEZPlpR8JXQK7owykLpPntwXAT9mJkwb/QiJbLbECEcMiG4aWXXFIxTPNDe
         O7p8GZZyy+w8cWn4FZ+SZBTVEpFvzaF3Xa9xnUG52bHpYraA+sEeV+eVNl1VMgJ2AmHs
         8pYE1kX658Z9qQVDFC6OUrDDixevMrkW0ADlg8fjUksNowouc8aIAGwPPLCDtksDEGav
         JUU1NMrpiQ/D3ICCPjhpWY/6PV1N40Kwz8fOuwpdIMDmloiGB+ej8Hzs930h+EKjWPm+
         jJwZxjCVWseUwycaPgN1dzCpQPEeVJTdgvlRbGBbpLrYDux5MVtpr8RTL0AcHrlPZAuy
         qCuQ==
X-Forwarded-Encrypted: i=1; AL+hErEj47rA1UCaWfymmD797xXYvRd6YswSmvpuuzkqV2XyoKxxXT4tEiA4aL9F495s4IH9/bcShJDNwqLlH7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1kI3XLIRYBOoPXeHSQdAqCX3NX3GKNFawajSLm41ZnSIl+406
	XgZ46Jik+wQxVLaYh6EeMzjHXIVMhRF8BVGuXJvZeHF2NsN9MERYzC13UQNKTxaByg==
X-Gm-Gg: AZFdTZfTfpBY1iS+0WhZEq1yvoZrDo+tjYcEKdCliaDRXSc+fUlAodSd5xjOzPQIRDT
	0mQb72lzWbHFsQY4jfc8vcslSpSFWaVKlw3xzV3CRTdmdzNoTj4GY76vKyWU6X7SnEqCtXEgLl6
	U37L0H1X9FqQF4BKk7Uj6ckFUqoxneOXD7B0fgdUDJ6riDMjnadZ+CtOga3UfnQtqdY5b9dVQxq
	zoRohL+f99OY/6rqtQLl9myeidkDh5kgkE/thAJ+I+hKchuxGjHQmT21ZTZ9iC0eKl53cJJ2WmH
	x8FJ6dQYcZdPcIU+MekuOjOroZTaSqwoCTR4tmHvjqYa42xYkn99h00bb1s1cghjRW1Hg6RaY6Z
	jT8KdSpSBJAVrYRtcr8dgp/dsnRT6PggJrDaVA1/mUFDnnypj0KHnLRZ75F090Pi/vydRLX6J95
	TM7yi7x49ndhjq5LlFj+aaKw38bqV2Wnqyh01tYH5Y0WWYSdiwPz9bGWc/rUtluIofCs68iJhjg
	MEggOePFCIap023DiUz+4b+jHJaGC3R+eR/zmQ9BluQY0jOTSfNeeqBNPRFkwTx5YofDhdI+wNA
	n9G36QGoXfLda+T4zShpiN8C66Zwe2q4nybiR/OdbZgfVngOJEUCR+pVfkQXTYZKqscmAFIhlMl
	eAnar5CuA9oqbNQ==
X-Received: by 2002:a17:903:46cb:b0:2f5:96ef:d10 with SMTP id d9443c01a7336-2f767ed84d5mr7258405ad.9.1798087663881;
        Wed, 23 Dec 2026 20:47:43 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm20999536a91.1.2026.12.23.20.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:47:41 -0800 (PST)
Date: Wed, 23 Dec 2026 20:47:39 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 3/4] vfio: selftests: Add procfs helpers for smaps and
 soft-dirty
Message-ID: <20261224044609.GA2503368.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-4-almasrymina@google.com>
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
In-Reply-To: <20261223002159.724622-4-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:58 +0000, Mina Almasry wrote:
> +		if (sscanf(line, "THPeligible: %u", &eligible) == 1) {
> +			info->thp_eligible = !!eligible;
> +			continue;
> +		}
> +		if (!strncmp(line, "VmFlags:", 8)) {
> [...]
> +			ret = 0;
> +			break;

A missing VmFlags line returns -EINVAL and fails the test, but a missing
THPeligible line is reported as "not eligible" and the test skips. The
kernel always prints both, so can we assert in this function that both
were found? Then the only error left to return is failing to open the
file.

Other than that,

Reviewed-by: Vipin Sharma <vipinsh@google.com>
