Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933307;
	b=FpkwNaLVAr2vfqo22pcqmWDOoCxCh2XuCyhex18xYf3IFK/BUkVo4aEyoc1XURsvRgJ1
	 TvAinQi1/y3VP9HaEaVfCY7rJTwbZz7OBVlqLj3wPm4OUNScsaWr6dX234WHKUBaHw0y7
	 a9jvbW1kjuPxdLGBi2tnM8yTX9evy8c1Jd+X6lHMLNfs8Q8nEAKE+NnsA930HD+t+pACD
	 H160AYRYoTOum8JB/gPr+IrUBK1IQn8ZaDDAfPoGwgn+GLhcsKhbVyVpmDHS2aFs4G3XH
	 aKNvxwcwgxGeY2nFF22dygfxUdJwKvXZcYiQn7HP2gRXjLBTg9EpQNHth8SjEK4EctA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9eL506apYT2P7aTSWtxXbAQ+PAH2+VhPvCFKWD+2914=;
	b=qEVcnX7iKTlMFJIxXe4m7x0BY7lvJnKY6vStXFeUfva6Tf/Wr7JK5KjlXin5rxMtla5L
	 CSoLhnJlSoBufsYPTiYzmRQLLVSAYkcjxqw/vOB6XMp6qJBBWY5yYeij2jEcFqj3KcGzq
	 wLdkKDk/G5+HuOqj/Hc3jTm3UM+TD/GyJOC+gSRDX9HZoi8MSCPGIi8Q9UskpIgNOBi9B
	 vodYHoS7DCKD+OQSTYjwTLbST8VNWJSfEdZMzTDZ80+W9vYjWhLTrqBRbuLpjU39l6A5L
	 vAe5XPuQgjQ8GhITMugakfGHy3OYgdwEySJTprlBv6/Ju7LTjKnzp14M6eLIAJJgeQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJyAe45g;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1F0606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJyAe45g
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386d1859e1cso95472eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933306; x=1797538106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9eL506apYT2P7aTSWtxXbAQ+PAH2+VhPvCFKWD+2914=;
        b=zJyAe45gdDkJpznFHZHvdXDwf+2aivqc8xIMhcZ4VPpSgCuEIfZPpjFz45rs8rslt+
         MgO+K+Q3W6wxoUPxpdNf3j/b49RMXIz5R58WlskvMb+O2qCXyF1SWRDace7rOwAgFfIc
         lk7MG1nuWRWzC9dA4g6UdfUV9ymJGwlD3MfvnW6DJ7bjcoEcBNbwo8OyxVaPuwOpeQoz
         pPgJwvRr4Gjc0u4SgMSO+hKcli8vzo/AcYh3laUtyqYW/1rJavDtVqCjr37XY+8fRFfS
         x8+abyGZiDZFO4Ti8J0nQDhEjoxhn6fCUGONcQZdgdDsEpZL8S8DAvI8tXNe8McUvpD+
         s3tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933306; x=1797538106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9eL506apYT2P7aTSWtxXbAQ+PAH2+VhPvCFKWD+2914=;
        b=ZiPdzO4LhcPiDTQqAugLFiv/e5itlTTKlSi8wX23e5kp0njU2fzbjhFNWcRSN7mCMI
         F4HJ1Bfz/9Uq8gGeC1zvAVTlY+fo0V5InqCg6Odj2VBiPT8vT3vcOztwz+ei9vCbogyQ
         ev8+o81ftzbQIxpwdIsAW6d3p+mrn2TzV4nJO1AKWguAU0eGwIvjkXEkTuyC8L+1iBXn
         40sotF+l/+kyvB6K/PPzjYVSFH7b6y9vTv1Vuydqch3lY1RgnElLQbgv9sMZQLE8NAmO
         wygFqRkoXIG/qo2oIs3OfUOkjaCGn68Axt0abCNwqIuh7I5LPNXJchNunjKoXDg67vcw
         f9Cg==
X-Forwarded-Encrypted: i=1; AL+hErH4j+ufFqyTQKJCDzlqY9rP9b4H+WFL4iHfTr8XG4K7CVET7MX2Lz1+k5EPNBIWiEfy0qcMY+RV4SSFRsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnKF7CX9rXxdrD09sFEhnmm0crBOdOhKoKPniItRRGfjvUgUzK
	JWF7ZmegWZGu1pRdTWQ48A5PVo86zLTIfYHlINQhLi/IGpntVjwljbCdUnNjLv8EPxU=
X-Gm-Gg: AZFdTZdL7taUavM5mem5fT2nRWBruWX1jjALAiBT5cr0aklZJ7b5mZb95GQJNNuOK6b
	wCvig9tzc7fAtgqdoNk9FosJMjOwQhIab/Bd14fKuVNE35tp+a8jSCmwNCZ5/Z4aVqwXilPyILm
	mjlygbwwdnc4mlDMJsAoMjrU+ZLOu9FaArUqQmHUsbwloHQqZXWN0kjW3RUlf6Beqp6Ykt5swDp
	W9u5BJD2rooEeDaQaox1Qr2/0AVeGQducXU16jssxibTkWRiV7wf/wVisH0qhfCo+iKtbCe+lau
	WOwn8+knXkD/fY6McSueDaBVdORZXcaAp1W/9vJGvV5XChCebe5MWRq3L+MpNiD0Q+JdqpfHe1s
	bdD9JIIWzlLbzCuCuuPbbiwaQ1iic8ndj0Kf3D6OhZS3Tm2h7TLcKiuA7SHtWkwD44T/YKXUd48
	smoQaIjdF6TUFjtr4GUgxibpMncobF/LxOLvyQOUfSLpM3Mw8eloW4fsCgNOxH3kjMnFMJFNtz7
	8qrU8rqBkAqghfdeExrzLzcMFeIka3oTEKKTDfogmlaB6M1FmbExPtQFzcxT1rHX2x6zO0AguG/
	iawTOwnXNqMSpSW8zBucJ5pa3Z+Kf7ZYLnZYhFukqhvqJyY=
X-Received: by 2002:a05:7301:3d0f:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389e3d6a4b5mr78056eec.3.1796933305529;
        Thu, 10 Dec 2026 12:08:25 -0800 (PST)
Received: from penguine-hp-laptop15 ([157.15.88.34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e35bba78sm414717eec.25.2026.12.10.12.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:08:25 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bluetooth-next v3] Bluetooth: btusb: Fix RTL8723DE warm reboot
Date: Fri, 11 Dec 2026 01:36:40 +0530
Message-ID: <20261210200640.24861-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203053310.7542-1-shindeswapnil028@gmail.com>
References: <20261203053310.7542-1-shindeswapnil028@gmail.com>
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

Gentle ping on this v3 patch.

Meanwhile, I tested the same change on Fedora (7.2.11) and after
upgrading Omarchy to 7.3.6 on RTL8723DE (0bda:b009 / 10ec:d723);
consecutive warm reboots recover consistently on both.

Let me know if anything needs adjusting.
