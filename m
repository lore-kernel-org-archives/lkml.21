Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143500;
	b=e6Mi2PLqwiqVC59ONzXVka8GC/UP6fh7sLk26RHVuCyoMCuE5T0h2ABn4keft0/eMccg
	 maw1LHi1+2POkmA0wL7QYHwv2SxJ8paank8pSLDiAAl1Q4Gg9Fbv2snMDT6EiqVTQ297n
	 RJTotMZ5S/iAXZGRnQO5TtmgUV39C4o5guxPA0V9tRw5ikv2MOOPYZDyqgR8dJG7BFg1M
	 Y6K/UIHpfjv1mYzvqVEENKdjd5bCwoZE4Oh8NtI7A4GPqMR+qmY60HKGn0UwEwDJQg2sW
	 jNYiq9n4bspoPo3QSKbs0xlAgZq0fLwNhVfYqQ88i8EF6GxUnoKl9V4Bfcd0rYqJQMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=eU5r+hgcW1R0HA61Ds322Zh1JAfiw+LLDuHKPRdjcp0=;
	b=ZjcN+hbKXcVnGWtdKPdIrnwWtQDWlUbviclt49v4q8ykH0SQNVim/ZRaI58v3Yvbbh4v
	 iBqokaXSLeRgiHPFiimtNNqK+lP6bPLdo+Yi3hxHppIIJMPTqpeDHhXLk5W1xm4dK3yvP
	 beERaPu6xAfUV3l/4nMg2Ek+A0Y5DYQmghcQMyDJfdFsl+vRJHOn0jC5IRGkCvo9EDbNn
	 R3BHIHYgRieFBjnQJnZ6KhtLU/suhsfFyAXKPwzgZ+TNPAN+xk1a4c6X4sJOVnf4b1mbB
	 O4r+KMFqD/FiJyhKnBQ6zu8DEtAsfZYb6GpG0j7kJ15EiQqMkXMIhecgUIoIzrmBF3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKt8Ald7;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CFD606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKt8Ald7
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4882558c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143500; x=1797748300; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eU5r+hgcW1R0HA61Ds322Zh1JAfiw+LLDuHKPRdjcp0=;
        b=sKt8Ald74bDa9iqyHddk6yakWkuStFu/2O8STwlfWsA8T3gR6yYy71+XjVqZz0Q8qH
         6JOFvbgiun42wfzmyZbniDCtY5WXoQ7GW+nsdkHymcJRt9ai/pI8OWdA8e7ngsFsdpY4
         49m16wziRcC7le89Wox216TISwbx3oxf7QfRF+3WGOM1u9cVNy7XEOX9uHx4Rm9CkU3T
         VbNDevqZ/acqzwf/aym/amDcg4xC+muZbhtZ0fYKQRNA5YHgFIMpTZkSFICbjT0V+odP
         a04AOXN0RMlnkOYmnDuxm26VjPxPVyoUUvS4DFI51lTHQ9LdfGpMLp8LIba00QgjVW6o
         N8VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143500; x=1797748300;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eU5r+hgcW1R0HA61Ds322Zh1JAfiw+LLDuHKPRdjcp0=;
        b=W/WeBCmdZsL96Mc9v+zso/8tb12nQC3Bzv4Kt5GVf0nCDBKqjz2lKBXvCcyYHYd7I8
         +OYfdc3nFMyEWdE+3A7yGddXVSHVg6x2gqUIFBLDjDNpaCV3AG9CjwPMLGt/MTfkEHJL
         0Bf+f7hB3GkGioEMeHSIlDA86hShn4r1vGH97ESAL4aI8VgJ0A+DOzPSL3zzah7XX3yv
         fyp0uWPAPQtLQjl2G4jXtLEleQsLJMSKHpsLOuTLY8tnIRP6+ShorWP29+d/9zqOLfvn
         GbfDwtNblCTf9V/+14n9dIV7fTDvAkwtM636A1MYXlhDUg1pcdPSuEb0rGCGwGf2JonB
         7VqA==
X-Forwarded-Encrypted: i=1; AL+hErHJ6AWSh3GQLGT1eEZTlJLor3PvVhhlmzignAcsObg8Xh1K9kl4Cnlrb1/X7T4JuCqhjMWCpYK/X69MY3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOAJmdIqRzcTym6lroQ88dS4lYXdr6NjeMi9T6GT9+x9ZFvhqh
	1a9eI8MrmIW/SOKMOHQRQYPuV+h4jGdJknJGcfgMcxP+k9BUSUcJqU4zpeM3rw==
X-Gm-Gg: AZFdTZfksUQDhuDdi1pyOFZsjUtCS2CZn9vDlxSW29B9JthA0wAnV8TxTmznJtZHgqS
	wG35ppSh6PhuVNkMbmvb+7K6oGxiOHtFCJobdRLYyJCZrgCjEYb9AseW/JWjqBttZEZF1og2avj
	B4NnzA062lklfRW2CqimhxTQlIoQc+N4qAyWE1cCtJW03qANS0PVqsM8RG7zfy2G433IiL106hE
	LAFu6/HClR635zcN0FPXzva3objbwdBIU4m8koO8fV9ZQLFk4hUROMi4Y23hMlVdaCCUCHN024B
	gkmYE9F2uN3IYcBo8lN5irGLdv3/MJzetybFJz7ICBXVq2XerTxBqRiql+KtbjBlyTfn8pMpFke
	xAT50lwOMOU3FVc/+a6wuJu+yov7OJP9bLbq/k6JCZW+LlgYzucBvhcHmBU5ujhBV0DYvWwFlAt
	hVh5vSHzSSRmIv+hznPf3E5vmytcXqqrDu8xeisW4xezr7OpPwWYi4OhTu1Jxw22CyIaignufjb
	Y25eAzic9qL0Jc+Ufcex2Gida4H34iXJ5aqjjM2RN2D4vQ0xp/bGhDZz8A8AObJiIWXDNrrsZVd
	xInGs0ef5CeDYgCrWBP6zPOl1kk51ybACuS/yrRRqbKZfuR45DaY6gE2tc7dOH/fiuLApyc=
X-Received: by 2002:a05:7300:7c0d:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389f640099amr4667091eec.38.1797143499515;
        Sat, 12 Dec 2026 22:31:39 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm16742472eec.25.2026.12.12.22.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:31:38 -0800 (PST)
Date: Sat, 12 Dec 2026 22:31:36 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Antoni Marzec <amarzec@outlook.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] Input: xpad - add 8BitDo Ultimate 3-mode PID 201b
Message-ID: <ax47TgE-kw_FiH0K@google.com>
References: <MI0P293MB04383ABCF65F9CF75E8C98C0BF572@MI0P293MB0438.ITAP293.PROD.OUTLOOK.COM>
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
In-Reply-To: <MI0P293MB04383ABCF65F9CF75E8C98C0BF572@MI0P293MB0438.ITAP293.PROD.OUTLOOK.COM>

On Mon, Dec 07, 2026 at 04:02:29PM +0100, Antoni Marzec wrote:
> The 8BitDo Ultimate 3-mode Controller for Xbox presents USB ID
> 2dc8:201b during normal 2.4 GHz operation.
> 
> There is currently no device-specific entry for this PID, so xpad
> falls back to the "Generic X-Box pad" entry without MAP_SHARE_BUTTON.
> As a result, pressing the Share button produces no evdev event.
> 
> The receiver transiently enumerates as 2dc8:200f while the wireless
> connection is being established or has been lost. This PID already
> has a device-specific xpad entry with MAP_SHARE_BUTTON. Once the
> controller connects, the device re-enumerates as 2dc8:201b.
> 
> Add a device entry for 2dc8:201b with MAP_SHARE_BUTTON to expose the
> Share button during normal operation.
> 
> Signed-off-by: Antoni Marzec <amarzec@outlook.com>

Applied, thank you.

-- 
Dmitry
