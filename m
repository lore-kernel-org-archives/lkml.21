Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239884;
	b=1IwKflbZJIbBQf+EV6FKq33Ryv7ON7aW5Koq/VRDaRYg1lpG5tI3rSNsslWuZm6v54gC
	 l/dCt4zPhAjYMFvRnOMZNqr6fXvcGCm5YMBQoGR+KE92LbU+b9vlbZXjWrreQiHA3mLr6
	 FxZcLlVSb2qaR1GHhPDiDXRfMoVxSlB5m+AZYU8QJRYcN9q32KTWdILRXeLQbfIGRsjtz
	 druBZQa8r51nm7mxFDhadqMbmxxMfNDCFlX4QLNJDABwAIton05ccNT1cmgFw8MJKpsNg
	 97u07GPtr3mKjnMjUA5xoik+szOqhuMUYXNrreMP4HZxglOVDh8XP07bCWnyjbsmX3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
	b=zSmDaeC9PtwW3aQPdxIh0La4kiJXsH7BBifnWg//Lu8fatI/6Clpo/HaYn1u+9DVHkAO
	 Logs16gVnvwc4IljEQOBzBaJpm2sMpXFBXJniPtBDh/BcJYQGEnkAlx8cZRdcZLyfCJlf
	 DlesgQujhBiCwTbDaz+fd8RE1WIT8C6P3gc1YsjXPHjSYATePkhLzyoxeB12KVY8JlbwU
	 455CNxvSuKRifQfHuOyQ/cyG+llGucMxjTUSc3OgO4m7IORHtgG/CoYdftdkhCAlwsoh9
	 QZ1gKF4Z7/OaBk/Z5v65+Pw5Fmh6dNsAmGL1sZEp+yYyUE5bVKiIhIVupAq0df0ve7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aYs4Ytfm;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D4E606B5AE
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53D4E606B5AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aYs4Ytfm
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2351719f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797239883; x=1797844683; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
        b=aYs4YtfmXVjJLkBgsB17sq8agnXmkOoXbYyJIu0OqvkJFayX3pthbmoUZdPudxgP1O
         VFYuzIbmub4KMgLghLKbstdJIDjVvQM4DLXH0OJX55ViXKQaQHUZA4Oufan5NoOoZcUu
         IZ1ujmryAMgwTOQHoTWvhJd2/LZoRqzWnCFnkwlthfcryZzWEYgf/GHzoXw+QFqdhDx5
         RX+R12XOqRPBiyKBGwiFkHsQrbYUX2cTrUoZIpMwFU1eUfTbdxP2OEQpY7q2VbUDa97r
         AgnP8DUTyM1Omm/G/Ka32Up0gA3RIcZTgKGCC8FAw2aAkcRvqFrPRA2mmE10Kov42aKN
         o6JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239883; x=1797844683;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
        b=kVoqj5jYVmTI6od4TMYyT/H2q+TW881ROx2VvyOWHz+ra0ukZ3BLeyN/2vHufnjert
         ahPVxQQpmoDDumNXBUW1GbKZHTwgrEUg3C4Bh2XgaXIZvf6kD0cE65+eriMWCy4QWURt
         wN895P4ayi5IRU/YCcf0MRwM17z4RTxujOr9II8Ro+Qh3kVG7B14b4ZT0GtCEq56hwU3
         ot8kgZIVw8W/Z7X6Qxr82ZTSlUn1Iai+nVx3I0PwTVn6B7jrGQVIHkAZ0iYrswqKp7C0
         7L+FIOlcCfpAwdSwd37lx2FEVWNnKiaN0+oBC6CWAaQUr6tt3wxCYp3djNRS5vWeOgEi
         SfrA==
X-Forwarded-Encrypted: i=1; AL+hErHd/R5dP+bh6zFEokk6VDQLqSbcK53PUonUIMTSMfuWx8wDAuIOBj4UxDgCIPMeT1O+mz1/uvBqZ5d6kok=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbhH7cFl9T8qNeqvXXW+IY8B7cHo1gQPAtb4+Nc/O8Avykghth
	4DtfbhoO/FWe8TeCQzmApXG0JJxGs/4JT1Ygb87fH19um3NTXFey1pOcdbgnDeCs8uI=
X-Gm-Gg: AZFdTZedJlbAF7aYCKhm/M8kyeRT2Tv8agiY1tDW/CCGbwYHm+XZMG88VoDqGij414f
	DfWONbIIHzYiEm0q+m9y7ToKWCVIS2VE3Ci+yV7zUJo6f6/IXpkujakElnVylvZIACK8EYkCORd
	0zfWZebLIHZB5EjR3VAfeC8N5drprlDZ/gBkg9VZTnuMLstExnYqk3tfv5IzJW2jqw3sLhNCrZ9
	JIdyJuSNXlOVIr61d2dJYCIUfcvx+lB01mTMQkV89Tj4fXpST3p0HacdSJRF4U9AWE2IQ/zULSp
	GC7Abu40FhYJ4kcQ9P31WJcBVkp5LlohsULeRI7YJjiL17A5jCxU5RerOJK7NK3ZFMLx+4qzLhU
	d0p5+OyIgNhdGnGlJ5SbQBvZYy95Xv16gUyQbJIM0YjB1wn1ZHKjMh4qwbwwGpnIyD+Dtzc1t3g
	s9x8gln2ld4jvIzLW7Yzmuay4MClKirkA98M/XDttkfkgoJPxYh7LGJR7mdj5GwMoKtV5a8HFF8
	JsuzbU7reLLG5slofTqMEbrFIVEd+aeJhM+rhAdHfg7r6aic2sqhxCtZfb8C5k3FzGqn1di4VKb
	U6KXSJ2iTkJfT6IyL5/b
X-Received: by 2002:a05:6000:299c:20b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4e55aca4cc5mr6672796f8f.49.1797239882529;
        Mon, 14 Dec 2026 01:18:02 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261738sm9121107f8f.52.2026.12.14.01.18.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:18:02 -0800 (PST)
Date: Mon, 14 Dec 2026 10:17:59 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 2/2] docs: filesystems: proc: Clarify the p flag in
 /proc/consoles
Message-ID: <ax-0R3_GTII-Jh9-@pathway>
References: <cover.1797013080.git.chris@chrisdown.name>
 <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>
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
In-Reply-To: <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>

On Fri 2026-12-11 13:34:17, Chris Down wrote:
> The current description doesn't say what CON_PRINTBUFFER does. The flag
> makes a console replay the existing printk backlog when it is
> registered, and register_console() clears it on the preferred console if
> a boot console was already registered, which is why p can be absent.
> Describe the behaviour instead.
> 
> Suggested-by: John Ogness <john.ogness@linutronix.de>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Petr Mladek <pmladek@suse.com>

Best Regards,
Petr
