Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453810;
	b=zXp6i/a444r6dq2f6P9TiXkw2Uz1uUf6dCo7v0rt/FhuARaY6JZHWDQN8cprDIsPz/ns
	 nqqTwDL2glaEjz88N5RPsx2SqpwoSTXmNDVuanMxM53KojWBiv87RBtq4ZfYh1ISVCJyZ
	 /ZmXU8DRZxi19P5leMgQxt9m6Ug8q9LYuuEN8eapJbW7y+Ah6IeIYeUVXDmlKOa9yao0v
	 c1joshQuVYP11s7CfirQ9t78ULE3G7Q6ibW4qr7hDa8Zbp6MvKGSl5sPpRdlxtMev2NvY
	 KErKTitSzfKDyuMId4WoVQ8+RPgtda4t6G1eXYSH/3R1jnCtAb7146PBYS867Et9hHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:Message-ID:To:CC:Subject:In-Reply-To:References:
	 X-Bat-Referred-Message:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d7TOFsg6mNSrk77dJP/twIOmXtEqP4vWo8X1S42CghU=;
	b=CYI8gqqkFtnD530HcjGzVi2zddmE1TiWpoQgiQ6WLCcwR+ifk3l1b4UcBT8iUI/dqL49
	 bBtTsDGKTSN0tIjHAKKaWeBgjdivZI5Ng3v3ycikzHTBR+92e8kYTr6wxB2wfTgBZo9VU
	 2WPyciyKsBxhH8oNVfhosclauVxtt+Id1/g/ZTI1mIGSoTOCTpukNg1cCYgMO9+vutUei
	 b7aUT5xbUcV5I53n/7hA8yn4e+LyIjBXNmJHI1VxrmCGQWHzVJbMzhbos0LkAXIng571p
	 DYE9myxj9pQFTJQAtYYszNZqafls09TcbWatKr4WPcWZZSWBJkT1Odnnw6pm+KAvIcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0XOVL04;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61436606A68D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61436606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0XOVL04
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so1751637e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453808; x=1798058608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d7TOFsg6mNSrk77dJP/twIOmXtEqP4vWo8X1S42CghU=;
        b=r0XOVL04PozA4F1GyXidx0YO3xlmaTYMbVMUtU98ewOyex5UeOpQGk+pk2IdCUPzC5
         k6frVCOxFORw4BCmlqklRHpMUIsPat4FgQT8QanKBtTlTG+8mJB3pPf5SSpzoloAeCuS
         fqW0wA3lIMXhksjTIHHrkwEoIFQXg8Iby6J38aFiDOsqIPabf7AYZEtZG7QVXUnbBsYu
         nAtw/raJ3wXUbD7aHiAuVfWvnI4e7xsukAUNehFbHeWXR7343t6MzBSJD9w4wfxoK9H0
         B12pl+pQxQJb+Yucsjxk7mdF1hHsYzLZHYwVOJ5RwE7QMHWAHzEX81ADDiaKCj3ihVqd
         tkLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453808; x=1798058608;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d7TOFsg6mNSrk77dJP/twIOmXtEqP4vWo8X1S42CghU=;
        b=TjgdBd3NBTI2VWgQXS9anEV1t0ujYEZLbB5vmU0FdW10GZga0R2DVe5RDhm2oV44TP
         l+V2m3EX6yWHCZvdgkm45VtZOfWq5op8pm3aTbURKd3cN/TiMu0zG/GjBXRo70nYlolN
         rscRzFKaNOcaKf9miAoOscc8Fc5fwtE3IRibRaCOHpWRSNtROXgqHFvonSfICtRYjfAy
         M9QhnqdHQ/gY39xRU1ITCAnTYizn+w0JT+0+hXkkmMlKKy0vpnxd+9RvkiwzNvgOD5R/
         2NKmDDYMpZMNS4tj7nk9qn4PFfAXMM1sHfm7f5xIVO9DdhOvzxZNRT7VMPXitvLSx0KR
         sQbA==
X-Forwarded-Encrypted: i=1; AL+hErF0gnBsa6TgztqQI/MKV8idMhtkP39xudbwyX6G8iB5KjCEMq997DEKyj7EkW3ZYm0AjFpyeW+CTINN4UU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCz3aU5TFJeYGke3sPA7WZrOyrDVKSUPYIiTODrazhq8vyEDRP
	fHqJh/1uMx+NiL867Cq6CZxHrJkD6Q0VttsaUx55rw1EEnL3MLkypxM7Hbaq6RULKck=
