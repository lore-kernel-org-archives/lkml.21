Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798931;
	b=U2pviAVT0hdpyM2/s4MbK4/QjQ4dc9t8dh14UN4krn5V0X58ejRBTQFfw0tAkYqXquEo
	 9JzVbBZWeAXNDQ69WXvBW5GP1pMQIqq/sWwkVAUCOhN1BW0uhL5vtLrWSQKSBOgve8CMS
	 755FUW3GI1iWVsPxR+ZyhCbv1YG4oMLI3whnOvqzC0zk2cEYTTDVWhEmbe2SkBEgR//ef
	 M6zI+G3CY4Zgb1VbAxMPl8vkc7CGji+4eGHgddDji+Mr0gAOEy0Didm69trofOXQh4WfV
	 6oditJ0COGd6odDmvmkn7s5SwarXkYpUaDgzrtIYADMnO4cqQj5XOpZqn0HAzN8FGFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yw0xkAGcfRwSMSFCIqKVnJqYOLNc/RhPjxfUwT7MjUM=;
	b=3bcB1Jkvt+kUzKMMBnLupYc2ypuoCVs+7vaLO55IdiSSP8dcnm6lMgKsFlC/T7zGdNvn
	 xWNsS78lVwbZe84M2sD3FUiWks7BlJT4SdXKTPAdI1O4glmt9jKeQPVITuVGRfoRiCFY+
	 XqDCiykWR6kzbWtNEigIn7nKXJUsfzykeRVBHj98wlKdPqf6MpUYu+D4YZEAF3KD7nHRp
	 0HDMl4aZOGHEtapsWQx117hNuTUF4lYf6VmCBCMuElE9WUQsZp0IhQ6uaUbDsnkcDyNMT
	 W2nrz6gEb8pxCODrDXjc+q8GrVNBiQ7XCb3XjTr9CgYJKhzim+ZSzPDF6UXxaJ3EH5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjHu1XGu;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DE4606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DE4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjHu1XGu
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so998728e0c.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797798929; x=1798403729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yw0xkAGcfRwSMSFCIqKVnJqYOLNc/RhPjxfUwT7MjUM=;
        b=cjHu1XGu0xkxRtbYWBxn0Sa2iTpLoGk/Xl7dYnSdxXg4IRvMtyAWgwHcczZdYlX1W9
         y8EcU0sEW2u/FJM6UX5QnccmXptYEAThaXVoP65YsetAtZvEmnYpdmCxKQlP4GsxY2lL
         heRch2eUxEYeApVi7JX69BLe9ygXfl3ghO5Y+6UVcAdAp/BYoBKycR6ua8HsASf4vD8q
         hqzU35HBpQQzAOE8XFIX5odZsjPKYDua4CvSNsW/U9fBm/7sUNva/ANcY8jD8Gt+5SeZ
         U6rIY4IZ3v/Ry9KqWvnsPxsb/1pUJHXNyZJ6xmW4khtz6AzX1tzrHUkbDPMcis5Hvqog
         2pqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797798929; x=1798403729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yw0xkAGcfRwSMSFCIqKVnJqYOLNc/RhPjxfUwT7MjUM=;
        b=J/vytLNNe7eEG1iwWOszs+Z5Za0DuZm8HoGtGowEdRBEhr/4uCTHuLOXi2yd2+6YIZ
         LlM8rXVgI3clQIuQ93hzbEz6rMUYP5u9y8fMq3KFQia355CUGfF2espegONOOfA2iput
         K7LSx7u6NQm/u1PFSDJxQsBV1SB6YzVQ8BxFO7YZ5yfEJElgX5q4jnaz15pAKfwILgB3
         bhFR9ZCIMqM10m1YACrXZy6TnT0MDFf9aTF+oRbGNj/z4v6RyC+WZ84CbTWAd2H6KQBd
         uyidA64pOX73GxRYX7tk8v5dENcDMlI4CLEVRMrQ8/0kOYGVpI+n7QTQXkz6jBqoQhJg
         3AGA==
