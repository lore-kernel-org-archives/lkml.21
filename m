Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726583;
	b=dZ/ZoZz/SFeBR4lpn04zFOfe9I9xkPyXRun4OVbdm2Pi0DH8hHPB8zEEMJ2KcflU2Ir3
	 gzZAVc0/8hbuIRZm22Ez4nYHSlXymikuRBmcrm35eAKQyqzWOdAETMhKVj7sNUlNqZc6L
	 ei2pgB0n2HC0Zl4FU2Ckd3m0PQEY4O2bfEdVO9h2JYq7pj6jO+hrClo918sJeLXJ4mdPl
	 VgmmPe3ki6A70PavquPqWwjwXbwTBupnHqKJbd90QN8cdRp77NQ4aOImZhR60OTF6PMxo
	 cV+LzJ/zgL1oSVWNIwTEsZ5jybnsGEwPcZu78h6arEbPAAuv0kMuhVz/F/HQTv96LXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
	b=gJdt7iS3//Fip8WkyMC4E/KLDT9wxoVbAfmSGaKgHm4v++VgXeb+R/XrXXtAgD6Khkkm
	 cBht1fV+KZfXHB5o/gcEKSpt3zS1WpcpBB8LYvHSzjCp+D4Wd4aOkplkl1bkTY7+/zUlG
	 qAEh4UW2imnU4FPCcZ5ms3OFvQVozdKlhdQJo8VlKSEbl59waZr/uvTH6JVyrQj9Ziso4
	 rwjLYjYc8zYHBHiriZuCzMQQnHmbUvpRnEaGzT66mXpCzNVF54Ui2w8XYrdr1OIpB/Onb
	 8TwGe6ZGBir6QpbE+TAvwKHzzGXHzxt8OFXPDETyMv7U3AgDg0xtuiU2QU0sAfsQmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3VmBrv6;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF06606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF06606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3VmBrv6
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-389b2887035so469326eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726582; x=1797331382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=P3VmBrv6RFamFopBrQIjIM5hnUodHOjOBkH0r6Z7tAE6nUMHe26P2iO5XJ3BdQbDEY
         LYrDQ/HfJWEkOIGom0vlkW1RHsvXkzrz6vewt2rmx0X1LZqoXt4D5A7LurJDFZKsx6Xo
         zVPiydTvaaAAnG+to/nVUDkRXUS1AWj5PibMLwevAb7n3WM58koEZfbNFX2MqnhKbsil
         0rxHnDdbB30tJxEeNzbf4J1fmEobWm/xf2KD2YvpGCR0QzcXEMTysd49N5qce38SRGLj
         renY0Tbp/OFepez1SiFPbEGF36libAhWEPfKgKuEw5CsB3i//r0rync1c2V7L9O5IXMi
         zYUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726582; x=1797331382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=t8wuEnqdP9g+TSDjm5tcngtQiXsVk0duIRjdWubtlizNb7zATmE4hj8VXvIEggyaw/
         CyFjl80f9SPnJ9ijJ3hXRn2RpKukCXziQt7+Uc0ETCDKhNEJb/tI048IWGC8NJwgyTix
         xyFNyTKSqRek5CoJZELgJb+KLW987TBatI7+iFZ1oGoU64G5Dv3GgXwDQVbXUu6cxGnx
         5gMiPybEi7oZol05W2HD6w9gHuOhdza9EFQg4Bub1D2LsILa5MKNBN4t0AicUKyj4C6Z
         cBOLs3SCsgScZwTDY1DDKdK8hq6LK3x5VxycvswkTebK3D5ZDMQN0wGxc3dxpH4Ew7p4
         rRrQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ/zf1beVXJi8bXLC1pizSmpaOpSJ7iDiASXJFwh1XPZ8mwFc7BQycmGF+Yrrjus39e4IqqSMA31T6s4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTtgpHvQWW3Nq2MkxVn1kYo6V960ssoHyn87G4n0ebFp+3uvot
	BNJbePWhAk7W6zz3B71H/sSQucQkmPHP9dVBAFNw/sDm+oEvcZYIy/4j
X-Gm-Gg: AZFdTZeVOcAbqMyoo6jXvv/IAq9WynYuDu4x7uuxU4Hu45wAAVxOmgQwm95DbfV3t6/
	SVNavzdzaIVIJJt2JIvVvm2EpApOhWmfJIxcf7xrA9TXKJkN/iBqbZP6uc2KJwxaYFbBhKPlGPj
	i6vUuVy+VDCZzKKxY+d4DD02mzEcn4lWEu1AuQy5nZgCJ6MnAr0MHaqYVBLjM3hOzuMnsE8Xr/X
	w4KldPUwlYyRFVMrRultnpCF9U3K0cJA59Sc/Q63M+bIqbdJOzsCpM5+jE35aaHHLrzSwiZhLwd
	whm4qp4SakzodGkzg/iILJbce2m5MOKymILAEUkIhlSlAjeTbYikYLJp12+QYO00DW40ZM0/SjQ
	KK2yJjO+eKgyqaOlJ+W8eKl3tlg0Y5Fbb6yJbTCw7ntk5hdIXZlVNHH/LlVKGThd3mp3e04fwx0
	w1RlXZ8qMyaJq7fNT1qNaBN2wpJNzRh/WYCq+j1mu0Tr6sB0+g0nV4K06sfBDrYdU8IHWXcqN9r
	jGN9AgrO9I/90f1vlReohp+xjKKEqI35tfn+kcFlX8Xlrj/O0gH7ZZwXAkzLeeqKAFbp0ONTrAg
	cHbjh4lSq2I1QSashgoorcHbxqXlSiGJBkVTwj2zLTWKdnPkWxr7OoIhz6HH1t/e0x6FevbRPNY
	UYwwEOlMEOLUncHCZJn3ZG6UQBKQbcg9rmyTZFKQqJkCQo0mC
X-Received: by 2002:a05:7301:d18a:b0:36a:270:ce76 with SMTP id 5a478bee46e88-387521b6831mr13664355eec.33.1796726582247;
        Tue, 08 Dec 2026 02:43:02 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm51227157eec.20.2026.12.08.02.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:43:01 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Tue,  8 Dec 2026 07:42:32 -0300
Message-ID: <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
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

Hi Alastair,

On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> +		usbphy: phy@4100400 {
> +			compatible = "allwinner,sun60i-a733-usb-phy";

Following Rob's comment on 1/9, I've prepared a revised binding
(not posted yet) that requires CLK_BUS_OTG for A733 and keeps the D1
fallback.

Your DTSI already provides the bus clock. You mentioned in your reply
to 1/9 that you would keep the D1 fallback. The compatible in 5/9
doesn't have it yet, so could you add it in your next revision?

    compatible = "allwinner,sun60i-a733-usb-phy",
                 "allwinner,sun20i-d1-usb-phy";

I checked the A7Z and A7S DTBs against the revised binding on top of
Enzo's A733 tree and your 5/9. Both pass dtbs_check with the fallback
added, and both fail without it. This was a host check only.

The bus clock part of the revised binding follows your 1/9. Would you
be happy to be credited with Co-developed-by for it? If so, could you
also confirm your Signed-off-by?

Thanks,
Vinicius
