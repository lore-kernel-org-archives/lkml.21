Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188367;
	b=ofsgUU1wXSFHepfVxPZSZ3HtOq2g9FlRdHLLPfPObVEGXFtg+uYY1RytcZWXWSTJrCMC
	 fqy6I9om8T6G7hNNsW5o4wQCntd15A9Lx6clEQTAio2St6bnd5pkVwIsbM1u7DCW4x3oN
	 Kj2zM6Wsy7sDRB3xbWYE4mb4GqfoPzrk9BWmGhw0JImFWkfVBnzKurcueW4UlUyjEb+0J
	 xAQOmSR1wbfc5hpMYjzMc+275o9nNz9KjDkiJkyRkEVM7bOe4g830OG8DH4AO/6hQtFeX
	 uDe2MmPAjaCZsokGAagj4//sBFPzP/UWwYiD6OOyS3T+z5bymbVbHhby4lXNr0IInQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=VmBIkZhAOJotC0vTkAfePJJSaZVGogOyWP3jWCtlQXQ=;
	b=DH/KHtGle5LDI5ZucUNjlg/Koohcho+3/WzQnpVJ0+J+halC4rNGkZeVJDYksJClgtcL
	 0RNWYNuTr78dCHH8PPlWctRiJvSoL5NRECwtpJ143bijPXyAkCIFeW/QpMOECypYGnSfC
	 aLMzIwDHpOUqw1I9db1Q3DaBlBkalxkHfJy2YyVU9eT0D2oW8aVFEWAPqfM+qs0b+mE76
	 YCrJk1ONt33Uk0iUIRRJrSDFQDx/fnM86l5eP13gwq9v3la9KEwvCLVsZLz/Czerl9Jvr
	 jWLU+4KFlf3uVjiZYeVtuusFpTApogL33XPkl680FmV8RqwZJTWgKhHLTqJPy5ZUKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICLWDJBw;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D55606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICLWDJBw
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so3178695e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188365; x=1797793165; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VmBIkZhAOJotC0vTkAfePJJSaZVGogOyWP3jWCtlQXQ=;
        b=ICLWDJBw39vE6mrV82zOD8YxCoPIAppw/MmZolR6vLtAhF7Is63HM/IsLZbG6gC20Q
         ZdZjCjw8RVyhE7+AdlJ0ED8pi4AMg2TsW+4bPJT5CE0yHBPRK7i+6TRwXDV1W5kxhiXH
         oVohLr/t8rOIOhmz+SBBtwj9nCPSuwHzqcMr94pf+oaZZWI3x4jnMHKiOb/mhU6VqwWy
         ARZJaZ6xs2F7AjjWUaZdWqPDIKvJbmznKSQNZ52ih4K3z2OxyfStId7+XHT5ujhZ2kNJ
         fToKeXOMHvXG9+EaTVGWpq+ixN7ITRgfpLOl0gkoXphFUruT1mDj15Rwr13hsRAreLGV
         bSNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188365; x=1797793165;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmBIkZhAOJotC0vTkAfePJJSaZVGogOyWP3jWCtlQXQ=;
        b=VmJ450NcGQ28KxyizlP6j+Ut6ZBbAWyr6vbLReQIWsDGbDnezEQgY7mWBfoCly6spz
         lkONDUyAoS2zujXGuEVaTWrIOUj54+iudcwSKThNtsK1YN8A0oy7bqdm07MrMvhpVBEF
         YXWlQphFlH8MCUn9DiMQCEvYtgrtLWwwltczczC9OYujfzNLR9eQfMQdAcQBD8CEWjSV
         BrPGgyMPvHd1VH6WVNc7JFw6wgHdrGbJ4aNfhxqmlc4WWyzJC0FPXwzpNicGqF1DsGNu
         yw2gtVHom3Rk5kJGAjwqMUGckOcvdiIxnY0jc2ewcrMdTnYJVFJ27IicRrLJcyq54krm
         /9og==
X-Forwarded-Encrypted: i=1; AL+hErHJ0fEF7yNX6DwZ6Eg+iq0spBe5lW5mWp4UJIqbYwKsk0Fcs8WPV60Exoalcyux6sn1iHM+8H/Eagv1nM8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hPSHKJztzKLtWrTk/z73RC/vppcGFSh5rtixo+nYM6uBGuXit
	L+oU3orTkoDt2vpnBYwTQpGFcUQnzYeQyOll0lWJJemumKoW2wb7Ez5v
X-Gm-Gg: AZFdTZdtmMOvlVGsp7zd8PYrL+o8YEGervI1l3uTUM+b6CGWB4qvMDqO8KDrIqxbuKX
	ir8/JuqLvtkhs+rT6Xw72FGqjYCtRT9lgApxl+damKT2f/sAdqIBGbyH2lFAC/i2VF7gnu7kzQc
	8lBPTci+fWCtkAkuvWkTOPMxIoDhpk6vnjWlDUe6a7zC2M//8b8pXp1TPZY2J3PCsfSWft4CPLT
	U6u8c9Z+Q0EPwEdxb7rGcxm7hRrSTI6mrP9zfbOpnS9o1q61YlHqKg4831D8HBk8MfwMyTZp8EH
	Q1v7u8432BHcu0nn8+sEKCAZdu86W7Bcc88dyMfS2FqVVxuXtdn5X9VC/zbqOGUx3aB/OIzzh+R
	Ycq7UN4XlcwlM+SrUGTtOJzGiijBrefj713vCcu1h5DavBMpGstqpHOj494A5vW9lsejwOmJlzN
	LqqRu+GAjgVQfWST6eHL35NYTbTWnL9PbKA6bMavH/uRsTiWebPchrax0C91nVmiCXZCi2iRhCB
	jxEs3JmT1rFeLaW28hFhRNINeQe173MD7ugD7PMgk25E37Xqd5jc1yH9D1owRlyIHvdekQ4gOot
	g5Ca+gtY5P/3kI/hYLQ/MYfoK490xHlo32CjNDj9mr/hOuo=
X-Received: by 2002:a05:600c:5494:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc34d523a0mr82272315e9.26.1797188365104;
        Sun, 13 Dec 2026 10:59:25 -0800 (PST)
Received: from [169.254.83.107] ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm205143825e9.2.2026.12.13.10.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:59:24 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net] ptp: Create debugfs root before registering posix clock
Date: Sun, 13 Dec 2026 21:59:23 +0300
Message-ID: <179718836385.57444.1913147376934859118@gmail.com>
In-Reply-To: <179717476572.3294.2178899359853760613@kernel.org>
References: <20261213150736.1791-1-kerem300yt@gmail.com>
 <179717476572.3294.2178899359853760613@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 13 Dec 2026 15:12:45 +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

- Discovery: Found via LLM-assisted code inspection of
  drivers/ptp/ptp_clock.c while investigating syzbot bug
  8814eb62f4237492f201 (posix_clock_register).

- Runtime status: Theoretical (not reproduced as an open-vs-registration
  race at runtime). The fix itself was tested in QEMU/KVM on linux-next
  (CONFIG_PROVE_LOCKING=y, CONFIG_FAILSLAB=y, CONFIG_PTP_1588_CLOCK_KVM=y)
  to verify that per-reader debugfs directories are created under
  /sys/kernel/debug/ptpN/, removed on unregister, and cleaned up without
  leaks when virtual clock registration fails under failslab.

If a v2 is needed for other reasons, I will include this information in
the commit message.
