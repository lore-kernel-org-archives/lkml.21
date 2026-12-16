Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388116;
	b=laAAHahSvxTFxQMVZ96wh4KUViOaCh36hwSSY4zkW3dkdnHXbPtLY6NxwFcUmSLCSz6T
	 DXtSnYYFtybo78enYulMJvih2w4aocnCD2tbUJY6xzZUThUURLdlkRA1NFkMJPU7ktq+t
	 qB1/2ovMUBihflA7BUhBDA1wT8bn6dzLDkWEgQlr5TMrnHEHPCB4fzxoB2XnXXvzQknH8
	 AUu/XOkkCy1iAGEG7gqIo4FOJe07pjzzuC+SPgU67L9FRIKCWbnDUm/i+aQfumrbtxVK0
	 uUHJXuP1g6TJZIUbwUoQaSGtNTpF3z9d1KPMNAkScpiaaIrewwQfYcwP9SEluAcOI8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cdokg1d4EOsU9/bFFxMNOj3TjL6WC+eMVW/npVMstLA=;
	b=EgJ3iEtYNvP/n0dUOXagFjRSS//kDc7/aaH2tNzBLK3e0Dut3W3tkCMiV7G1qTG8ykX5
	 7hYf1wMl7Qw7+rtSQHCcy1cJG/7dPl+S3qAdj4MG7YHCmv2bfZIp3jluFZbK5m3IvJb44
	 fjt65PRf1c3jdTHWQVdqk4IXSbrjUTgqZA9jV6Oosq6Cji7lwzLw30Cv6RtpugGMQPWRl
	 XHUQv8wNaYnv75cjXXwoHUtNCnV2or0/IXUqbwLhJRmRPPHF+96yQQNY93unSf3iv5FKa
	 PLEzO/D0w+j+GOs6qM3ZPFVyMHnPj+y1whnLa6nd8KA/1aun9sU6aXuIY2XCGXTFr0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lojad0eD;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC55606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lojad0eD
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db763cec7so1300243d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388115; x=1797992915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cdokg1d4EOsU9/bFFxMNOj3TjL6WC+eMVW/npVMstLA=;
        b=Lojad0eDuvqq5J++91Mu7FY3WlLffBbtOm+P7wS0aW9Iw9A+7xRmfVEtNdGkGMBPTT
         E7esJTcNlzKlUp78lWy33Va1Nz7mmDeqrJqAqzfPeiCvnhQ/1QwHS1uBnDtMj6Xp3P8d
         eu1gj1CltOPRsf6Vc6WarUw/QJdDSyc2yDC3f6C0DMfea2+78xUvz+ddNIWIXzexxCbi
         UX1JLl1AuPSt6PDPJYAitvZyAtnnPZ2UOE/PJ1PnTOwR5wb/ICNX4+iZXHdtmsKZzmRk
         Mcj5MebwHef71zXeZYmMmRTiYhxO9Jgl2GvTXJmmP/pJ+bMxTScl7wZU48OZRuWbPyyH
         sGtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388115; x=1797992915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cdokg1d4EOsU9/bFFxMNOj3TjL6WC+eMVW/npVMstLA=;
        b=kMUwEHxa1ZBdHK76LzJSNmB4GZhbGwCBSCECisf3USYolZWCl3N1HMqbLhR5Cwmr6D
         5BL/cCxI9D94Xcx8fwArOKx3rv/8u4kbjCpwKpaPL0GFvu6/CMV4j6o9NOMk9kVkhl9+
         O51vrfTAATMm2b067qh4wbx/420S6RJkVFq8I/rX7sLvQQPqK1O+NzUIkdMx80qfhCqo
         htw8LHRRxDS1BPBRLieyMRmUufl1WtHTVxjILXnB+QkvF8uwkLSw0MIZloXDrOwiGXVs
         vyVEuF2jqCzEzHnPlPHPw0EiOvNWRXghGl39SjU6ZNc+1Rgfe8gsp9PMImpepYyOlfAQ
         htsg==
