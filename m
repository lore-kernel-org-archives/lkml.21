Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923913;
	b=oF0OjT7LVEmN51B5gywWqmVemQoFpH/76jUEeBCIobHaRcJqGpL/slMTCtiBmJCP8Y+A
	 GHa2cAiieE/ZcAQXlC3wwj9CUbOv6SqfVp4WRQzjwJltDmFeOnOLHj5KXuVLx+YDDUfkq
	 YIdcE3cDbsO+V5acLwyZ6kI256PN8NcFWHihDEQnkbDZOHPtKFWKX6TWCgZG3u4jANWQS
	 eRsikrQR9JjfaHfEwOpPUbIj4kaKl9P/NVykQ95dUOtQrHIicH4QAABkiMoI3GJLsq+Fs
	 5ceHtW8xsWtJPKAG0cromdMQOSabTsUGkkxs8T2Nuo8GGm1codf58k2zK82DRCV97vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923913;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B2+6DyQdtUINlRo8UgP/3Cj3CSB9vBcx1T+39N2eCkk=;
	b=e8lpN55KYrf3m9GLjKvXDqAIm5GlVNSBIsPzzaLecDX2+FdKlbHrZhZ16cObpRndxPfF
	 0iAqyuxN06DK3lcauPqY5ldW4imN360r2ETfowM2OTkR9HCl+LIo7UrRRRmmVRdcfgHJu
	 BwG2YQNqEf227AB6P50exrVPT3dUq/6V1uUW2Oxtg9j/8n8LX2ddYF3P8fbqNJ2OV5LOo
	 AhDllAyOTeX6hbAGlBc0na+L8DMrVnfmzL8mwW1NP9TbfEj8hTQLkIDX+wRzaX/lpr3Hx
	 gcPEYtzYN0A4y1JnJeAZ/XPB7ZOBhsAJ78Pr/wGbqbqwC09jFKyasGKzGDJYBSYdKbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zaqzs+ws;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09FC606A31A;
	Thu, 10 Dec 2026 17:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zaqzs+ws
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796923913;
	b=H0b1nt1ZQzu93Qdi52SxHVBv6Dlb9LZQ1JVjorjDAbWD7X9v1v3ND0Wk6yf0cygGCfZW
	 EKvX55xwXeRPtY5gVPgrGelvn4bsZDITC8jpFxywe2eTps8tVIMW21OQGIF7NIuF/FjEM
	 kTXhYRE40acJHGILWF9t6GoWuIlX/Evyot3vm83X+0o3WhscK3MUruL7z97arNEpaFAh0
	 glHGsADCqqhhk46zwtoSyk/iEzqCX2U/cM/6PMrfJqqWmQB2Lk/6RX8TnX8QrG4leOZZ5
	 LcKdhuBsjWkkRN0BAGPWCYsAHMrJYOtxRDygRVCz5lCDYredbEYr6jta/VzVlv8DIkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796923913;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B2+6DyQdtUINlRo8UgP/3Cj3CSB9vBcx1T+39N2eCkk=;
	b=M2Slerl7/AGT3VADd6Za9W3kVowugrYoupYD1fGOYG5hJx6R1Fozl+DoYKswLuzLUihc
	 sT2bcMW3Y95S+ICTVxUEuvC53xUBhSgZnhP30sPqk5ikw60aeTmF0IGlK975IEN6oEprc
	 jT36jWpJmNcku7CNiqy3GPTF5QM/ESnqtNE2EeVrkg2yaHT5mGNJuKFDvBuKnOFq/8m1O
	 Fdd/cRQmRhmwfpZKisRs/92hKd6FY6xr5aNRtq9hXFoslZZ09UV2QW34T09SsnpnJ8veD
	 G9S2zKM7yIOvdGKiVziItm1t7AxgGvLcPrlTB1ib7CPbwIEB615AHNHDXXi4ouO9DGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C05BE1F0092B;
	Thu, 10 Dec 2026 17:31:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923913;
	bh=B2+6DyQdtUINlRo8UgP/3Cj3CSB9vBcx1T+39N2eCkk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Zaqzs+ws7ecZMpVXLNNr+5XsB8ulHyyVnaqU5Anq0TnANXa0QpaMOjHkpFP0MidGd
	 t3wC5R2/RjJf4sBbKKkfTSF0yDBbP97tYFtI7+yckMVrDO6u5cIMshNqYwdYCGoT3z
	 E/nLSI8TkkzU5kP2BFdTmZ3gu14is8fznMRq1Fb3jUyAZb0aRchsy/3mG6mcuiOgnj
	 /DQ1iezuG7t9IG0rbMN0P+EExV4lp88YtXiDw9iuExcMN+u9BOEriLQeZ36sTMdg3e
	 lUVv3WbNbJlubmN2uMxYxyAzq5JzTDiKQJWnBLcUmgXgZtudyjUEnER5Lf9zTsvV4I
	 DYDbW7oZ8CoZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E76E5221B;
	Thu, 10 Dec 2026 17:31:52 +0000 (UTC)
From: Etienne Tomiak via B4 Relay <devnull+etienne.tomiak.etk-conseil.fr@kernel.org>
Date: Thu, 10 Dec 2026 17:31:52 +0000
Subject: [PATCH] of: address: Quiet the error when crossing a #size-cells =
 <0> bus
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
Message-Id: <20261210-of-address-size-cells-0-v1-1-286b5257db40@etk-conseil.fr>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTtJW42oVzEuoPMXxhAwHTRGw
 t2tsvwW7y1kyAqjS7VQxktNp7HA7yqKfTN2YJViCi4cfXBnnhI3IhlmbPoBRwyDseM21P4kB0G
 SPZX6kZH0/T9fb5vt2d4R59+O1vULGrUKhHsAAAA=
X-Change-ID: 20261209-of-address-size-cells-0-b2718d4defd3
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Etienne Tomiak <etienne.tomiak@etk-conseil.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796923911; l=4809;
 i=etienne.tomiak@etk-conseil.fr; s=20261209; h=from:subject:message-id;
 bh=BlnMzw18P7zaa1ndk0a7aJoUKmiL78XDFH7KNXUCBa8=;
 b=Iuy+ftHKhsWhXgNJAfV/8WdAHrZfzTHnKetCkZL/Nv22oOFeqUU+GNLQp55Fb64CVKgADngyZ
 r8o4Rbf2gpyBfgnHIiX3AFRE2joxGH9fyh9XK9OxVEqz+MmF+UC6LOn
X-Developer-Key: i=etienne.tomiak@etk-conseil.fr; a=ed25519;
 pk=vYV2VVS7RQ0y0K/HmcwUJEhXKIHmz0OzsB1AAMifFmk=
X-Endpoint-Received: by B4 Relay for etienne.tomiak@etk-conseil.fr/20261209
 with auth_id=1812
X-Original-From: Etienne Tomiak <etienne.tomiak@etk-conseil.fr>
Reply-To: etienne.tomiak@etk-conseil.fr
Content-Transfer-Encoding: 7bit

From: Etienne Tomiak <etienne.tomiak@etk-conseil.fr>

Devices created by of_platform_populate() below a node that sits on a
bus with #size-cells = <0> have "reg" values local to that node: the
functions of an MFD on I2C, SPI or SPMI that describe register windows,
or MTD partitions below a NAND chip select. of_device_alloc() (through
of_address_count()) and of_device_make_bus_id() still try to translate
them to CPU addresses. The translation fails as expected, but the walk
up the tree reaches the #size-cells = <0> level and logs an error. For
example, on the ASUS GT-AC5300 (bcm4908-asus-gt-ac5300.dts):

  OF: Bad cell count for /bus@ff800000/nand-controller@1800/nand@0/partitions

This is printed twice for each device created from a
"brcm,bcm4908-firmware" partition, and once more when the NVMEM layout
device of partition@0 is named with of_device_make_bus_id(). Out of
tree, the Apple iPad mini 2 prints it nine times at boot for the
children of its Dialog D2089 PMIC, an I2C device.

