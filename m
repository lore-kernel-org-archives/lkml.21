Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498403;
	b=qDVg9O4GwhFHutc68z/lX4c/ZGr75aVNOlykZeS+kCgNqFvEH70WGqThyYWLlsR2GQyP
	 02X1qwkkxe3T3V7gaOkKrqdoqHDPrWBqUqrHvRGTiriZgN3Upo6Ltj0tYxhxL6q6H1pYP
	 oyfGlgmOpqSLrsJZBYZikXPqTdP9+8QwtQrsQSTyiwsuudmg4G35Hl5Bz1ndUmu1dtu/b
	 uhBdHTcVkFptJAKzQoALSSDE84vdS+irEymETEn8OhBWAAXd+jR90bwohcM1eATNZgS10
	 w+Ma83itjb9eeaoliF7g6RgIY3S9Y5kh46WvkSufLN7IqAPo9rIWEwGvZK/bwIl7kRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
	b=05fLkMuWZVtgMWuUcgPUR3GNsAB9To31WxmxKRjWrVusMuW4mWzbnM0ybebqHJyHbnW/
	 6ieCT9R2miNQHpIU0PhabVFgMIRN7DavbMrW7ZBLWlpVWHLTIf9piek/Nm234xrYPlFYs
	 mi+jQnS7Hg+s4rWJweM1ZJQ3YMsTihUgM1jth5T0CdqrpEypycFWTFSdtaKv2jhu4Guhs
	 fnjtvaxgQi/alGc4gTubFjjB8CxKPJuYR9Q8NEl5IAeI/MyU+Tkdlt565Y4eCpRw0abBW
	 kLiQJgL6SN3rZ0nuZWzZBKlZ4seu6ima7ZXDlQhzvr4JATha7UBTUN03UM0Te6GMq1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi6HDbKY;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A98606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A98606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi6HDbKY
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so3906206c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498402; x=1799103202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=mi6HDbKYs2zGZ1BpaxYN2fzhgcjOOlYRihsNT7h3u+0Sku8LtN+V6PiofLBIOG5Ktx
         RqSV278ZAW8trn9DJMvysi2FpnwX1YY0/b8AwypmB9myH+r3yxzIrN0s/tCDtafNUBBJ
         LQCPthQkBWL/YkMs/K71rXwjP0aH2EF1kAQ/nigawnG7EDP1/Q062tHx+scX7Xr5nMcc
         x8FgJoBAjc8FotxmNIZVlsa7UfVq+HD6904JFpjwoUr1AA/9/feueCQtTb2MGC8x4DZB
         t0Jqjpsl4JYt7nHpWQEAYQpGPiu+iuzgh7xnvAEtyU8u+0LjRDDKcJdk7qhF8rwQRGjA
         Twrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498402; x=1799103202;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=KU7zxFUxMsRxgoe0Ixqhd0HvInU+dqVqHLAGq46jkASGT9Ld11spsSWskNltGJ2jf6
         kxQypLZz3ragQw9GCnVcCdCCcUZDMRbJJLJkb3HOUhXaohLdMY+HZfbXVbu/StADMs4G
         4UmXKdjIhworCxsKU6OCk9v5FoU+GQXXElLcWfqQ/GaDtdj0DDO4+DuKAYMP0E6OUPv4
         kzmE0bg9mkpqh5N+NWZVsEEEu1IZnlrGarR90O48TE5QubC6CRaL9J1tzImHbEGLnZ7K
         Ux2qyEqiLBQuUwL/wXuiQ9Z6U9OjZD7tXUlNXxKyvaR4mZKgXPA8tc3pKRekjGnPa/cY
         AbJw==
X-Forwarded-Encrypted: i=1; AL+hErEj75vqG6MEm/Wl1C+ZsTDDx7LI+oT6Egrc/lHhGe9G6o5w2CDw+dGwapapv5zcswj/5YtmaJbBoPIKYvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYbflQKj7jBsXV+2NiYvf1FfilPjImLGWPSzt0q6fXV4ENqqM2
	rC6fT1bii7t6aDmg1jYOZtl+JBcuePW0SgrgBm0Y0KWVZBNrj9+Dsl/a
