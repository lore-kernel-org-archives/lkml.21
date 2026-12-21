Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875411;
	b=shyn3c7HY1jcMPVZEDO3jwCCs1GpijuZxphLEv8/7QY+wggr7BUcDmjBO2JNK4dQy2FW
	 1ltCu7/o3BMpmMOgkaTyNeJk2w84uFo1tEaaD5a5F1De8wrT6o5AR57zQRcQWIDuSIEfl
	 lKxx/LxBcSy8ukst2HU8Dybc0QkwhswXNa5+j7qi9u27lSo18mRqt9DRgpJUsog3JXVFb
	 wQfBcXqrq9gZN1bMkNGJ/mSEKIUbJbJ0tuTSJF2+yE3xQp8Lx66cXe2hKxN4ZW8E8n0Ci
	 c7j6INZAh3TgdqKM+AFPkc0O0t6FPraWHjqk1LAGv/cWTUU0MKEN3JCRceOi3FmenjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875411;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
	b=vkuqgZSAgutqAx2wZ3NMblatQNmITDXF53Iyb43Wopc3OKqrwo3OiiQzTfpd/rCcGCEy
	 UIg4IzCgAtxR/XwzwS/7xohhSixXPFi59/gTeDSxsdkfJQA98oO/ERPYV1AJO+EUABWY+
	 9AX37R2qY71LigeWFk3NarR0lDBUTAO17r4HfamE5lTrHMJgk2okoz1uj0Dxp4kdCChsZ
	 k7MbL6WQNu6w1EQkAqErTMVAwxhs+H8agV9Ae+GaHpmOpv0z3HZbtxTajXMTWXHWsbFRO
	 FowvO6YlGYVR8whIgpf6HQhKuTsHawZqtfnwdsup/VMHQ58h0eNGA6M/v5l5DR3vS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736B3608EBFC
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736B3608EBFC
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd999df950so121395e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:50:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875410; x=1798480210;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=FoXGV9zLjqGivTAC/zlFGaOMG+Ou8KORLCKJf8bbGr2ehR0+8YgE+v5G2MvaR0hOAq
         xmHMzbwyNmcjEMkFWd3LV9PbT/g/4ced3kjCw+IdO3uExLP5GjN8F4LSJUkRg8xAzK1C
         VnHHMc4Pzk0DuJ6yisdtgXtuOEIcmEumbGf+OCcQLDc7hG3X4fJ/b3DZ5ivzwb3AFgUR
         Qjrt8+9X6iV7aRxN2jPuk9j19xjatT5rUKAec7scQ1ytH+PrAMM5/FDs70arad+kls/b
         4Wibzfdw4DcCvgdSchXdZD9al36V/uVffPDcGw7ZujkD/lhF1ruUgYEY57iOdxwq3H1S
         xR8w==
X-Forwarded-Encrypted: i=1; AL+hErFR1rJhXQUX5cK8GUh2xBZMVt1Ol7+5f9RD0BiYGPV0Vy9b7WUKnYi9m7s+EwkW1nYO8Y3oT95XNpusStk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCuyPWSO1r9MWSj8qlW5k8ruZWgJY/LiUSb7Woo5VpRiRkkIhk
	6sCLyJDVMpulT691+Fn/0RgbiXh+dpFE2vxikpEbofxB39xkDu33SD5IsKYjDA==
X-Gm-Gg: AZFdTZdixtFs3ch0yo04eIWpjWML42X1Be2yplg5qYDPNuSWmqMaKft+tUpaDZgkQmK
	f5g90p4YyctjmkbipU1eSPQVXN/dmV4326dSd3MaU7uSULIl/Tegu6AYS5cJxFxbOGqiDMmlG1V
	ovlka007A3Gn9+uE7RQ92UaYQWaNWfFx9TjzSYUVGq+jk9nw3vLVaVnvpVIDRgJgz76bXvd2GzJ
	p2I5p1ChIj//6rycnTpUD2wNPt7ya9W7S9j4FRwz8R9CNm+FH4IBFPEDNrPW9hQd9GuUKNly1Sv
	IWUGGyoyxqgBL5n4DvJ33XGIN4DYoxk6RAp4RAbicbllHybdZVdlwODFFB+Hj4YdUOTbnOuRdl3
	i2WsJPJgxWOsoO9FDYVyYIUbg7tS8Xj3cgSQ58SDFy1/o/inrje/8DchH+We1KoEnFebcoO5zH1
	FDFt1bBwe1E5ix2Zft/6NVXG6WC6cJuknZwMj0238NCQyY9YUR7QnAQtXS9+nO4+GRYGmTwebHv
	BaWtCxR8XfXF4d/vwikL/GSH07Rno84PO9q40Kg4AJTwBQJku69ezy6jZlvXhVD6Dm1oCDT97E3
	WHNTJMTczv+Ln/Yvk5QPduVTwAhwfUfkWg4geoiZub+BIHw/NzXrojCFG5AIseK4a8130zjNTgb
	9SPjz83obM0fDFPz8mhBvRLYwNZccBnFInoSxzKV5txFu4A==
X-Received: by 2002:a05:600d:82d1:b0:4bd:8aea:160d with SMTP id 5b1f17b1804b1-4bdb24ece4cmr139962265e9.4.1797875409759;
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm72973945e9.13.2026.12.21.09.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Mon, 21 Dec 2026 17:50:07 +0000
Message-ID: <20261221175007.478937-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

On 13/12/26 11:43, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:

I checked the 8 comments on a Khadas VIM4, with v3 on next-20261215. I do
not plan a v4 for them.

Patches 4 and 5, the controller restarts before the USB 2 PHY on resume:
the order is as described, but it works on the board. In a suspend test
with pm_test=platform the USB power domain was switched off, and the
devices on the USB 2, USB 3 and USB-C ports came back. With runtime PM
the domain was switched off too, and the on-board USB 2 hub was found
again. I did not test system suspend with wakeup enabled.

Patch 10, CLKID_SYS_PCIE_PHY: I restarted usb0 with this gate off. The
USB 3 PHY init passes, and it returns an error if the PHY control
registers do not answer. The port state is the same as with the gate on.
No USB 3 device was connected in this test.

Patch 2, exit and timeout paths: the next init holds the PHY in reset and
sets the port registers again, so it does not depend on the old state.
Unbind and bind of usb0 works.

Patches 4 and 6, dr_mode: only the host role is supported, and the VIM4 is
the only board that enables these controllers. This can change when device
mode is added.

Patch 9, missing Fixes tag: this one is right. The commit is 140f074c3127
("clk: meson: t7: add support for the T7 SoC PLL clock"). I will add the
tag if there is a v4, or it can be added when the patch is applied.

Patch 9 is new in v3 and has no review yet. Jerome, could you take a look?

Thanks,
Lucas
