Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914639;
	b=LiiboLcQNgNZyQYeXDw3tSHArLpyTGNEr95Yz/iW3a2+BPNj5j5YNGS686ViHYYo6Z8B
	 F1TiZs34ZTMOr0MrYoozlt95CVt3iKiNPMP6jE3gF1PtXKyCgCgZHG4OB6j3ac8CJGIyD
	 365SrJ/X/W6Q89NN2RXCFw9ozYxAN/5zjG/kqTqrun+78KxxEIand7LBrfODd/pj/EKXl
	 O05TBEsXSvrOtZAhBYZ3GZ+o4ITDoXEnT/oU9xU4TQa9kEa3LYeTIzxCTfHDf54RqQVZe
	 hKmDwsUe3FmQierKsaTg4VREARXxBjTSai1IYcUzqO8GGvGUp1NPsRNtsPrXLd3X1ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+obB8vyL72h4HG2qEAXA1vcXusCTus7zZjrbwHzgVtU=;
	b=pY63aNQvvfxA1C5inlus7pmbuFnvuAWECUw4348dHPJBW0x8LAZtyA/CmDUVM5HDGzlk
	 rpr4OH2T6MysFo4KGAjGphe+M9m3V8LLr8wHpJma1JmqJPj1swMvu2Ou/B2E14AEkdTth
	 jipz+1AQ/6+vX3FREoTdFUNovHVuGBLxxYaYtscRxbTz5Xp/aPkgm1SH0pMAtxIMjSXVE
	 oEctTW2ykFwKdvMJfAk+T047xSf1vxp+L9b4gHcp1tQ69NHeGaWGowufDPzgNBL1VSH3/
	 PO35X8xR1wEfY/TpPGkh/KR+DMbxMgJT914i6TgRugyFOUDuBfHKwdJxe6D6T2uF0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atZESk0f;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DF1606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DF1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atZESk0f
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-945e6d9ceeaso215131385a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914638; x=1797519438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+obB8vyL72h4HG2qEAXA1vcXusCTus7zZjrbwHzgVtU=;
        b=atZESk0fXXpVFY6O2I9cddCynQdZwOV+fg2laycqVC6TZOdKgVtXuFPiRCKe6ZzVaG
         /Q0M64up0fahcuJtngkmUm1P++HnP2KB0eC93T/90v7KvGNGV9Aj4pkwEBz5r+qBwed/
         YWmt72lzPtXQ3xvxSsjkIyGhQF2iaAZDM1iJRxpqzvUAxA08wChl2o+2i84NRxBFzAwa
         3r880aJ041jC7ZlDq7q4hCg+514AJChTZVk9IXcZLZRous9LDjK2ewIwRZp1GjT6WzEL
         fzhJ654p1JHydG/NprbWXwrerbD05Y02ssyglrUHrmG8HZ6uFTIlIN1bTXVB0pUTKxHh
         81Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914638; x=1797519438;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+obB8vyL72h4HG2qEAXA1vcXusCTus7zZjrbwHzgVtU=;
        b=ukzXmwkTtb751GyvhgmxzZ9BSuwZQkJwt1ZaBnWMXYToAKmzZJwvHA2Xms4ZMTeOEb
         5jbR3yfPqfeDKMfBE2oHs0WerxeV6ufa/hqppqeHc6zxFI1cmBoGayB8OuUbpTvNw1S5
         bomdUETUFmU/fXv3qs21dx2c5RqPVzm7E+xNJNR4RNrqTQ6/I4j9VXYx9Jc10R3rzxSD
         AfPySyWthF/vXJ7MRTIE+fae0ZPSeAbJ6ObMWQCnT0Lh3AHqaDdV6XONUX+4yNDICliP
         DCfISfGkztMlY9mgfkZCMNw92qLv2a6qVWE87Js2RMy9ULUhU2KJRcy8hawN27GC4Pcc
         OlpA==
X-Forwarded-Encrypted: i=1; AL+hErHaZdr4bw8OMPfTXu5TSx2M9E1/K3JWiqMV2wRorBtjXwcO3bZZ9OCv/Rk+AVERhVlGXL5paccMeHNzzRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFxEJfQhFED8C767q/O8j00YNxsAWUgcdrOqg1VwTpzezQ69o+
	gEk+0FmRLbZwrXyCENIu3mPpuiKJ6fvwluqhi3Ss2+n/KStBkaFRESp0
X-Gm-Gg: AZFdTZfFG3HdE3Bmmb2SGGjt8i0nahX7fM9b5uXBn2aTGOSmJSAaygBkQ9RSJ8zabB5
	QnMSWaLRFcE5JF7kKOTwSlAH+EI7NM+p7h3HNAfIMXNt0nZ775wmgX3QyLvhuHSB6DFyON/D3fv
	CX6G5rdLBoinUppoSZ0E4Z1n1/6pzWdma3757BE+8eo3eYe/8R8ZET66UPzPsslbtoC68P1iEEb
	7Xdau38O8b4x5dk6Di5sgXBAkVDTBfzuWZVV78ukU3bf6dmMWR8oWcyGxpY2bip9TQgmLgdMRkt
	M4U559oWSIOAoMl8YOENtmhPwJVTh8H8f1EzqW7qu13cNHmL0bbuzlHMO4AF22eYMLzzxV6MHmb
	UiciUx4CtFvdLI5bxB52tNLneb+sMpiBFF0+oWLug/FqYWayknRTDQH6E5suLkgr7pxhOuI06iJ
	RaDgX1204MyeR5ATGkdRAkUu7jQ/xVJ+/q2pPeDzVmVyrRqIXL0M3QgiQKEkKI5Ny7jch7e2ppP
	gi2RNZAxgddvK5pGqb6pJ45FykjE8CzCzgLQGdgUwRyrUrZUWL7ZuuXQCDWbxuzm5/DWQKP3x5v
	FVHcWIN478DTgVwZRcnZiUbouNuXj8C02dBcWUnB0NVD1TYSnJz2EG8hoJzFhvfF1+3XMQ5CYtn
	yt5P+oZvJrEH0H1Ozd83HX9QYQrRx/deKVAlCjCljJfiL9ANITYy5iWvhNnsAdUYpDhYkinz+mj
	/YbRHrGUO/gK432NAi2aGuEfAdRw==
X-Received: by 2002:a05:620a:3944:b0:949:7069:3f9f with SMTP id af79cd13be357-94ac2f69f13mr1078772885a.41.1796914637764;
        Thu, 10 Dec 2026 06:57:17 -0800 (PST)
Received: from zeppelin-x.sky.internal (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac451f62asm453532785a.42.2026.12.10.06.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:57:17 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	kwilczynski@kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: Skip the empty CFG1 window for a two-bus ECAM range
Date: Thu, 10 Dec 2026 09:57:14 -0500
Message-ID: <20261210145714.321146-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179689208438.82809.4293595299959570042.b4-reply@b4>
References: <179689208438.82809.4293595299959570042.b4-reply@b4>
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

Hi Mani,

On Thu, Dec 10, 2026, Manivannan Sadhasivam wrote:
> Code change looks good to me. But you really need to send the patch inline, not
> as an attachment.

Thank you for the review, and sorry for the attachments: the earlier
versions went out from a web mail client. v3 follows inline, sent with
git send-email.

> These Assisted-by tags are no longer relevant, drop them.

Dropped in v3. The code is unchanged.

Thanks,
Felipe
