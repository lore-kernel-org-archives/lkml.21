Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796504435;
	b=h9PpWwKgqAWoKCBn1xy7dtFJkb8g9TZ4f03kriviXzDjxUTT/HpRNXqUnEcMF/UZU8yU
	 vMbIj6L0avZ1j/0AR+VjiCXvzGB0YjOo5sXAkAatC/RG06Z3/UbvomyGXquBmrS7YBkXG
	 TiJsccY1wKz0AU8z74MYEljfJlWRCo+Fsp7aRaDP8AdU2rqEBak52l8YS9125zxpz6ECq
	 wze+FETD77nPySydiWwGL+bu+FrMtPw4+C9X4ReWEeT8rTGiWiQCB66HtUOylkbHAfMt+
	 QH2sMbUnCjqTdRYhfWWWl9Iu8bPCnJ6OHez8LaprWVtiJL8LQP9Zzn3IkKykd/ZYtlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796504435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v2SpbL+7T/uiHjQJvC+OHpwBHCXjI11gIc4WUwjU0Q0=;
	b=HjPZQlOSZ8GVv/PDuL55Ev7Toa+M1hlkjtzQUTFqAn7TyCbuJ7e77nXjWDCeTGAcVIe/
	 PxdXkPNVSAz8lPTSTDEeY2N9TTLnEnZb0wwdheQo1K+pgVywE2XlwDHWtsrggb8/76ovl
	 IGwgbYS9tVekIuryXabFLw4K42Iy9LJrLDrAlb5oITZWTh5vopoQcOTKWeRYvSjDOe1dw
	 +4K18eLfp6mV/u6ev8LLXj4BNE4ueILheUNc59uR4QWi8Bh36XIDd0VKtc5YlYNZZaEk1
	 cln8zH0giBctYIU+QM5QCrRzDm0yuU4RrLC11p4SSj2c0nzbargg3ykZ8DGggh0UJuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGSlMRJX;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DDC606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DDC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGSlMRJX
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso2964515eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 13:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796504433; x=1797109233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v2SpbL+7T/uiHjQJvC+OHpwBHCXjI11gIc4WUwjU0Q0=;
        b=hGSlMRJXOnDZAsUsOqDAb3nPQkLCb72IbM3/8cHglPFEe5ZyXBGvZ/OJmryEsj4CT0
         z1nitjr129APzUt6gunAAun84rxFJoo99mOno1OHm6pb0kx9mde1WDbbAa4vgUqohm4e
         Nlfo0kRqHXcCEZUcnXBrSh7vhg0/mNjJODrVMYLz4jsD4pY4eQbnYeWZBIS53GbL/1QP
         uoqhhDTViNyikYcsfKQiWg6lgP13xiaMWF4hbckkJlKxY9zbu1iWZGxefoQftZRJxjkP
         kv52qG1SQsSswlM9ymKuMXh2F3zcEZ0/8N1ws2ZT/n3lpSBGL16tyMDI0Uz5bVrjE45L
         PNlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796504433; x=1797109233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v2SpbL+7T/uiHjQJvC+OHpwBHCXjI11gIc4WUwjU0Q0=;
        b=PFKIZpTfDqZiMoqNI8n+wO7Yly7b2izxw9Li40eXHT+CnH22SOkI3acfGEMZiViGfS
         H92Ak5Nc20+LK1ttlx9al5rfyk+IrjBNUueJe714tmVymQzUtW7xNrfCF0MCbnoto/Mz
         KwbjR0tFafxsuP9KTyzgjGfSqHXd4JsLAVmkVogVU7iZ4WrBvA9HVCUMo8t8IOsuiDtB
         /089KbJ8C44rOfAPdhuZUgzRLCMzAhT5eTgiyryG7P/GLCFNNcGvJyniSubaH/2rxCki
         YLv7ooIxKMFZ4s0ccc6AhuXkU2HXHraqt0AtwG24/1LXcTsGKgNsTGjTrLqJADsbksf5
         TXog==
X-Forwarded-Encrypted: i=1; AL+hErEv1wkccxtIw7Y0sHRZmvLd41ivSnAvKMuMOEzC2AIoP0TrqyJdtXYknNsyF8g4jbkokSwmSDepvYrLWrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEZNXEvqHCAO8f/0NJtk+xHnjLPOG6C4+c+3rBWxI3Wqo4fP63
	QGSTvRY3YjNKFGfJM3JozyNc1uryGzaWJFUQpwdM2avv3uhXTRbxby9c
X-Gm-Gg: AZFdTZc9R92qyThA9GS0DiD2uIipt0ehVXO8wILp8Cz4pogGVgwV05t2fUCrFbVg2pe
	Gdr/Pj+NcRe/zbpm4zspnXF2y5qUSV8Rce5iz7wIGBE91feISFh/dAth2O5VqMH7TCvT45r6YOO
	ZRT9/Lbe7bbpBh63wScZvgSIzmbFGDvMTQqF7MBJVzT3GIseYA+ucunG9bsaTD4L68YOpM6xJF8
	2z09PRYRlmQ6fmB/pf6EzmwMsFfk9Guayq042MabEJuwoj0Iyrl8fdYicpigsNJaTBczVHp/Ol8
	/382Kv8ua++tKCNKEX5HOBKIKuBjiBarkHJQqKx51WO7e3PrHFoWf5asdMzZGORY6a5VgY+QhJM
	FbR8MIPmH2G1gPhBCyHczn09Lu7TqIBRnzu5LyHwelrULHsK8B1E07Yf5z997dB6oPx6UGDqUmu
	L/L+870nKmX1N6RZuKxGFInt513lCiVmOgeB4X31RWmNh0KgNILGrhkANLpV0SEWQrGZVFWtZEc
	6vrrg9rVAafjTzOt9o9zlifO8fQRUPhXdAq1oM+MMXf0yfurqjMG4ATNTxc2/r+Rm5EC3g5Ffua
	XVEUcGif2LthZyoTTAgZ9A==
X-Received: by 2002:a05:7300:104:b0:384:3123:a0cb with SMTP id 5a478bee46e88-3875216a3cbmr5843169eec.27.1796504433278;
        Sat, 05 Dec 2026 13:00:33 -0800 (PST)
Received: from cachybull ([2a09:bac5:49f8:372d::57f:56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm31438235eec.7.2026.12.05.13.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:00:32 -0800 (PST)
From: Cesar Cibrian <cesarcibrian.ai@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	driver-core@lists.linux.dev,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] driver core: swnode: fix release with shared primary fwnode
Date: Sat,  5 Dec 2026 13:00:24 -0800
Message-ID: <20261205210024.16205-1-cesarcibrian.ai@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
References: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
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

Hi Dmitry,

Tested on an Intel LPSS / i2c-designware system, with the mfd-core
software node removal reordered after platform_device_unregister() on
top, across 10 intel-lpss + 3 i2c_designware unbind/bind cycles, as
well as the platform-device-swnode, property-entry and
software-node-links KUnit suites. All passed cleanly, with no sysfs
duplicate-filename warnings and no -EBUSY on rebind.

Tested-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>

Thanks,
Cesar
