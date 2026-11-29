Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795941417;
	b=kqMCL/i4dJq0uqaU9hpoY2KgdVc2Do/KLIS77AQ1OFrOn8RAzCovUaqioN4COMy8tsOb
	 mEUIK3233SrufG7zKcXV0YJYvodlUzmu5oCV7qTsETt+I8rY67FSSpN//l8By4v8cnFm+
	 giF8Uqz2X0cPtDRzvwt9QtmVfWYaFAztWAOpCUCNbkFnyD6EL8K7S/Kq22BEfpPy5OY34
	 pX0IpeCMg4zgOSX39Jj4vNy1wCu3wILQ/M6/y1M/KN1cXe/AkqvnKPqM4aMstf0u3gyZk
	 zH4+Ng7/wFrf7ioMRGHVlKLMeOdvYTL8UZNvPxCxAqkYOhW9GLZnXTnwPWeh3a1+kVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795941417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v0eYTvqt/ngBJnEGsbVhF1X+6jmFGEAC0JJEdHaQZDU=;
	b=UwVrKNN0wTkelJui6DFRo0GFBVxCWnGYtRfqFpyFouAqh9pSSKvAouxiKOc4Xdi1Hq7K
	 VdKESxpHso6oZkhrfCZcbdiZWu3pyzPHqp4HVU4iouOoF7yu1W7otqSD/bzvf8H8FImMn
	 MrOfo6MNSoRsnaUdJ+OYcaMtlRUpiqS20CTv0R/V7JAujVRjeoiTSyR23VnwhF54Fes80
	 2nPMIe/mWoqDeVnaXxOWzQ+yZpoxKRoqsUPPg9/VOFuxP83ZBZ6Cd6KDWUFlIFcwumbCt
	 aiYGFEz4nwI5fFLIWL49aghyyyE2FsY/nbgaQQpr/slHLz32wtb1Pbpno6jvnLf9kMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRldcU45;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD33606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD33606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRldcU45
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so57564615e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795941415; x=1796546215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0eYTvqt/ngBJnEGsbVhF1X+6jmFGEAC0JJEdHaQZDU=;
        b=yRldcU456UIPPlt2OYMPPqDLhjGXgYAprAvevgQbhjVa1GaZz63xt93FwxY7+6qlPA
         hjeeq6XjWeIz9mEf6ZhFbcn6LaZ8bTb3P6akrOuNncBrU7GnUUvlpHpPV20YuxnkNMXA
         N0tGUI4HgRKQrzQPOw/3g4xuyCz5qx2lmTByCJQfy6m8vcpp5Fg3p7n0Hr3FlnNM7Y68
         ffsw/I0/zwnWuXkXWyJb80JdEiznEDeoXyOcjznkPICe+ShxhX7xLo9z0hlO7+RFvG+x
         CYQzTajeAevjRS0Xjp+4JwW6TaC8U2iGX9tq/8FfrsA3qiqRBqiA1S/ndHxtRH3tMZsU
         Gomw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795941415; x=1796546215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0eYTvqt/ngBJnEGsbVhF1X+6jmFGEAC0JJEdHaQZDU=;
        b=kclRV2JAttuhxbOVZKA5Yj2L2k3gz/YwnRO3J4vpOd6pEcpHdjpD8CXgecfLM0cFFn
         h6Vjg6G7QRF1ypm/5tLR6uZiM/zVaFZo/wGHgn3EqwUG63NU9jwGeno1f7oSNP23z2NF
         8uFOKz3I1/HnQScugDyJMRXbN8Ch/GAo2AA0fQByT6Y0W2z7VKm8elCgctqs8ksWsB0l
         2vOXKP12zr+gbSI1mvT6ctR5wz/a0UHuQ6vYSp3mkXhHrk64ozyNpZH3rPrtSC+UPATi
         bDMQXu7o9bg47s8aJucATSdyUeEvuaGAYn5BuNFInUo3NnwC80bWXjF6vMy+A7Dt+RYF
         HvQA==
X-Forwarded-Encrypted: i=1; AL+hErH51oHZbqbNBfDrHsh+nB2dz8wlwD8suecCbxCrjVdchXkq9zG6+aS6Nt4MsH86nRxrkP5uVdbSYTshiqw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8omqOIEMGl+wFOVo9KLkHKAoNut52Rt0WqjSUv9A/7WH3KQWSi
	jtr3g3onWQVn9wDS91BJ3ySzrzRjoD6WBTBQ8F3jsGWAYHQ0nzRLoLMw
X-Gm-Gg: AZFdTZcXDGOPHjWh5eMDmyeRWNvleF+uhOsmPWD6RX7dThu1FgCoBZBMGtfVYScCPBS
	DxMOJWmmw6t7iBxweO3ruRrZjZVQRTGjyEJybbbUlOPDpJC602jgTiFmORqYYwmQ4p+Zxu5vUzl
	y4+PqmJTo93Yxj7dHqiZRgUgyt12uUxqdac55aNgnyRPqnjR0oe6JFyY1x/Xkd2MhCYQYnHeZeB
	zL7UImEi2tv8XOxOludz/GuSC8bphax1TJi0qINt4YSdCAW7QejOglDdxK5besgoTF03ZcC2NNw
	kECBPvUli0vfM4W5wc5d/Fuaub03GkCGYfZKA6DRNiIjbDrGsoIuTq9OzWQSQO0/ukE7g57J34g
	N0Xnr282iv3LdLf+9+ROexyB7YQvNwRmFGicFRa56NZPZadyfgyIlCuEb7btv1x46UnREVmuAQt
	B0fyAWuoifM+z81Ur5tDqJ22M7nBeJiAnLOVL0Wih9KRW1ThefzHQPxkbraTJhLUDd/IasOdr96
	17w6TYp8xwVjQePDcozeDRPNmYGIWDXvaCrJUQ+0fdEEQmtGZXV8vVDnH6kkcgLtjZQa+qXvITg
	e06JovjeE5zAxYHCYIIF15BwSzaIrW38hgGdWvGGZ+6onWD9NxQaJRMSzyhWmPR7RntdlMNojFa
	w
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr600487305e9.11.1795941415111;
        Sun, 29 Nov 2026 00:36:55 -0800 (PST)
Received: from zeus.localdomain (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm690151435e9.0.2026.11.29.00.36.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 00:36:54 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
To: sinha.aryan03@gmail.com
Cc: alexandre.belloni@bootlin.com,
	bcm-kernel-feedback-list@broadcom.com,
	florian.fainelli@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-rtc@vger.kernel.org,
	Sander Speetjens <sander.speetjens@gmail.com>
Subject: [PATCH] rtc: raspberrypi: do not mark the file comment as kernel-doc
Date: Sun, 29 Nov 2026 09:34:53 +0100
Message-ID: <20261129083451.351446-4-sander.speetjens@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104145844.32361-1-sinha.aryan03@gmail.com>
References: <20261104145844.32361-1-sinha.aryan03@gmail.com>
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

Hi

Reviewed-by: Sander Speetjens <sander.speetjens@gmail.com>
--
Sander Speetjens
