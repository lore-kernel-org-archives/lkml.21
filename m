Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305159;
	b=2GeaxBR+9tE6fr5cHiTnJarCLW5U222jh/5zcStMuKJrEH5UTfLF5U8MVfqqBjrcf57g
	 Lm29VKtkvb+OFeFUdYelHz7fbYbGTkHGTSt7LN3jOKQlRgxG6QXVbfE0DK5kU2XM9Ived
	 5t7nOqT8eaWWbtiXs/wL9ONIqk5tR37S+qmPeDeUJIZ0mVRAJCIsPoKGxiAIPGZZ3dQ/u
	 QylHeqso/KeJeeBoxHPe83xgGZTq6aSKJF4GXTJy0CZrcY9nk38j8SzpCl82amdFAznxr
	 OqM9TQ2AD9XxJPc2DeIyWzjZqHhyRXDZPlx4j94jKEvXbsQmAhBGVq2umd5KXyk7kiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9V17mo/p5kb8YNPHpCVh6yujH6PYd4bfQALYPfIvmW4=;
	b=NAiuZuWVAH6+Ea0hlyNpj+X3ghQKVfh7UsQhszwl7tAvjTdVuSlg+vR1dBzjLqzzXONz
	 nSwD7nQBK3SrBI7JXoNL/GrXZq8aDkAPOdaXBIrBIdnYIIXJIuePrRU5H2lWvFCW6hHwo
	 oJAjP126DtzPkMvq4vNbDGhnWkwIclCK2wLxhxGtdjDM3WN991byUksjavhprDOHYIvYK
	 NW47JJaGYQDPl+IygCZPQv2wFteItfyNG/Yb0r85a7klhsZB69vLbC/Nm21NKEehVzZD4
	 /pAR6qX3Mmg9A3LHo6F3uFN4glUcjgkxsf99qQWi90IF4P7NsY34cwJMH2u3/Rag9ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=pridJJnB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDD9606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDD9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=pridJJnB
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1aefd1bf74aso783673c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:39:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796305158; cv=none;
        d=google.com; s=arc-20260327;
        b=Vm8D7q13/iAGg4QkRKcR5gCcCYHwUrtDQhQ7mMaR766gRsotbzCr+2fudIkjBEvSft
         diho7ImUhidRQ4d/UtxhX/ymSH7yX8++2GzUpeZ7C9Cf0vVfhdy+U6+a9oPDPu2a3IPD
         c0+V/7+XTDEGqRKELl1yNXmhPe+n9DtMMoMlkx4Rd7aYP8CmYgOU1C/LUy19J+zZbLiA
         JvRLKRSCranCsTjxt91YxqnM5RmAT3RiolTSwE3yfEriiP/fjgx5a3bL9HbwiBCEJk3f
         Wf1+o2D1+GjYFP6WYFcwuoTZyEIaQ6pGcQeLqAgGjCOQnwuES/BbJT3YOCrwyWFoj4mm
         ZuTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9V17mo/p5kb8YNPHpCVh6yujH6PYd4bfQALYPfIvmW4=;
        fh=xOiAWQERQLBR8jkRFHL0xHOcrQw4zQlnW9UVzl1740Y=;
        b=c1DjJ3xLXGvr2dtt6jZ8csFMhEZMYUaqiIewQMbcYAPHStdCXvCKbgOIIn9QQq9CIp
         p/qTpbEps3NQQ3RvvlycF01oeLvLlpW7eGaV6ORfgEQTrIdSxz/6L5EDoFwcyV3BuCqm
         Q0m/IkklVMxAsUUBqvxNOXIuqOk60v6OgmXFOB3I4eaUmIIHUzTW02cS5/fms3VnNKOn
         cvNNn1ZxX5KYK8CfQxnBws+Hy3yhB7K6OZf9lJOQTanxguGE2DjIAgLBZ9Tl0XdhG8Pi
         sp5rNuvdkVzwqcED1SAQY0AwuYz6gaVYYhtIUjy9NU0ycjp17Qjdm/j0TQjvNhx+1+Y+
         c57w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796305158; x=1796909958; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9V17mo/p5kb8YNPHpCVh6yujH6PYd4bfQALYPfIvmW4=;
        b=pridJJnB7re0LL8o39GhF5IEdZoSc7hEmO1ULlpGI6bYt4gezegDTn289sr1IbTR9s
         gk7eXY4EUtYSfDePWrBIxsPY9eSwMxKl0wq1T+aqvfRxZBClxR2nueY61EJMLPJpO1cz
         CVQAlsUnghC1ZLubfL/LN8v0bw7J7XiF/Hddk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305158; x=1796909958;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9V17mo/p5kb8YNPHpCVh6yujH6PYd4bfQALYPfIvmW4=;
        b=mqHrkjM4D1ouXAI79V1cmw2tQrwHUoQmYWwJGQhfXMwepWsEtfJHNv34J4nOTw8FT0
         AFLmwXTEe7Yljsno7oit3IrNJAFkYdWsImmYeE/+dRY0uVOxZtSV6gxZWooBgSaCXKCb
         4AQw5QI87sgwpwmNbREZXDxv/+bT/ZNnbWYYj2zole+o1YFcVEO7QBQwXFLWCaskg/LK
         7BboHd47ZozPTa0FEny5ScGx6TH78zKYA+GaQslC49ZQc86Wa8S1g90LYDnYT5Z+WHrN
         ATmLV/Xy6DRqLuAmMnPz3Mc51DoexBx40SCQTpKHKNSuqokEDdHnoIqu0myX+2OZhLej
         omvw==
