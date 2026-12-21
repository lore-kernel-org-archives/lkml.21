Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834301;
	b=lHvXPh1MNAHfgPRQwhyHCsBbb4KB8sl7J9MP8vRSY0hYe9h+j+ZIGE0nbZGXTOX7Q4m7
	 VaFnKgsHd1iRBakkcJuanPcNaFe2wjmQjbuwHHTxdSlIYTF/ncrIclfi7NyIyn9un9Svd
	 UJP++ZW/n6S3kPzl5RnzP+v0lD+N5t0zGC4q86bUlTdd5uDfLl7uvL0xfhOdcCQfv1+g9
	 RRF5+TYaVlILVCBKvmehte2hiGsJkEVkyaviC9U1XAIbUKifAXmTwaAQsCp4pY6cjWwU/
	 E6MXZNH8cTFSB0ktRo/LKe3L0O4GnBsNsRSpfd3hznP+QO6ZZ/U+dizjZoOHtWmuqxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=taiuT4X8hY7dXVWN0oHHMGK/WoUJjl2S6cLGvz8yDa4=;
	b=n4E3f61o/YvopXF6AIq2iVjzVoToxEOTsNfXJCaXGYeQajcQxoMwraU/BxDXVwVgBVvp
	 Iysf/Bpb0u4HtsMGl/L2JC2RdtchwbrghSwxlqfGx1oeRdgdi/68MLcQosXfxRDWrJulD
	 OPXuVXrmoXQ2rZhGKQ5QUK2MA0uPZxZklwtp/WsVPz/4f8MHh98pAUoz8IathXu8gthyj
	 iXCSVgb47jOP+uvo3U0jTtY9yu3bZCfTcuMR16DbW8Fz+dVU0uGIyT4J8lw/BH90izXi/
	 Bk433RtA8rvJVZh3vmz2GyrBhZzHB7VDYb+id154Fk1si7Mvs33ERn1rUelHMGo/MqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1UbAevY;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D803D606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D803D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1UbAevY
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b7839816d1so6042557c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834300; x=1798439100; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=taiuT4X8hY7dXVWN0oHHMGK/WoUJjl2S6cLGvz8yDa4=;
        b=Z1UbAevYjqdytohNTNG4tR5X/uyK+9X7IeVwMcXrKDMuIHm9Gy8PPN6hluSc7RD8bO
         xdtRNJxWFfNR34H6/mVYUP5+EaUtCDfXVCo2KeCBTiFfDGsVmDtYYGWj6FavaIdbVaDI
         WYAfVk1RHS1abNW40KbvMQx9BVHOh5a3iiqfp4eRg3gc/Q/EmeV2ACcPIV64kGvwTG2z
         oLHubaXvkDC2zsl5EC5EiHSw/PMSW9V0hH/ecwiTMkU3S3pGMQl9uEH/+gFf5q3CiGWd
         ePVVT/fayu7IsTOUfYadI0sHTUEAoMVVvP2r2D32OAlZs9ECkp2HmP03m9QFly7By9Kz
         zltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834300; x=1798439100;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=taiuT4X8hY7dXVWN0oHHMGK/WoUJjl2S6cLGvz8yDa4=;
        b=Ip77htXEobiSQ266m/dTcRQbL1hdOB4QXZLubSnZoHyID3qTbeEt9krwJxmyV98pbb
         KIdL0HZQSWml7H2/TESKIjbhN0MJ2al34NrU0lZuEKMJJRF4ykGv1kf+p+Uaqi4dmUfo
         T8JcRMhrNKf1nf9RLmEX4pi8uYqjo/lRdny53SEmpK+5+U6Hkan9kenjc+Zm01qcy/Hc
         dOl4LlvP3Y/CufQqev3zZ0mcozXWHztPL0isVXNClIc+yoPLA6G+9FYEqB3IBB7vRkW0
         bBSK3kfyDRQ7rtnTKXu8fQN+oInzi/jyJSqKnJ+h7WNdENVC5VkS81RkxwhnAhIp9LjA
         /GEw==
