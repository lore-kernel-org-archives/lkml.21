Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663708;
	b=wTE3KKOtrfJ4MsXC9YHeitFR6cGZi1+Su/9Ierxx+y32z7OwRXQffiUvI9boogMfqonD
	 sZtEs8M4hjFVEc/2vQvThKemxCCNr/8CH6YluBeYA6NjXd0JGeMeFjNQYxUOvhzSYVjih
	 n/A+T+IHMLOOhdKspVa4kxS/ETe8d0zK2lXcBBV5xUACtMNLh9Dk4pJS0YwzFB/MPiIu+
	 GUtw4yO4HDAgImqDUkR937xDkByw5HlXE/U0X9agGrVLqpiWQP3SgkctuXNHJz8dX5BLt
	 LW8bwrKB3W5INJbLjagDngPcaGrgR08VRUYtwFJ0dNQqyVyAsZKZoCJ3nFhTwtkIiyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AO1Q/0Y+Eu9jc6lV/K6FIHM+I7z28dpgsT56olMZmhM=;
	b=zMEWdvtvh7sBnqW8ejnVFKrIpRR45+NpkEpj8LDs9M8uwvqCUSXaBJN5SY8bpcV5bzYn
	 X7I5StZQa/CTUsdXOxCHGhoRE2KHYnVqygH1Up7e9XrAzpiy34MgwAkYhzNfB1/T5ipMb
	 /utgaLVwKpQdn7ov41M0X8Or7nxBeB+viHybXsibipk1vXNX1CBvzGDekvtiCNwu5WlMO
	 BLR1IUPc6ab6iaoHA9czIMARlqTfQyevHUYhvgIvGv/nlowKyYHE/JvXX9sYVZKIv8zT5
	 uCxh5UbBd3GQGTvQb9gSFhWjD9Oje6p/6DK4sH94SZWUMNWH5vyJthxelW8fSY5J8Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=n7KiWdht;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4B9606A686
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A4B9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=n7KiWdht
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1457982a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663707; x=1798268507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AO1Q/0Y+Eu9jc6lV/K6FIHM+I7z28dpgsT56olMZmhM=;
        b=n7KiWdht1QeLnJNW2KEfHd3fffJ0H9egkwxzlfB9dFBvY5sty0Jlkajn7Hf7nM92Cq
         OdZUY+e6twqEVjRVMEcS3foZw6O8iRX6fj3rrvi8kP20ADY5FvvOUDjld3a8ALzw1q/A
         iKabHEloLhj6V9Pwfx3AiBzldXHVlWzo1l6PTd9FqUZATbsfcWNZx/AxooRFzFaEBLpD
         BCB4E/gu41lMa2iI2We+vKGlpbTjnnvUIqWjY5I837AlqVJ/M+2nkHA5+yG7dWehd0WW
         agH7waoyh3W6a5YVy00yb5CpNwjbet+c7LSBBiFt/V7hDc1J5nYnLPhgTeA2GutTtJKo
         ds3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663707; x=1798268507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AO1Q/0Y+Eu9jc6lV/K6FIHM+I7z28dpgsT56olMZmhM=;
        b=ANWkwZ2Yb4sKrrIQCPP0PklPjelC6QN2EV3t04epWeFs62k7m3bHjnxBke06xnaKoT
         Wc5osGSUD1VskbLxartp8GGFsu6nY0ZUv0vMuJZCXRSy2kfdaXnqdiJGF65tN5i08EOV
         kOCXnu6GWtj8dpanw4NVKsXHAfaLLwhh+RsI9M7MWBFQ36X0bMZpVbd8zctoq1BzO0A4
         Hn2O4E4V2B1X8vv+JSzsEmQKfcXade525ll6D9Y8SW1JojO+XOySy51vx3pI98gWfpba
         BjidptMaXEEi1s8RHdiLbPaXmfYbt2w09lSBytqi3AVRP0Tw4ibqPmVtGzRkOEV3oO/N
         iD6g==
