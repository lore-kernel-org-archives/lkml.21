Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798656896;
	b=e4XphiCT2AF2JMAuDykTew/4d7H5JmnGh/IoK1f2/O6QTDIb6Zi9/VCuQMxuOOV3Vygs
	 QxlkO7GXQviyKDJn2sab2q0hyWoQGRTz9JENta+s3nPGju5Uh0gdeLM7p+1KWMyU7KxPM
	 JCd8BETl/9bmUbS2CRp00HdOMRpKF0bQkkqgpX3qkqzaoLU04wbVqmV2OM8KlckKSPgiP
	 Q/XZ8AgJFC/KkFYkqFDX0YJM3pzqEZqC2iI2wDfUJokP6mYEmwNl4TZj4v8SCNdPgUnFT
	 mXoiLN1iFAbHdKvUqV9UDUipHVmRFDz30OrKJY59HaMFC8Ql9g22kaeyTsRz3q/Texg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CN9LF6+S5+43gaMfYlOnhGQGX9mpF3acp26XsBcHKQI=;
	b=5MUa49kd1Fb6856NWY9+gOvbae4omed5jSx0CfpGKoGSns/rsA+GfFdIsVs8L+JfHl2V
	 e4Y69yECwA/amnD1eZSnBKDcSRzXN4PO5oKiY5F885UMX53TqEp3SiP6VQJ8+foZtIktx
	 /2XUWAEmvjY+eJ7so8UoKnGIcQcMPDllUP/UTjULOwGV6xJo0R+jTY6n3rW1f+0Fmp/IX
	 dplGCnqUTwBNaw4PsdYLfjCVL7QnfQxJs2lkNqzAtHjqo0HbeN+9jcXKol1KEY520pw3n
	 AwK2i30q3PpOCkmjYgU+kuC/X5/jF12Wg8/ud6pUnKhgDmFHXY1tM0GlPo7D39v+ySw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCd692Ro;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADE5606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADE5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCd692Ro
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c599178442fso1092639766b.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:54:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798656895; cv=none;
        d=google.com; s=arc-20260327;
        b=Ho9NpCpx7yywx4llCqKkwboSOgPmV5n81axQ9xwnIfN+Vi1vjL9tzREE0H+fYi5qcl
         Ws8XgWHwwwqBGVl5aP5jgEYOuzYzkjjUa9mCcZCMBMmLifauYVee1ML3pYdLT6iTPcsO
         tl2/3PFvS9caY5WV8JtOeRtOC6z+U/YTiUuI3m4JYyxiIkvyoo9VBm7IL0TW/b8tC2cv
         KFIup3Phk5nCgASiWCu51q2yF33v7uH7WhtHne7OPDI+aRAEk3tzzwG4+tU4BhhubZow
         6vSH01FmXEFaCNvhJFYpNDKi2yueBOhtq/TC2z/gffrGmmw9/K+tvNCiTC1ur7bTELcc
         8a0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CN9LF6+S5+43gaMfYlOnhGQGX9mpF3acp26XsBcHKQI=;
        fh=CErTkjNxNY50DaewHcpWFs6vy/s0eIef8y++eba4WyY=;
        b=FgtaC12spdRAkHAEgngPLqqr/99wykq/ZOsYdmf8W8743jq9DS5k/JBTvAolfIH1VP
         CDpQoMmrWs9O4bGeNbNR6LwtbpLu0Dhgb4V/qgr16L1FnuC5b7tJp7aUbEJVzUiXD2rL
         l1i6Ngcl+7rQGX1IlwFergeThcbi2Gc3yYi2kwYfwLcSWQ+Fx20m19eX27eOQ/kPDGke
         P2kxjPVDfzIJglcq2Ig0zO5jsSFqReAjfH1SA67GiK2CqW/FE/zIXRhx5im1B+2hoDN1
         I3L1C7nR7KxbrM1fx1+W51W62z0Lpq+K7A8bCeob00l5YXvtB6gD7LzfamvMtPaQqUAl
         maRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656895; x=1799261695; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CN9LF6+S5+43gaMfYlOnhGQGX9mpF3acp26XsBcHKQI=;
        b=CCd692Ro0jZaikZJjC62fjhEGxk+0RrlaoXa6ws0G05wl3ryYybDFSUi0IUKpzDPV9
         XezbJdgSEvMZe3PaEurfysT+JOWsHiK8kCEulNXV8l3WP5ZrR0IceE5CXAxxmxNiqxcn
         KxOp2XPcssP2slniPDpu2tjFkDbH19tjE03qxHeopdSI9bNnq0XBKOWu1Ismv/DNMbcr
         ktirX5E11yKVsSdZc5bwjtru7w461jcuzwuZjTpK48dU/Oq7gIt16rP/d9Rf0qIqKkZD
         gABYSynuXEJZVa9eojHELplUyK+EK7/JzPFkqdJ7mkzJWTbxJXxQyLWZOMNA/FVsIJDj
         c4NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656895; x=1799261695;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CN9LF6+S5+43gaMfYlOnhGQGX9mpF3acp26XsBcHKQI=;
        b=1CrLKRhC38fduK5ajb9eXCwyqj6dr5eLrmpl0tQJEhq6PyubwVyH9WnGf1VMhCpTpe
         ar23SizJn0HlVObUgGNy6kFjOk33/z6kTLCqHEIrw4JX+5xQuRHlFO+E9XO8b2cm9SBM
         tTzgRrXA1Fpn+ho+SV149GVD6MZ9KLox9JXZW09571SM+BJVFUG/05u3HIh8ANuUCbBL
         QY8cywqNwp8gnSPqUOOlK613xrdlI/NDUnZg3KGbiFVVt55E0Xy53W/4HDY9OfcTI5rA
         tH5/ZczGDyhdeV79nplNiABehFnRh/QsI5kyIMtuslxZoiXi+cflLlePV/sP1AKp2FTb
         VHSQ==
