Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517178;
	b=aJNqKtk/9dK0K9Lg6iw/RsQGAdJXr/6WrHQg2MNBV/9vGcmk9VqIUB8blAUwaqWDizCa
	 6JXmyDoYg2FDkvkFB5LOrk8g3JsTr6w3ZuR058f2fquGJgIHiHuachZILOgSoMyh64HwS
	 xGBPwp55ZOkqcC+Ccd4RN4SUj/ytXMndpkxCKIuPm4OxSPT0dc6u/XIzoYcGJIw0ORLs2
	 9cBREleKzJmAtUjp5vBDRJn+FM2y1JWoqMTJb4dKs4r29O4oyDB97eNWlXmCE6OWeiDoq
	 Y2SVS2rc/C7lpyR+XfiAjNbzpsMoVNWb7M3ckw4OJIR3900JTSH3kN24rI2IvqxHKBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517178;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=;
	b=A0137KqLGNxVDb9qd2WnWvwhatLV4Ki+XiiAhC/IK+HbtQ4PLMNJ/mJsMmjdqHNTo7lB
	 I69AB5WCHa2Yyf/e/kf9vhU8p0PIGqo3rdSI1XaioREAxFGXJ3FpfX6ITJhAX2cRHoOic
	 9+ndroNJhReSU/9raCC7zQjLKYUtG2hCj6YP8kSKqB2uCb/xzg/jMFHUVgSdtu+Ox1Gra
	 mlBSu16qYVMItLhbJ6CAFY2PscdHpsnJUVA+Qk3xjzfiDAelDUxVYG9C6CgcKe9jChSEK
	 QlKjEFbk8XkKnljRwiUPURWGLJ5THqFftemRrtw3irutbd5EZYBh8HxV/YvefLAqvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aNR6FIu2;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88035606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88035606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aNR6FIu2
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-3282db206d3so9616487eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:06:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517178; x=1799121978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=;
        b=urHJGiW40zgEVNuKMuClg/JSTHD9NjD4URwY/mA1VmbbKavj/riY2496Q+tASwcmu2
         Qsb8udivCQSnT7+qIPQ/t7vI8G6rBbSUsCUhLTGar15hLw9LL+gYhHJOM2sXsw5z9FEs
         ECSP2jbluabwXLSrx3Sl9wh+B/Fo+ef9CxHVIwny6UgKXLuG7JLxTxCGKy58ZTHPGGqT
         UzP0yCp4oN2dtqqUAE0914SOoVQfFN4xvYH7IZ+jFkBC91YE9JFdMitgRCDq8eQ/2YZ5
         702e3+uZFiwui6iLG1sFEkM8/oJn/FTmpSs45ydIdiaTWhcIT0HUnHu8bO2Pq00gOmRd
         Mw4g==
X-Forwarded-Encrypted: i=1; AL+hErHR+7GCQLS16XcJYr3NJA8T02/7ykfj1xnbMp1yjsl+3Ujfwz849PGnkyfB9FdZGveLBqEsEEMfJjT42FI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv3iWU3/ULj95aaQOm2uAbLFNggEgVc25xvjq//xQFsPz4qxmb
	saZ8mgjJo0NXQQM/OaSolgwzf+z7nFegufoIFM+X7m/pbhoGgHaP8kkmCwHYdcQgYg3KsDVu0J4
	9NmK+XKjo7h6zK48Kku/6lrYKxygBUCkD3DV4PwtK2PBVa+HWso6uc4XUfXk7cp9N76uaxbHFql
	kUfhfB5cKpXBScrVrEzD1PCoxBx1FsLsQCg3IiFobxCtvfUzDFW+qabEd5BvaCmKLBdsXTDQL9J
	z43HoD/yNfAOhRHewFS81cl
X-Gm-Gg: AZFdTZero3CoSnJ5SPjS6QnrSU+kKmHlf0VSeSyEgSX9vJwhRpxg/UuczkBp6n5LSeY
	Je65OejHnPZUP0Ynzhw1kQGmLl2e5CuqA9BpU7PuSVj6ORs8SXlzXpP+UfXfA4WzHMn334ta4n7
	L1LXoGQr+HHg11yCi335aTylD4dBShfktKPb00MHAKChnAZMF5sKMpZxgvbcNgOEZS74SzYh7G1
	RfAIuvmvxph8bojPkr7o8qSL1xjRfWHwKevbWIsQUaDK+AYq63jkR4gLLj+IH639F9hnjlf9NOL
	J/BaLxc5sJpu/wX+o48B82/4bl/y6ThYLa59cLPyfkg1FBD8c4ZNBa2bNes4sJCtbjYEpl/UHsL
	RU0/JC5yCL7uT3kZThfdRvgdp2xZGv91FvWy9kBalY3tE5UFi/tJ6QKlQAdNiU1MUNkKxcqYAur
	zHOiRNzv9VzoIgABv7izI21Q4Ft3u1zgElKc+0Vd/gpsMn2BN+
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr34103880eec.32.1798517177386;
        Mon, 28 Dec 2026 20:06:17 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38d0078df36sm974000eec.6.2026.12.28.20.06.16
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:06:17 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75e01so808795385a.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517176; x=1799121976; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=;
        b=aNR6FIu2xZNfS0UjausqPV0dAQDFQMa1M5087TJ7P9nsyx2FsGaqXeq7x8b2zb3QJY
         ufnip+1uordRfwEe3FuW2jNozZEvHjRNxp/C9VWXKhoH/a6Vo0hTRvWcB+wRTLBRtW+7
         zWeZwaU0UZshEarGvMEFHd194qnr3mqSbYZm4=
X-Forwarded-Encrypted: i=1; AL+hErGszwRvLIBe8EnYkupABWCq/Y3G8ygjkJ6nThNl+rCU4neg+x0P05Bt2xx7MO/JkGdXonf7nZGYBHpc0HI=@vger.kernel.org
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3962500285a.4.1798517176026;
        Mon, 28 Dec 2026 20:06:16 -0800 (PST)
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3962498285a.4.1798517175559;
        Mon, 28 Dec 2026 20:06:15 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm2066988485a.38.2026.12.28.20.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:06:14 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Stefan Wahren <wahrenst@gmx.net>,
	"Ivan T. Ivanov" <iivanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-kernel@vger.kernel.org,
	Luciano Nery <luciano@lucianonery.dev>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	linux-bluetooth@vger.kernel.org,
	Will Martindale <wmartindale@gmail.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: broadcom: bcm2712: rpi-5: Make Wifi MAC address unique
Date: Mon, 28 Dec 2026 20:06:11 -0800
Message-ID: <20261229040612.3480376-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com> <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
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

On Wed, 23 Dec 2026 15:49:06 -0800, Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org> wrote:
> From: Will Martindale <wmartindale@gmail.com>
> 
> Every Raspberry Pi 5 comes up with the same Wi-Fi MAC address,
> b8:27:eb:74:f2:6c, from the NVRAM file in linux-firmware.
> 
> The bootloader passes the board's own address in local-mac-address,
> but only fills in a property that is already there, in the node that
> the wifi0 alias points to. The property was in the first posting of
> this node [1] and was dropped in review.
> 
> Link: https://lore.kernel.org/all/20240731062814.215833-7-iivanov@suse.de/ [1]
> Fixes: 55ec7b1b9726 ("arm64: dts: broadcom: bcm2712: Add second SDHCI controller node")
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
> Signed-off-by: Will Martindale <wmartindale@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/fixes, thanks!
--
Florian
