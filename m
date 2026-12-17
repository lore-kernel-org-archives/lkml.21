Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797503641;
	b=xgF2mlRAuaeXCDdNIceXxf3Le+d7VhGO3VM1baNGNQGct8aauln1f+h4aBzu0nd1xPrE
	 etCFVDOr/56VXhZZExKis1Ja6oPt1sqQ3V358r5uGIlO3/dEtF2xZ0lBmPhZWLTljaR0Y
	 RNGcvCdFbYSoVqiaL+Vco5OevM/WuUHYY+RwKxoSk527s4+ScwqhAFA/Yynf+ogKZPVXP
	 OFz1pdfY9i3qobgFW++1PmdzSsObW4DMdyYs59prmT7tpOm6Md+BwzB4YKAs3F4SFItWw
	 5YLwOznxY3lZAdck57aBqH0s+CboqNA8UI3RQ5XgiueNZ+e/zipjmXrLDPj6sPCg+aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Y4fQnAcpsFa1uINoBA9BdgtQH5hg/AJQKxUSOJ20BQY=;
	b=l7ZbG2F35khEqaq0eWiAA1Wh3vCTopkw2OGhSuJqMSC1un+thDH1CSsZj5NtS+4b30lV
	 xanVuYEpoApBPBWEYyLmWdnrvL9u/6QC85WE5xL9aCGdFFMB5d3zuE56CyI6MWfGfiS9P
	 sMH3poxeGsihr9ERIHrxddm0P6IIw3yC5U+L5VY+wws8tmifh5fDvUT4JxvuBTL2oBJXZ
	 finAsUce4M4iy0R/ACut4yC23JXwif4BKAU94SOjYzoOs7d/7lRmKLdk3tqMu+SqlbfqT
	 Uq+ggTZ4noYXuq/s+862ASggBqsCmTcS8tb/Gvh6FZRjUaPkgSGsoW0AqhPTBafCJXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b="IVYL5/hh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E97C606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E97C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=IVYL5/hh
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b546061d58so1480693c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:34:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797503640; cv=none;
        d=google.com; s=arc-20260327;
        b=DRH2rLykoao1HdHTjcr8D6cKVcgTklMC3kXNZX6k2sACjta2rSJLIxNJFdOYR9CFkD
         QSmaY3W7NEuzMzueeMqRe6bWSmLrIV8ZJLZ8hgEkBoFCIfA9cYYlKHESex/ymjPQI6BP
         4SO2DixR9bXRaITC7kXrrgDSHH6MgdjM5IofWCIrvpv473WxMUrfYLrf6qXlYEn6WfyW
         6+ybZrsAUEqoH5H9pw3znbViU7iUp+jCAqOyp8pt9ex7Sq5Rwd0u6bQS1B/skoZY3kLQ
         rDCPaiAb6eSLTtRJNXv5fqmSOpzUl2L+zcszP9m0yVJhj/degML8dcTL8nETUPyXzAYq
         N9ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y4fQnAcpsFa1uINoBA9BdgtQH5hg/AJQKxUSOJ20BQY=;
        fh=qmu0m+f/EbCFQKVE28jKQ/hk6O+n7jzo6pPnQoTk6wM=;
        b=sT5JlCT2E8sBIAzbBn2r20BOoHJ2I+QRe4THJoNuvVjPgnSLXNv2CkGNQjIeW6HCny
         1VecBoIVmLgzk0ATNcOmSi2cEZBDEzmiD6fPvgJP8UazQEXzJuAKaTl3zOi9hl1Wx6xV
         MOjQWGdfCzCrex4y/4AQcM6XCDGHtBTsmLy58k4AT6gd9AUiqt+UOJJDh994DfyMsrTv
         BFD/RaBu54E3gB8FDvvuWc9mRXblt6b7jFfdcynFeDSsYVVWTgCeBQuBJUMAljeAcExI
         212yQ3xh4HWzo6utDk1MZdT2OTCj8dcyC3h2m2iWPooe+LJdePVpp2nFeCfriSF9m7SV
         1aFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797503640; x=1798108440; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4fQnAcpsFa1uINoBA9BdgtQH5hg/AJQKxUSOJ20BQY=;
        b=IVYL5/hhZDnTaoOs9He76rfD/stml7n13Q/HUa5ZMHr0sIFeLDbtea8O9WdUzzzAUP
         UeUubSreecvoCWdR+glIUQCCFXE/ua3ITeBZK4+WP7/0rxdrM682zHpDgEe3VIfNVl3z
         pMPOQLl1uAIXbZjwiXGiOXyPX/E5lWm5yeg3Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503640; x=1798108440;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y4fQnAcpsFa1uINoBA9BdgtQH5hg/AJQKxUSOJ20BQY=;
        b=Khdm95oIVz96x/jbeRBU7TGj9s1PhLz/gJKCpxX708vuLj1FyY7ir9ObuoHaF+jbp0
         xAqrbTdUpCYWhvOOnD3UdKLqGLYT8i0+TxfzBit/V1aJYYwbfDVQ/qbVxhqBDJHUK0ZV
         2LfDyT/8iEGEjwmg0uxVR5w37w1uqNPfjO0ynuLz0ZNsdxPJnnUcRO0a0NglYpBA5EJS
         qn2yu8FK+83YPuUAzOsBJgZacNJVECXrTDutu27q313s7yxYPsUeQMTrmLYm+IyLVM50
         l9nMtKULMxxaKPoG5Pr8lM1q2wPxxJ8c7+8Pa2RXhCJp5OQkyGA7rEeVvCiIq9jeAV4W
         Vt7w==
