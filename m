Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798656822;
	b=F8H98porcUN0Ouz6e1B+JK3ohVhcxbe4rEzZ7XBSxr03PB3BLd1FKpqku5eqW2Eiqi7Z
	 RQVOzCTRWkz9pXLcJz5PJdjp3B4BT0pOz/qJSZlghByTFOkNLzEnNmat3Dp1L1ZvV0SL2
	 haynE0Ks8/LFMWAWLQIA/t8epWxQdYKXtWc3Ud3rmVyZSttNeH1jdoTeQUS00/KM0Lari
	 IvlSX6IS6xf/Zo8AaFEHvMwvKeDn7Iyh/SD4xhIYJpO2e1yuCR868YLTpOZpz3aH923AT
	 uoAjCEjyEDjizKx722q38ztPV1ACvfhnmZ9O4EVUBNM6hwSyPFen67N8ruZWFHp6+qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=raDrueInZwZbJQtCsGjYvwElYUYJnA6EMR+iS8APnlc=;
	b=TEIwyZsPnCnVdv1Cnua+kr6I4cI+XPAJIdOJVi027AsmAOYGId2gYInITao9yNeza+T2
	 APFcdjF93+e+u9o85GsNxDdb59hzjEAL4HzZ46Hs9AUWi9c/opjpB3qlp06i4a4kEjl89
	 vMteoXOMjqFH6Zvw7hjf30hDP3PBdf6WlTGQDubojQqAQsyS1u/OdGPCnI1OowPGsvmFd
	 V8/okFhqqL2iR3DPtCCT9ihQrLWDr3SKrHLDOp6689IXM7YtLmcD9QHYL9dwSF5IwxPgi
	 oownzS7za2GyQz0AMGrrYNvtaNbxKNyqCSHkB8BIdNdLDC2oNr4BcXHUYpr6S0u2YyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mw5kO9ro;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8601606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8601606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mw5kO9ro
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c559930c761so953976266b.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:53:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798656820; cv=none;
        d=google.com; s=arc-20260327;
        b=ZdVnpcfntDgWmz53tMI6dQqggT1SOXEmcUNMJbNGlWS88lJxPlMQEQkZILFX4xHgCO
         +dYnNB1yMzSOwz3fJBUKWCn+2lH6Q815mwudL+o9ey6q+kw1G7X1+E1DzspYddtFMkiF
         RjXVkLDMatvOAcWM1NuhItMjLtxKlzSTgwjPzF6CnZPcLcq5yQopCAjm1ruf7EySKqCJ
         rNHYL/6+iy38yPC0wCEbo1MTokkscvod7MBRriKn0XCfTuQ/GpkwHQ0znV9qpTnjMTyI
         fRIvYy24ZL4Tn7MQzvXDPJPKF9VGfbn1S+FmUgN1mp8Aym4YQEO4Lz//7yH3BOeYBslc
         /f9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=raDrueInZwZbJQtCsGjYvwElYUYJnA6EMR+iS8APnlc=;
        fh=D/ki6OdusNrbLqr4NyPhiMI1WbvGVhzAOKnWPW0TIDM=;
        b=aOfldx0EZaAQCGjz0jpvkYONQ86S/JHtLtZH3T21e21/jUG/YhMsk3ShOXjoX5VWo8
         5n01dex26LqX7VWVkLRJPRPz9gDizPA241/LFNsdOdsbBRQOMLhF6XaUuemLksKn2zaQ
         ufvhrAptlipGvGC3NANfQBDKWJtNaSVOdE+X24e5KgLQ+qu1UyFMt7zAu5ty5p0e5mvG
         sbUH7ha42KJhg9FqNKCwIOnDC5Z416uV3/k+dzKLZ8gmKPe0qvtdDIdqZAIZxNYCji8u
         qJcEbqvrI7cWGSnr83S32B9Huvk7inWwuFxBApD9DZoFReX+Id8TnyJ1VwN/IMH3A6pC
         Vl/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656820; x=1799261620; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=raDrueInZwZbJQtCsGjYvwElYUYJnA6EMR+iS8APnlc=;
        b=Mw5kO9rocEJwdP11eSdlFYvxDDrP9wUnj3vGaJdT2Nlhh26/Qtg6HJyCfsdVK9c+Ur
         vwFNj8cXlYH0s5XooFCAxKp1yF0HWsT9nNoTTLdO0Phd93DLvZQEeDiPn8ttaDhKtEGa
         Bi9TqSsRSkxRlvYQZMXEB8YPWLIa0WUoTLRzjvKScud0Ray735WraWG0mN3Iz3HojE3o
         co0jKzD54Cu39muf+qTf7dc6F/ah1/ey5GJRCwC+7Oouy2DYkcW5fW1oxCKlksULYzd2
         c1UnfdAXCruVFY7UazWfBdJife11lZbPKutI8p2rZtiBHOIGoRUFdKI8IyJExzWoDyCM
         fgDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656820; x=1799261620;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=raDrueInZwZbJQtCsGjYvwElYUYJnA6EMR+iS8APnlc=;
        b=EnMDjNr9SplVQpjZ+V7uYzNvlSr9WaETmYoiTL0+Euz1pJY9AM71ATD6JJeyNdoruP
         day0stWLucWPycwlqGUxz17JH6sNWUEds32tIUTaww13d7l3GsAg5n9V7mo4EquazFpq
         NUfrGEV/ZEA04k7FJWkR6ovBnrBr3SY1HbgwVoheg9LVgTTz9JFKYpaLPx2mRzbccgCA
         Wuj3mDhTJLm6MC6pCsQtSQeDxUdbbP2hxIGUtcXGYWlj8HJmxSvdnJqNAWI2xmvFZTTU
         OhlVYRzFfFUTLOQ8q9+TjbWXGDyONmthOFQraEq9hIPjXqcRcJcE6zNzyJbi/Et9F/j2
         //6w==
