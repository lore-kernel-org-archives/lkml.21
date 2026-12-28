Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482883;
	b=HpnsRGF8+3IL5Kpe6frWLJ3ijIMP1RopDPu3J8hV63ssu8tvEGGTeCqYyynznXBsoqp4
	 8C2YVz48qyrfZvR9M1QKFioj2EILDWUaPLc+U00hD1mi6tJYDoca7rblr2MEHln2ifsXg
	 xvCvPSXpbU7M5ou8T/k8g8ng1krS8OQUr7qG2iusBeOCu4WQTsNYMBtJ6yg5VZGLPoHM2
	 AzDMjNj/znzXk5pLL4dzN0jajrVvAGfhf91Eu2e14B3YpZZd0ID2Wc6MVP+Wbqpa+GR4E
	 dmAQUdpkaldUAbmWkz1YXOeTFOI92Lk2nV/+MgWASiDjSjGMrR9X1cA6h8tSR6ZdSAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hPO+AiQ5ia0zZZB8v+TowzkQmgoBWp8cmuf65EWIAsE=;
	b=CUX3IVEImCeYQ3y+NhQRwnt5t9MLMTL4tpPQinATqMD0DeeKH07HlrVefu1ea27hb2dE
	 hcbZ9zXi3xyUUSREiMeTyFbWAg0JrNA7NlizQwsCrsDzQWAM41EGhfCf+mzJrf4GY362H
	 qTh7ECPnTAZV1GomFxPWkSDWmWKz806JeLceSJxvQBUk8Y3mALu0b/v5eW0xjTuEkVqMb
	 nEJMrISA80L6KpniBrMjDZ8Eh6YcUJJ77w0z3KDxqyjG9NPqLZu3zWGgbI01JvWLxEYMj
	 7LBh9Nnvznut60ni3NO+Pv90Jp03Stmu84Kvsu0CkSBpqQJTp4MWlIbuYMIRArjpLxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=THJpXTqC;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDE5606A68D
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BDE5606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=THJpXTqC
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7316bfdd6so57139385ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798482883; x=1799087683; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hPO+AiQ5ia0zZZB8v+TowzkQmgoBWp8cmuf65EWIAsE=;
        b=THJpXTqC+ZtiusooJgqPEFRb6520IOpSLtsYr1qi7REAanICZ/ZEdfaFv8nlc1lu8m
         3BjtczcW81wma5g1fvvBtuq5WJdlpvxu9XpoKnRGctIX0LdsgIHT9urLsh4umWwPMEYx
         Z8zVX8eCf7gITNO+9MKV++v6zXoS467HdgEdBv+iLMztiGZImo7rWgAGPAG1AoXMDsyX
         oc8Lp10L4Ga2Sa/YZjEOAMR3A/gjdPCQ33nh6Vm9LjjefMzGiVD5sSBvwF1cGA0FE/bi
         5hKVjYnkQldMNs31RTq1XMTczOSm2KO7FNst4LPJarHvvuJFJ6CYOER5fuSj6E+eYg4s
         Wx9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482883; x=1799087683;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hPO+AiQ5ia0zZZB8v+TowzkQmgoBWp8cmuf65EWIAsE=;
        b=qW+u1I9YQXthQqOvY50ViJwTBbVjBvRlr74WFJymT8HC6BIf6vai7AhN5uFSXGU/MN
         e+EcMu9zu+YRAQT52zPzT3ya840Jo/ppxtu9C6CuiqgMSVcwahcZyxKPTZn+qw4P2N7w
         af/dmbzZL79Wee0jPRv0opilozVA/AI1jMMOh6dFY/0aR/IGV7ZNARwmvShyw+9yT+Va
         8rNOGHTwKn9J3a2grFI7b1lB+yDEpYh62W1MmBBVd+XzM4vT5PgmOs4TjeJnFgbom+Jd
         HgsXyHygkDiFighLHj+pj+0EPyJDfS4qlf8qtH+uQmuHiM01GLEdNZx1XgbWPdiTMVVw
         XSFQ==
X-Forwarded-Encrypted: i=1; AL+hErGKdwHiYoJ17uoEskM4fqPHzIeYHKceNxhr/777FG4dBm0ykffIwp++ONjuJeEqN8eve3rE9gc6+d6tFm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD6ryqGVa/kYj3VXZq35FzhrMT3IIEC4ZjlUJcIdyjg8OCTqKn
	g87q42nPl0sJt9zZFcCcXtYfRl+CtX/Qy2a7EJFaf5LmzLwbVtVZ6OreGhhBtzHhnRGbU99LUWK
	D1EFtpp/ZzeYXNZ46CZf6sPwzHOwDHaKUBw==
X-Received: from plwh17.prod.google.com ([2002:a17:902:f7d1:b0:2f7:4551:4dc4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:2c50:b0:2f3:fd4a:720f with SMTP id d9443c01a7336-2f7723850ecmr161967225ad.59.1798482882503;
 Mon, 28 Dec 2026 10:34:42 -0800 (PST)
Date: Mon, 28 Dec 2026 18:34:41 +0000
In-Reply-To: <20261223150337.65562-3-sieberf@amazon.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223150337.65562-1-sieberf@amazon.com> <20261223150337.65562-3-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228183442.3158889-1-rathodpriyank@google.com>
Subject: Re: [PATCH v4 2/3] PCI: pciehp: Return -ENODEV if Power Controller
 Control can't be read
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"

Hey Fernand,

+1 on Sashiko's finding.

Everything else in v4 looks good to me; happy to add my Reviewed-by once
v5 addresses it.

Thanks,
Priyank
