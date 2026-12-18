Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615476;
	b=T0eSEnLxAwl/718GEkZ6NOd4sxSPDJMN57BvutMwg9Woc21uw/Sr8GWIupRQPLwO+Sl/
	 tKSRMJ1BFePw7mGsYGPReQVnohcIHzQdXchCZyTjS6v0bUw9iEjzYP7kBWnQXk2L4n42o
	 lnVjQge/v1oCyIV+7cLInzA/psWwmVJK4hYbpslgCMotiM3RvBClxN1/2kkYqOZFO3V0k
	 HmE8gLE/AkSlcJuhyn9epEAXKqJWj6UcgVYEfsB8uI7Wsc1WlCzy7T2dVU2/l1XGOlW/C
	 aBhsQ2eDvpzLUNbZvwr3LcbmCHRa8CiRLDdwYNdy+GYgwUK6T7YMer9aBCov6GWYroA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
	b=djZJXXQ6A4Fmm2u5ssUv+5bgYAkstziTFued89SR/zaiFNjzKdxW+Tbw395iO8+orYe/
	 6dFPIZuebl2WC0EhlZUIZ6VqbCWJ9hRXOYD/jC2/2vrA5hVuPTdpHSHB3r9Mbu2P0Czmb
	 w25coeZE3Anp0QeAlpe8kXOoQTbX7O3Notomy5HdBaNWlmPtC9vnXPRsT9SGurYXPUcMg
	 cPmu2yd6tkUJwbKyrlo/Kod2RnZPCHRPUfJczcO5KRy/BZ96cy8y5utrWMFMScYAv94iB
	 WVfWYeuWUkdUAfRLjl+himxJtxDOHyNTSksglB+Q+5+MXllhxhta9Ns6Fi1Us1B/4uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmJZmUaA;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBD2606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBD2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmJZmUaA
Received: by mail-oo2-f9.google.com with SMTP id 006d021491bc7-71bc47a6759so707905eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615475; x=1798220275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
        b=QmJZmUaAsZHV+zz/LAx5y/fa4shL0ynNd6J2d/jjQsNM4A7MRh97P+X0kK5QQzcRyU
         3a6a74EKh13iDuuRKkv6jRTZLjie4nzLvLAPw60rUPWEhAzVaNhvRxi6Oiwnig+x0qVX
         blByUknMi85wNXzoBwZXpSruAlFLRKkmbBOoOoYdk57Rxq7g0R3Zfw3vAJxEQ4CiP3zh
         HdKj+sWrHld3RYZ3df6GK5soqCE3dEptbu4wxHUoPt/p5uWhc7ZNBshBz0ncu7WIpy/b
         LVflpnk8xCn5IpmZ/bOS7KgF3N7iGMTs/aeoaccnWatlRzJzhioghFJf8mmXh9gjX6Th
         zd0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615475; x=1798220275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wxij8UoasxR1pPWG2IQ+aayDBsJ0tjizETEHYYHi6XM=;
        b=nOHx7jXsY3KTvUE6LyDcRbPGbvZtdceP8UI6NkMo48Yua4ySdA9ZBD/0e78Anxcqew
         nx1m9NrlcvVYFNYgKDCJcaVSy++mB0aEpz4NFcClClfZcDmC3xc2QDNkkYmOAbI+R1hZ
         ky6rsA77Pd6o7Vxy/aq0Wa5hN95J2BhBXl0YuRAQl3JWP1GFLIG8ZIEsTG8rdkD9bkHW
         OK2g4KoE2BEJFWMpi+JQCv9VNV9yQtXO17IepnFpxFn5ilUlEYJ6KCAICsGtP2pyKHp8
         RT2cYQzThMNtNyTxCEwJ083XpAIXqPe3MIU62aFznQ3YXhmgt2rfBWXFdN5H2zyLnY1r
         MOkQ==
X-Forwarded-Encrypted: i=1; AL+hErFunftdyGrn0eH2F4bdmk6x2uj4hBm7hXyq6gg7RkFwXqP/trPN6vSzZYbQzYsP99tW0QbdgHeCMsF4UAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUZCzvF301tzFHt/gF/uiQWr1rZkH99+8NsTaCOwAo8aM1+Amf
	+LHZ2nXxuWuyhx7C+GksRdZsIn88wkhzcETwY10GmQj2LqV57DgixXSrIErvTmFr7e4=
