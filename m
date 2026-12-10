Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897421;
	b=bvo0GFdQlTDxipBYUX3xV6YTWSEjG6wn5wF1dqcz3sELosJjEkEsgM1Gy64CF2g4pWd6
	 75/08+xd1lXcrewd+4hhU2ow0LbLLSfLiYQ1IRTCRbQdCP9gNX6egZoRGVTW0kaKZ7OA0
	 63SHJAUvstcJA64K+7PqDNP3Ca0Cz0RTVSvWKIHxuQBswnADKYs6LX/vtRvRZrRjtXHOB
	 RIL+A9RA2yw6KsUQsMZRXJAVubFHXX3Y/P4E+nhtr93j11ixYo75GeJRSG35FIyI4inow
	 yZe5kvnQVh43hbQpm7gyTY+JGlQzl6llyLF4/3r57VxcJuXvN+zh0/Yu+rNhtzmEBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
	b=uoxFslGKxIHN/z+rBn3xZNV3xB27zoVVGJURotSi4fCAquhprmE40W233uKJa6j7Vaxr
	 +zdimBhTWMze6AODhaCQ+rYpZlvfWaPXvvFN9FSj2Ho3XjKz4ilWO5a6SK1RgSIZ6JKCV
	 uIUvU/A7Ti/aEDsA3jNCYlmml4ms4DVtlxTEDenH9ZDVALw2AJv+0AWK/XYgqQSXf3ZVK
	 TLPvqLdgiCeVXlmln22eYRuqJa7CDRT6yYLOW6GXOFWXaQJwJ5504SMy3eTZcMFEQ521C
	 hI+6W4q9S3eOzeeBpyVbeKocx2AMU/EOi9uESxuynaiJ9py12yStONjaYj76QSoJ7eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IsHy7T84;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456E2606A693
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456E2606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IsHy7T84
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so453233f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796897419; x=1797502219; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
        b=IsHy7T840YursS1dSUFh3PeLw6rGBNFrYUbJWFSHzhIgwn/1ARA3KHV+W0OjMSlRQ8
         dk4p04/fAGfQW8nSoZJWHQ8gM8BVx2S51Hjjd/u6P1rfzH03v9LwaUcHL1tLPPXJP6lr
         i50eosHD83UPkTu/REBNGarvohXVZTkfGrDJgItcmsx6fu/0ow9zTiGC2mHR6erXPyDa
         zeuAct89jMVdd72eqrwe9phg1tKAC/sDbMDO066TBckzVltKKeXlZEix2xGwiAfIYnyZ
         NYGdsi2C4nfmwbrjZRw3RVlEcdJyCMq/TfFRGlIwOEcU6d02WsNqrFIUlYSHgZcSLYVI
         7GbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897419; x=1797502219;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
        b=ZSGGS/AMKtEoOBMTI5X4+Ruc4d2KRqciw9VV0gGqW2lDKe5pCZGu9hA0zvoub54ZIH
         ZjUWKFFVqKq9sh/PwCbYszsb8PfVaxEdAeHK80cR26bnKGNOeMbmfxMVtceweOSMS/ZR
         aSgqOC5dcZXPnSkRTNSauCsKlGBIHKOMABd7osKSDTX5gQDyGvo3dHlfdyg5XaIrnfLW
         CUEPTRkJXfL3oCgK9/Crt/tL5KPsZ5d41jGHf0U4wvwQ+tnDtwlFHQ7PbJ+kKaHVGJAS
         xDm4J7zUfrEE3p3vSurmH7qLA6OiWoJDiJ2gBzKFKslXa0H0vX4x4cEV4bukbJCfy0Ot
         Sa6A==
X-Forwarded-Encrypted: i=1; AL+hErFZ+fhnIP5aJSjtKY7x+nJDd6UWeAtYlG4+zUC9fM/6ogSXlw39PjNKHHYRa2Quly4blvUdpdrcwo15Uqw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+r2sEbECeSwGBLh6/kqJwMF6Ebpty2QU6oI9Lt/MwWlCTR8+vO
	gIdQ7JLjmuQKFhQCNQ4yxMEERW6gPTiT/IVVhAr4zmDuithuynmbXRxusFoeZsfx7N8=
X-Gm-Gg: AZFdTZf+ypCM7jBQF5aEeb/SCEpNEDgnMzx6DioVequjqw0pHXqU+hPMf3oN/Az6El3
	I3LhQXIZ0fBYfamWLgFHiwZ51B9nSBGl08A6ExccbmVTaOrztQeW2FScwiO89HBxp0iRS+5iDEW
	SDqO91Gc+b5l9goeAxeDtYUxYrzl5l1QEYdTzTtP7m6n5ESDGHm0jV119w6veyYRFbLqoG44l2P
	DGJztFJrgffWpc6DjR5YCvglYqOXXdrlrhhBiUXhMgtEKo4QSuwDgApL97RRvSJAJUojlEp+EMS
	Tu2waSdoYRfM+KOtHqDL2tOswPnKPnzH4Vv2g+mJ09/7uuqsG3WmrNV++TwarMW/uhBNAKR/v1E
	c7RUV9JMc3kHzAvgwEuJeJM+Okrt+qi8l6anCropd9SnOIHbk7V6UFZul+CnB7pYXNFCbLHQioJ
	MFsKA/4KHBNi1V15wVdLXHUeBx8FB+Pfwxk5EYAnFgmEtdEcyH70Ae+cIRCDfrCUu1jkUqYoxMI
	pc51zsaoQ3f3QcXSWntEkTgV2knNtrGSDlL8P3Ge0ho8lIHxDgDKU3hGM1a8QwU2iMx/wsu6oTP
	vIEy5dpXWwafI5BehXBE
X-Received: by 2002:a05:600c:6216:b0:4bc:237b:f2aa with SMTP id 5b1f17b1804b1-4bc237bf432mr7688825e9.11.1796897418665;
        Thu, 10 Dec 2026 02:10:18 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f463sm52997575e9.4.2026.12.10.02.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:10:18 -0800 (PST)
Date: Thu, 10 Dec 2026 11:10:16 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
Message-ID: <axp6iFnyFgADDT9J@pathway>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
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
In-Reply-To: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>

On Wed 2026-12-09 16:26:48, Chris Down wrote:
> Since commit c83a20662dd0 ("proc: Add nbcon support for
> /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> console, but the table in proc.rst was never updated. Let's do so.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Looks good to me:

Reviewed-by: Petr Mladek <pmladek@suse.com>

Best Regards,
Petr
