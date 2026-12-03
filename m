Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315832;
	b=L0YmUiDb5BGJa53xTkPNG/DfK13AsC9GcvcZIfPq1GEVoMqpdDf0LcEvYdgt6zGiBvDQ
	 ySmXm+4AfQlO4QcYCAdYWiTxWvf95eZbiibyNnuMrNAiDrUZBRYokzDHAfdaAuT3xsQbA
	 m5ipBrLWrOm+B94JvRsKm5BouVxdnuIskgm7eKBbVRGGRs9itF5m4jDzkmtolFxViJQ0o
	 k8J0EZLFkwJpifcTRbx1WQsoKTqQZzNzGBY0MT35ZqDjh/a5YDAilC/xj4sngWzNwlfCj
	 el2DYXyY++bpaX7mfqwJnRj+E8626wNWSXZ8N7h3EWCJPG0dUmqhXM78T1tbRo91LXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315832;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DoqKgoJeurZzZX76kJQlTkVhG3ubkRIUsdsUnLFjGUE=;
	b=bGFQekjh/ZXOO/4oyUtOoEvJVhAuNocybq6C4g1YH0GylX7ION3s+WuFFw7KHwQP1w/E
	 G+cbfxUzUjET2KV9iWlsZGAQj34w88RPbJKkuV83RMe1KNJTKBq4TO3XdyLKXby2iNvAe
	 CYli9ObTmGygIacfhrenFNfNRzPlOplVrhkMiHNIjkV/XqBbq5EQ9PRs2Wq15jl5qwMjW
	 y/gnkg+sNmKxg8He09G/H6CTGTbZGd/7NTnGHgUICV+739glDy2Ywr9zL7XRxo3v66Xp+
	 r5in1O2wnJKBdy0QiJwv3GKpBs4B6vCL486+60YN39SBbHqvdm05gA5hh7hDNuMF9kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0632606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0632606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f8.google.com with SMTP id 006d021491bc7-71733a926edso1564255eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:37:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315831; x=1796920631;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DoqKgoJeurZzZX76kJQlTkVhG3ubkRIUsdsUnLFjGUE=;
        b=VHwOS0w3uSMh7ldeVIWaJ24rFmilq4jixYPfUBpFa06dWNtJoBSlOOIgNcgStzw4VU
         9LxEIsFtl2n9cN52UPuY6fCKt1yfjA2Vn1JMXZuf3stOkqxMmtEq1VHf5OizKiPVPj9t
         P1s5QQAx8OB8LUlv9SIch6HRTbCVnZLGsSyIYAHco8A/XbZ/cP7sgm8gTTF8SmhOmedi
         dtdcwmsE4HniTGpHbZs0bSzrMqpoKNWhrG3GGNDZ3AkAUmxJO+1ALO1a9ldiepe6uJv1
         OV9sy8YAkIN8d6Q92JDG3Tf6+VH3A6oq5+dJfl1Ki2EtNcf59M0Gy15euc1Ua0K+/cvJ
         LEaQ==
X-Forwarded-Encrypted: i=1; AL+hErHDVeu0me/YWDFVmXQ1wd2Rdy/dbYGmWPWJhdRtBZ9a4NXPe3feD0bQD50tPZotqGW0rpV9dx7Z+SAaaqE=@vger.kernel.org
X-Gm-Message-State: APuU4Z92Ioes8RZouJJIy/gEoRl9aSUOtQT3SxJ4ZVeRhpCjiuxZ0z0x
	09rQeYCL1k/M7wFH4a8HaV0C1HMLPMDbbJOTu6ANrgBIcvqvKCs4bQso
X-Gm-Gg: AZFdTZfYdpS1k29Si1waykJM6oxDbHazxIuX2p/Q0URtnZlu5HOlGSl5/iywHHAwBpc
	L7cp20QY+9my4SOIzILyI/poJqfVC+sBDGsHSBaELwQz5MlvY23CqT1cTRWqAkHN6TukeP+X0uU
	DyhRHnJTJz4E7kHGIFrZVzJTR5U4oLzxFpR3hm3vG2Me8HUQQrIcEqwBrMW96GP3hJERhz0HGmo
	AwjXOrWgSP9tkAA1ehaJUyOmW1hgLAfHSQCb/Nou+bj05xyJn/EVZIetOxa12lscGjfyMYkKhXm
	8/BKQLuK5qs/6wd/jILxhLI4dEGkrpvjFtK/ZJMTmwDGdiUNPtj+3lJCvgtynX9XPf798NUleFn
	ObwR+9VSMe+KAQ9rKJxNIc3NWqXGLJxcSu5mdf5P739vS1gtzgt51qcuTQoBGBbTVW60GxeR+7v
	dDeVdBVZXgIC4ZoNIjUH+Zl9IZA0pvmc5FbKgdH/0EP4lYn0x3tu4/XunfE4KG6zeBrDriMLkM3
	Wag94B9sGdjB9HI4dZ1JdxJdo4cKNpZ53JmFOMhU+POPJATBEdSZwy+SxzoHRsBwRfgRB7QSo7h
	4/1di0rDhn/5/WGZuvTSpA3GLA==
X-Received: by 2002:a05:6820:3394:10b0:71b:e3e7:82c8 with SMTP id 006d021491bc7-71be3e78bc4mr1278565eaf.46.1796315831017;
        Thu, 03 Dec 2026 08:37:11 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:28a1:c896:3ba3:13a1])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef14b2b4sm46974eaf.13.2026.12.03.08.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:37:10 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org,
	Philipp Stanner <pstanner@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Vaibhav Gupta <vaibhavgupta40@gmail.com>
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on PCI resume
Date: Thu,  3 Dec 2026 10:36:55 -0600
Message-ID: <20261203163655.312310-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203161435.GA814283@bhelgaas>
References: <20261203161435.GA814283@bhelgaas>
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

On Thu, Dec 03, 2026 at 10:14:35AM -0600, Bjorn Helgaas wrote:
> I think a better fix would be to remove ata_pci_device_do_resume() and
> a lot of the related PCI power management completely.  Most of that
> should be done by the PCI core itself, without involving the drivers.

Thanks Bjorn, and thanks Niklas for the offer to help. Moving libata
to generic power management sounds like the better fix. It touches
most of the PCI ATA drivers, and without PATA hardware to test on I
don't think I can do it justice, so I'll leave it to someone who can
test it rather than send a v2 of this one.

Weidong