X-Forwarded-Encrypted: i=1; AL+hErGuoFG8e8s/5OrnSa/GbhK5BojwzQ1GzHL3IF5jn8u4jZ35ldcVFyY0R34WIKlf+WFvZH03y16eOJHJmec=@vger.kernel.org
X-Gm-Message-State: AB4q+uGza2jsD/r5TOKrpZPU2YRkAErjSZ1KmvZBHs5NO54fntFe/bGf
	ekIGvVx8hDbWPf6CHMcf9f+3UtwA5ccseKgCVZ6l8YwaMoQ5P1LTdHH+
X-Gm-Gg: AZFdTZfjkM30z/wbrkSXBTv499fq7qTk1phqIHYyDI7bTbXTs6hFPRXziAA1afvMeHe
	ImfN3N72HifZkbysM3nEikui2JqGRVM6YhksZgpuRnJJghK52uasPA7O208/gU2vd74Bhc/VbJF
	fK85HBUL+4vbWjzs6GLrHUu7LAvDgofEz6Tst6XtVStK75wxLKb379uvhSsMV7oxaKIcb1PCCrZ
	RGDDFUqt12L1FFftQydRPpywc6ge8tWOsRoVfbGQxfog2K1SVoZgxPAeRdCq73FBiC5XglCyOk3
	Zmr9kQd/+VXj/sSHdsLCX8kd5TaIAZnNk1Djht2Q/ETREA6RFi4JkGMSf42Ltj2H7hxWmXCHY+z
	dLnfpEy3xiJ9IdAhqWBXTxNdgNw7wMfpvHpLBCuRm/PCvixYKb7oN3+vldRYuEl1LLmNx+5nYxu
	1HJIf+uygWwO6w/Bz432W4QGMCqIpGLZqnL/2LDvF0NVvkKHlX1UpwSGOXDd6wEtE/GrBwNF960
	RVztrhJ5ZDReCbrbisNLjciJP65d4b/x+WYkFq7ISwa5gw8DzR3z20b8rImMqUHzVQXTGf/ToGw
	UzpdIBAWsLZyFkUGpBg4IGRM9gXZ0wBPR0a5OwIgMaCgVEW1arpDFEDq7Bm+Fuyvm5q3E3HGi/8
	Bz/x46f1DTI2gIlHn
X-Received: by 2002:a05:7022:1405:b0:1b6:b42:34eb with SMTP id a92af1059eb24-1c14f186b3fmr6911903c88.20.1797834299985;
        Sun, 20 Dec 2026 22:24:59 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm22316860c88.0.2026.12.20.22.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:24:59 -0800 (PST)
Date: Sun, 20 Dec 2026 22:24:59 -0800
Message-ID: <92ad2e1432ed562377e51ea76abefda3@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/9] gpiolib / reset: resolve GPIO references via gpiolib
In-Reply-To: <20261220101410.70485-1-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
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
Content-Disposition: inline

Hi Pufan,

On Sun, Dec 20, 2026 at 06:14:01PM +0800, Pufan Jin wrote:
> This series moves fwnode GPIO reference parsing and translation for
> reset-gpios into gpiolib and adds explicit bank ID support for
> multi-bank controllers sharing a single firmware node:
...
> Changes since v3:
> - Rebased onto gpio/for-next (7744d7b5ca3e).
> - Replaced v3 Patch 2 with explicit bank ID support on gpio_chip and
>   gpio_device plus 3-cell software-node references as suggested by
>   Dmitry Torokhov (Patches 1 to 4).

Thanks for picking up the bank ID approach. I left some comments on the
individual patches.

FWIW, I also worked through the bank ID, software-node, and multi-bank
gpiolib-shared pieces locally while checking the corner cases. If you
and Bartosz would like to split that part out into a prep series so this
series can stay focused on gpio_device_find_by_reference() and
reset-gpio, or if you just want to see it for reference, I am happy to
post it.

Thanks.

-- 
Dmitry