X-Forwarded-Encrypted: i=1; AL+hErHYKGYsUVq5eeQtohnbMEluMCzgT9VhLKjJsWiKwjYTDYwB4JFT1c2jUI/QFidOwwTXIl7jwLzo4nQN6Pc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p/2M9cdsbif2myDkYkKQuhz8AKHqrcl2MlpYPu9xyewkocDzv
	I3OVt0eOtMh4CtZSrB0x+aIzCXj+wlrz1tP5L+fo5IKUBcLkQpwqtmCHYKDhXgLbbed/rcXmOnY
	7WSvA+MOMLJrgOqvLrBbgW51fAAl33UJBpwPC8/HEgw==
X-Gm-Gg: AZFdTZfZVkL2k0FmOc2yFubHavhDJtUv7QlcVmOA0IlMJS6c+X5GGKHBjMpT10esCIC
	dJK9V2BXwMRUOigNtAspUozNwtXbJRmxHPzBx/Oxzv4588T1KHGlgiQWU9XuQvsIKukO3yOK7Y+
	6jXtmZCK42zPr7LDrhtcC/NZRwiA0Eij+AEPZUVfjfvQa5G6ZzGuqVJEQ8peHoG/StIjMXUJK6s
	YjShbI7ytcgv5Qr+U4WztXWAs4fYeKJdv5mDgyqKf8cLTAZdaDrUgK6I7DxmtuglOzgUC4qrXr6
	VaNcqBwlnQHrjYfWIPSu28XtD0AZY3JXBaGczW2acXv0gNgR9Hj+oZiU30w39/IPfKia6RRH2p4
	KUI/DeA0PKOWWcqqoKGHXSSkLwES8Pujga8UnLQM=
X-Received: by 2002:a05:701b:4509:10b0:1b5:1a15:5d18 with SMTP id
 a92af1059eb24-1b5ceda6ecfmr1650388c88.14.1796305158034; Thu, 03 Dec 2026
 05:39:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105132752.1226267-1-linux-dev@morknet.de>
 <CAFr9PXnkjAYc7OWc4TVcKZeJA93Jj+pPAz=5u8rVRLTqCq8vvg@mail.gmail.com> <1a81fe11-524b-43c1-b1cd-e8667f76d593@morknet.de>
In-Reply-To: <1a81fe11-524b-43c1-b1cd-e8667f76d593@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 3 Dec 2026 22:39:05 +0900
X-Gm-Features: Aa3M54ohfUdsmNwiauWo2XqCa80f8xrB_a15EL-7F3yUmYVwtxbKUWqmX2J0HM8
Message-ID: <CAFr9PXnUSH0xxNEGDwQOTk=YJKkH_2zDVsxz2He+rSR3Ey0-Lg@mail.gmail.com>
Subject: Re: [PATCH] m68k: amiga: lower min_low_pfn to make RAM DMA-able
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thorsten Blum <blum@kernel.org>, 
	Denis Ahrens <denis@h3q.com>
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Thu, 3 Dec 2026 at 21:58, Steffen A. Mork <linux-dev@morknet.de> wrote:
> > Can you check if the following works for you?:
> This simply works. :-)

Awesome. Once I've checked the machines I have all still boot I'll
send a cleaned up version.

Since you have an Amiga and an 060 do you mind me CC'ing on Amiga/060
patches in the future?

Cheers,

Daniel
