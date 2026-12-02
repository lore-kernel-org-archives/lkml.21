Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188086;
	b=u/ma96ga/cUtSttDkoRtl/7DDuxoE9a4kqJ55ZHr6tEQR5mfTI+3ASwCYq034kgtae+J
	 ntHR5wnJFiMTcFNHFkuqpla4+3tAn0iEW4+JQPtaUoD4oGATzALoGUCr9qd7R4TwXjTon
	 OhmPNaGfmhpF6MY6Fv3cqLnBvQnmZUsCAOqYqKtm2sabFujpj8byea7Ivzs3QlCsYmKbQ
	 aVhkOjI05+ZtEw984eNGUKhhBRIZmxbQULLoBu7lR+rhGO95qfGB4turfNYc/Bihr6hX6
	 Cu1Kec6NJWfh0pbnZ55VgtoyVJggXv5l6lHg9629JczF2P7ZcHUVZY33ihk+mHkyBRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188086;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=1/l02WYwzbZr8D96Ag5ax70Qljt3SK4j9117MG+SZno=;
	b=pZJAKP1WulVjQ2XjKYmUtZADQbtU1F528YDJLcsyDcrghsOr3F2WdItAlYznoy/ak/Rm
	 eILDdrmLzCiFL/EXqQKmaIO+FsN+dzvRz4/qhF1YXO0kja0HdAKw+57zYHqzPAthhBTq5
	 wH9WIPn+Cv/OIxwRUAv4f1AdPJf2SMd71baFBJIcDbhImJG3S2xMiAehsLbxahC+3NXO6
	 jv99zWLXXuBdag7SSGmsgBHYAdYrOXkSZwk6SSr6ldglFcLfBaTr3cBbgUpZ+C8BS0GwI
	 QCrZ8KtBKvmyt7Wr1YmS9fzpM+zfG8rXvngC7FZWSmCAT9CDH22bIEb7KpAfrWB7kzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F7kTQ14Y;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E0F606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E0F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F7kTQ14Y
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-385d8a00598so21782214eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:08:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796188084; x=1796792884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/l02WYwzbZr8D96Ag5ax70Qljt3SK4j9117MG+SZno=;
        b=mhQ5W7lFebTV6P5hCwsw9MDqvqV+6bayL86Bfh9tvgkl3RQRhFbQ+abiWUHkYmbiSu
         qpoS9Tl4Ol20oz+fW/0FWeM52c/f7JafqCKo/5+kwJ592qsFT4Ly9USm0g/fCPGTaAXR
         hC9doYgL5lb+Xev6+gRT32+L6zk18VazlgZsuy/Is98ELobKSYI2zVPYORyLNLwxxl6R
         88Fj8QeUKh1UJ2zWmlRm8daIvRQFxaJgf01XTqedgMOIRgWvE4l8riLltNuEGS+W+/Hx
         Lvrf6JWjBYE6d4t8O7I4stuaCgZC9x7I5b+GkkaEF/pUlVfdpz3ufB8FLfxPzPEqvRpH
         F0uA==
X-Forwarded-Encrypted: i=1; AL+hErETYJs8EUNAMi8VMMlG9GgSwuT5/F8N8dfalz3xK1uBrTrYD9QikxK3UtTyv+IhjDckY98gRJw2O2Cty2M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NZ9eMYU2zRreJU6KL5CuSIc5oPe8W84cU35zwQHEueYX3f1Ql
	xwO1n6bOy9JtsFV3wFMu7Qva9ixZQlbyA84coaXvstteQ2Wpq9r/qEb3XHxUtO2CBVekfUjE/FC
	Zo97LexbUiybi4jkGef4F9O8MMjDdUOdFn+jLaqfM+rwI+s3/DMkFq23eYd9EdqS7cpoOG8tkdN
	/ZiSZ5lvFS32FgFC2pmnjFSPwE17mD5it3cSuqoq7T71tmz6q3jwO3sT6ipmoohqbtL4t07tSl+
	UEHyiVvXMUP9xSKYLId1a3O
X-Gm-Gg: AZFdTZf9e0K4VPKjaXfQLDIZoRMiliwQnCjWB1GyoqPD5hJg6djK+XTKE0jm5r2Z4bs
	R5Au8ixnfXNDpI/KW3BZp95NRwkPjS2dFPp+iIDXVqibXOdGWawRMuSWNygMXV0jJNGzTPOO6Rz
	YUIAPTfLWnlHiYB9thKpJbPNwoSTmTBfjcaloNZj7oaGmmb6ROa89WBRfIQygfQQVuVzBfBjbZ+
	H53a4VOEdqMqoeq6ZY1Jh5uHz/ZibLoDTkfTpmLCvBXaeGPJJIV/KgNsuP29Cvb0GjFKuEMZuup
	WffyW20oLImWfg5rYvskD2hb97+c3ijZ04/XZbWqa0dQg2oGmBGR1dgY3vsOMLdnHY6LKjQtUjh
	ZryTTg7WoWWGbGLDMDA5MOAgeSig7JsBCEEY9Frph/BxSDQeYIeeTxO7DDfy/gc92v6g+P511qH
	5bt6ARlJh8XwHcrlo9krhX5k9CZLCUPvC6DMammANy
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id 5a478bee46e88-386a8de2f67mr30593889eec.6.1796188083917;
        Tue, 01 Dec 2026 21:08:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-386a58bd934sm6009369eec.29.2026.12.01.21.08.03
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:08:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso10787814a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796188082; x=1796792882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/l02WYwzbZr8D96Ag5ax70Qljt3SK4j9117MG+SZno=;
        b=F7kTQ14Ydf7TNQ1rU8lesRgEkuu/CWrc5nULGyRY+/Ti6cgqnZcP61YXCxlaVLaFGd
         jUbQbjeOI4NuhAusWtVP+8pqwGDVs3VM6QBHnghbRMsw7oOOe+31iBJCm4kTZJWAh+hg
         r31C8M+EPErRcpFLI8IcMzMr3TMGMjmvDURew=
X-Forwarded-Encrypted: i=1; AL+hErHX+T15O/It/Bk6oSW/5jNvZ3l/UDa2iH9ikuMDevwQ509qJyo/LlZSCqhxlsQtDtfsKJ+iduuZi4Lnb/g=@vger.kernel.org
X-Received: by 2002:a17:90b:5543:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b41c9e4290mr40727454a91.24.1796188082065;
        Tue, 01 Dec 2026 21:08:02 -0800 (PST)
X-Received: by 2002:a17:90b:5543:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b41c9e4290mr40727432a91.24.1796188081593;
        Tue, 01 Dec 2026 21:08:01 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm30335697a91.4.2026.12.01.21.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:08:00 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Artem Novak <artem122novak@gmail.com>,
	florian.fainelli@broadcom.com
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	robh@kernel.org
Subject: Re: [PATCH v2 1/2] ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi Zero
Date: Tue,  1 Dec 2026 21:07:59 -0800
Message-ID: <20261202050759.4066012-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122101759.206056-2-artem122novak@gmail.com>
References: <20261122095225.200916-1-artem122novak@gmail.com> <20261122101759.206056-1-artem122novak@gmail.com> <20261122101759.206056-2-artem122novak@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Sun, 22 Nov 2026 04:17:58 -0600, Artem Novak <artem122novak@gmail.com> wrote:
> Preserve the leds and led_act labels when replacing the deprecated
> LED fragment with a board-local gpio-leds node.
> 
> These labels are exported as device tree symbols and may be referenced
> by overlays.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