X-Forwarded-Encrypted: i=1; AL+hErFF9/P0SSpCW9qpoEp1nxnSXnrN2bqdIrs1N/cH7VWweCFtxt0UAaXR/Ipu11+McoChQ8DTlRMYVAPgWVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbx71FGoxSwxn3G4oQ2b6s+5GFyURF+IWbOv3XNteFhQJTY4D1
	TIc/DRwN+31SR0jm9B0wWKrB9ThQUqDfsw77drS1pTsnM/THR++ProBUcPSj2VUxHlWpvmBw+kH
	HdPtmZjPwzEr0eVuCZwSg5jieJ+y+jvL7an1fTrNOAw==
X-Gm-Gg: AZFdTZe7fnhT/kA7hQkFVam4I7b97SSsJrL2Nj9fThg3gUFizAxgqJgPtvvW5h1b22n
	ECd/oIcQ2DimkX5XG7dC6pA27qMJXm4L9cQiRcNkuY7kVnNYdpdU8dggSDkG27U0d7KRM7OzTqa
	aA22+51glOG0+9SFEOMtkFVeAp6/hsnGovxHZiP9YDxUZor9Jeaed7YI9X6uPupunXArhwe0aS3
	/1CIFwF+28In15w4rNph87uDWpmFROu6mowykvUmzv7b521XigvofqGqjj3TbIOvtqeAUn9JysN
	byJl8Kh7O94GDzMb5Pfo412AfisGEid31T4sCIpyBmCBNNt9beCw/GbUdJ6jxpWR5mT2DjFO+XO
	DuUlrLudQ2Gub1og3GSulozQIzTenGIg4+/XNZcOwx7NkodIyO14xM1Tdh4NS2V0Xcwl2KCaLRy
	OLjCIHUvMdfousTR8n7aysLd9uh4yIGa8EnnNBV2iWTQ==
X-Received: by 2002:a17:907:1ca4:b0:c54:9fc0:dfdc with SMTP id
 a640c23a62f3a-c59ea7ffc98mr1801457566b.16.1798656820149; Wed, 30 Dec 2026
 10:53:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230175347.19935-1-me@ciderboi.xyz> <20261230175347.19935-8-me@ciderboi.xyz>
In-Reply-To: <20261230175347.19935-8-me@ciderboi.xyz>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Wed, 30 Dec 2026 23:53:28 +0500
X-Gm-Features: Aa3M54ogjpVLVbIg2ADietExdgZq7BBoAtbDKCQGtDp9Lzb1Pdryjup9yP17zgo
Message-ID: <CADqcGB=OKaAPNW+cpqNxaVdNr9VpH3QAuWbhxujcY9ogq50fgg@mail.gmail.com>
Subject: Re: [PATCH v10 7/7] platform/x86: hp-bioscfg: Propagate package
 attribute parsing errors
To: me@ciderboi.xyz
Cc: jorge.lopez2@hp.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This drops attributes that are registered today. Any -EIO/-EINVAL from
the parsers now removes the whole attribute, which goes against
b0e2af3ec94e and 40e10e6cc8f7.

Only fail on -ENOMEM, keep what was parsed otherwise.

The kobject cleanup should be its own patch.