X-Gm-Gg: AZFdTZeQptGoxVO8OntEWUUjc8p0+EIpqZCO2ckMnMk0OlfoLOuPyP142E5RgILdlTM
	RiRtRqge0dWzQT9tyY8955JvFzFO6L8oBhn5Jad6tpqtEUyOhAIOinXJxlRq5lfPnSffxNyXOo9
	e/yvkitRNIFh1dOnFBJpeKQnLXTXd3jg6iQS2Py5qqQ4eillXrRCopDha80fqxRjBMQDeFMefsB
	2WhcOA7qSL1drVdXZ3aL8afmNAbHmzaJABmsvmtraWB0yHW5vY3PvaM+flqHI0uH7T1DRemD95G
	0jno85YzrYn6sc+CntzW0Ql6K5GF9nUrBH9vdsi19TWmqBHQfjdDQL/fRyIIIW4yyP7FWA9BtA6
	4njf9H7dmPv3B4Yb82cw8ec22BdciY14zMklcQBW58vY/8mnXeghl4h9+1L17+wbL1kfiiOOEgT
	4Z9pIjwdAVdT14vvvOZYGDBO9Q+lughAHhRUF0O6/GbTkW4UR1g8S7mx0F2AA46WywmgbeKPdbr
	n4B0GUifLf0A8CvyWLoYm7RslzZnolOiARIJoAJMojQSWkAexlHbmCOCafYZ7oc1bgy1tjeF7dK
	Qz3w82sjbT5pMYuvEQo89NJS5DvzfpwZNlCaWlEXkR1J9/OeVMB2W0lztp12dFiUKTM=
X-Received: by 2002:a05:6820:150a:b0:700:52ae:7e4a with SMTP id 006d021491bc7-725da69df0amr4084215eaf.71.1797615474709;
        Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa147cfdsm11226863eaf.2.2026.12.18.09.37.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:37:54 -0800 (PST)
Message-ID: <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Date: Fri, 18 Dec 2026 11:37:52 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>,
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Priyank Rathod <rathodpriyank@google.com>, Lukas Wunner
 <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krishna and Priyank,

Thank you both for the reviews. Since you're suggesting different 
directions, I'm not sure which one to take. I'd like to hear the 
maintainers' preference before sending a v3.

I tried Krishna's suggestion, and added a DECLARE_PCI_FIXUP_RESUME quirk 
for the AMD Phoenix GPP Bridge [1022:14ed]. It clears PMEs that have the 
port's Requester ID, and waits while PME Pending is set (bounded), and 
leaves any other PME to the PME driver. On my 16APH8 this does fix the 
problem, the dGPU stays in D3cold, including across s2idle. When the 
fixup runs, Root Status already reads 00030009 (the stale PME plus 
another one pending), and it clears both.

Priyank's concerns about the quirk are fair. It would apply to every 
system with that Root Port, and it doesn't synchronize with data->lock. 
The port only uses its own Requester ID for its own PMEs, and it's 
resuming anyway. So on other systems, clearing one costs at most that 
wakeup's accounting. The race would have to have a real PME queued 
behind a stale one at the moment of resume, and that PME would only be 
delayed until the device sends it again.

The alternative is to fix it in the PME driver under data->lock and give 
anything other than the stale PME to the work item, as Priyank 
suggested. That's close to what v1 did, and covering the suspend 
interactions there (a runtime PM reference, flushing on system suspend) 
made it noticeably more complex.

The alternative is to fix it in the PME driver under data->lock

I'd like Bjorn and Rafael's input if possible. Would you prefer the 
quirk or a fix in the PME driver?

On the pme_poll: as Priyank said, it polls the PMCSR of the devices 
below the port, so it wouldn't clear Root Status.

Thanks for the probe() note Priyank, I'll fix it if the fix ends up in 
the PME driver.

Best Regards,
Ryan Brue
