Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125749;
	b=a+TyVYpdth2/qYW0+VwvEMpLqMQhWav3lZIy6hsuMkNeu16WyEG8UHulQZnHjbpTdveW
	 c3pqjKg8sWUqi9h+7CCV1O9l1ZK/8ui1YoCD2mgJTksFqUaxVHFoRTZ31G3alAL1iNnoM
	 01BJO1Bgt9uSxgsJ6SmKGspvEaIV0DsmtXugeZ2aMWqt32WAsX4fxD7zvGUYYH8BpR5+Y
	 lxVfyvrFcpUa8yqsUHb+6TgPVYTuFdrrmQpG+6hOO0U22hCG97lXF40Q2QEE/IpCRJifB
	 tSwR6y0A29gc83821rQCuBbkcu9nNzP5KEcNi8EE0xdoeCPcVs7NUmH1FVUbwZ/eD+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=40Qh8LEJctfgxQL/1EeDRj+X8cDMnzRhO94LLzJnp58=;
	b=MpZArhdfQpAqfJSFwzms0CMWe29L3Ue4G886a7Vir4hPY480NUYgBu8L11DKNE5nD7wt
	 DrQs3rjEL5UKW4IPabCbiG1BKZSvIO1xZNxnLRiZRPzrLHUVXn1bgXrsETvGcfB36nE3C
	 Ko/nwh84FpSqJ0nDCsmd8c7X2TGEEvKF65cR107ZM42eqaQ7vrzgxNCDEKemkmcoWe85c
	 lCR0CoVqKPv9B6mUYfRwEgU8Dz9w7BFHhecYuDOdLDULITdvq9KjBB9h3JRAYsakAgv9S
	 OD4uCohIdPhvNqMd27R82LEQbA7z53SN404Hrv9cnKui+FBHJxHJjJNGYIuAREPkzpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ks5eScxU;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E41606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ks5eScxU
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cbf700ddccso1779496b6e.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797125748; x=1797730548; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=40Qh8LEJctfgxQL/1EeDRj+X8cDMnzRhO94LLzJnp58=;
        b=ks5eScxUlpulZezsAMM3DolryENOuGk6DpmAbjKpp3cMiGNjSWP9XSa+S5CHisyqFS
         L0zZZTbsCslyejTApXYgGR1IWPqczSPhhFqIVhCgkgSu9YIfmMkCyQvE0kec20PPqcNj
         ny9L2/qzajf1kcArKgS6DbQrFwY7lVPwFrlYPPCkt35XqPAeY9gWBjY9sNylejRs3q/P
         I0DtqNU0sUpuAHBCO9zCYesgRuJtO7AFAi/myXYmdgULVJn07gcoqi6vPHVDvx1n45Ec
         HixclMl63QMTd8PcSn8S3b2WQalVTpm724f8Cp0hFz9t/Zpbu0w1SypeFc9gxelERv+8
         2eOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125748; x=1797730548;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40Qh8LEJctfgxQL/1EeDRj+X8cDMnzRhO94LLzJnp58=;
        b=qohF4+HlJmzNBOL6LxfIJ6jgIYWNdySMP9V9u0V/Rowd6yViVhy988sQ5jJtV3JMCJ
         XqUp3kZdXG5GyHd8N4b40rjVS/knU9zwWB5yvGcIFxxcisv/xq+dZJbfdb7ObGgXHym1
         NJu+17suysL1F4oMFEDKpa4mdBCIpXbqQ8NqCF1rcZxqKpu5eP2aQyRf8B7JUPx9DjPG
         ZO78N5lc432g5V6AMZuaKNQCWjgFKsHqwtVc29wC6PO6FMPC1KUeSLDOQ+ct89B5v2kc
         HlkRw7DLQcHVgwYiEf5neKFuaqyui/q57mNY76apSEJIoPrT9g/KJxG/o426rdkV3yGH
         7BEg==
X-Forwarded-Encrypted: i=1; AL+hErFE5/RwbOI5rUhUHebgO3KE4b6UgU+KTsSGRXOzdQvXnHBIUp5pjeFviuwoEycPiaSwzOlgv3whVoVSpUg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7srHeBHh2xk/mc3Y+fgjR1aO16sRIYEK0B9H28u9At2XjjqGN
	/0/RuU8QQkzJSirb5P2Q+yLdO+QjPzVDs2vtyG/8grd4ULMK3EAHdHw5oTMGrMiy6tErj19WPIx
	mHZk4rDISarAo6HDTpKX5fN8jIpbgtQ==
X-Received: from jabms3-n1.prod.google.com ([2002:a05:6638:e043:10b0:624:3ec6:d2f2])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3203:b0:572:61c7:bee2 with SMTP id 5614622812f47-57fed871c87mr3043435b6e.1.1797125748156;
 Sat, 12 Dec 2026 17:35:48 -0800 (PST)
Date: Sun, 13 Dec 2026 01:35:44 +0000
In-Reply-To: <axmHJo52PkPPLXV8@lizhi-Precision-Tower-5810>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com>
 <20261208002704.2542659-2-samagazaryan@google.com> <axmHJo52PkPPLXV8@lizhi-Precision-Tower-5810>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261213013545.3361716-1-samagazaryan@google.com>
Subject: Re: [PATCH v6 1/4] i3c: use actual_len for read transfers
From: Sam Agazaryan <samagazaryan@google.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Sam Agazaryan <samagazaryan@google.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Frank Li <Frank.Li@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares <vitor.soares@toradex.com>, 
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>, 
	Bart Van Assche <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jorge Marques <jorge.marques@analog.com>, 
	"=?UTF-8?q?Przemys=C5=82aw=20Gaj?=" <pgaj@cadence.com>, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, netdev@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 04:51:50PM +0000, Frank Li wrote:
> On Tue, Dec 08, 2026 at 12:27:01AM +0000, Sam Agazaryan wrote:
> > - * @actual_len: actual length in bytes are transferred by the controller
> > + * @actual_len: number of bytes received on a read, valid only if the
> > + *		transfer succeeded. Set by the controller driver and clamped
> > + *		to @len by the core; 0 for a write
>
> 0 for write is not what expected, suppose it should be the same as len for
> SDR. after support HDR, some target may reject some data, which may less
> than len.

Makes sense. In v7 the core will set actual_len to len for a write
before calling the controller driver, so a write that succeeds
reports len unless the driver lowers it because the target accepted
less. Reads still start at 0 and are set by the driver, and the core
still clamps actual_len to len and zeroes it on error.

svc writes 0 back to actual_len for writes today, so v7 will make it
copy actual_len back only for reads.

I'd also like I3C_IOC_XFER to return actual_len for writes, not just
reads, so userspace sees a short HDR write once a controller can
report one. Does that all match what you had in mind?

Thanks,
Sam