X-Forwarded-Encrypted: i=1; AL+hErE/eEScE+PEHGc9WogVpDH2uGF6rohnbPvSR6q6cmvxrkCdeVrV0ttLDtBWXXkCnNq+EMySalEwphYTu3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBpaP7Zs8SgJoetzac35ugu6Ywgw9TB9qZLTd4PESZnFeeX/yp
	tf0Ip9ikS2lreTMhTa+8i6I28/c8EaNCjTk2jG8uhEEL0xOzhf5zQ5jY
X-Gm-Gg: AZFdTZciNNMZ3aX9Vj0CvIO7dwGpMO1aMZU7nyVdqSObY0v+WVRz0n25+PL7d807GlF
	DxBU9g+MzmQiw+w84oMBjS9nasriqjGYO7SCLvmSE7RqmRVkd8F0aaMB3bjzVlXrzcCR55TCTF8
	ClyGJlbtwFgUIWlHpx5lkhfPbw0mpezyweaowG30ADBr2MeObPcO8tASzORJxg0q4NPclve3zVq
	/+o1Wn4GsOzbJHCHYYZEm+aae/jVQhy3kIVLYLpIbB+WUx61iR/j0K1QtebtD21KXvGMLgBarkC
	Bp+YeyynvGBzFNcO592scBg0sBhEW/r5UYZ0g4JeyeU5yETaXTGBtkV9UjsNoUzN9u40EnfbFRk
	+WTlnQ/5ElFfUz5etVkn2G9xG/SMtFdp31Tp4ZU/zoaev8I0bhBrQB2lddJ5bc8sI41syG57rsF
	S6pjFW+BsVrGI6lpglfSvYgb61ElAL21+++ohgNvuG8PX3s10R84WC4r5sDYzabYZLJ3quUGn6h
	5TxMzTOk9fezuWH6tKrc9wuZcUj/2CM5i8V8JbquSYqPKM/qLTbVBlprEZTJZiz71KYKv855Fh7
	Ne0uLeZ8ef4c4Cwv9gwNQ+2PnQBJEx3fGB9H4Sog0o0S1S2HFRF5SSTjF2W6WKXrzs1pcXy5KhY
	sK7L1O+3Q4FjUzhhQp09WEdDOzS4aT/DlEqcDz805N6DA0s5rejNKctlfAVYZbW4jc7e8WSDmhz
	XopKF1GcIcL2onRBAkZpM8wi44SyJQkTMsPmnsFq0sDLC0bBywW3PIncHQGFGaGAa3A2nGVmw++
	EvBNTQtRQoU7McnkNc=
X-Received: by 2002:a05:690e:4848:b0:675:690e:e6a1 with SMTP id 956f58d0204a3-680a44dc266mr217759d50.120.1797388114545;
        Tue, 15 Dec 2026 18:28:34 -0800 (PST)
Received: from localhost.localdomain (104-12-105-135.lightspeed.miamfl.sbcglobal.net. [104.12.105.135])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433958sm17947777b3.11.2026.12.15.18.28.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:28:34 -0800 (PST)
From: Jason Perlow <jperlow@gmail.com>
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robin.murphy@arm.com,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 00/15] dmaengine: arm-dma350: Add slave support and Sky1 integration
Date: Tue, 15 Dec 2026 21:28:33 -0500
Message-ID: <20261216022833.40099-1-jperlow@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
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

I applied v8 on top of v7.4-rc7 (needed -C1 for the context in patch 3) and
built it for an Orion O6, which boots with ACPI. The module loads, but it
binds to nothing: the driver has no ACPI ID table, only of_match, and the
CIXH1006/CIXHA014 devices come from ACPI.

Is the series intended to be DT-only for now, or is an ACPI binding planned?
If it is planned, the controller on this board also reaches RAM and the
peripheral FIFOs through address windows that differ from the CPU view, so
the command links and FIFO addresses would need the platform to make them
device-visible (dma-ranges or IORT/_DMA).

I did not get as far as testing transfers.

Thanks,
Jason Perlow
