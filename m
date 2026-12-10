Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916508;
	b=EcV//24rCxHmpnhIdsgcpvvreS/762mrZ1KD+mQhNzuFSNY8E/OzTUg6l2XtaiiJcdnT
	 TqYsW5RHgC385jWiRDLBstZzwlqzGNeFnOtb2MCDzpwUr0l1CHuTGtnY2SQWQxOPWXJg5
	 IFeWG6eOpKEL/H60TAZ0FjGqNm57SrnbJcdT7Nr1gOYp5SjaNT5ShJ8eoKvBsr6SWremi
	 eY1TornzdYG6O6ujb0HADIia1/JVQ5HlxPyQ8lNkMX/xPXwt90sgcaEMGs1/K7ON60odP
	 ipNOzwnalYMImlflGITewcXoeUqqEyEXAObfQiogdiYA4nOMkHMnGPaFqnlOCW70f3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TjmflsmW3S/HAOUIWLloYC8ea3bB/cYYpDKpzKUBadE=;
	b=cbxUezLI2mBB+ofWwfg7hb3Pf3QQ+BXz2iYrX3YCybxuXN/bbChlcY9CGHr6luA55ei4
	 +oYBhK4VRdrzXdHeqNd2tRpEiJ9+X9qgFV2KmIg2NbpahuciN5pL8NFc7Hib+Kx6FR3bh
	 fr+RViZ4OaTeBSUOH9y5l/zCasHwp3zIPHzJl0twrwnQin+ZczMvrs6CFlM6qMPVR8CcF
	 fUVr7lnOc3ZRoRfP7J3lAmfZI23iaOP+eKrrvkobvnkxQt6S46ftebkTQfTk0ivLnR0o3
	 ZwtRpsDs0Oy+c9PIMLmuDPhSoUw6PcH3xC3CD0Qi7zZ9lolH5psynkmhCcAm04Jx3dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKQ6wABw;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9669606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9669606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKQ6wABw
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386d1859e1cso907485eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916507; x=1797521307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjmflsmW3S/HAOUIWLloYC8ea3bB/cYYpDKpzKUBadE=;
        b=GKQ6wABwMrE3le3HgzB5dvGsiB/ot8ocdvNt+4z9f6O+5fXyHXPelOKLh3skGNzjmn
         3NJs8MTC4W8SxVYA4GnFV1/Wxguzb1IeLVy/9haDE9RSML+QeD9Vw423Axi6IkM6mTP8
         6XSsmDhz62jqaiToVH0wCJqY1miTfGUQjRmRtNZHgPX0sQG6+IcPzsfc6Bki77zWeoh4
         ScJ3E6f75z+tHg4Yat6nTUkIVqubZE3F+tftPa7blgb6kxcATz1wkIvS6XP+Ky570r7a
         VScBZVaufEOJous1tlm5u1tqSTwSWHzm4ucQ/8XJi/ecJ0LfPRoI/PKTMX5Rv6HP6o2s
         S46Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916507; x=1797521307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TjmflsmW3S/HAOUIWLloYC8ea3bB/cYYpDKpzKUBadE=;
        b=AWJtBjHZXEmOR+kQa6DAnSvceqYIcvDtICvlWjSjj8AskLrImzP5Udjwrw9v9HjKyF
         Q0/e0Iu4hAL15IsUQhoSfI91q3U4Xlf+6emApQrn+VeN2YSDPImCVKvyoQCsuRdeRWVj
         MhDvd1b5ftXo+5dptFUKRVCmMkUgDM/eV2r92/lBWvkFrS9gvkftq/f32vU+avr0bPxJ
         OYcrUvYD65arG+cvFFHrMBaS6gYslzzRgho/PBmE/Aptg4Irj1G4iU+CRYA2IRs8z9vv
         WpgZZQ+HDclduJDyo+MzmbpDyLl0W3UbNoklw7xJ9J0j/hdfv3F2Gy+JVJ8RhyMfNgy2
         bqLQ==