X-Forwarded-Encrypted: i=1; AL+hErG6bbbysNiQBHPJzvQVytL44LLxruDWc/gO9ZeemU0gtlJKNX2IkED8jXr61b6iikl8Na0e1U+fR5v6bcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqdqkriem/48UVbYdurvJPO2omLZTOP64ctR60ZGIJ7kgsqFFP
	q28M4SFKtvhckvPC6LN1vvWQGfgbu4c9hCXWDGbxBEFZmoE6dqNUs3Cd5vRnN/qH6niWWv7cCLR
	BFH+2Qp0AfdyJkKGxUlQh0wgz/nF6q9RP9iQqztE=
X-Gm-Gg: AZFdTZfmhVJlX2UgLD/lL38YfLFRYFVMYExtKXKJocqg3DCyIPVSo+JPjXVYYoINN8N
	IYSkKfCfCB3jbJ5+GSZabcsdAUB+Sp+OtKtzGuzvKN5gjRNyAc7/PwRfndubWxYq6oEmPkZwbW3
	t3oktqfw01BUB5W2YQpSd98tR9LjKV8M/1FJUmBSc5BrcbsuQNzChga4Eu/ONRi1TFupJDyzQIP
	dxsQPoKyZxKlK9EErStqzxA/WsJ5AfrfkZ1lEjXMoVcOT9x83lHerYKYHL+9ZKZN9UsSlfUfb+5
	dBDRc25gLAr1bu06BPrRciTwWaxTPg9W/s3arEBQGBHGfTo5Qmq8ivpdRD3I0CDUV177L7ebnvK
	dxQsiY5o7lPg8g7Or0WVOzgigTeQKMf1JCphRIDH4cr7zGM/MXkFpjdpPYWEBrNGMLbPY2y89jd
	3qEKDR4vK9isnHqd8Od+Ih9nrI6FJafHnb1EPrMMXW2A==
X-Received: by 2002:a17:907:3e84:b0:c52:5d38:c205 with SMTP id
 a640c23a62f3a-c59ea82c1b6mr1496886566b.35.1798656894734; Wed, 30 Dec 2026
 10:54:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com> <20261230175347.19935-1-me@ciderboi.xyz>
In-Reply-To: <20261230175347.19935-1-me@ciderboi.xyz>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Wed, 30 Dec 2026 23:54:41 +0500
X-Gm-Features: Aa3M54rLP0s2G8nze4tQ4B1ZI6wn22viVSegv546PNm0LIJas9SdsQcGbusIAiM
Message-ID: <CADqcGBkwy4taSQ7gvCucnWtDHoY2CTz+-XeJudNCHFD7JvRRJA@mail.gmail.com>
Subject: Re: [PATCH v10 0/7] platform/x86: hp-bioscfg: Handle plain ACPI
 strings in BIOS packages
To: me@ciderboi.xyz
Cc: jorge.lopez2@hp.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Is the zero-length CreateField workaround from v1 still needed for the
F.30 results? If so, say it in the changelog.

Please wait for review comments before sending the next version.

Muhammad
