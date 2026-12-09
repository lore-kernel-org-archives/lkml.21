Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832403;
	b=tn8V9GNPJc70VhiXLgHyoRlEQMHw9xFsxlE/j7VYAmRB/LR4cb22ijc4Irhw/2xMoCpe
	 V8VwgtsQloJDhLqrKjf8rOzGPVAC1+nPunphBi/t0eJfWMIDVASf6KIUTh+e23li/SW1H
	 xtFjSoo6Wx579nMGffl0+ROm1YcVIB1TLU9cSB61dILdT7H0nuaoqbHNO9WXiPtCDTRFh
	 c9QWCsqW5ipO6QyK3YTG98UreqQ2RoWZ5XEY0YWOAalvvJTkwAbaT9BUVnpd7PHt08fCy
	 GTt8MzTYmxIK0TOZidq+KYY+kBwMgnuk3J4LhtaSm6vsP92uo2ZOLS5f87ehOLW+9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=xeH5fvTGzpBLA+0epe2KTS7fRC4CntcJC8XW6aZOnIc=;
	b=0+R/N2IdTJL8JnPUgVcdSL//Ci9tYIvgO844SA2SE2kr39Fyw821lrMn/GFN34DY84mG
	 1BpgBi6SIoeNPLVDGZO3CrEaVgLavt6nUsBOWS2821uHFPWztCqKczqSTD0kTesrdfks8
	 98XSR3DzXCCkXHOySjnGLNcDI+Ar7OxIpydw6cYY8FFphUogP4np+aHx5ssuWphM/U4w9
	 McdHnPwm8cnwsAA6y8acbdxXnJCjzZxWiVB9B5p4u4qOgrR6N1x399dpPCQUAwq4mkcIw
	 S0ae2z0mKUPj9BtZe8YQUWkwRCQl6GrBXT0rUhQ7miRBULtx9ILTdEYFsrQFwN+3SYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0Xw3s5h;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE36606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE36606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0Xw3s5h
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so8071285e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832401; x=1797437201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xeH5fvTGzpBLA+0epe2KTS7fRC4CntcJC8XW6aZOnIc=;
        b=p0Xw3s5hnZdgNua9bT5ZV1FxuVraLHS9bMF1j4ofqqWeUxGHP8BtURltbDA1aouq5M
         4TOyqW42hA/hle8ra6+/fDnoggNLVV5K2YDVjDOEVUqs+L7f/NgeZDV5kuKaehWGYCnT
         FuQbK5Ox1Am0tZTPyc3lVRFWTOM7Fh3c403+EbelhQGgFZRoruZZ8xwUjsdZWDSptjqB
         WFZbkSdgAJXrZExKggjI2cjcdN2ew72smZqcCHde1L6auR49i+ywk964e6v+47UZnSBq
         UGh9wQqLKiqjaIgaT2An7tG9kMAsDK1r+uZscFfbW/6u8EQ+8su9k0sFvQ+/bpN6CMEJ
         U4fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832401; x=1797437201;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xeH5fvTGzpBLA+0epe2KTS7fRC4CntcJC8XW6aZOnIc=;
        b=VFQxtb8BnGJykLita952IxbQ7jqirACieMqj5uNsKFa2nGM9f1QA96Oc4YnPzK5OGj
         0kH3p1xzh4w92Eg8/HX8x3132ce9KY276zHxSozE0/MBrRY8zWcETiqBOWUZeMcNF+vt
         7BLYdzV9BIdszQE6xsu3MFeuLIu7tYyK79iRARHE1ooPZZFStF7Dij7QFvAD/XUmIRrn
         LNHEswn1HCDJ9E+N+256xyCEvEtU/wLVOcow5ynbLgsM/hjMYAOVahzWUPGxffj9lPpO
         tdb/n3oR6m2O1IQfw+FtlEIZ3hpSMMmmQ9XkkgZpxV3ZvdtNlb6Scauk0nFhIf7euE+o
         62hA==
X-Forwarded-Encrypted: i=1; AL+hErGqptv7AhBvEYLmS/GIo/1fQRvzRPQp6Eifdf40VbOcImDLsivlzbpdZdqrxWe653JbpQR8PrwYOtkbXfM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QipAxfgowGg4DwKTHm8RxgovD/qjpOFqHZklZGDczpiXSWx9M
	wP7Sv2zez0o9Ud0jHiih4Ob+w0gEBjoHrVdyyrjj1PVlPYUd+N2yR/UZ
X-Gm-Gg: AZFdTZcqdNi4xbYsVM0k5/j7mOS1NC9lU5vM8GnXksruVhcKcAOQCmWBxlr6uEHv+Nt
	INPfFehYLi8LUJQxVGfLJmBXYDLb0Kd1jFdvR5mmUQM9/bJkeGvggCvfytevGKAd6f8p7LerOo+
	zrOmreCmLhM6tPQfdlUwkpw5dspjUsXLJAK0MtVeq5GENQ1JG36gBruBQuGilObxSw95CIODP/o
	8nm/x4CmBjsq76kbTk7gnYFF/i/KTVobQExQoaVChEE8M+atuspfnTpFVtTYWZIqhiDrfWiyDLU
	oQe/d55mG0y5FFVSK1APb0FRCbZ3+zlkFj5c4bIZaTcLoS+uBwLa7cmPWBvH8gVgmM7fR0y0Xv4
	8hWW6qrK+dCxX6RkdHacbTdADNeLwqONmRXabt2iFI75Zq6pgXtydQWpgG5746lu+Xg/fz/uZX1
	Y6N7fMyzF7HKgCrlvBNmE9Im8UyJJ7d5Ph/IMSkiUKtViUf7pO7v+jMHSD9tgTB+R8CzhxmwSY7
	bJ4B14oKyScdSHs8hgVEPThtHdSmtO+qo/KPdWg0npsglAjXd3Ds+bbZ3INpBBYVxK4RVoEorqc
	e+53zOkO3+MDScoRtg3M8Ux5/3SBmsc=
