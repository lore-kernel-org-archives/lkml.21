Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746029;
	b=OEdQaT6u8GI+mjHOCMSOLk8VJZQmdaoGkQHngi3s6TMnhZ/GJ6QRW+ZQPAgyFX+gUbys
	 RPAMZBiHkc8vPZGki5yx/eebTDlN2x1lnJFvFNEJ9WOr5bTIrUlOoXDs6qaZnHdPul3XW
	 MPka/hgNJwQBMD6sjdBjC3j+ZIF+fljFrKmd0A2rh7oG4UsSgdAKWNLACr7k3Yep9nvBY
	 eo6dnxUuZFjODCzMZ60piFC3I5Q09rdNu+Ydg+t28af+pAU9JWS2YKdPADxk/THnKu9A3
	 kVjr3Yl++QTtMBw9oIurnLnpsKcC635nmGCWPT1JbUaRGNlsi4hxTbPEtXayHwDTLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=HmqHSo7CVkCxtc+OcyvV4OZyTHAmaVTqMoiga0t0Xyg=;
	b=TDyQ+NbJLtGZadkCmQyPZThewkiL9uRf50JDldKUBWeTFR0U5m8KwBlaumdKg9OC3R7k
	 nfRqtroIMXuuEYw5GGohKj00vFXK+NgvCmvFj4vbkrpkIi+n3SgAsDaCilMA4sT+Nvdt9
	 ktv4rD3BVVDc+xt7zG+Ayqi8+kG8fyJu5NDPF6ZUFXuftv+801C8FXBVqWlJOhshqecvL
	 b1+HpjxrEk8q1tNDjlMsbp9EVrNvWSbX/2SbvP6ioIZkdym02VexkkxolxjB/siJnNHVz
	 RqUK2uJZ9szzc2d+S+KY+QqhakGIx5EOdd0LFTZMLPH3W3NlaVwapB9xPULkcCrCWng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5RBlqqU;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07884606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07884606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5RBlqqU
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-930c0f9c1b1so1117945685a.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746028; x=1799350828; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmqHSo7CVkCxtc+OcyvV4OZyTHAmaVTqMoiga0t0Xyg=;
        b=o5RBlqqUMPv8F9ibld7SJUb7l2NrcoXTlvq/f/MgegnB12k0/UgagJusnkts4lquWq
         U0q0pMXkCsheRvUs0sTlOyPfRTp9bDypQ7iVBH6RjZKWB7krSZ0wCpmqAPQo4byZPCyV
         jkM+RXpGnbj0VnAO/Th3a95wtFPLMPO8S0OrHhV3DJFRsfDPEpV2ERVCKFw2rdZ730kY
         enDm/btt4O5sZYivg0UKGDfgXXdx6uovLfZ7xQOQbRJmO2YV2wYpj1x28esgqS9F+Wd1
         YK0A8Or/5SicPrXonhV6G4dOANz8kFsg1g1qMlSymqIHP72UB32uo6fZQG1gG/94zZco
         qMZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746028; x=1799350828;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HmqHSo7CVkCxtc+OcyvV4OZyTHAmaVTqMoiga0t0Xyg=;
        b=g5uTBp0M/HBcdaVUBkhjFrOopySd0brKJMPT+QpD70auOcEMd1F03D/hca46nGvXrv
         4yi9AWAhjwIMDWgmqGUD8OnljLG6yudCc9KL+3IFpMqp6wnAOT0lxMf/ZmQQY2VoAyV/
         FC/mIgHpy5oW/qWc2FKFDFAOeN4L/8EClspPSgk6btwjdo9fUjSNRMt9IidyiYU3XLOU
         9B63vJRSgXSIMXWVT+vFe7/CjZTqC/lR8GAdkr7/NGNcpazi3TgUAaJMBIG9mQiI8CYf
         3+yj8qB0n9wtNvRdLi3jAlFEFu4Cug4iQzYEs9VKuqQIJz6T9McQmgOrKEzwETWnObzf
         Uevg==
X-Forwarded-Encrypted: i=1; AL+hErEFym+kTZtesQdFt+JzH7LeE5/wJ5nfNeuprgu0r2HITvPxuWdaGcQuutYJ9ndn4HJ8m/co/+rB1yzzr04=@vger.kernel.org
X-Gm-Message-State: AB4q+uHASfnuds26oC0EEVDmpdoprgSB5JNMJm4ZdltSjYKjJi6XYBf3
	HYIGVRMLedkt0+arR/DvMzNxOZgSNrYgCDSLk0TKIsQrE9S47E/8c12aTUVyzsgV
X-Gm-Gg: AZFdTZcEEXW3UDjAkIf6jw/3BMEQ7ELkzB9o76jG7i4803n5l5ijavDXxi3mQdiAy7G
	8xrbK8xmrbx8LpfYpTdfAZCGyWoEyTp0ZwLv5WovnksYQ9yXVWde+D+uKaGVIobFG320o6gd/uF
	WI7jy+CP3B8qzOq2bGW8+uv9Pl5hmV5MnYM7EtYd2OjEmgunlrwBvdOgVy0eRWbRTBemCKhZ52/
	LPnWtj/TvgZcwqlfyWSK7a+X36qMPUQT0ZDDi4Oc5ut9d2KsB/1sOg7c3vb9s7LonqXhCgR5i+J
	pKdzmUcsCLj7Na43IJFvSUIDYEGRlh6/kxmHCmd6nTawSctRurJBgMlvAIeqwlGFIcBtYoc2jrX
	iFOSCPcLzxJeU2ou5OJKM8IyNHNQXqLU5vaWpQqIIDgmxTMX9B7silXAHxn+RTsqYEBrRpC61ZU
	lQGGLMoR729fLKI05FAbaZLW2jKs4l68SyXZNW/+/oZ2ijgR86H2SGkP0h9KBc0gyMv2AfvsYLA
	9MuuwfLm3Oj75bwaYygcYSDlfuZDVRheP6O0RSSy2ZXiJi+bW6GsGfm+eTXcAgrdck9nhaBr8J0
	eek9bWLvaDyClU+/ZflAS1m5xJlE5yzqEn8vSQbKDZvm2hGY+9IBceXCQ0/2Jndv
X-Received: by 2002:a05:620a:46aa:b0:93f:1e3c:4a31 with SMTP id af79cd13be357-9562b5555c2mr5869743785a.61.1798746027876;
        Thu, 31 Dec 2026 11:40:27 -0800 (PST)
Received: from [127.0.0.1] ([149.51.52.177])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe2adasm2851531985a.35.2026.12.31.11.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:40:27 -0800 (PST)
From: Ahmed Al-Mansouri <engineerahmedmansouri@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] jfs: check the sync list instead of lsn in dbUpdatePMap
In-Reply-To: <179849249441.1069.15992225402415165288@gmail.com>
References: <179849249441.1069.15992225402415165288@gmail.com>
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
Content-Transfer-Encoding: 7bit
Date: Thu, 31 Dec 2026 21:40:27 +0200
Message-ID: <179874602734.1012.11564801832808467688@gmail.com>

Withdrawing this one. I built the patch and ran the reproducer against it on a
real kernel, and the result rejects it: the patched kernel reports list_add
corruption in dbUpdatePMap(), the unpatched one does not.

The reason is that mp->synclist is the same node the log's own synclist uses,
so list_empty() on it does not say whether the metapage is on this
transaction's list. The new test ends up moving a metapage off log->synclist.

I am preparing a version that fixes the zero-lsn sentinel where it is actually
broken instead. Please drop this patch.

Thanks,
Ahmed
