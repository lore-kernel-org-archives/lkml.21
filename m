Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616578;
	b=q65FnQc+goiYPj4z1KMjOP6sy+5Y7cFT+3J1WSoC5uQqzAU6hzw3Nf9qdx20EHyXnI5X
	 V69N/Wcpm/Oq+WKMjux2wtsjVRHpzvhRnfu9OScGFxlFWK/Z9ZRe2GFAWU8dPmGzt0FaR
	 u6dkI6SV6ISjnEI9GYyoLKi13bR/WDXHBY70L0oga/IBZimsir1g+kolblEXokX5aq1Rt
	 2pOH6bPRxNeTfvdWL549Ui2IbqkDPLHIG8gO7SvUlK7DHuwAz34ppP1rzhQ5/1fEdL64d
	 j04F3X/QHql/yyRCboCiMHjEyc1vrb5hD2V1vM2j+iMrUOwM+0XE4tsguhY7m/mOaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CW+kpdxq35/iEjZnk8NAjoHa1qOJZQq4BS0ogpNc0jo=;
	b=dEzSMOhwYhV7OOhjb6aUEN2qEBnxp8IqfmtKdEiE20tbnq3HXqkj9W9AVt0onGbtz3s3
	 sAZvfIKUEo64EDTHPow1IYZzFghBAL0CHYHOvUka9UaRKg/P8qiuYOrhI5WfK+Ut7zxOO
	 VN2ZAsgdskBj8y7xyr4Od+xUPo4wu71ePE2bzswreyDdpFyC1b2sB/PalPUMuqib9i+3f
	 XKfPxPIhmNxgEtfcqwJOpN12hjpgh8OjbJJn3IQ7j/lE/efiNX6xodQ5A6fb4s9KX2SWX
	 kfRhDL1Z9rMMVq2CfO+7e3KElIAzb2SrZLsKU0NGN/rEobk9fDrNk5TcIZKqfLWwTNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="egya/hID";
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405DD606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 405DD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=egya/hID
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e798e36558so613657b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616577; x=1798221377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CW+kpdxq35/iEjZnk8NAjoHa1qOJZQq4BS0ogpNc0jo=;
        b=egya/hIDo8Oz6urf6li3KL0Gh1z21HOcG/kM64MQIk5m3/dtQASKQzYRhvMmHKxY7R
         DqYjPJsmQC2Q9yJYBg7Ns0KB/NOO/bDRILrDhzYvLB4FpARPDWxtHQdUzCsCgtHsgQu0
         6A47GtvfrB+Un1p469JiwYICfRJRcoJyJwzpF+ocmSfEjB9przR5Wv5HpAmNILxUS30E
         +gQi25pTxOUBIfJMYetGsu6LViMGCfvd1tVIrLHggoK2OWbxUb35v9vSwfMcqyniJAKs
         hEX/w4NHHGf71vWSw6fhCc7M+VXJ1xNeNxMUXYC29G2fOStdiYdoRgJPmzik2DQe7w0H
         /t3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616577; x=1798221377;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CW+kpdxq35/iEjZnk8NAjoHa1qOJZQq4BS0ogpNc0jo=;
        b=c796v8pfyPSyDbNa3VO38htgjqqmx7LbLhYCZ/sqg9sfGwEkp5F/iDZFGii7OIjOCL
         kklkX3bFlcXijGxYW1YvJV9MnEng/1awKrR4ZCFZ/ryCwoypvRfkSZtsQvTcTwle84Nc
         Rp1REjIpvTbO5uO09HfzKxoeh5VqzMhiJTxDeATlg2imQ1xPK95GgD4yzCV+XMCtc0qz
         OFg0uY4cF2WnCswbJiTufeChfAbr2U3eZbdi6hhTdy4g8Br7tiHZb5XSoj/mDPRAyHWX
         PKCdqDM6g/r2ywVfv9wKdyBr7rIUcWAETxvZHrrAlxqjb3Rri4zVBCF9BcegQycxGTOs
         UQyA==
X-Forwarded-Encrypted: i=1; AL+hErHLHRD3XwDOQkudtZcPHQcFUFFAOAP2rXbwCBknxjsFeskGM45wQfM/DuV4vh6XDmDgEwbFX7sxEnNGwrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEa4tMlGWUhDIw6sYakvG1fo0B5nRPl1Qdnsv1XLKBbiAFQywa
	F0+hb6B+sxvmcCQ2ELW342m4VmsEAffFhxOxmignj23e1U7053qacgT/A0C3Xz0kSAE+rlHh8hv
	sViBSCVK34koJwzgO8zsK0kU8VIliKOLGeQ==
X-Received: from pfnu22.prod.google.com ([2002:aa7:8496:0:b0:8e0:9cce:d05d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:a29:b0:8e1:9416:8b2e with SMTP id d2e1a72fcca58-8f2406fa63bmr479663b3a.5.1797616577376;
 Fri, 18 Dec 2026 09:56:17 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:16 +0000
In-Reply-To: <20261217195004.1541-1-ilpo.jarvinen@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217195004.1541-1-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175616.1885810-1-rathodpriyank@google.com>
Subject: Re: [PATCH 1/1] PCI: Fix too low head alignment due to remainder leftover
From: Priyank Rathod <rathodpriyank@google.com>
To: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Ilpo,

On Thu, 17 Dec 2026 21:50:03 +0200, Ilpo J=C3=A4rvinen wrote:
> The remainder cannot be used to fill gaps smaller than its own
> alignment. Therefore, zero the leftover when head_align has reached the
> alignment of the current order.

Looks good to me. Zeroing remainder once head_align reaches align1 stops
leftover >=3D align1 resources from incorrectly pulling head_align down to
1M in later iterations, while keeping valid leftovers when head_align >
align1.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