X-Forwarded-Encrypted: i=1; AL+hErG5ML26MWd9gyc6Ri3IEtPA7zyfuU9aXNl9Obdg1ER/YHdEWfHZiTXPlAtSlqF+z0zrLpoQmQmPbRuCY/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgiPnefprYnSc8U18oc5HF/daJJn1HJ1Kc6khHvk+Hkd+PUfH+
	TZ5DSZwuEUD44M0E/EB1qH4AKzwbBJDVWCTu0uGhFp3MtRbFbt1bwXKW
X-Gm-Gg: AZFdTZcsLT6/MTo+P3tYnG4cS4GdmKqhS15r1DsGSmNtPaN9gOW/zRXDVmnVbAoWGC+
	yza0UA0Ikz6qRcf5jSRWs7FheXy+CHUQLQkCW5PZPI4ZQn9r1oazdTJj81eSEqoWxow5PvhHXBc
	e98Xb+NTsv7ntRbECoKWJMRSAwv4+VkzpIJYDR/47jJAWHO0+ZBWvEg2kfik9QhhNEZSXP0aXRL
	G2OJga6IfxajPJoCq5G+c6Y7/ksSk+h2zk/WCcgXmsl1rTm1bh5iuukt7ujHn2RTRIhadznmWc/
	oLki9WpXVJ6aMuQVelcUSMX4MBfoTdIB5htfe5i38KDV/EYhOyiQdqnlNK+p1tY28c+mkcV9WLp
	ng1iNCzTQHOcBe1/yllhlqmggMRtI+mvZvKtzyKTC7Wr48Ue0l9MmBEQZF8awI1nYWgn/zR//kl
	EPyjksbMTSXbHQhWGLFesNOnqfgAqg+JaW/Eox3f39j2tlUHFpsvzWRwZD4Xf5qKqfcVwsqbuGW
	Gtt6sEdyjvZr0oDdhCNDjD5Ur5pgEvnUaT+8wFJEWziKoBlRoaWullULnEwIZc5LN4Gfq5W3gu5
	NSkkMf8ukIACAE/VOyacUxHvIX5+0UM4x5sHl0TZfwAG3SWhfaYfFOIBl+dQKo6t+tJAjix8A4t
	cUshxJIZn2oGlMeH85PVs94EL90bF3VGuv6vnf7GgIxwWNStTMdvRypQFWajyDfcm9chVwG7NcV
	4QcAYdthrmq0vfMGAzLLvP7Q==
X-Received: by 2002:a05:6122:3281:b0:5f0:4e65:6b14 with SMTP id 71dfb90a1353d-5f1d8945102mr1369542e0c.5.1797798929293;
        Sun, 20 Dec 2026 12:35:29 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903cea6sm1345906e0c.14.2026.12.20.12.35.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 12:35:28 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: leonro@nvidia.com
Cc: chengyou@linux.alibaba.com,
	kaishen@linux.alibaba.com,
	jgg@nvidia.com,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: Re: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch in erdma_probe_dev()
Date: Sun, 20 Dec 2026 20:35:06 +0000
Message-ID: <20261220203506.46627-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <<LEON_MSG_ID>>
References: <<LEON_MSG_ID>>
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

Hi Leon,

On Sun, Dec 20, 2026 at 07:55:07PM +0000, Leon Romanovsky wrote:
> I'm curious: what are we checking here? Is it possible to get a BAR that
> doesn't exist in the hardware? How can these BARs differ from
> ERDMA_BAR_MASK?

To be clear, I did not introduce the bars != ERDMA_BAR_MASK check -- it
was already in erdma_probe_dev(). I only moved it before
pci_request_selected_regions() so the driver does not leak the requested
regions if that check fails.

On properly enumerated hardware matching the ERDMA PCI ID,
pci_select_bars(pdev, IORESOURCE_MEM) should match ERDMA_BAR_MASK. In
practice it could only differ with an unexpected or malformed PCI
configuration (e.g. from firmware, a hypervisor/virtual device, or a BAR
that failed to get assigned with IORESOURCE_MEM during enumeration).

Since the check was already there, validating before requesting the
regions looked strictly cleaner and avoids a leak on that error path
without adding complexity. That said, if you and the erdma maintainers
prefer to drop the check itself or leave the code as is, I am completely
fine with dropping this patch.

Thanks,
David
