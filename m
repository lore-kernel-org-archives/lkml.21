Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698730;
	b=jSyczSlgmRXhdKoUUAyhjX0phVe0lyR5iG8WesI+bNEM3GZHdkfIB46LxXEXRx+a6Vzq
	 WzyqUSjv2pqQ/XvK0zsC5i+jMZjxNkm6vmIPHzb1dlTXU4YV1pcasZinKDvAH4qbqMmad
	 03XqJE/RZhG75e6+ba2vu+3lPqygyx2ESBfDErE3FsCwYxbT7HI3L+BcvIHmb5a14Tb1F
	 7dQxT7eZ1FUPAVI+d4dqpGsdUgGr4NxZi2FHMUZM8ZR2teJA5BsGiFZhOihnxN8zwiPsJ
	 FSyj2ChlfouR14q09DOAGqIcbvfkSIlQcjh0cc2ivZm0BPO0e+r8nyeWbjgFsdf1/0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=w3VGhHdq1lHWQdR1zK5qUeNYOGvUtSZpyI8IXfL+Gh8=;
	b=EFCf6mtiuiG8b5171k1Hf7f+yXKc+32toIVYLjw8CNVjdthHaFzIkoFgP5oMI8fv2bS3
	 oTg17CbLi4p0esX8TLZyMR45brAB/eRQS8AVPZu11f0me9lXrYXS19YH27kPiuDXeQN35
	 I0SS4Z9yrk12G8LEgNx6qsFCD7Nd2XLEgBAeWzhYbvqrSmKwrPqY2cejuxi0L9bSdX3Cj
	 wACv+4/HHoHkRn0agE5ZVGPXMsA+gup+j5VRilx4V4MhfKTr55CNjsW64whmPh32OdaSE
	 FwSyutoVcqDcTmmRxMQo0XkqYgjF4mGBkwm0TiSE91aMB927aMKdrg3yuieRbTbepcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RjWzTIwx;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F2B606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81F2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RjWzTIwx
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc73849f6fso3285508a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798698730; x=1799303530; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w3VGhHdq1lHWQdR1zK5qUeNYOGvUtSZpyI8IXfL+Gh8=;
        b=RjWzTIwxJak5YAzxd6W2DipndarVnjLz0ZxDr0A5DHFhV7hvfPxh3yRQbTCHFOAi1Y
         NLoDQ6+paXYc2iHnt9CzQgM1TPaV87mQQofESLj2sdyaZp2xGPzQ6pMMIpi14x7ssoxy
         Nc7SnNPJhHKa4yZvXwEggkhOjBmu8HOWbynJ5JIXyfZsQa1Fg94PKa2auhJgSdqu1fOh
         mN0wxrABMlBq1w0qWQNQCvsd7mXVMzt4SwIb+vgG9RhXbi/1XtKz0l7tjGOoXK9q01hh
         3Yvv0DiUWCisiM6r05EHq9C9PiRjdFU9jnBGkGXstRX1oxR9uNFwg6C7TiWG9dEkq4fG
         8HUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698730; x=1799303530;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3VGhHdq1lHWQdR1zK5qUeNYOGvUtSZpyI8IXfL+Gh8=;
        b=bt6GFSQS6nGwYjV79wIYYOiLwikVTjJZBjhPcrTDVU1NhpQ62otc+cPjP5xjT8RJE4
         ZZJ2OAWaftW6PscFIzpPIA/rW1hcttLByjnWclQJLvcLGgF74KLfUB0Ma6NQg8Ddhujq
         fo1GfegoxKUGIaX0GAJCf0mL2WDcDXafeNXpWn8ucQM+wRB2lQXXDle1+A1ISeEcghzm
         ogOFVpzrtLLwGpdUTwkMrQw6XRd/kttCNW4fc1W8InHDvMn8J7UQwRygx7ZFjqKGZHYK
         aSDQmCV1Dv/wRu7VlKx8IDkKVdw/Q6sO/85d5eyYoUGPQ88j+IMKsopNZooD9dLvcDSN
         zwrQ==
X-Forwarded-Encrypted: i=1; AL+hErHMwoXqlWvLsyJtgsaEycQWR0hHOYzHs0JQtHHJfvriWM6096/qXKGXnPj3GJjQa0zK8OzKfhRDD08dhyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaYFfj1PWl0vbT10sfxUblPQ4sqNSbqBdsNrCTMtuSvzvEYEG1
	TebedP/NHdV+HNACTOr78vj8hHskquzYEWh5vLd3Cf0gL8vP7PrwxhkIFKUr/x6UkZYDumfzADV
	nhBT1GGrkrAPICIX0Kg/aScAwhyEB2kamMw==
X-Received: from pjbgm22.prod.google.com ([2002:a17:90b:1016:b0:3b8:cf9:88fd])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4c92:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3bbbb9d8dc8mr22500606a91.59.1798698729624;
 Wed, 30 Dec 2026 22:32:09 -0800 (PST)
Date: Thu, 31 Dec 2026 06:32:08 +0000
In-Reply-To: <20261230114054.18269-1-oliver+list@schinagl.nl>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230114054.18269-1-oliver+list@schinagl.nl>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231063209.3705806-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI/PM: Restore bridge bus numbers before platform power-up
From: Priyank Rathod <rathodpriyank@google.com>
To: Olliver Schinagl <oliver+list@schinagl.nl>, Olliver Schinagl <oliver@schinagl.nl>, 
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Olliver,

One small edge case I noticed for v3: if a bridge was surprise-removed
during suspend (pci_dev_is_disconnected(pci_dev)),
pci_pm_restore_busnrs() still issues a pci_read_config_dword() before
pci_power_up() bails out on pci_dev_is_disconnected(). Guarding on
pci_dev_is_disconnected(pci_dev) early alongside PCI_D3cold avoids
touching config space on a gone bridge.

Also worth noting, pci_pm_restore_noirq() shares the same
pci_pm_default_resume_early() ordering on hibernation restore, though the
boot kernel usually leaves bus numbers programmed there.

Otherwise the approach looks good to me.

Thanks,
Priyank