X-Forwarded-Encrypted: i=1; AL+hErHn8HyakA4T47IpDgCVJlN5TfPFMQlZimvCvmu4MgjSMdO7J+X8bvHGOqxbNd9N9NZSt8gWWOR7LQtfkkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj5G+cwNYnkLL2ExWPOqkG4D1QSITAlDLHUSA/dcq1QVopq6q5
	VFHG2wqhZemlBRg/y7Yxux4XyopIO/Xon74BYlAxwl3dBSmeEuv8NObSPdbLtJzVc6I=
X-Gm-Gg: AZFdTZeH3Kux7QunG7FEVcXCCA9f+Qf6rzwKPUsdPu4VgCG5OYKFUOlRwX/akMH9LfO
	v1zCEBKEQ01q883MGtG1NcGzQMJfyHLAHIfII1PZakfi27cQzQpqqSgrgGDF+nRjOl2TtEwxZAE
	Z2O6vZhdpXYbM1i1hKYBCKsS2EqkHPil6KxIDfdl+jrQYHiwuMQcji4/qinn+i8gfs8OmdafJrv
	J4ysLGws0E/0vIQGESTO+86WVglx2GDN2wSiqZbdrLfReyV7pMxkdNy/XN1HUFTEiPXrRnHK0or
	rIvzGLwUcoCRFMm+04E7qAw9l1cVGQK4MiVelemDrd03qsIi6L0b3H10q7Hih7nakBe8oBRPpY3
	+RNbylRh0R/yPtM2AvDaZELkAsKcbbunkQsCp7TDtsD6ZIQzMjpA9qXd0X5nBxXSILWx9PQFOaZ
	IRiIzr2S8B0ZvQ4YYO+PkCCr25dGEH185I4fbtpJ4YYAZJ2XO9fdHW5HUfwlHV31oZWVxtxMCo6
	lQDuMWw41QlcDAMQrljHk+mGjRzSkeGaTqlffMkwBjwjVpDZf4vL/ol/M/F3u5qpYmdjGsfKKTV
	UkrJIbzkS8ZEdvkavcbcgLvy2cJ4vvo+QgY55XUJwWvf7q61dDMPF0TIAt4lK3I6/FpYUlFY/uo
	nPdw9O3OvvGheLze0wP8HR8j62O74c0CsG2zE
X-Received: by 2002:a05:6a20:7346:b0:3fb:2086:9060 with SMTP id adf61e73a8af0-42cb5eaa931mr1086970637.12.1797663707389;
        Fri, 18 Dec 2026 23:01:47 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm767512a12.11.2026.12.18.23.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:47 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 12/13] net: ftgmac100: Guard optional SCU reset and handle reset failure safely
Date: Sat, 19 Dec 2026 07:01:46 +0000
Message-ID: <20261219070146.2228524-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <c20629ea-e5f5-4b8e-add9-ada37a024065@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com> <20261218085656.3904602-13-william@wkennington.com> <c20629ea-e5f5-4b8e-add9-ada37a024065@lunn.ch>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 02:24:56PM +0100, Andrew Lunn wrote:
> > +	err = read_poll_timeout(reset_control_status, status, status <= 0,
> > +				10, 1000, false, priv->rst);
>
> This seems like a reset controller bug.
>
> /**
>  * reset_control_deassert - deasserts the reset line
>  * @rstc: reset controller
>  *
>  * After calling this function, the reset is guaranteed to be deasserted.
>
> It is pointless to poll if it is guaranteed to be deasserted.

Agreed. I dropped the read_poll_timeout(reset_control_status, ...) loop
from ftgmac100_pulse_scu_reset() in v2 and fixed the actual reset and
clock controller drivers instead so reset_control_deassert() and
clk_prepare_enable() honor that contract:
- Updated the companion clk-aspeed patch (v2) to perform a dummy read
  after every reset deassert and clock ungate in clk-aspeed.c,
  clk-ast2600.c (both reset_idx >= 0 and reset_idx < 0), and
  clk-ast2700.c.
- Added a companion patch for drivers/reset/reset-aspeed.c to perform
  a dummy readl(reg_offset) in aspeed_reset_deassert() for AST2700.

Thanks,
William