X-Gm-Gg: AZFdTZf/KzeSDRbwHNB8p3NGyz8f/o4x1V2YvXzSqA8gORukVoZc+YVEPipDNxKs3BC
	t60EsZ1/IKCREiyjGL/TKhGQLvwI9ZipO6uFCTnTc4x/Ws3TgEJ1VFHj0u1aikd7vDB8B4I/tjA
	hau1UTCYNmTOebjhPugr57JcQMjMp+RbkIRzBjMA+WqNQ4QOhkIDPuPpnsG0p4C1WCmhKydx2KX
	jNtfbn+Q+vXat55/16jtn1/qMH1Ig8bGFx7BVGkgmAmmRa2YEpDNCpcHZtYjJZHvml+jbcCtpHN
	+RsGTl+puv/vU3gf47EyCBDdlcuJk4hiZPiqnsdQkVhctZpm7MED7PaOsh7HPJX2GnEJZydG4X9
	hocnFULrDCvIwGojlT9ZD+/TvgWCxYngXHPswjQBgX9Xcel6pQbXR/wgVsmDjp1T8+dEN8mfECJ
	cD4nsoNhRvYJc7yCiWH8WYgZp0sj9ubVO5xRqsgQ/5d+X/6V3+aV74EHJSYfoCRm+0LbHOS4ObZ
	sGR/ItWXvVj6vit3xvAjEnDIq+hWjMiUbqzScQIGWOkVKCtCRsk48HofPfLc+/J4V6jjwk28J6V
	6fgIk+YisdD/meBuWJqGUZtbHxek8hLZ3p/6DZtfIrc1vNc+0NCq0KNycA==
X-Received: by 2002:ac2:5bc7:0:b0:5c1:56f2:fdb0 with SMTP id 2adb3069b0e04-5c54dd26851mr842916e87.34.1797453808102;
        Wed, 16 Dec 2026 12:43:28 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a25sm1378345e87.13.2026.12.16.12.43.26
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 12:43:27 -0800 (PST)
Date: Thu, 17 Dec 2026 04:32:24 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <153806355.20261217043224@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Ulf Hansson <ulfh@kernel.org>, 
 Finley Xiao <finley.xiao@rock-chips.com>
CC: Jonas Karlman <jonas@kwiboo.se>, Alexey Charkov <alchark@flipper.net>, 
 linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
In-Reply-To: <2810628439.20261215224919@gmail.com>
References: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com> 
  <rLlFCASIQq-NxJPUcGQkCg@sntech.de> <2810628439.20261215224919@gmail.com>
X-Bat-Referred-Message: msgid:2810628439.20261215224919@gmail.com?to=Heiko%20Stuebner%20<heiko@sntech.de>,%20Ulf%20Hansson%20<ulfh@kernel.org>,%20Finley%20Xiao%20<finley.xiao@rock-chips.com>&from=Nikolay%20Vostrikov%20<anergo@gmail.com>&folder=\\anergo@gmail.com\Sent&subject=Re:%20[RFC%20PATCH]%20pmdomain:%20rockchip:%20Keep%20the%20RK3528%20VO%20bus%20active&date=20261215224919&size=0&uid=11&baseindex=10&action=reply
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

Hi Heiko, Jonas, Alexey and all,

I'm withdrawing this RFC. Moving VBUS control to usb-a-connector
as Alexey suggested [1] lets the NanoPi NEO3 Plus (RK3528A) boot
with the stock VO policy on v7.4-rc7 and Linux 6.18.67. I backported
fc12cd6bce1d for the 6.18.67 OpenWrt build. USB 2.0 and 3.0 hotplug
and reboot with a USB SSD attached worked on both kernels.

On v7.4-rc7, the USB2 PHY used to detach when its probe deferred,
briefly leaving VO without consumers. With the new DT, the PHY stays
attached. The trace shows genpd skipping the first power-off
because the PHY isn't suspended.

I also tried Jonas's suggestion [2] for VO alone with the old DT.
Clearing GENPD_FLAG_NO_STAY_ON kept VO on across probe deferral.
All four normal boots and all three with fw_devlink.sync_state=timeout
succeeded. By the time sync_state() cleared stay_on in the latter
case, three consumers were keeping VO on.

One hardware question remains. In separate boots, 1 ms after
requesting VO idle, reads from PMU_CRU, PCIe_CRU, PMU_GRF and
VO_GRF each caused a synchronous external abort. SYS_GRF SOC_CODE
still returned 0x42554c4c, but the next read of BUS_IDLE_ACK
(0xff601120) faulted. All reads succeeded with the same delays
but no idle request.

It is still unclear whether the VO bus must be active for the CPU
to read BUS_IDLE_ACK on RK3528.

Thanks for your help,
Nikolay

[1] https://lore.kernel.org/linux-rockchip/162956978.20261216234104@gmail.com/
[2] https://lkml.iu.edu/hypermail/linux/kernel/2604.0/07434.html