X-Gm-Message-State: AB4q+uEJXhJ4BDwvyxj3Lcs+xqA6EbQSELo2/2o1cVHVGdyOiJdWz+DV
	/R6D6TxXjkEhXf2BpYKb0JzTnxmc40Jk3mOuwj4HECUSivBxIwdfrAV1eKyIwS0xz0tzOZO0VgO
	n6VyF26zqmWjJ9bU+VwhwViy/Zk8vgj2XzZSGvwK27qpAEMFlR2RjKU5Kyw==
X-Gm-Gg: AZFdTZdad8gje8nq+V0krxzCreg5Zy8N9CnMZjSzchwoclglaqLgCnZvW1VXY8ALb0l
	c+OMuL3d/ji1mkZ6/Bjn1RNVKr1oDGPNpyyiKb4m/pGE4VhCP3Wgshe9tObmpV46wZW+9lFCXu2
	gGmS+mcdNDITWHQnY2wYF2SBP8vsG3x5HIikWqnzWp7U701mrVaAivnBhQI1js7E5/YJJXhTu68
	ejgE87XwVQB1Chq07wJuyXsvhiERONSymSag9RUaJJriEB4ah/bdR5rXdzyJbGR6nz8w2oexAhB
	x0OF/Okx0R5ow/L2SqBdz3SREBkgmgaf4rvRQCel1+XQCwiWMSWk7lUN+1+Dtk3dri6OXTeAyqh
	uxSmE3ySUUrOeFvKduhBpya9kS9QY6tZE4D2pTpNKxo/PVlhIIGwodhc+W+w=
X-Received: by 2002:a05:701a:6991:20b0:1ba:97e5:8d82 with SMTP id
 a92af1059eb24-1bc0c203f03mr1304199c88.32.1797503639542; Thu, 17 Dec 2026
 02:33:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217100815.4117519-1-daniel@0x0f.com>
In-Reply-To: <20261217100815.4117519-1-daniel@0x0f.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 17 Dec 2026 19:33:46 +0900
X-Gm-Features: Aa3M54p4kYeivrV42fA26AF612bONPcb7SR1czol2zoh7LYEoT1Q8jKsMQCZWhk
Message-ID: <CAFr9PXkG1-WYtOEYAaWx1kXPxVL1wJfeJ2BOp6Nbkb1d7uqO3A@mail.gmail.com>
Subject: Re: [PATCH] tools/nolibc: Add a subsection for the crt code
To: w@1wt.eu, linux@weissschuh.net
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Replying to myself,

On Thu, 17 Dec 2026 at 19:08, Daniel Palmer <daniel@0x0f.com> wrote:
>
> Sorry for the delay on the follow up for this. I keep going back
> and checking if this is actually right or not and not actually sending it.
>
> This is a little spin on Thomas' idea to put the entry point and
> _start_c() into .text.sorted. From what I can tell we only need
> the "put it in a section" part and not the sorted part.

sashiko says to do the sorted part :).

https://sashiko.dev/#/patchset/20261217100815.4117519-1-daniel%400x0f.com
