Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455807;
	b=ANhv+SVYaEmpEDCxWfgF6h/NDpK6jkyuvBykmZJrCGjkYLX+tVMhtUSvGPVvml9+AMtP
	 VKSgMZNFAsAiOHqMCLSQ81mxdj0YMFvcbfqkxBwFzjkI78VN4MwY0rigkbvceF4iq4Hdt
	 WsMN4SSJNlAPec1U1/5tCgxzjDlVTkwkrJ7OBTnWj4fhZbbbFMVTEpc6BI75XBImPnBeM
	 SGXzpLmEN2P6CcuCQlQ3hVJJVkgQSd0E9ecwwaao9WYa0P6M2+B9CAbzimq41sNX1oBKx
	 SJ6ICmTEYmNjW9uZR5CgScEQvRMeo6ZbaDSw4iIyXijVHfiR+MMIJA5kv8q76McZaVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RV0O3dgiYEjjO2T8CVktoE/wlB0kdD0eXrZktOwjdY0=;
	b=OApUIK+M/PXaXQdCAL4z7OTWeitCB9jA2MREVLJkYvMEMl85KDd+AM3qKOBM2OBHfpr/
	 PGje9Rh03DDwEJ2i/+6UEKRR0FgYXUBFuNkGaud8rCcL1rMFXZzCKH+z12B7cefSRwEVC
	 1mU4IxBUIhm9YlqUp50A+hV20VJjDHKAvTF2rmP7OV1s1vPakxtKEA3tQjyALWtheO4b9
	 XG3QhwMyrqTzrdh46DcvcbFORWjFJHT+RAVEoXySP3zFEGnL33V4bY7qvAfBLmUM39Okg
	 qgiUNZeDZhQWJEI/Yzb/LOqO6ywkAX8y1XGpcxWMODjCfSJKen/q1rA4H1p8c/sw4hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rGp/WcaD";
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9311D606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9311D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGp/WcaD
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so14546a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455806; x=1798060606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RV0O3dgiYEjjO2T8CVktoE/wlB0kdD0eXrZktOwjdY0=;
        b=rGp/WcaDsAnjc41Xk1YNYul06E1ywq5coIIHyRpkxfwSkp5lFZeCiysEQavwuYfO0r
         HkcJmm7FNSZEwFpgxOnxsfVo25BqdZtSBp4vFRnnnKLanERwRyZojORY0CXhDZ6/GFDL
         Lwe94h6yHL08l1vUZdNG9W3lI4asTKEBVA++TpVVeUkJSWfwNTyOQFyPDbzfm3IZ7GYZ
         qqCPp2UERtwq+JqfkDsZM9Awd59iPQvhjpEp9L01Bbts5pmkhcIavVyF2rz1aaLngdh9
         Ih/ZqeKp0oUJw7XGkNavblEii81oQ6r1VK01pgMpE+Hr/kD9z9zSGD9eO4fp13TBgG/s
         lLjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455806; x=1798060606;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RV0O3dgiYEjjO2T8CVktoE/wlB0kdD0eXrZktOwjdY0=;
        b=nFj3zVuTnx7lRy9m37usKx26+btl9OeZ98maeDpcfyMDVitnGp5+NOMXmyqnbJThBk
         s2yaUA7+W3CRqjUsZA2JwRSOr5Qf1k7XHugNwYKlRtpVaWTW+bGOdjwEVrZF77UftrP3
         Dmxha6JrNbCh3GfSbD1htYCL7wuyfy6M6dR9e2BBtYg1RTpKOgPM0WGFM9bJ4t6C8tyB
         0b+JyJE2BA5EmiD/0QhQui8ZGiL7eHBNJxSCjzKoZQa/mRQYsBpEQC6gKgnWqcCcTUs5
         snmtynVKteGRvhpTcCSYr3aFZjEsbVtEg+YXh6u/PuPZ30IUryPM+haA8WLCAKMYH1zw
         u1uA==
X-Forwarded-Encrypted: i=1; AL+hErE+bfBU/4v2opzUSzOOsUjOLg7Ob5x29kK70//Ezx/0E2rDfHXAnGh2Df7uSPYLejQa8hCwrG0AWAcEFB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe7V0O9XbUKMjE5NGjxfnCnxaq+pPCM6hCtX4wpy2O2Rj8yp+e
	Yqguqgiwhc16iob3NyyvEtOkaf4zIL3h4zZb0bSdhvObuxoozf1aRvS7
X-Gm-Gg: AZFdTZeoqt1xlL7DY7KW8HTGoy3Mvgw7G7M8eSq8DbyNWPz2p5qK93ffXx3yuh+s3Oj
	Vyu7lhjXMmOF03c13l4FP+xi4Nns70OTSx1RqwBa/9oibg8zL/b2rco5vtqM+7oU2fy5ljOfCNX
	eM62YnozmBbzZK6ZSREhiXrhacsW9ZXXMEctpqZF3sqW9r1b/TwQz+OhyC1WEoYvMIUs0ImCOl/
	d8mwgSy7sTNrv1ZYw8pX5y4nXRHcqoGVmYsM64QI1Gs1Ee1kWBiLuDhHyv/xUK5Y6QH5HRVUPxY
	nGxmAKAvwR3WTKF1SjhM3Hqgor9JZgL0fLLWa610/UCub2SsB4kbcQD0RFYKKrR2ofg4tHvV7hA
	jyCSWTHyBZlwZ4iyeOk/eIpYdZidoe0UbEHEcG4v+K6r1dnG/BnFPQDBY2QbnzhPZezlWSPKmvA
	P92Q1vegWVPeczkReGeUVirh//KG1M2EmsFmVaXHQlobKRETiKSz3Ogk3IOE3JFvB2ww1Sk1Dnj
	cHdc0UVgVV/OOXTe7pS7Lsgv0X9eHic6FMwA8IZXp2cI80xi439g3ZRIBdlZizYdZiT/grLJPnp
	NceflFIOc1j0+PkcjDL6cYsz/2ifd3phTeUlt514YihlL1xT
X-Received: by 2002:a17:907:7284:b0:c40:5ee3:8698 with SMTP id a640c23a62f3a-c5675154ac3mr285570666b.31.1797455805670;
        Wed, 16 Dec 2026 13:16:45 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670efeab4sm109509466b.81.2026.12.16.13.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:45 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	zajec5@gmail.com,
	johannes@sipsolutions.net,
	arend.vanspriel@broadcom.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 03/10] bcma: host_soc: Add support for an embedded WLAN bus
Date: Wed, 16 Dec 2026 22:16:44 +0100
Message-ID: <20261216211644.225038-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSVEtSNQQ-F_yh+XT-2P9oEr5cGtoYo_xmqhgxhFLZVkoA@mail.gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com> <20261215223908.177979-4-wafgo01@gmail.com> <CABOQOSVEtSNQQ-F_yh+XT-2P9oEr5cGtoYo_xmqhgxhFLZVkoA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jie,

On Tue, 15 Dec 2026 23:34:06 -0800, Jie Feng wrote:
> > -         the memory. This only works with the Broadcom SoCs from the
> > -         BCM47XX line.
> > +         the memory. This works with the Broadcom BCM47XX and BCM5301X
> > +         SoCs and with the WLAN subsystem of the BCM47622.
> This should probably be more generic, since the AX core exists in more
> than just bcm47622. Try to figure out what would be the best way to
> name it. Maybe BCMBCA or BCM67XX?

Ok, BCMBCA is the better name, it is the family name used in the
kernel. For v3:

	  Host interface for a Broadcom AXI bus directly mapped into
	  the memory, like on BCM47XX/BCM5301X SoCs and the WLAN
	  subsystem of BCMBCA SoCs.

> > +       /* BCMA_HOSTTYPE_SOC only: WLAN subsystem inside a bigger SoC. Its
> > +        * ChipCommon has no flash, GPIO, watchdog or SPROM for us.
> > +        */
> > +       bool embedded_wlan;
> Can you explain the comment? Other SoCs bcma could support might also
> have embedded wlan.

It is not meant to be BCM47622 only. The flag says: this bcma bus
is not the main bus of the SoC, only the WLAN part of it. Its ChipCommon
is local to the WLAN block. Flash, GPIO and watchdog of the SoC have
their own drivers, and there is no SPROM, so bcma must not set them up.
Any other SoC with such a WLAN block sets the flag through the match
data of its compatible.

I reword the comment in v3:

	/* BCMA_HOSTTYPE_SOC only: the bus is only the WLAN subsystem of
	 * a bigger SoC (e.g. BCMBCA). Flash, GPIO and watchdog belong to
	 * the SoC and there is no SPROM, so bcma leaves them alone.
	 */

Thanks,
Wadim
