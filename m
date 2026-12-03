Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320174;
	b=yHrVLxEtI1gg5v5nPpslyyUuqpCPM2BmiVz9+CudXeYfQeyy87Mky8bluhRovUtghk2T
	 dDUwhFYXSuLKCTDhGI6fUjhXow9kfyaNC4fmsvJ/T14PNr/NPIMde9kYVD57w3KvfcR24
	 gUUF/KSkIA9Mu8PkUozO5LJJSZNNusQtoGaAunfto39xzPGpndlioPZkcdq6kuJvWIODo
	 M29XlQfiDel1ZdokmMBNZaaz5AIzswQ3H1tIBiwOSraodxBNNTza4uVvDMjdJhZkx90eR
	 jmN1IJkNBrJrp73Ruxb8NnHJVcie14r3rWL2TNM5SL33G6xAXU3mvUSSLI7nxh/6xsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320174;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DQ7AHwZ7ofBIFr40kk4gmsE621wch5CLl4e7aPh77lo=;
	b=bOPcb/Viup/5KMR/fZfgT0N0uJyJxBUSTwQLp3XKkGX+cVEwE9frzTEd8LhVVsI7AtOp
	 /t7LxClgeV7887Niw4E4ihXJEuw5dCVKpie1dWV+sZ3zY6hYvJdT9lzc9DpdvneiYr1tV
	 RcwH6Pz6AtUrtL7j5o+kQ/pKTSW1T84sZd9a/PqZGUSpZKnMvlS4VWv2XLKQIwyuWqMOY
	 6VfGzSy8IG2YclXAmXU2UeRPP7mGqgqvkNRyvFzI+61qDI8u1ycTKAK4XhnjfbPBPoYLX
	 cvctA/Fhm6zwQHpKGpEvEANYJmLqrq2aFH5o3s7EffW4n9f3pjU+MTizxixAI46dK6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=idkmanager.com;
	spf=pass smtp.mailfrom=idkmanager.com;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A96606A682
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A96606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=idkmanager.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=idkmanager.com
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9906870a9baso6982770241.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:49:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320173; x=1796924973;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DQ7AHwZ7ofBIFr40kk4gmsE621wch5CLl4e7aPh77lo=;
        b=Jl4Qv9gAM3SZmidy6eCsHtU6LnEpiEpE0oQ0vKa1SkydQ/gX4G9XscByNJeEg+X0jv
         iy4ap8bcOsbs2/HcWubU2eo39nwHQjPZm5+qWr4+E0Qm7XdQFE+jVv8jxEy9AjqgEPFF
         Zpdwa26U2v4/j93fSHFyGb8AzYdYvbjXEnOy5/nhE7QzqLSMWNxcx4msWhAiE5evo8CA
         MHXIQ9bEX0ccv2HpCDbNQ9zeQitrKT0wwsHzjB7Yj0J/gOkR6SYFTKiBBa5czQ9A+KdD
         7RA0TN1eyjQFkQQHliaL+6jrO8aZevmXY14tEKU9ZwMGtefFzriYtMVY3Z3mgwrc1nMh
         y/5w==
X-Forwarded-Encrypted: i=1; AL+hErHo/iiDDBKEQPBs2MJIlhYU8KCKz+8JQH5r/QnBH69QFToBwnOjSWJDSWFeL2YCjdxO53M6BXyKtLYDPqs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SoHEg1rK4Y7OMzFJAz3eqdKruDy/WFsXJLHf/7e1noLLzLDhP
	uB8ssLfcCmDA1UJ3MLK5tLJtiBV96nwrFVnSY+afMm4aKaR3+SX9LWuZJsKtSB/wVf8=
X-Gm-Gg: AZFdTZe6PQCHKqf7IQsLLLpjHvfk9hi12Eb7YEKoeDO39+bqDk4GIEnBTi+VgXEFB6s
	kvE2Ps+onC80CzNtj/LhLSvLj9CGit/HcogQWNjU+nJNiIDrxb8AMcbwmAdbVHjKichypTes3mB
	F6xrCwGhz3l3nkSzNXqc8mmPHO1cHniUlt4HxHSPwOhs10RkywVLGGxduHd6GHLZn7p8KCC7Ykw
	lG00SrTXn73fEkGa3koVo6HzZZX49uY6OBD1jcSsS6AR8Hnpxgom5DI1OJ90KgL3T+GIluM9nC9
	hX/bRcYI4jkQb4WRnxUCifH7voxiZ3+7EAXTsg2TAfo7C38kc+ExwJzCN1sEgbulKdZBFCrdiFm
	xm/dZSiBI6b3+gcKH4KF2B1D81lxJll1mRBwGbRYPiAQaBqNy2InMigNiVeV1TXjLrpYpn+XdnE
	XKOWFy6vq4slaVLe6GR/WZnRbeDJzyEYeaPUNEn2q7nlw5jwNfNf/YYOSLbxwDvRogAN6SHAGbU
	dqZTB5D54ivbjsgH7iO3spGCEV9j4ptjkTSjUCuJpAPM7Rza/QMDQ1rLM9klx1MOvmzz5+BH7yV
	Z0IBSBtWCPz72HafK1t1TwPa0nyfH7otAvOOE+mPxrlVPrsTD3lZpqcutwN69oVGBvKsTJT1K3I
	BTyAXr1E3
X-Received: by 2002:a05:6122:2224:b0:5ea:d03c:f0cb with SMTP id 71dfb90a1353d-5ee8ad120d0mr30964252e0c.0.1796320172950;
        Thu, 03 Dec 2026 09:49:32 -0800 (PST)
Received: from [190.160.10.70] (ip-59-153-47-212.alfanet.net.ec. [59.153.47.212])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm10430879e0c.10.2026.12.03.09.49.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:49:32 -0800 (PST)
From: Ing. Alfonso Kuen Arroyo <gerencia@idkmanager.com>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Ibrahim Hashimov <security@auditcode.ai>,
 Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org, mlombard@arkamax.eu,
 Kenta Akagi <kenta.akagi@linecorp.com>
Subject:
 Re: [PATCH 1/2] nvmet-tcp: match the MAXH2CDATA comment to its byte value
Date: Thu, 03 Dec 2026 12:49:30 -0500
Message-ID: <179632017073.66064.10837154566890371388@idkmanager.com>
In-Reply-To:
 <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
References:
 <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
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

On Thu, Dec 03, 2026, Kenta Akagi wrote:
> NVMET_TCP_MAXH2CDATA is 0x400000, or 4 MiB. Update its comment to match
> the existing value. The constant and its users are unchanged.

Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