X-Received: by 2002:a05:600c:3e12:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bc0ed65ec2mr59705875e9.31.1796832400875;
        Wed, 09 Dec 2026 08:06:40 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5af2sm5655166f8f.18.2026.12.09.08.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:06:40 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Robert Mader <robert.mader@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
	Pekka Paalanen <pekka.paalanen@collabora.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Melissa Wen <mwen@igalia.com>,
	Sebastian Wick <sebastian.wick@redhat.com>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Leandro Ribeiro <leandro.ribeiro@collabora.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] drm/vkms: Fix inverse lut naming scheme in script
Date: Wed,  9 Dec 2026 17:06:31 +0100
Message-ID: <axl8ccuBS-tHymkQ@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204145427.221618-2-robert.mader@collabora.com>
References: <20261204145427.221618-1-robert.mader@collabora.com> <20261204145427.221618-2-robert.mader@collabora.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 03:53:40PM +0100, Robert Mader wrote:
> We went with in srgb_inv instead of inv_srgb in commit 3c7c3c12dfc7
> ("drm/vkms: replace uniform sRGB LUT and its inverse with optimal ones")
> thus adopt the script to reflect that.
> 
> Fixes: e64f6256cd12 ("drm/vkms: add script to create optimized LUTs for color curves")
> Signed-off-by: Robert Mader <robert.mader@collabora.com>
> ---
>  .../gpu/drm/vkms/scripts/color-curve-lut.py   | 22 +++++++++----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/scripts/color-curve-lut.py b/drivers/gpu/drm/vkms/scripts/color-curve-lut.py
> index c8f13643bdb7..6a1fa804d16f 100644
> --- a/drivers/gpu/drm/vkms/scripts/color-curve-lut.py
> +++ b/drivers/gpu/drm/vkms/scripts/color-curve-lut.py
> @@ -371,7 +371,7 @@ class Functions:
>          return pow(x, 2.2)
>  
>      @staticmethod
> -    def inv_pow22(x):
> +    def pow22_inv(x):
>          return pow(x, 1.0 / 2.2)
>  
>      @staticmethod
> @@ -381,7 +381,7 @@ class Functions:
>          return pow(((x + 0.055) / 1.055), 2.4)
>  
>      @staticmethod
> -    def inv_srgb(x):
> +    def srgb_inv(x):
>          if x <= 0.0031308:
>              return 12.92 * x
>          return 1.055 * pow(x, (1.0 / 2.4)) - 0.055
> @@ -397,7 +397,7 @@ class Functions:
>          return pow(max(aux - c1, 0.0) / (c2 - c3 * aux), m1_inv)
>  
>      @staticmethod
> -    def inv_pq(x):
> +    def pq_inv(x):
>          m1 = 0.1593017578125
>          m2 = 78.84375
>          c1 = 0.8359375
> @@ -414,7 +414,7 @@ class Functions:
>          return a * (pow(x, 0.45)) - (a - 1.0)
>  
>      @staticmethod
> -    def inv_bt2020_oetf(x):
> +    def bt2020_oetf_inv(x):
>          a = 1.0993
>          if x < 0.081:
>              return x / 4.5
> @@ -472,7 +472,7 @@ def print_help_and_quit(function_table):
>      print("Possible function names are:")
>      for func in function_table.keys():
>          print(f"  {func}")
> -        print(f"  inv_{func}")
> +        print(f"  {func}_inv")
>      sys.exit(1)
>  
>  
> @@ -491,8 +491,8 @@ def parse_cli_params(args, function_table):
>          plot = True
>  
>      func_str = args[1]
> -    use_inverse = func_str.startswith("inv_")
> -    base_func_str = func_str[4:] if use_inverse else func_str
> +    use_inverse = func_str.endswith("_inv")
> +    base_func_str = func_str[:-4] if use_inverse else func_str
>  
>      func_pair = function_table.get(base_func_str)
>      if func_pair is None:
> @@ -517,10 +517,10 @@ def parse_cli_params(args, function_table):
>  
>  def main(args):
>      function_table = {
> -        "srgb": (Functions.srgb, Functions.inv_srgb),
> -        "pow22": (Functions.pow22, Functions.inv_pow22),
> -        "pq": (Functions.pq, Functions.inv_pq),
> -        "bt2020_oetf": (Functions.bt2020_oetf, Functions.inv_bt2020_oetf),
> +        "srgb": (Functions.srgb, Functions.srgb_inv),
> +        "pow22": (Functions.pow22, Functions.pow22_inv),
> +        "pq": (Functions.pq, Functions.pq_inv),
> +        "bt2020_oetf": (Functions.bt2020_oetf, Functions.bt2020_oetf_inv),
>      }
>  
>      func_str, func_pair, lut_size, plot = parse_cli_params(args, function_table)
> -- 
> 2.56.1
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
