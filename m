Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667253;
	b=lg1puYheN1Gu0K7xdOtaRe2bJJ89JkwUAMbMlqlfiY1jBeJqG+eVcMCkzQwmH6gvtQOi
	 qU2rTFAH57u5CaekZ873hQkM6rDaW5mPKDJRlIoo0nUQnehUCVtMyNFjNqeIl3rNDrsSC
	 2gDyKK9B+iVJ9RQAGNSoiMqZsHrrG/xyjrN3P9qsZotkqmqPEZ/NLA9DedW132qhPgkQF
	 PtL5wF0r3BR7sn+z2t3nGPudOZM4v7FhaOge+5yjT8Tuey/ea/GGixW5v2/B/1D97qipJ
	 9/WCk2CzFKMdS0n/S/CbJczOSD0tPyCWnRSuZMKahxzeym6F5wK92s2VaAY79V1GW7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667253;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=;
	b=n+SzdOIBcHESpx46kIn2OHYZaHEfAC5BJWSiz9p+PCPwL+awQYM8M8/09i5DuN+ro2NK
	 eYElPlmKGLxop99HSQh5IiYB3SD+5o5oddwW3Qknk7kadygbquLb31KCU3kXnmAVrANlM
	 2hCboWAw2aCsuWBwDt5icE7qiyStdFhxEKbpe/z9V7qCZ4ZTY9ZYdMBRXSeY/HB8aSQ4/
	 0Y5Umcvs2lgd6nLmwZqEob0hgAp1OHxbZwFs678XZJ1VRD01I/xmYJPVwkXzRXqRsWez1
	 d/VzsZWAQJVRCR6nuGvg8XlW9j7hKElQmnBveRFKmbZpqRGnjFgw9DsXMPXg7OFoXMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X24B73qe;
	arc=none smtp.remote-ip=209.85.222.228
Received: from mail-qk1-f228.google.com (mail-qk1-f228.google.com [209.85.222.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45907606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45907606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X24B73qe
Received: by mail-qk1-f228.google.com with SMTP id af79cd13be357-93f22a8515eso301857585a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:14:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667252; x=1797272052;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=;
        b=Gao4xJtJRGlQxHPSLhonbWWxZn6kblf17Xk9u2b6u8agfMFAss9ONVgv1rxJrynkV+
         QXByPZZkeU+Z/0PSY2GPKiF7qRxF4rtCKLSYnqDRo218vESsYlUjF6KQ8BS/lFf1+Zdl
         sAwyDx+7oaWLT9KlOd+nK7EolA9Odtnp5esIbrwv/FaS8AY/SZFNL2szAMx8e/3bWHa3
         4MrLZaf5vTYKHlDxSyGTaEbaJYsGpk/4zj6k+ezf7C9U0JekDMvQSF6fKCyVT1c2tv8Z
         ZomZBDNxefbfR6n185asTSgWNAeZS8uEQO8WWe815OKvrmkyd2AnLrhqrLm+axw5sXIs
         swjQ==
X-Forwarded-Encrypted: i=1; AL+hErEcmB0GT1FizE493xuuizQbzyBFJ+QeAJ+c7Mcp/3D8XUfgz566OXgT6BybKpFdQURiODRYL5Wear9cEC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MmQ6pvsJa/jjhVQBWie9f81C2Z8yZoBWS6qVtdiEJafurq1B/
	rSCT/LxQWGccpPjaIkgjhIltbVFkY/OdiqwveVJaRMpVrIwAHKLPNJMrgQX7OhjhWny/T3P17P2
	TKkvIPVw0mqDLLKmQEDlf5k8/QkpL0AQfen12lXe/aZR/bO7qHv8Mh6omBljVCGIH4oDkUoKCtz
	n+QRiALaidMrqn3+OG+PvfwCV4TytWztsG560c3BZxnUAdT9ChezJT6VQ5xZpK7U0QQLF2rzENT
	Kr3uiU+0w8HMXep4lDw6bkn
X-Gm-Gg: AZFdTZf07kc1NJOsrkLBHEO8tOru9OA1RknuBo5uIKUdrX56EnSDvZi/bElZgLodLZl
	ozGigwrFmp83Uq8+f2Mb9/3NDoXA/hBoARz+LvVEPbEtpCp14vZRi8cnLx0cajJPM87jMRKX+mJ
	9SGHyZSKAWMj3NW1bCYfq8UBqwPLbEi0yZofyl7rkA8UCaGxTVsW2EFvALJ/Gec41VyKavDBIiA
	RolGNtN6naSwWA1T5PYKQY5swQvGt0gDHKk54b/7iWQxYDKGrMgpcNBdpEFcW5ZuTmK4OA2cuVV
	NbRGSM/gwFwWcxCKpFYO55YwKM9nCRkmdzhuKmHlYEZUt9fT1mDiWlrB/qJJPqcasOmirGXamvc
	6P4PG70DvNUyLsjNoneAxaZz9zxQfjC4V8xUCkGVu7c2/TYU0tnoI2ZtnZQ2PIjPfI91mRMJe8+
	PWBQG1sInWbe/mQkh8y35myaBZWbXUXDI0Go2hlkie
X-Received: by 2002:a05:620a:1999:b0:947:3673:f902 with SMTP id af79cd13be357-94a82dfacbbmr1635167885a.55.1796667251878;
        Mon, 07 Dec 2026 10:14:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94a7e7a771dsm75495485a.14.2026.12.07.10.14.10
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:14:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so5378503a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667249; x=1797272049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=;
        b=X24B73qe+5uIqX5obJqdVw3Xkvjl69PSLu3Cjijb2ZNmGpLq8SKP2vLtw002BBwKjV
         n9jG6hWeUeRQM9EnsK317nFlh8eAn/w6cqR6A/jJAdCh0/6l+xB16kiqID5CD+D59OrA
         T+8bTRL+/7sV6n67EtsYtqjEWQUYnO/ijyjR4=
X-Forwarded-Encrypted: i=1; AL+hErHdnHmZTQQY91QMH0j5AIIZyKv8pNREmm/D8BEpBzY5GGgyKIQ6NkLUwIGLlzlZdwzHIUbjg9pZv7k6hqo=@vger.kernel.org
X-Received: by 2002:a17:90b:1641:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b5e054945fmr10001142a91.2.1796667249153;
        Mon, 07 Dec 2026 10:14:09 -0800 (PST)
X-Received: by 2002:a17:90b:1641:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b5e054945fmr10001114a91.2.1796667248661;
        Mon, 07 Dec 2026 10:14:08 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf4e21sm314111a91.17.2026.12.07.10.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:14:07 -0800 (PST)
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
Subject: Re: [PATCH v7 1/3] soc: bcm2835: raspberrypi-firmware: Add PMIC ADC property tag
Date: Mon,  7 Dec 2026 10:14:05 -0800
Message-ID: <20261207181405.768090-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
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

On Tue, 01 Dec 2026 20:40:51 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Add RPI_FIRMWARE_GET_PMIC_ADC (0x0003009f) to the firmware property
> tag enum.
> 
> Recent Raspberry Pi firmware exposes a structured mailbox property
> that returns PMIC ADC readings (voltages, currents and temperatures)
> in binary form[1]. This is required by the upcoming hwmon driver for the
> DA9091 PMIC on Raspberry Pi 5.
> 
> [1] https://forums.raspberrypi.com/viewtopic.php?p=2391319
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian
