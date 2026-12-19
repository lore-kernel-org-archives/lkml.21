Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701709;
	b=Q7zk4sMHknJpVavsRG2IZn/9wKxwJE1P+lzFwicEddfsw63R1AdC1Mv6Y00iiEhVr8F+
	 joD6stjABQwzgh4RbovgsF9vwOcF6DsunHcUz86TK39SJYq5LXIO4C1j+AvHqY3q1Dc6K
	 0Tj5FTb5rNlWFj7GmjlvLjtIOtfds9bfl/T62Kj7itdfl8a/XUhIwG7amH+mvJFDwtHIN
	 W/xvq2+wCt0ith9q+FUvVXvaJyLAaonDSmxOguk3TkeiL9RpKLHEHCrvfzDBmOMV53P6m
	 z9s7qfiFcfbwgLF6dhiEXzvlWl3YO+TjbFH8pTlH3zvgIIhs9fuDKP/UwtgcTUa+B5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tpHMpm6v25YuUgmnHd9FzMhQQKHA178ROitYVBwFrUQ=;
	b=5WkN3WHVoMcs5/t6GVXXd7DYmaSyZ2fKCrI6Tzxvpx2rC/CCDRPd6RZZh4Du9GsHSUy0
	 8zoK7bq1B/oJmYs/tt8pnSh+bxpo/Hdr8qD0PIuhaLCDPqvw1iqqQ/SdDx+bhg52p2egs
	 VDWwt3164Vq2QbOHN7A2X6HnQNFuV5Q5ecblEmmHiewk0GEqQPrHFXKDP4EiVq34iCZ5f
	 sPDRb9v1kXU4XG/LEFrQ2LPBrGXxDXmY+Z07T7pVC/GqrLsgJ31jxnmc/NTNxL8SiHvbo
	 +7dhDrjTXlI4BNa5s5JXRCros9jjwM4n7BiJoh/IdFEp+JRKODjHL9HNQsWoxM5zwPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NxwyaYsB;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4206606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4206606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NxwyaYsB
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so29217345e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797701707; x=1798306507; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tpHMpm6v25YuUgmnHd9FzMhQQKHA178ROitYVBwFrUQ=;
        b=NxwyaYsBKG9JL8YcKPXIR4REXUbP19bVRWSmjYxZUJ5ugbpFqty0Cpd+H5eeihpUll
         3LBgPkLiDmTfaAtbPf6oTpYpl5qmnzRTGmB/TowH3KLItbmpGMbL0MlroXe01st4uMYW
         gdjS4wXYwM8d70vvljcP8IH6m3iqNpTUwPiiY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701707; x=1798306507;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tpHMpm6v25YuUgmnHd9FzMhQQKHA178ROitYVBwFrUQ=;
        b=sK3LL7bdVFyHCrJKUZpCF6GtVNvjkytv4qZBsT1GmYhQxMF+aVMTxbI5jlIzeRawxA
         kAv5J/940PfLyd3LbUq3kBTVLcnBh8Y5b3p+Vog7O/KM7EGE0HA1IZaUfquaHQwCyU8I
         wIBDTsNN/t14A0vw2GA8IaLYhBzo9d7Q95hMFTfrYweX8ESUBmmZzGlRdOn6pxhsnrwR
         7qPjag3AL7BJFE3NY2Zd7pi3Lw1+EK5UeQ879ygnjz/d2RYOiLmvDtvR23hwwNPSsVrl
         0UwR7pr9D/p9ttv9otTgy2ZlWryopyRRHuqu184IcSjj/07Jbkb8sUjVquyNk8ZHwWTi
         aIlg==
X-Forwarded-Encrypted: i=1; AL+hErFnuRpmti0ZnQyFyyqJMAsWLiE4ggM8dtq3NV7H+GfhvqEzDzvTkeA0mzUfuJUCC1JbJSoviJ5gv14WFMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1Efw6PD2+boWzAJSrkPn2z1fOcFG1lYdsw1V3V2/FzwvimJb1
	BJqIR5gqM0W+WKKEqQrKhROANuepy8x5lFRs+dKAGdmLd8Ua8GlhHemZGVWH7LBxESLPJyYC6ix
	+0nJHTlo=
