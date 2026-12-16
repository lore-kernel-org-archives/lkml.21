Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428774;
	b=cHyvvrK6jAkSwV+GQcg5VLgpR5AeYuanZ89vzr8EdxasDblf+1Vd7jIkY8HciJwAvamA
	 iVspMo6up+O5BNsnqdvBg/pw/LCayfWokotx5qDsuiThx1OWUOPD4BznTycn5q4Rt3o1o
	 cMWF9iO50UH6S+k6P+P+z+qIElwS/rEXMk1C/F5zf1fjzl3m32rY2TrJIu7hoxUrar5Sr
	 DJradX8MRI8ypPpwNcGZq0PSDTwnQ39ELa75DT+6veRevGjieLUSDxFb8UV9jiWvoKq5u
	 DJXK8gQE+eQzutu6kwRwzVJhMGyJUZfrKED/JJgK+lN0UGDd61ckaaFE+3WGlyMjdZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lqsawrcCs1l9rUqU7qDI8D7vHVgrvLUcDMJbySAwZCU=;
	b=vdXV/e2/s9SKDLlqqxZV+7ZV7CDiuFjSo05mqRKiy89t3xTUtii8OGOkbKcTApP6HbZ8
	 t+QJCwEbUt+4h2vbog0rp+ciezK4pNQORJk11L7easBiaXOTOdHM9NOZ8hjdoCVoGbkHW
	 GYxjDQgZ8np0MDmPN8b8qlFN9qEQlm8hdpGU/4fL5V6G5Rvybp8sDZtAcYqQtQyqUci+0
	 CjuPYZ+DRpfXCCarNH9Tov6k1G8Qdt5dQu+UTxN6S+Vc+ldprGkmCTDhvjGw023utHlDk
	 I/083IdcuSFxaRLm9/1O1lp2R+q7cr+I79E7T1dbHfDa8qCl55K+3lhMTQ3di0sFmTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=at+Hxl9y;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E702D606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E702D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=at+Hxl9y
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so1315730f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797428772; x=1798033572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lqsawrcCs1l9rUqU7qDI8D7vHVgrvLUcDMJbySAwZCU=;
        b=at+Hxl9yNtA7qAcAAiwSCU8HQIVe3OKHaK55UGh55gmosCTgZ1wRDXg21ifjR7S9bA
         vXFajX+zcVF/qD7KIULOcV4IRdnogmo7rNdoh5gc1OIcxZ+fbk5VOOyuWgjqIZhLkR/c
         FZh1+xTWZbTgN972OwHeYooijvgbONo+uf421RCKhmZOo5pPUPfESiZzFMUA/4lKbwTn
         795BeGe1ThD5D7mGNkXjn/AwxjOMUC+CnvF7nKuiw7TBuTShuDNXLSQt04XRwVq0eCh1
         3PJW38bJb95gHmd7Tw2slRd8wn28VOWIsME95T+AMzIjonBHb04KyylCmAdlvn00lAPH
         SvOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428772; x=1798033572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqsawrcCs1l9rUqU7qDI8D7vHVgrvLUcDMJbySAwZCU=;
        b=JrDiVMKYlPvXDc4/afmsZJ/XwvPApYxEJ0KTgiAdBeIakfHcVVI1jRWqVbndfqcojR
         X8x7JGl/d/2oe6DBNy6Kgr3892t3mE8JDTW9zwOH9HpFxyFnd4eBpgZWbibe07f35ar9
         kRV89wtc9lFSdb4Zt3wmxSgyCjRk+llQr1YKjYJeASFykn31z99RAJE48U7glo2LYSCh
         M5/yGoqR2yRY+6PhcJgP5dS1053aUybnW/nyAI6I3719phy0sDi3reDU5Si23YOCR36w
         IO6jopEeuDjLvoI5kFWMLg1uu3Sh5BwoLWtRK6Rq5WA92vH1bRw9EKNuvnZfX2mIFrJT
         RJpg==
X-Forwarded-Encrypted: i=1; AL+hErHzNtKeUnIzrWSkp4pPF/HRNZiPLLnKKaR5SDQY2cngg/wNqhmwRKrme/eQ+QIT547JbegF0zVpgK6henA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdXxxbdVTAsT/0NrhfDjvsmOLn8Z37TV5AzkVIhHQWu/ChiKHG
	ZOrS9qg2yl/lRZ/CM8Piw4lDagrRxKXgzQuptGEExNq6WWgbqvixfAA2oVRvVoUqU88=
