Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743331;
	b=oRKbm1+OWHSSknnu/+5L68jU5H09eQPWlOzW0x1daBXmt7eMdIo/cMFeKRGHxLRlDLDm
	 UoipiZBjGuN+6I+hF6ISk3LI0RcOFrGjbN+P0rF4kpGcplq+qfnu3KnrCQD8j1efMtTrM
	 pQdfeimVGcSQXcGxI7yNEiPz1BRBT4nmTIwhpokwZHZfUVT+kWJbhvo1SLd7kONU24jro
	 1qrgqge3mctf5oLnOncjTqhC1fd+bvqG8+7vGLHT20R8WslldAo/MecwedqVmkcJ8pcyx
	 j3ARFRUajDXSrnT/z/TEmSehV0R73HFxlAhV4i7eYkxHaVTxIShPd40HjMKxgZU1b6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=;
	b=fb0c6RvHMgvkZhRYOtroHx8Zk0nrJWy1LF7+lEw8TpgaiQRhzHkGUz81x5aypAeHrNnc
	 rO0ZACzs+sHHikdjCWcPWQDeaGovy5jDfjbPLVfSx//EctslAjqbGgpQB9+LAMdJ9WMNK
	 tzbycekiz+4E6t7DP9PWI1aEcZAGBTpR7jcHfr5o3zlwQkkhEKJ3/GIODQ8jbfrj/C9oe
	 M7wpLkW0/XDM06rS4F/AJ9Prrot/OGnA5+3q2VSM/iHYCzA/WbqjVnn0VKzInIyKeM/u/
	 FXcd0VXo00pqLasQWl3emZZX7vt/Zi8yvLYX9tSVgL4blpwPwHts2qvk1urXTukFJdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvHoUcxq;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBE7606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FBE7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvHoUcxq
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso1885376e87.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743329; x=1798348129; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=;
        b=tvHoUcxqW8VQvIu8Na+lkM7+t403ocZzFnVPf1eIf+pBsiiUjfrr9apQcMnrw0E3IP
         ocW/BUiXMjYrOKznq7T+AyKbEELWRVryE+ZTLDdkx4f3fqgnu99yDwcRAlsEf4Fls53v
         6X0d99MqoPnQXHRBCSPDefN4Edx69xnHaof1sIr5kJBCcqJbHwaSKdUjWpn+WHPKuKDv
         CEegBDVR/M24W7uCCW18qjnN7WVH/UtRxW4yXMT+Hdlf/CF788pWomHK1DiyvjysMHx9
         OgBNw7TzanD8Jcc9daT0dEnXwjNysO8fx4Wj0zTdO3ndmP0anc9+FbSWddcP/uqXzADe
         8FbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743329; x=1798348129;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=;
        b=m/8X7HDuvYIzKiSHjvnadTbBaznyi+qzJBsMkpIlmXy3TCuUiSrbnFuLZvQzJgy2ln
         5vTXJ63ub+iPfHh9WZtl492VpSGIH/K+jPTMWqh+xcpSDdZTicsMtSpw/Ha8C3lKk87l
         +CfZ6d3aWUtNDEvRg+7aKP4SEXdqiw1LclOrS+uUaADQzOyuzCyyo/bytAnGO269kwTn
         ji/3wAVwBEIk+P2SHPLVKZrdPW319eVw4vfUCK5rM6aFlaqLSJerSIrQavp4IHK7dDfY
         yb8PL0yfX3c0U4gJpKHhXoezuhV7beeDySMldCsDInRvw/k732Pr15Zwb+u6sENWkkIM
         7j/A==
X-Forwarded-Encrypted: i=1; AL+hErHgqXdlAoHtse4CQRt7QOPiiqbn+v8c/0p9ssO+GYPvmKVYnIUlAcvVdyt2MGm4Afrh8tnTwHgeD5myR6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHAx++P26sDnoN/T2ENBcPfK6b0bdabbIRBGhCCdO+kbVn1/jv
	OlmciduxiROZMplNgXCVCCRyanif054oy4KzdQ+9Ny0ZzAQoj5WPs44R
X-Gm-Gg: AZFdTZd/Or8bKlJK29VbyEZPySMjjm3gWIGja1XYVx8xJyFLjCaX6LF0qNqFDQXskjb
	RuJSUYJmfr01Z68rXRV0lkMwnytz44BLo147ZyaofQlh9esnorMvHDhp01RPErLwqNJiM8AyVCO
	U9jo+4kfce8UXDtNdQpvTaqFW6a4Glmg222CPC+cZJE3lHKHGIK5ABMwXerm0UEz6fy6d4+wEdB
	8P29wM831YDCMz11C3UU1OrAo7wrck8ojdnxp8IyIUqQmAu38SR4ikX6OF7z//e3U8tURF5ePMu
	4SPeBP4VmJY7V6MH0jRvCUYlaMcgtU7tXuvcg/tDt2FnKPx9XsrSJGDt8tQGG7tWMtWb/Nn846L
	aHi5t0c57vCkzyIIvzEnIebLSqZY1/oN7e7oAQQ9KYfhAx29Z7p5QrFiua41XjkhOXgyIcQXE7z
	TfCZ4+fdy9NcLte8kJtWeL7yQ2VsKG7rd/zO6T5oP1Gx1HdOhaijFdXxYSf5wrQZShQMapBdJqx
	tPtpOH/D3FrI0eiBt3HH6RDjGLeMN7sYKPrj3PfCDlsknDdeBzVMzpABvDwHnTgjCsikxOEbXxK
	MeXR4sae5GLvYuq6k9vUs++MS7SbVRErUSnKZ6EMKWBzfpY31aj4nqhLBvBbYETkuvwhFwXiAqW
	b
X-Received: by 2002:a05:6512:10c1:b0:5c5:7880:49f0 with SMTP id 2adb3069b0e04-5c580a53e9fmr527400e87.45.1797743329314;
        Sat, 19 Dec 2026 21:08:49 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5b69sm699575e87.34.2026.12.19.21.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:49 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v16 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
In-Reply-To: <179744727884.3136.18156986134418819983@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-1-0cf059deb94b@gmail.com>
 <179744727884.3136.18156986134418819983@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309438.12.18076991162549466005@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> Shouldn't the binding describe the hardware, rather than the subset one
> driver uses today?

Yes. There is no existing upstream DT to preserve here. I've removed
the three-interrupt fallback locally and checked that the schema
rejects the shortened lists. All 14 interrupt lines must be described
even though the driver only requests three.

The reset header comes from the CS7542 global-controls series. I'll
make the dependency explicit and check the example on the intended
base before resubmitting.

The three WoL interrupts alone don't establish that the board can
wake the system. I haven't verified a wake path on Almond+, so I've
left out wakeup-source. The board uses non-coherent DMA without an
IOMMU. I haven't identified additional clock or power-domain inputs
to describe.

Thanks,
Fil