The DT is valid. As the comment above __of_translate_address() says,
crossing a level with #size-cells = 0 means that the address cannot be
translated. When the node itself sits on such a bus, this is already
logged at debug level since commit d9c6866be8a1 ("of: kill off
of_can_translate_address"). Only the check in the upward walk still
uses pr_err().

Use pr_debug() there too when the parent bus has a valid #address-cells
and #size-cells = <0>. The translation still returns OF_BAD_ADDR, so
device names and resources do not change. Other invalid cell counts are
still reported as errors.

Link: https://lore.kernel.org/all/f4d9a3e1-bb7f-353f-44e1-501fd7985b37@gmail.com/
Signed-off-by: Etienne Tomiak <etienne.tomiak@etk-conseil.fr>
---
The OrchardLinux maintainer suggested asking here first whether this
should be quieted in address.c, or whether the creation of MFD child
devices should skip the translation instead:
https://github.com/OrchardLinux/orchard/issues/713

This patch does the former. It extends what d9c6866be8a1 did for a node
sitting directly on a #size-cells = <0> bus, and one change covers all
callers: of_device_alloc(), of_device_make_bus_id() and the NVMEM layout
devices. Skipping the translation would need a helper similar to the
of_can_translate_address() removed by d9c6866be8a1, called from
of_device_alloc() and of_device_make_bus_id(). I can send that version
instead if you prefer it.

Testing, on top of robh/for-next:
- A local OF unittest case (not part of this patch) populates two
  children of a node on a #size-cells = <0> bus, on QEMU arm64 virt.
  Without this patch the boot log has 4 "OF: Bad cell count" errors,
  with it none. The device names and resource counts are the same, and
  the unittest results are the same.
- drivers/of/ builds with W=1 for arm64 and x86_64 without new warnings.
- The BCM4908 numbers above come from the code and the compiled DTB.
  They are not tested on hardware.

Tested on an Apple iPad mini 2, with the OrchardLinux kernel (7.3-rc1
based, out of tree) plus this patch, booted from RAM:
- The 9 "OF: Bad cell count for .../pmic@3c" errors are gone, and
  the boot log has no other message at error level or above.
- The same 11 platform devices are created below the PMIC, with the
  same names and drivers. Lockdep reports nothing.
- With dyndbg="file drivers/of/address.c +p", the 9 messages are
  back at debug level, while translating the 4 child nodes. The
  other debug messages with the same text come from the existing
  pr_debug() for the PMIC node itself, which this patch does not
  touch.

The analysis, this patch and its changelog were prepared with the help
of AI coding assistants: OpenAI Codex (gpt-6.2) for the first analysis,
and Claude Code (claude-opus-5-5) for this patch, the test case and the
changelog.
---
 drivers/of/address.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/of/address.c b/drivers/of/address.c
index 499d37cea..4f3c1ce67 100644
--- a/drivers/of/address.c
+++ b/drivers/of/address.c
@@ -560,7 +560,14 @@ static u64 __of_translate_address(struct device_node *node,
 			return OF_BAD_ADDR;
 		pbus->count_cells(dev, &pna, &pns);
 		if (!OF_CHECK_COUNTS(pna, pns)) {
-			pr_err("Bad cell count for %pOF\n", dev);
+			/*
+			 * #size-cells = <0> (I2C, SPI, ...) is valid, it just
+			 * means that the address is not translatable.
+			 */
+			if (OF_CHECK_ADDR_COUNT(pna) && !pns)
+				pr_debug("Bad cell count for %pOF\n", dev);
+			else
+				pr_err("Bad cell count for %pOF\n", dev);
 			return OF_BAD_ADDR;
 		}
 

---
base-commit: 630003ff92cf170953cbdfa40408eb9b5f24363c
change-id: 20261209-of-address-size-cells-0-b2718d4defd3

Best regards,
--  
Etienne Tomiak <etienne.tomiak@etk-conseil.fr>