X-Gm-Gg: AZFdTZf9+r8AqdChrVqFTLa7JCOr/lAVF06R798DBa7khP+iK+dQPcGnlrH2uVVendR
	MRHTcolhJI8wmaZ+3i0UZFw9tvnczAhGWupNwoOotQtgu25tN1esZNj6xQ8lOQ80yjurHz39TJC
	Bc4hHgxJtZh/2e1W5884stC2bSTJlkRp8MD+ol6Va2jbPDM/41aOQG+ofFhmR7lTefQfEw4cuoQ
	O1+ew/Nc+ZKvHLK0lrTWjPhi+u8zNjd/uv2To7gKDCT4LyJMbnrhWVG7N8V0pl0LHjci62Dt84Y
	/qanlnPe/ZXG6z/xWvsaZn+GJAsjVde8GwyfWkHyqNeUdwS6sVxBwEBgMYir6snFWzzqVCG9icg
	UO3HXh5lQfwD4YoVMF4LLobJoDcqPtJxoH0M2zRuk9xpIXZsxfbnYQQoOfnDFKL4zj7071Lwj3J
	rTsuvds3kDnTPsClV253V9KZdou6bZGZCemoe3q4rHVpAIAX5zJpJRp4v2kTahlUrQSp0Ojz2Ug
	qMVeR17yq1Wzd8mXQpgxPgdXpo5lqvz7v3afdU6cTQtnbVqwX69czsiuzkMo3euXKf7ZiGiyexE
	y9mR9ORjNdUwirlx40DO+O5hvaXlWK5zMzGIxLeH2QXbrH6j5cMB1fvFReFouUCNm5vC4QsODxn
	+a5LVW2AUe0S0xvkwgAbjbzt3LnkBPLFzKPAUw8tpTA9oprZIjvSKwqQdpEV9+cGweKlSmrY79r
	81
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr20033720c88.12.1798498401709;
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm85607251c88.7.2026.12.28.14.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Brian Masney <bmasney@redhat.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Artur =?utf-8?q?=C5=9Awigo=C5=84?= <a.swigon@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Maxime Ripard <mripard@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Alexandre Mergnat <amergnat@baylibre.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Xuyang Dong <dongxuyang@eswincomputing.com>,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/9] clk: implement sync_state support
Date: Mon, 28 Dec 2026 19:53:08 -0300
Message-ID: <20261228225308.14967-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Brian,

On Sun, 06 Dec 2026 20:49:34 -0500, Brian Masney wrote:
> - The sync_state callback will be invoked for each clk provider once all
>   consumers have probed.

Thank you for this series. It fixes a boot hang that I can force on my
Radxa Cubie A7Z (Allwinner A733, sunxi-ng clock driver).

earlycon does not hold the clock of its UART. If the UART driver has not
probed when the unused clocks are disabled, that clock goes off while
earlycon is still printing, and the board hangs. To force this, I kept
8250_dw from probing with initcall_blacklist=dw8250_platform_driver_init
and booted with "earlycon keep_bootcon":

  without the series:                      hangs (1 boot)
  without the series, clk_ignore_unused:   boots (1 boot)
  with the series:                         boots (3 boots)

With the series, the clocks of the main clock controller are kept, as
the log shows:

  sun60i-a733-ccu 2002000.clock-controller: sync_state() pending due to 2500000.serial

In a normal boot, one clk_summary capture of each kernel shows the same
hardware state with and without the series, so I saw no unused clock
left on by it. The only differences are mmc0, bus-mmc0 and their parent
ahb-store, which go on and off at run time with the SD card.

The kernel is v7.4 plus Allwinner patches from the lists (the A733 clock
driver among them, now in mainline) and local ones, one of which adds
the CPU PLL clocks to the clock code. Both kernels have the same patches
and configuration, apart from this series. CONFIG_INTERCONNECT is off,
and I did not check the power domain part beyond booting.

The whole series was applied, but this tag is only for the clock path:
patch 1 here, and also patches 4 and 5 if you want to add it there.

Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7Z

Best regards,
Paulo
