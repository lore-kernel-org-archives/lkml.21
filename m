Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667277;
	b=kuSlaXiAVA7pVHdk6leU0/YVG6yOQragRhULIJ6v1Q+xKNRS11X24qEpEQAyqlpaEg5d
	 XvmFwu5bKGtKXcY7u1tHmG4nzvXU/tfZImwuTedvabR/ogDZSR1bMqLGTaCD+tsp3vqYZ
	 CNczJx6T5US6KUJ3EOYIoKxzTQ/me8EsZKworOP09V52GKowrHxLLlF0gBLF79VAWlT0v
	 iX96jnAfugYnFvPTqVbBiCsd8erUxbfnVKCg9nahtg10iPKQMESUpDUf0MuwzIruhNRAD
	 3nIj5mfaHA/hWnCeyaXeWyyVPedHRBMYz/mtz+1gjSOU0x2ny8aqXE9OPNnS5bTZ5oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667277;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=;
	b=D4Au4M5YJ7YOOHvO2QsVAmqrzRsJalkerJkF/9kX2cHVKwP68c1nBzOHgDMmYAnfATws
	 E7CDMImjJ29n9ygKtQxwzgzpL2DERyFeOn/iklpgf/fIgwuggyJGeFQI3YTk4G/KCrfiD
	 AezGO00YSD1uRViwrjG7jgAMdhbcz49JCIQn3MLJKfMfOuVUxXF0lYbWWmiH7wcYMmyXo
	 puEchfI+e6LdCcvjaNOJzqkLB29cXzDFdFP7FOBFOr9G09PrHysGf6+rgMpJFKalRUt51
	 ZVrJQYiEk2ZHpbsf1ZInMAFfrkfInNEzBSmAmYjoNICYtR0Pi4+neWp0aFI5sz2RSww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UHq3awHc;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF7E606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF7E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UHq3awHc
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2288944b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:14:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667276; x=1797272076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=;
        b=qt1xVm4QT2yISu8j2hvI8KMJGNsDVcIr/1NC5csVawB5nNLVG7q5JbTn5+CJD+ju6E
         IpdsoMd4uLaCcb6qmZuedqwJlNQ8sFoeAnJC3QQ9N3MVugeGUU4B0ihMdS4tUfHJ+CRa
         NwQs22xV8bH9zOtdM4eU3ouwpAXxC21a72ULTTLK8Z3dt36pbJpETUh8ghqMgZVQG7md
         JAWaCTp1TSukjmwrbCQuYjCtKQOzwXArmerG60fAF8nfh+QgEv8oSoz7ymPFmojsbhsY
         oduPT5Wg16/DgLHbTXgp7a6caWuOZq9plGS9f/lHO1ds883a3MeJs3ZJCrWW8PxgTVZa
         evUA==
X-Forwarded-Encrypted: i=1; AL+hErHcfMhP3ckm7QReSCN83y9j6P76NLebv+3Y6XF6mhm4RRcI+arvbmoKkybBf9oSJpMhhnyCAsQQVrD5hPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbYGMI1CTyQCQ/IAug+RcEkSiR/kJl9B2QM1VuiratG2EybGWj
	LysyrfpIL7Zf/syVMxGZeIyGhaAnDIpH7wwfK3kx0j8seVHGfSXCEKIfTQ/UV29jJvH0Y4w8qB7
	BrBo8IGfc0mcD+vlPwzegV2mFupodN37xJyJjZD/FGJcPCtTAKLEe3pfL/bPhP+vjNTedu7bRHB
	9r2Rvb0OKo54AxskCLdvC2YoqVwdnzBgDs6uX3wBnjm3JVy9Ac7VnDnTY7q2580ZY3XGf+jq2Bg
	lW9cjimJ6mAstNL5TMYerBt
X-Gm-Gg: AZFdTZeWVaP8M0irvHVWdOl04OrUKgd5RV7X3TCE1+cy5hFl0danRNEbHAnis2rQPS5
	p1nkr7WXGqPL7jDUVBUsPw/1ntj/TEpfeNyJx2yoxaeRraeNOPNrQ+yCwclJT+rBNE7RBKBmz7V
	pwgkxL18aj9wTG3mhm6PdkmQdRWPFmdlajH75whZximw0d/68rsaV7bH+TEce5FpYAciguZyH8z
	8K/adQ9hlrEFfJAYajlChYjq+UBBJuw5uabS5f2E+PU8cgCTHPUVxs+zNLTgvRw25MwpKCK8CGk
	D4qa41xoBSjdOo410POFQKncPlcrdS9vlj6KxHZx6onFzjAbAS6kwifx3H99HdaLujw0y9uYJDc
	nZD/kfI7Wi8/0qWlNsN0RMtYsdKaDTkw46us2TX+rzEJt6zLRDQABot5plKTl5cah+Dw+Mclngs
	0hYLu3Vf/utGJyhIGqb2retZAUBOqVi7mzafxQeZJy
X-Received: by 2002:a17:90b:4990:b0:3b0:b03b:699f with SMTP id 98e67ed59e1d1-3b5e053af5cmr10766017a91.1.1796667275833;
        Mon, 07 Dec 2026 10:14:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e1c6bd4sm15671a91.0.2026.12.07.10.14.35
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:14:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so5635674a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667274; x=1797272074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=;
        b=UHq3awHcIZKEGi+zOzgG2cZYDam/NkdXrCiCsPaymiQCS/4sj4mEnwaqG3OxFmKwHw
         ed75pmfqdMyc9VSg15o+ydqQBlJonT/iEhvYYAQomYhBgdq3M0fB3Ak6j6IvFhg3hjCa
         gAEBqJ4GqFxehF5OASS+ccPx2OPJ2mOTPZekQ=
X-Forwarded-Encrypted: i=1; AL+hErElPaQ86mKfMJgnkpfWhFcxkJLcyWT/TfBZMIUTginIpDyrcTUA+fJGI1GdTERBn/XNfnYQYelTeGBok88=@vger.kernel.org
X-Received: by 2002:a17:90b:4ac3:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b5e06a46b0mr10850658a91.52.1796667273839;
        Mon, 07 Dec 2026 10:14:33 -0800 (PST)
X-Received: by 2002:a17:90b:4ac3:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b5e06a46b0mr10850641a91.52.1796667273383;
        Mon, 07 Dec 2026 10:14:33 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm357597a91.11.2026.12.07.10.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:14:32 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Sander Speetjens <sander.speetjens@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v7 2/3] firmware: raspberrypi: Register PMIC hwmon driver on Pi 5
Date: Mon,  7 Dec 2026 10:14:31 -0800
Message-ID: <20261207181431.768214-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-2-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-2-cfe7a426f645@gmail.com>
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

On Tue, 01 Dec 2026 20:40:52 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Register the raspberrypi-pmic-hwmon platform device
> on BCM2712-based Raspberry Pi 5 systems,
> including the BCM2712 D0 revision.
> 
> Store the registered device in the firmware state
> and unregister it during driver removal
> to ensure proper resource cleanup.
> 
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian
