Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533057;
	b=1UYgPzeypyimX+2ihdgQmW90eLEncAD9XSEj+D9A1B/Nj2oBOFa0455kQ1OGPgw3a6W9
	 jxhcgFr8fxyEI5GdhX3r58UBqXIwUiPlCY6g/Xc2sW5FgaS5x9ldlQqDAy32gpxDUWiKe
	 mA1da7e7ZgHo13fE6/+kOLDy6J/cJwfvsr1HoCdlmGnKlh+pHk3t4a3UTl9JVExqUON/b
	 +bonldOt/kerBaxHCtCkv0P+TwkUyO0XDQKbOaYJUJ56NRmwviMYlHrW8WzX19UsJ5sHD
	 IPizaCMyuPsu3I7LqQm7x9VMxfL0FTpdXwlGsbtTMsriYUNazClWaMELv9tvRfM51VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2xF79DCyQRjGeEWedjxQEkpFiIyNcnGKX8AX9D34mvM=;
	b=naJJU2n5e3ia8pjgBFSRuKbW9qI58mtCRATsbIMR3Svplw5/25bzOsMyEP0mrLLOGDV/
	 hDlVk6SFVlYclez8G8TJMw9QRc4JUJmJOKFjCONL0ZGjzEKRI+vQ9F194KLYBw1HkVDEx
	 HrHtmxVa4vYZHNSC8qxChfoMvawkSkUAIFj1c7a60aEae8DO0Yyt+v07AylQEG/eE5tJG
	 p743vNMbSBo+5sL5KPKQ4yumbRu0rvqvE8AvnTK93X2894W3iFNx6ObIYfwwtMptIa7Bf
	 uDyuicAdOY1mBcTg4k4TXWoCRNgPolRGpejqYruzthFkgWJki2+9YZgxns6ZQRtv89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+rsHLMi;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2727606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2727606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+rsHLMi
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so685992f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533055; x=1798137855; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2xF79DCyQRjGeEWedjxQEkpFiIyNcnGKX8AX9D34mvM=;
        b=w+rsHLMiKmN8Z6ryULSC/t6uRCWwxxaHnTTDsw7I1j5oLE/lhRAaIK07lgeYQfZzcf
         KJuIO4UygE9m2jccaMPfjbhlr0UDJRyVsnvs5jGFyDn2lntCV1Aet6ilCC4tehgUERHl
         dWyeMs19o4Jr2WSIZ/pt54+6FnGCvmum/vK+NSlmIF8E4B4cULlp7Kbf2scFneZDRGLI
         kPKNdCcvd+uPr762p1wejAJqIZAaZmw/gHVrzAxBLGQ6+MPorhy/FZAOw4tReJxJl+Hz
         z16k4M7N9Jz7Iw2R08wi6I6cPJ/RoGYKbHyfAUMxLoY/nDX1kl390XwA8ucdAPHYtLLM
         PZ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533055; x=1798137855;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2xF79DCyQRjGeEWedjxQEkpFiIyNcnGKX8AX9D34mvM=;
        b=NYmbftt9nQY5eYwOn1WtguTgRcANJdugANDGrzuJJs2P29ChDvQkKhhzuIrMA2vQiM
         xNf6BH59iwV0XiEIUO6OanhHdB0yfmI68jiNTKiHNP1kJscWj/S0Q8H6UN5zR9VlMmKK
         RGKGjGHsDJX1OeondRt54AOFlQWYUi94ol4U4roJi/9Fbm5pMqPAyXDUM99Nu8rcjot7
         LAdyQjB/825lthcnBt/t2+Ragyirn+hgxWd93MJZc31fHO9/++hUjA3EwGz66JuqQZrc
         LgsOiYRLk56jQBPjPirFgQfjKLh6JDfTEHogAghHnuANdFrbTF0/8/7yzXjGg+ft0cYg
         1O7A==
X-Forwarded-Encrypted: i=1; AL+hErEAzdx6Ruh04BtkCmJwDlorBTHYUPvpF7zf5/0JQewUTN/2vjA0Fm3iU3ngCxRI/NBwQ940SQh9XD8tHVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNM9ztvw2Wzmh1icmmou+KFIrzzIE/LAE8Wfw2XG1e807xr7sw
	Qji7hKRiR+iKpZgwbtfyG6wH2LXZYFokDQnlqqiG+tfmhk61Dsdj4Nsy
X-Gm-Gg: AZFdTZcaZ0JG4+f3mFGTZ59rJDsv8FDG3U4mKUrzkpYb2kz3EHvBXA49147srAjrb7U
	VOiJBLlX53NBV5TiGzpcRf27tIqbed0W1fpl21Yj2ZckiPakpY16Nt+f1qpKoglQQbOw188DeYs
	3gHOCj/bHKIhaDX7Ilx9ulg5eke9Ae0AhXloDIdfZ98q/GM09RW6GjJqBMC1ByduxOwNA/OPAZ9
	/imvTcyliFr0sRREzJzCKPTcYnjr2sNydBjkrTWow2oCoNyjEqVEsqRXv22Mkd9vSkdBicUm1Nc
	xIDsvx9YPnOgZMcuwIKw/yDH2pcdsQ7fGxM2OqWrCSbXYhCsRl4L7clPu7qHWz1yQKnif2zbN/n
	qSD4vAZtdRHPaqH9Whh52fLSs2oCaDP1jGIGZH2tlJrdEvCgMJe/jin6HAzxFEW8tqTHA0+1fu+
	gVhO5cXfapWl4nci+qBI+G+D/SNgzKYx5NzX7v9ykNar1ldsYMbERrQydU1b135+sT5c+jUAdhF
	GtpVc4YL5oKHKAR2mQ7MmDnxL36WkViZD7h/Vf/Mf46PGQHc4WwSJhXpHhzi792QYMHbWX/rolx
	0di+IatzqNhlE0k7NktEj247RsmU1FEHJPBLE0hKKcXA+G4Iw7gE8m8B
X-Received: by 2002:a05:600c:83c8:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd9e0efe8emr47963175e9.11.1797533054958;
        Thu, 17 Dec 2026 10:44:14 -0800 (PST)
Received: from killingmachine ([46.188.59.33])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm225740405e9.12.2026.12.17.10.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:44:14 -0800 (PST)
Date: Thu, 17 Dec 2026 21:44:12 +0300
From: Sergey Matsievskiy <matsievskiysv@gmail.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: dmaengine@vger.kernel.org, lars@metafoo.de, vkoul@kernel.org,
	Frank.Li@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: axi-dmac: change IRQ to threaded mode
Message-ID: <ayQtfAWlMMCUogTv@killingmachine>
References: <20261117060124.27914-1-matsievskiysv@gmail.com>
 <ayGkQR1243EnKuq-@lizhi-Precision-Tower-5810>
 <ayN23cVHaz-s5TOp@killingmachine>
 <ayQZM6fF9GuBWCom@SMW015318>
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
In-Reply-To: <ayQZM6fF9GuBWCom@SMW015318>

> > > Some case need queue new request as soon as possible, not sure other user
> > > can tolerant, especial work with some peripheral.

Additionally, for time critical applications, IP would most probably be
configured with HW SG support, eliminating the need for fast queue times.
