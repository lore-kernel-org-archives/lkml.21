Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667320;
	b=yEjLatPqEKjwIuyR5uWB3EIC3j8bJeGkK3Zae3DAdXh/BmmdlWPh6Co4YXzcMyzOyGtP
	 cQgM8SpuJWo/TB4f4Hn6Uw65PHQvnsGZm6i43W1no7Uk8RUqgcQpk8HQiQbo7k/x3/6+V
	 5dh/7CvGO0NWhQmdA6l+qJGYTOTrQjvdjyGEmV0YBDKEptNq8Q3ltbcsy4JLu0axZlFKZ
	 mCGIUrYRd2E8tvF8wbK2+3q85Jl3S8GbdIdMSoM2/DWKOag7ZA78ax23lXcvAM7bPCqnY
	 TB962K8ZIh8P7Nb72HuNA1rARVvYFYQtvvLlXKULyIW2Tr2mNNeqIE3xI8M/N/Uterg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667320;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=;
	b=TzFcmpoJr3pSYuC7C+hNWWlNfK0Ri5PtobdJYPuchHxkqZv9eoEJaE2FUtpKNQx1o3Uu
	 82IHYU5Syy7ZrrIK5yKUuwggmVkJsu2ivL2urMh9xVog+K/S8g/MS/otVsUWWh27gPepS
	 8rmDJsAg7GHS6n0cYYsjHDqBL2evziu7a4VJcluaVs6at9AcuLZAnnuBOI03RZPqani9W
	 5Z8kWaTgCFclrbFQ5n3lmdDPSQ1vrOTjybWBisg4aNo9cSvHzFaboVz3qa3lytweSZRFl
	 KefHKk/MXPaVF4f1Zhmq2q7k7syg1Mil9p6RLFBI3xZ5FNu2TXBoqfdvl6oVRpdxG3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LjSVrP9M;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117AA606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117AA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LjSVrP9M
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso2195505a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:15:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667319; x=1797272119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=;
        b=c+Vru5Mb1duIj1k/6dRfGcE6wudvvdziSOtzwx3v3LfStiZjOJK8T/WgnEwUASA+Dd
         2nKaSCMi3UXCDjq1fsXWc3pc0vuTTxGxxjDM1tBUMuXFr6JFpPHyKYE+oxmeV2lMNdcZ
         lWuLdWM6ymAgbG8KouIJiwInQ3syNtjfsTTVn/NI0MTzUzZSUSv+rvr0XJr75FCrAB37
         Bgq+05bznHkP7p5ViRPpxqWQ9sFS2djYxYgV+grqOvfDzjDsnP7k34lGZ6aLcZXXhU/A
         Eh0Jjlt0w6Ad3jqE6w4mcskQGDM4KGkcKBksrcgrm76AEOfhdSv2jBE0TfehgJkt8NxG
         Gjig==
X-Forwarded-Encrypted: i=1; AL+hErGOh557TdwUQ9cz5jeTCYr/syCgMrSPX4ijXwL8RFWI8HIShrhUmotwNRYs4oXyjunhC/RevKOt/ZsknVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxPEo3eVS6Gwe5hAhk7jFkVTA11mDBO1EJ1eHPbs7fuIGc4LtB
	VNiIFgsVcxWy7CdBLEa0uEE9Vpvcr0CtZTA4SoCvncVwRL6/70u0BWSGzbC2c4QSB+wXO+oVTgm
	ti9GKh969PQJCnVZT8XIVyY9pzE8paKGNHNgJkb/gErnaEBUxuiC9FxK+kSWAU4YuEIgpJcwgr2
	SOZw1I6Qg8ZqdPlGNdjiz37Tj/yK/3h+7FlJ2VtNG5VsEtjqJb9A5BYVHjeOPwESnJ4MiTdhg1B
	wJ5TtdNxf/5RxKLCQ7Qoz1R
X-Gm-Gg: AZFdTZfiZ/Cmtf5diP4OKlz/1xVDwVV3M40Y/86cDz9ftiztgozIUAliyPABmtaUsUJ
	ALXl+wEFvCYhkgEH5nP5mAZMaheoKJJ/dvdZzZDqspOPO2zqsJB6nYo5iYh75k0a0rYuEovZVXE
	nz6Y0XGMebVOndviozwdhfz2H/JUoTo/SC3tRuWQ3mZTB4XA422bO+sM0uIt4ft1QHA9fZQ2H6Q
	d3tjLQHRFYGjfr9kSwjZJyJrrj0+QxeLQWxLsSdLHpFc1+UIdcToyoJfSHTRhmqZ1/rLoRFraQU
	pedxvywasr+l34YyJuZU6A+UpDDFYhKStN0IsIan0IfvzZcuzlmE5ugzx49vNY/SIKuKAopVZjJ
	Q7RmMvkgYtOqabXed9cFbeHj3hnm0CLubW0bHKQoCn8F7NdAahLSlY8EQR0rfhwQCcxgF04sIkC
	71tlbPUPHYw3DpTilh5YmV0tJle5fenj4Yh4HboOAdLr4=
X-Received: by 2002:a17:90b:1c87:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b5e06a76c1mr10427067a91.57.1796667318915;
        Mon, 07 Dec 2026 10:15:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd267b1sm144192a91.4.2026.12.07.10.15.18
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:15:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5a5c05993so3031460a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667317; x=1797272117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=;
        b=LjSVrP9Mc8gLkdPIO1Up2VftagJgD/8aFDNYaIMcfkn9mErogieeCmoKUAknkyxiQo
         ILzyR7EoaEIsnwaVo4hkZp30tgodOStsIDvzEKm2Pl+AXdIv8jk45ClxI4mXRCq+uwMJ
         smD9LbC1sPq4NbqjlW1CIcnto9eh4Lwr4mlEo=
X-Forwarded-Encrypted: i=1; AL+hErHuy7V5Q/nC442Q5Gm9KEY54INfqcwo3HacmF5BDN7+kR3BWrPjqg8LetjMDnDjjszs3NxABXWnyqop9R0=@vger.kernel.org
X-Received: by 2002:a17:90b:4b86:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b5e047c31emr10996395a91.0.1796667317107;
        Mon, 07 Dec 2026 10:15:17 -0800 (PST)
X-Received: by 2002:a17:90b:4b86:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b5e047c31emr10996358a91.0.1796667316454;
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf185bsm320267a91.16.2026.12.07.10.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:15 -0800 (PST)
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
Subject: Re: [PATCH v7 3/3] hwmon: add Raspberry Pi PMIC driver
Date: Mon,  7 Dec 2026 10:15:14 -0800
Message-ID: <20261207181514.768432-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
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

On Tue, 01 Dec 2026 20:40:53 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Add a hwmon driver for the PMIC found on the Raspberry Pi 5.
> The PMIC exposes voltages, currents and temperatures exclusively
> through the VideoCore firmware mailbox interface (property
> 0x0003009f).
> 
> Requires a sufficiently recent Raspberry Pi firmware that
> implements the structured PMIC ADC property.
> 
> The driver:
> - is instantiated at runtime by the raspberrypi-firmware driver
>   (same pattern as the Pi 5 RTC driver)
> - reads all channels in a single batch mailbox call
> - uses a short refresh-on-read cache
> - exposes the sensors via the standard hwmon sysfs interface
> 
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian
