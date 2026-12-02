Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191672;
	b=dd5gOCcOgAePbPfIyFbnXV7jJtt5nvJK7Ye3+wpgvv6D32Pu6dde6p0LBNx59C6M5q7j
	 aXg5AqtqBRRyQaYh3k/R87q64tS+Au4VSOsATTU4zAgs83JO2e9m7xPoP2oLLlX1njiZX
	 EhwNZLxw98WQRq/Jg1NwlBQn1FEZwlgNGz+9Ho5LSCpMWYmBnYffw1uLJgzaWqjfR9pq0
	 08x26vtJrEAVyWAL8aiChcH4tRgTeTuUN1chCZAUsjUBY1NK4jfs5tCW3IH6Hai8ZPf93
	 fbHJ14Mn4DnqjgXvahF+2/qagtvb06PTuPdf7yoplLD7tmB1r07GqFpPTkFQuz/ZnEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WjEYAt++K7JA8tovT52iSx+smDU4b5SvwDu5h9g3WWw=;
	b=5C7gAtOU+04Msa1CvdBMSIdF/sM8cME+Jpn/g0ZN8Do2/n5f9SiOwb4QBQUK4Vhg2tNO
	 46O0WLTzukJPOX61tmRN+M1IekMEN8fyVjxx3jSIsFY7vprlvbujnS9bovFy+IpKZ4aPh
	 d0XMWGr3qLFhA1ySjk2bQNH3C5mpkbsQg7XMT8hiALabfAo2eY92my8oLDab2Q9zLoOQa
	 SFVKiMnIrditbjZh4qDP5Qplqhz9k+JN0CpMGxSexv17zD0pP3ePhPDQy1NVSinuhHoAC
	 o1JUTaRSPH/QIpKv+89Og0zoVtvgQ4tzAKKo5koYjXKFvHs6hLlLyc8O/lMVmFuXUvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsqPG3BL;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F85D606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F85D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsqPG3BL
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7310463c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191671; x=1796796471; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WjEYAt++K7JA8tovT52iSx+smDU4b5SvwDu5h9g3WWw=;
        b=bsqPG3BL0Cb/FxPFmNfT6UerkhPn1TERrTOROjjGW8YJ/CBDAm14Ys+RPTkVZpMMCT
         /UnQ8tvk4UHU+v/vwIbDrd4RKCxX04ICrOfETvSOpQ9PNGHn2JUSfdTB/XUq/GsGC2Pl
         KkO2uAw9EAMALBj/2E4+3AyE7RhAZe4CYIR34x1+Y1ksi3rTJj3kpaDwp9aHbPorSbCE
         5RPXEO6rxftF27g4Ld68vbzy1lqQ7HCip5RsHVbypkpnPXuALnZBWBeUDoC9AAuR4ZxZ
         +LdEO0DYVfh90l9k7JFN2SDsFrZoD5+GmS9w0agmreVKJols8TokQEh5LsQpX65/DGap
         3DJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191671; x=1796796471;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WjEYAt++K7JA8tovT52iSx+smDU4b5SvwDu5h9g3WWw=;
        b=2ikKBXPofzN5pgHBwFSum9xoGiszolNP2xN/IWrl0tQMYPR7GW1/O5JOMZLxZyxTYH
         6uXypGbZQflnyeIaZqISZEjZtFk/915b0tZp+7bfhPYsRdeXqbRrUepilgCwhAO1x2x/
         NYhpz5fa9+z3HhsLsiz0FZ5yg/F9QSyQoILwQcWMQSf17cF9DcMNoUd79+saOz9n6qvt
         3tGG0MY+hwHb5X3WeynswUh7K1IZ6d7zcY62g0p+R1L1OD97Kqhrd4muKJEMHMNsvRI9
         cYE2LEWQTCTH/U9mfqkM9U2Z9OKMn7wUiqVAucijQAkB2wAe6ZuNR3lLwhha/NqyRW2j
         jW9Q==
X-Forwarded-Encrypted: i=1; AL+hErFuSg3i5hqc1esekuib5WERnIOQEFNzLE52oGWVOHpFu0MugANcBhYYyncePfHotEz+0grzq0g8RY+U22U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ldDsLWld0mOeIGGlQ4Fv+PL/fS1f88I2Ib06vUAJB49w6EuVt
	HrTBThubilDSJpMjXxFJ7+S7jkQWaD4E4pevlyuVvMwkQRJzzxwYaeHk
X-Gm-Gg: AZFdTZd0n9SfgxAZEnm9TpCoA9JeWoB8+mewVMFxYlhnZsI0rGTCMWJxGVSGi77nDc/
	aXDYRklTxf2yXGJJVUFMB3J6Zb5RyLUec9G0jHMfcmG2gbRO33I10maoUEefQTxtCR/fbhWvtcn
	rM9LUrDRV3OHs0UbzeC8KIlohf7A6pzm3zaXaxWEZlk6jPRgGuapnF0aLwKrcSeoaaCRRn1CMeA
	JBuc3K69EJHciXMfzDh3NlZ7a/wW28pRXo7+jwFMno7bDz+FXHnEOLUwxyYALcNmFHYd53r3na9
	RxhsFgssvOz2wWyE8o7HdgzvecsWlri5dTkuDXvJAK6XBCKma4kMsAfmK8M+B7hDleS0YBlEiX0
	GAOnvQ8CMg5xXIAtyKWR8wdRKbFovNopFhfqKgVOf1lzySrSGev3egme5YxZat2j18IlQ/L153y
	RLixAI2/otDaw/AsSX97GfmbSlIncFZVo7Nf5P+nUe9FuelT15qOTxSm/Vxav1Znc9BuDHtNwPX
	wGCb8NNffhh2eqUuADepLXBNZ/TmyYnJGQbNwNK/KndOeRzIX+xKjxlgbCjLREQY7n7bv2RY116
	7BcBgJ0SnQIkgk5ehTeClh8QdNYeVdfr2VV9lug2pIZo22F5VqkG3oqlkW+b0WR6+H8S+EWRofc
	2K11yiQFrUyAiIw/Y
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr30745144eec.11.1796191671430;
        Tue, 01 Dec 2026 22:07:51 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm120890317eec.6.2026.12.01.22.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:07:50 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Tue, 01 Dec 2026 22:07:33 -0800
Subject: [PATCH] spi: Only use software node name when explicitly provided
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-spi-swnode-name-v1-1-7eafe51b0d0a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKS1D2sC/yXMywqDMBBG4VeRWXcgiVRLX0W6iPFvO4VGyXgD8
 d1N7fJbnLORIgmU7sVGCbOo9DHDXgoKbx9fYOmyyRlXWWcs6yCsS+w7cPRfcFXe0JprbWoEytW
 Q8JT1PDaPv3VqPwjjb0P7fgACV0i5cwAAAA==
X-Change-ID: 20261201-spi-swnode-name-638eb05707ec
To: Mark Brown <broonie@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Commit ed8921188f35 ("spi: Update swnode based SPI devices to use the
fwnode name") changed SPI device naming so that devices backed by a
software node are always named after the firmware node.

However, when a software node does not specify a name, the core assigns
an auto-generated "node<N>" kobject name. Using that name produces
unpredictable "spi-node<N>" device names instead of the standard
"<bus>.<cs>" format that board code, regulator supply lookups, and ASoC
DAI links expect.

Check that the software node has an explicit name before using it to
name the SPI device, falling back to the standard controller and chip
select naming otherwise.

Fixes: ed8921188f35 ("spi: Update swnode based SPI devices to use the fwnode name")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
This fix is motivated by converting the SPI board info entries
(wm0010, wm5102, wm5110) in arch/arm/mach-s3c/mach-crag6410-module.c
to unnamed static software nodes. With unnamed software nodes,
spi_dev_set_name() currently assigns unpredictable "spi-node<N>" device
names, which breaks regulator supply matching in
arch/arm/mach-s3c/mach-crag6410.c and ASoC DAI link matching in
sound/soc/samsung/bells.c and sound/soc/samsung/speyside.c (which
expect "spi0.0" and "spi0.1").

Existing in-tree SPI software node users (board-nokia770.c, db1000.c,
lenovo.c, and spi-cs42l43.c) all specify explicit software node names
and continue to receive identical "spi-<name>" device names.
---
 drivers/spi/spi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 0569f30785e9..d329103108d4 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -782,13 +782,15 @@ static void spi_dev_set_name(struct spi_device *spi)
 {
 	struct device *dev = &spi->dev;
 	struct fwnode_handle *fwnode = dev_fwnode(dev);
+	const struct software_node *swnode;
 
 	if (is_acpi_device_node(fwnode)) {
 		dev_set_name(dev, "spi-%s", acpi_dev_name(to_acpi_device_node(fwnode)));
 		return;
 	}
 
-	if (is_software_node(fwnode)) {
+	swnode = to_software_node(fwnode);
+	if (swnode && swnode->name) {
 		dev_set_name(dev, "spi-%pfwP", fwnode);
 		return;
 	}

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-spi-swnode-name-638eb05707ec

Thanks.

-- 
Dmitry

