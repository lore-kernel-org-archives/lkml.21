Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231678;
	b=RmxLMKV8SCDYsYltCs2M7xFzVHOB8+JtKUFww4IVGAvKrACPk325Swwp/gFK7hydpXiF
	 Oo3g6R23jfcl5okRIrBVQedZn3JAXo4y3pdol9L5YGra/j/4/Shz1lTxMocbXgxepZP7D
	 826pHjD9Fmvy5VbnAP8A6DuVhDa9SbiJ3hjy4UFC42xyhKiXbIIgmTqk1iE4b0dG1I4b2
	 hE8tkbl/JzgSeLP6z71Y6ToOJV8GaozzgJx2nRW3q1skf+d6e9UED53ErNvzIvgEFGBBM
	 enUbCm8ae/3NW+QTjbX/6nqPU24qqGYrWD4qT7nJlvQGSyHV0I1cjT/B7MJ76J6DBQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
	b=OAJSYEOp1sdqFWAxI7dv06BpTLB0rPslnxpbn/QmJWyIKXPv7AaCEK7NEk7H9gBZ+roF
	 f8HiEi6TZz2QV8tQcLkMKaxaFGJEd5182rXq+s+hwvLwhKqYX9IpDn5OXcDDPevV0u3K5
	 rKpBvnSaKF4gMLCymakqfKXB/3i/ML8OOgEpON70Z+c76teAEr+bTyjfLUG9fztX6LYGv
	 zf36g2NU3t9RZ4jj/69+Qv8RxM85WQUYXoqDI4SLGb3yMAwdkBm0bgJ0N8ZbOPAPfhYMC
	 zV78ojjuTnXTL8eMNhI+GzVpyiRLqV3hbdVM7BvvQdSDlecVXAvEHV0MVEij0B9zLMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="llob/f+N";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1778606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1778606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llob/f+N
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1535526f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231676; x=1797836476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
        b=llob/f+N3o9TYIWwOT47Cu6UbHJ28x4hSIZjYeP6a4z1RsQE5tvc5OVfmrhpdNviiU
         D8CrrcruSrb6Xjlt0V48AdCsHrq+HRC4Zpjnfh5L3naN1BF5IGacn58pjdfANVK1BsP1
         +vUlzr89DpcYHONUxhcLBSXB9BsPzcw2pasz18ypYXzXgaFHfxFCPpWEWJ4YHdg6lJNo
         npOsw9V3wDXPclRtSnO4LxkqgcbMKWhVfBd0wY8EW/QeFM+eyM/9cD4kCa/uiKpyhyN3
         WkeIR+apBX0o7a0iOtxE7RErTkaIOLhldrQ3y4/TWzF18OcMGMPqZqj3hF+4stg3atIu
         H5ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231676; x=1797836476;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
        b=pmCkNhv+ptThC28+C/BFeGACMMU+Pj/BAYAE15MTLJHyDTVWD5y3ormi0eXk4xWPE1
         kSeThKiwpMr2NJrVcEc+O3Z2FsfKsyjjHINhfYLwGFhWvci0fvc4nsGR13pVY2TUAH5N
         fxZXxjkbkL3EcrCRjyxcjzloZlwI8CehuFyNwT5G/NzvoFLgtSpju08OBKt9K5taGrmV
         OgyVikfmOoKooZVGeaH3s49i6IwoxFrBkzESET15Nqg9HRr9Q3va+sVqRs/SBzUInqje
         WJEQ6FZp50ZZnoLLr6CO1KvtyLKSpe30UVrcjCYZ1N5hcS8opwiLFIFsaFxFvvDTq9Qn
         7Bug==
X-Forwarded-Encrypted: i=1; AL+hErGL4uoRdQ80xhd3n9BNq3omK5sSgnCTxmbvaEnPIU9nQLSC8neImClGAOlyq+g8xBagkxF/0y7rE9DB6ps=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8tmYv8AQcqh5CLGXjgYJWUJmNUnx6Jc05IzJ5VTCEiAVpfs40
	ybHIm7QEPBA32PcyEA98dfaskLtP2+QAbf0XQvtNcm9eKgYP2UGeTZds1kJ7odvAcX17XQ==
X-Gm-Gg: AZFdTZdipgjL7sY1Ycp8NzMjS9GGcoK6M8EZHtXA33EB1TREBK6KqKi0zxcDbITb4yX
	UcsG6woBNE6//17HY9dM3V3lPFKm6DEQ5hrad0h2PplXPKWqZI6d2qEVK3H5lXSNjoS33URYLBZ
	BkuSvMKE6KHBJWwkUdT4nYfN2PR2lh7zm92TJLSPrrhfFD74iAd5cO6WIFGe0TFyHX5NT27KS3Z
	A3+S5zjT59DXtPF9s/p1BvX9ZB44/ShyfJrmWUcaTaldLjy+uM/yNyCqmnF5Y8E6imLkNIWgPTz
	iiMYK1NIOzFKjk0FjvdgrA1klu2bZAyjWsxaxYBbpllv1elEfK+m9dXizuv97oXna/8PD4RUITK
	W2AXT3PNxHrsnlTrbMhlGWv8m+bXDHIGzwFUsKIBdeX2ncqIl0YepVqvnrGyqJ9BhwX5ir1sG0b
	r3Vdly4NYP4lFspddMRjYK/JGU29Ub4u3WAeC1uuRPCinw2K7y/r2huA/RZE1sCPahI8G8Q3s9q
	fvfNIPN5jcjlPeBEH4jlTFZ5axk0O8Z9z/ZMlR+m2g0L5UySMDIPDeh1I/zoYWHqq1X9P2LH5y7
	wlA8srmcas4N+LFLVEMkWCWzpTt54piKs74z+BsJxgv4
X-Received: by 2002:adf:e013:0:10b0:492:a72:9303 with SMTP id ffacd0b85a97d-4e4e4bf3e13mr6840715f8f.22.1797231675944;
        Sun, 13 Dec 2026 23:01:15 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9157sm8002447f8f.26.2026.12.13.23.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:14 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy XCover5)
Date: Mon, 14 Dec 2026 10:01:11 +0300
Message-ID: <20261214070112.1262511-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233612.183712f6@jic23-hlaptop>
References: <20261213233612.183712f6@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:36:12 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> Take a look at what Sashiko has called out.
> I haven't looked into any of them, but there is a fair bit there.
> If they are wrong, then just reply to the thread to say why:

Done - I've replied point by point on the 2/2 thread. Short version:
five are real and I'll fix them in v6 (the uninitialised cdc/base
subtraction, the auto-enabled IRQ not gated on ev_enabled, the
IRQSTS-before-IRQSRC order in events_on(), the missing synchronize_irq()
on the teardown path, and the double runtime PM get). One is just stale
changelog wording I'll correct. The last - pm_ops omitting system-sleep
callbacks - is deliberate; I've laid out the reasoning there and offered
to switch to force_suspend/resume if you'd prefer it.

Thanks,
Adil
