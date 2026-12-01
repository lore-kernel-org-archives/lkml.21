Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114779;
	b=AZJ4bbOiUvBiU6uxRHym6Xcg+ivEH+rleTfR6LsfHlTv1vjr8V7/3s1HpeEpy/MHhsJS
	 cC4rlb3c36axEik/Fo1LUucFb/7g6IQdV9ijcVW3nrlVhybs7cNw7Ax+04Qm01YbVAXw8
	 5KjSpjlu2MPRH/rcfmRiVfusN0nwi+vHpqK3c1eIIVQUaMD4nwls8QHzT1YFYNSVJ12dz
	 Om1+aM2lYS+2qvXGPMWGADaEfJxyMPXVBCF6ZWAnXboR4V2uhEjheVbYU060S06tKQ8+/
	 Yfg5isIJM987meHenlH3LtSjhJgkuC2RaKi1+hgHaMDmXmQ7tScXKQ3WAye7pjT2fKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DjgihRMrvCq5hD7jwcBhQcFEN9dd/FITyHwcHIUIeeM=;
	b=0GliLr99A2utAGSd5oQUT554wd9cRFtRh9xA22z0Y2LHHXKZ9zipBjdQkUnWo2ShCG0W
	 mmR4eG/zB/oFa7B3Cpq5MZaA4YqnvK2e0lDsKJ9DqkNv+UEt7dxyEOnQ9a2yYxbLQcFO2
	 rIvgGPYEnpPrjct0G94uTcUZlAK+HyUOEoSvsGp41puCINgrIXv336rgeFo9moRZXWqFl
	 2tAnVJh7hqtINObOXRnPDLnHKu2MJi5AEUhuHMMq/8xG3GNMklFqMmZYgSdX7w4nEeAU0
	 JHN/G5eqMFfRehks8+8PIJjH5gXTI7nZFVIcGxre1S9HQLOWuE7KwchSBSMQy2MKf3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="LlTLg/Jd";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C387606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C387606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LlTLg/Jd
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so104413735e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796114778; x=1796719578; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DjgihRMrvCq5hD7jwcBhQcFEN9dd/FITyHwcHIUIeeM=;
        b=LlTLg/JdxeE20qGD9SUQ+pU58jCQSqn2hOzehIpHdf9tC/swLyRIQ1q3WQgGq6X22B
         VIMRaxP+rLklPGp+ZcplCw9oNpUY6Ke54vw7t5aBl65apCXGmsBPtfevTJ/ieBejBT0h
         uJsMGgkwgVMRgynucou0A7f8DFdkTO/CtecBQxDz7GsZn6q6cSDfTV/WTOjv1A6hsxp1
         Tqm50sYx1BKt3VOMWhR7s5GhSioKJ36Hgzw/4yd1NzVHKfum5jHzhBBKiWI41ne2QAHu
         4Gm+EBoVkm/lA5xyhBisQI35qIh6IMUg9u+YlH24xBQMykqYd2YIpd6sQlMCAWDlrewV
         Xg8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114778; x=1796719578;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DjgihRMrvCq5hD7jwcBhQcFEN9dd/FITyHwcHIUIeeM=;
        b=IaG/b21LAyZ1nKpd3GY3c/rkTmV+GnBhAOgQ01yQfLDVbJjxAydYVP91rMsFjtwzOo
         mSQ1rxZ2JrJjp/Xy406ECwoxTARTPn44Ma2py+jBcfFN7xVJJ20dObuqWCDwweY80vkJ
         yaVwUdd3bx0VsITKbQKi6m2klTjbU65EHPlb48V4yL+pb0Bi8HcXSMPa+/QDegXfXXgt
         AEi7iA6mvhtlAjGQIBcYtl9dZ/kBh+55Pfv3Osv/eMF9823FSqb3OgeWyhqCTfUeZn1f
         Twzue6PfRAVQTKrs2rG9/MvjhhDOv2C+oDm3GX5jpbCS5d9p3Iu+oii/xro6EnWjWtAU
         cDlg==
X-Forwarded-Encrypted: i=1; AL+hErFaCJcL6L785Chmxs/lCSjRDJgSWwo83NcH5o3EK6SxPNlSpC8k7sKhgbPRJqlIsbwgMIwBWxGf7CIuVh0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lMwxm1oJmnScTd5Dh7saCSz/QDzdQ7W8SFOrk8dbkj7FHOjGl
	46FBQFH1a8Fz15HBWLZgUjCrBMZpT6keoBCG5BKNJSRYMhnA1i3g9W25/jKb9Rm2ji0=
X-Gm-Gg: AZFdTZcds4WV6T/e9GBLtb6VMvpAiivvKYAFXvyxGLuGgA+tRgwbyo8ikOzFY0IzHgf
	2IyRQ+GFKrzSYRvbYKQuEeq4aVK41OmDdUhMa8ppOVZdbAnhD5+EnbDMB/37bojt244M8Oed9+F
	WxJIi/CLJAPTp1PPGrqYBH6S3MQb4EYcLvMerKNdcmrxX+DVa7B7RAZF3gsQFOfdkSHNheOMJxH
	L/VYCBtMe0F9q9aAmy+V8OnmXgVq/mACcG6P8z3L1YsX+F7zN/0X1ur1US4pH18B6kuaxt1+pZ/
	+/KQeyyN3hoUJ7KC9Wyaecnl8LHXM8fYM8AFfPwSHjM1of6ToH4pBRxpZw+98gIWnAwZg72OUKn
	qWcKrlryivgxH8HEcNyaON1TY7QI8XiTNHzBlPmqWsz3m825VfuKVjzTZirPRX6cvC0ygbyT5GP
	mjdYDPiQRiBlUYtWSivJ+DpfVLezKGtJpZrtfn3yph58BAavlq5NzbYErq0dkHT79GmaaDBk+a9
	Pnhwfrskwd+5iWnZWZHV0/+HnuHFhCUxM1uUa2Yts3s8RxDP9wvKsoQm5pFGsc/oxZf5FjZJSPH
	xML7NOjS/CCiBO7dDXrEZ1LjwLnMMw==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr672497225e9.26.1796114777637;
        Tue, 01 Dec 2026 00:46:17 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm311550445e9.0.2026.12.01.00.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:46:17 -0800 (PST)
Date: Tue, 1 Dec 2026 09:46:15 +0100
From: Petr Mladek <pmladek@suse.com>
To: Avi Weiss <thnkslprpt@gmail.com>
Cc: Chris Down <chris@chrisdown.name>,
	John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	printk@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] printk: Fix skipped entries after index iterator restart
Message-ID: <aw6JVxijVcjhchoZ@pathway.suse.cz>
References: <20261116085609.476250-2-thnkslprpt@gmail.com>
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
In-Reply-To: <20261116085609.476250-2-thnkslprpt@gmail.com>

On Mon 2026-11-16 10:56:10, Avi Weiss wrote:
> seq_read_iter() can advance the iterator before the next record
> fits in the read buffer. When iteration resumes, pi_start() calls
> pi_next() at the saved position and advances past the pending printk
> index entry. As a result, index reads can silently omit formats.
> 
> Return the entry corresponding to the saved position without
> advancing the iterator.
> 
> Fixes: 337015573718 ("printk: Userspace format indexing support")
> Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>

JFYI, the patch has been committed into printk/linux.git,
branch for-7.5-trivial.

Best Regards,
Petr