X-Forwarded-Encrypted: i=1; AL+hErH0RfrpE5H510ozGWbm0SJSoDt0HatcI9g25q0EgnSXM2Vg5TwnWbzub1sxlceMAbh24fjteQDOOqtVPwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fgR7UYqOuALFlLlYikPZnxb5Z/EcFmcrYFhpOCCnI5CFnd7CY
	YcOD47RL+6ykz+zgzCfW3bo9w5RWh14F+Fu+S/lxQFkx+AR291E7ahDUk9DvWjKK
X-Gm-Gg: AZFdTZcjJdBHvNWIpYNxz2gC9olM5JsrcwRSX8Yo69Kfh3dPuH2/fgcvdZK7WH8AhX6
	ddOQR5YUvD6ld9ox5dcm9Ocef4wKaK6UfvixRhtD13Q9wZfdjwmhRCnuGEo3NigLlM5jVY+qGk1
	OfXAXX/f6rAvgMs+5IbEtL/AFhxyd8o45ktlqGUjTQFkNzEPLtnMkSBKeZcyTCUQV+rvTu2Qx19
	RZcqXwbtI4E0XBeCDkKO3v82wHx7Fx/DmfJgPv3yjos9hRMmTNjyrzyzAZxeLJ+xnTH5BHyoTTz
	NFfwXMyXkJWkmvY8yPwJ9H8jlnD0lOhy3rGpVVNAOK7d+A6g06j6t8ePcJWMup2rr2BsON76j8F
	LWW5aCACcyqAQ091bzXtjwFeoSUBWVAF6w0xHUu94bZdbVY5zIFQkRH8WUjEFJlq8+YNKSB5rzx
	5tnjTI2ADxAK0fQHKlqUt6Q/G7CW3OTkdefnQwSyQy+dipDcDzvrfjB0ltVNad0huLgqJYysILd
	IhaTxjUTrsMKZ+ozGaFd5Al7syFnLLB2+3osl6OrG+hSh1hMuiMJESsMbdWFaI9BGy1rz++BBXC
	9Hm4zPhcsAADbZ3UdgxVPaMxzMvY55qgyMN3ijwQeyhvgS9gAqM7UvDh0+I+MMQog5Bqcd6YnbT
	U
X-Received: by 2002:a05:7300:7c13:b0:36a:79cd:12df with SMTP id 5a478bee46e88-389ccb01989mr4428556eec.9.1796916506776;
        Thu, 10 Dec 2026 07:28:26 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm20780654eec.21.2026.12.10.07.28.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:28:26 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Thu, 10 Dec 2026 15:28:09 +0000
Message-ID: <20261210152811.1489983-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-5-weihong.guan@gmail.com> <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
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

Hi Angelo,

On Thursday, 10 December 2026, Angelo Compagnucci wrote:
> This partition runs to the end of the flash, and that breaks the
> second flashing with the Rockchip USB loader (rkdeveloptool in maskrom
> mode). The loader reports a flash of 261120 sectors (rkdeveloptool
> rfi), that is 0x7f80000 bytes, so it erases and writes the NAND only up
> to there and never touches the last four blocks.

Thanks for testing 2/4 and this one, and for tracking this down. I see
the same limit on a Luckfox Pico Plus (RV1103, also a 128 MiB SPI NAND):
the rv1106 usbplug loader from rkbin reports 261120 sectors there too.
Reads past it come back as 0xff without an error, even at sector
1000000, far beyond a 128 MiB chip, so reads through the loader don't
reach that region. I haven't tried writes.

> I end it 1 MiB before the end of the flash, which also keeps the two
> blocks that are marked bad on my board out of it:
>
> 	reg = <0x00a40000 0x074c0000>;

I'll take that into v5, with your Tested-by on this patch. The reason
in the changelog will be the loader's limit: the partition then ends at
0x7f00000, 512 KiB below what the loader can reach.

2/4 changes in v5 only in the SARADC's reg size (0x100 to 0x200, from a
review); I'll keep your Tested-by there unless you object.

Simon, your U-Boot series for the Mini B has the same ubi partition
(reg = <0x00a40000 0x075c0000>), so it would need the same end.

Thanks,
Weihong
