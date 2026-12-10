Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914552;
	b=UBgqsNjzJoBRXcAXbhoH58GnMQCT8WVWPw+/b6cMZbLNp5VocgGNwJFmIoNvLU5ZeZ75
	 ENm4L4K0PPnJmT+SCImv4GGZ6d/sih+egG0MV0I6iHEUG8eISWhRqgxFrXM8nWY8G8esG
	 8Z87ZgDceNv0GW31nVoBdTA9ob6rqeKO+HaEilREELV4rmnQJSovIt2tvfakHUCCkrug8
	 nky4uvAbLDqNi2Mvfmj0zmB/K7GKKlX3ogc5K00dBAFqgLXeTuMFehEma5RKBYADz0hWC
	 AeBkdRxLBC4KSTcAv+6c4w83gYQR+1nzF+C/c6a4NhZ6n4zvsXH6zG620jvKmVkSfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=vrCxVtD0eXcqkligAUaV1EDZ9WYq6w8TXxWc/QFbwqg=;
	b=ZUDYsW27SCG4EGD+MiJKFYtnZG/Dwk+uLMK8TQRE3DtiewOL1m4gijFBBlB1pz2Jk/n+
	 NV2+y6TcA6GCNKB9WiC6BuxfK6FAO9d2WD62N8nZ0Q4tb/u/eWTIlZ0QWYD7SCt7aTKMo
	 8yK4PNrbG3dTZR6Xr8TgBIGmAWuNqZT7QMuYWXzhL5qL0XmUiUpmqxdfIBFAd89bAkTbc
	 4a8PBmvASAxbwSYFFlbYpRET1wz+flYRBth2WcLUyISVmVng+3cF91xArtQRynN+tXC7y
	 T1ky7mlknN7z3g4c+0SR8CQUzVbyrsqR0Cjyw9jK5q//8AZ6KhNhVLEIRT+mXM4Ydqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=0Kic+x0C;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4BB606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4BB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=0Kic+x0C
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b0082525edso6936691fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796914551; x=1797519351; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vrCxVtD0eXcqkligAUaV1EDZ9WYq6w8TXxWc/QFbwqg=;
        b=0Kic+x0CcutFjeKKfvLVkDQfS1AHMwdbIWQpzNuYje0g+IlJRD7jBwLxKxi/LH+hQa
         LRqqwlX6eIpMxqBC7BTKXdrPzvqszZLw1X10g0R63QhpcNig9HlBnrelaCBShp5cuOuA
         dKO4X9ihedplebRhEfwTGijdYJiW8nAFIr/rhUQXjFeRditkoX3RlwoZsxy403ALbYVs
         YxxfyUs6H4ZsmhKlrUeGhfmLY4XGptc/feoDuK3rwE6IeFH3TjgvSV5WZQWgEullYvkW
         QX2W9w87V03nJyLekXE7fbSAv6bYNWtJ2sNIBqberhh5tvUQjL8nO6TD3TECEM650ofm
         0ztQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914551; x=1797519351;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vrCxVtD0eXcqkligAUaV1EDZ9WYq6w8TXxWc/QFbwqg=;
        b=jtH6sAXrnOO0lJHI3BZYUI6fDk6z8H/ASQgb3PXT67YA9TU3qwEuYfD55CF/8gDtLm
         AJnW4DRg5Ms5WLV+7f3i9bBxqQSkWJvr4DiChtp9WshcOLbFi+mpiuFQPFEjoYRkkv+J
         qfMAqOH+qkIMvfJCYWDV8e3qrkYZ5eLAsuZ7z91bsDP4OdwBgYbTzi02LVl6kxSp9aHx
         cs/VUDlb/p/OMTZH4cFIwbGORd0NeYSCB6arOHHMU2ka4iJ6rQaO9w+7Dn9LXKO14ssh
         IMfkNz8OjvMMgIKeq4cU6agMaj0OIWNNCFl4WDSI9CsJZoYM7kDWq23PJpNfcm9yujS8
         vIWA==
X-Forwarded-Encrypted: i=1; AL+hErEJMxtaDbD1jrouqSWyF3n3ddn/ogRK9WxVAW2dI5Ij4AmOfuQxJihth2c4WMsL0JBbiE0suGjYy4Ekhhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQRKYJHC1FxhPNi9/ccEvKbGPyeD1zr7tMRXJNe1lTnIgqRGSg
	/K0dZhpaX7hMgoq+xE+WJ//b5x1C/59GjL1gAEk4RW4VmwNyFe7wbo+4BuVeZm3t6yj3C52Wl4d
	P2nhlWzQ=
X-Gm-Gg: AZFdTZeQHx1MvHwAH7C5P7VBhyikdzhIDXkpdotnWdfPN3AzdG19txETbY7fsvNLwf0
	PFOb+dYXaKOnKCRJi6zWksIK6397juBY9gwfhnx+tK3RSMOWWp5QEVcrn+sXKUiamFo3IiNrtWS
	s8M8LaY3RyAhPXNzc3hEIRp95Cr0PSeacz1q+c6bFlesMc3yRN/wykQLUoFHZonFT89rzW81pJj
	ODjZ6A56mtVL/jvsyymTUVgP8XFSratbSH428FZnDpFZKhYi8yD+WuhXnujn+CD8faouruH5txo
	bGG7ou0Nx+x1ZkpRuFNXZQUS1KKMcPxyHBB1+NcB32+jrqj5KCmSniguc9srThs4oKDWvu8dCTb
	/asKVdXpjtNGmJ0XkOrJ7itgYT2fh6hH5VAHZXcmuLmKmq6D2SGS8dO+ne2WxqNI3YkX+/O72H8
	RYgZXJrzC/FE2fv5+hFjv5P/bm7noUWnaIwXnceG+VoInfNrk0MQGm0gwwAPPqfNGfbJ96Mg/I6
	KoZ9z0OJburYu8Mmv5tJvs80y4vIh2+FaNJ9vOSZvjEJzQGhYiVq0hYgrCl8BOy5eatjeK8Yz7t
	b6IRbR2IuAw7edsdHulnRyGHpTJm/TAJDHSCHALYI8ua1aBHfKe7YoZtiB6IFcxAM+4iWmHD
X-Received: by 2002:a05:600c:c093:b0:4bb:a5e1:8288 with SMTP id 5b1f17b1804b1-4bc0ed27e28mr91594105e9.6.1796914539190;
        Thu, 10 Dec 2026 06:55:39 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm90010555e9.15.2026.12.10.06.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:55:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:55:37 +0100
Message-Id: <DNH51IMQLSGN.2ZB4YGBTUTCQN@linbit.com>
Subject: Re: [PATCH v1] drbd: fix use-after-frees of disk_conf and rs_plan_s
 in chg-disk-opts
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Binbin Deng" <18983559317@163.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <christoph.boehmwalder@linbit.com>,
 <axboe@kernel.dk>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20260922150104.156635-1-18983559317@163.com>
In-Reply-To: <20260922150104.156635-1-18983559317@163.com>

Sorry for the late reply, but looks good.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