X-Gm-Gg: AZFdTZeQguDjA9b/dUzDu5xtbQXiv3spmyLUpuznNFx0Noy2WM+fdi/QBUH2J9e/9pT
	QN/1XiIGt0wsY2K/OsTqasRZezkRf9OsHJ06pQvKbF9TbKLqJmAJkxf1QnhrvXkdwa9N2EGQvqR
	R/7T5UbNM3bl080uNwx3IjEXMoSF+Xl3dCkn1/DLO5+o+5b7vCHYg7M9oNUDKG35VrqF2lW0VlA
	86NZixQM/fqgQDJCIb9ejUV4J3Lltl91bccY7Icf80BBYt5KiawO2aGqztwEsda/kvnxJOc/Fy3
	YQ+gHW+zG/6E7cCai15DUatpSa3EO3YqtTKHOl/n73eymoPbiLCTC8DgUaekDxup4OixhThRrLn
	tnZfO93diJoUpeSnTV8O7QuYa2vdnuHtnEFmDwdRZi/YsBqxbrjg0fXkFMl5levkaKYYn+SHVdn
	/npJKETlCk5knsSH8y5jE8y0W+wwkEHfzE8tM1jSEOVj41uIPPakwf/fzbKu7tnLcgYx8EP9GLe
	SnaFLQnsCO/FQ2+ox6w/L7/Py41L4SRbJbgTNvcAjxh2JwT5PPDrK+XD8ikS9rfs9n04j4PkhJG
	ftLVwpaXLGXKD99XczxVaf3k6tELh6S6pRCZDm1giZHw7z5m00dFrb8Eh0lH3e4CgiAC+ga9UT+
	3Aoow/mzKYF0eF+zXiUrOyvoSlevgB0lqMD/j6daJgXXTzbQnxcVaJidCGobNKgXQQlTB/3XOEP
	rRgr+FiAL99huu7ByNsYBVJUfrKEhgVe2cshB3Ou3kwJQnzkcChw1MDJI0WxzlVbgb1TGLeEJGo
	Y1zmQbL1qk23M7FSm5nU6gMoMfEeG2Y8JFq
X-Received: by 2002:a05:600c:6285:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bdb256f7e8mr40763285e9.31.1797701707189;
        Sat, 19 Dec 2026 09:35:07 -0800 (PST)
Received: from localhost (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccef4asm5319376f8f.47.2026.12.19.09.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:35:06 -0800 (PST)
Date: Sat, 19 Dec 2026 17:34:55 +0000
From: Chris Down <chris@chrisdown.name>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, David Matlack <dmatlack@google.com>,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] liveupdate: Serialize the number of files using an FLB
In-Reply-To: <ayL8OcNuyCXTCpuB@google.com>
References: <20261216010411.1220204-1-skhawaja@google.com>
 <ayLgasbsQEZZdj1P@chrisdown.name> <ayL8OcNuyCXTCpuB@google.com>
Message-ID: <aybAP7hKLGkdgJ_N@chrisdown.name>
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

Samiullah Khawaja writes:
>I think that patch is moving the FLB serialization early out of reboot
>so it can be done in early freeze, so intent is maybe different. Also I
>looked at the code and it seems it is still using the shared count, so
>that might not fix it.

Intent is different for sure, but it still fixes it so there probably
should be some coordination :-)

I don't think it still uses the shared count as far as I can see.
luo_flb_serialize_one() adds one to ser[].count for each file as its
session is serialised, and luo_flb_file_serialize() only reads the refcount
to warn if it's zero. So an extra liveupdate_flb_get_outgoing() reference
never reaches the next kernel. I also ran the same test with Pasha's v6
applied and .finish() runs for the FLB with the reference held.