X-Gm-Gg: AZFdTZdKvQU6gZfq0GNSIm5k7n2bFcL2HBqK5wUgcN5mP/4GO1C4AfgSZHehhFeyB67
	nsOKUlCjgVzded0EypKVzIJ6zn6EtpHeJGrsugMRTl7JSOpGs3NaVNxVndTdl4ud4nNUYdteAIv
	FOybqoRWMxVxcqbGIe24nYfELh+UO9SsXv7S5VJU9tCzVt17rxZ5dN/pvgTO+xKB8bybnXSLz7C
	R593fdTZcfnUnjc/8PFmv9Nk589MUB5gllFTviBepz0wU8npwI5BoMhexH8m7FoAchvQMOBIgF8
	QmevGRt115O6Ke9+yaIzmbXiBS+Tcux/94N2SSYpE5MnBuNYLzAafXzx9fRoXdlBq0F/BWA8ufw
	zbk2ham1JVFXjK778LBflCb0TvqDeC/yQQUfAHyrdAtHcNiDg9bvM2BfcOTKb3lZKocbq7h/9lw
	BTXlbbC4FxFb4GpH6cVW1MDzqepvDG6GeBu7FqNZlVuuPT3RvAw88C4nAOSOdra0gxlb5LOZZbK
	H0h3q8miYq/Kc/ipboQKLXIz3wAxEtPHIu9tL0eHGoHF+9C0CQ8/5hiCdJhwY2HLyLyxQ3xnM6a
	sEtkZdxtbRNagKdGvapwcIL7qM8YM+Ki7cvZohm5Z3oGlC6ewSK6mT1mAiGBMnJY+Vj9D2I6gZN
	BTIQxn9Dkb/mkrzxVbnx5HYKvghMBpmwX6oOIP9IV4eHwjA+FB94gxLOWeog/kGu64rXKId3m8t
	M5mr7DxRpBvJyLBQVcywMR13eBd6BIcv8uEPk=
X-Received: by 2002:a05:6000:3101:b0:4eb:65e7:b4d7 with SMTP id ffacd0b85a97d-4eb65e7b683mr795565f8f.2.1797428771859;
        Wed, 16 Dec 2026 05:46:11 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm728631f8f.25.2026.12.16.05.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:46:11 -0800 (PST)
Date: Wed, 16 Dec 2026 13:46:09 +0000
From: Daniel Thompson <daniel@riscstar.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Xionggui Chen <evers_chen@163.com>, jason.wessel@windriver.com,
	danielt@kernel.org, jirislaby@kernel.org, dianders@chromium.org,
	kgdb-bugreport@lists.sourceforge.net, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	chenxionggui@lanxincomputing.com
Subject: Re: [BUG] kgdboc: Intermittent GDB connection failures with
 nokgdbroundup
Message-ID: <ayKWIW18A2bZ9zjz@aspen.lan>
References: <20261216120825.1396323-1-evers_chen@163.com>
 <2026121620-gallery-stoppage-0cf0@gregkh>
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
In-Reply-To: <2026121620-gallery-stoppage-0cf0@gregkh>

On Wed, Dec 16, 2026 at 01:49:12PM +0100, Greg KH wrote:
> On Wed, Dec 16, 2026 at 08:08:25PM +0800, Xionggui Chen wrote:
> > Hi KGDB and serial maintainers,
> >
> > I see intermittent GDB connection failures on unmodified Linux
> > 7.4-rc1 (6628e7d4c6b2) when ttyS0 is shared by the console and
> > kgdboc. With nokgdbroundup, the outcome appears to depend on which
> > CPU handles the UART interrupt relative to the CPU entering KGDB.
>
> Has this ever worked?  Sharing a tty is generally never a good idea, and
> usually never works.

Agreed.

In the roundup case then the console and kgdb can often coexist
(assuming the specific UART driver is designed to let them) because,
once all the CPUs are halted, then kgdb is the only component
interacting with the FIFOs until we resume execution.

Whenever that changes (and with nokgdbroundup it will) then you will
need a dedicated serial port for kgdb.


Daniel.
