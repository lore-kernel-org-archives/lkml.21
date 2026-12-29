Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542179;
	b=IvfPJO4KpKIV1aCCAamgL90iw2IVOyATAxpcCNK1mrJIxHJYeHg0Oz2EwTozWPzX2ZGS
	 4r9LyR4pWvHZpovVr9+tMSCoYdDC3doOBQnzSd2OcVtWjoc0J9UpDR12pztsb6ynKah5E
	 KGjkU4Cpzq9hyeGfCCBhVL6M5O6vhSgxLnK5xKiyaizJB4L5KfYeC1BvzxOxan2Khjv+y
	 ZQNkWUDjhAJHq4Os4khbXOGpV8kXMS1HVvndCcZIyMp6sog0CQLBS1BmX03F/l/u6GCk5
	 wGmQrG5FGHek8zuvB/HuS8LBCzpr3LyC/u1/E15QnfHXKHrmEYIkR6k7lyUL0hMQvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542179;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=14EEp1X+IrViK2ShIgFIqGMHqHdeG2PVWJvOSkGuR8g=;
	b=qYmwBCyyjPCV9W19TKL/ixsy4oCT3N+1t9NopySaDCgiJMnvaNu0/YpHEkU/gVcU8Vec
	 2xJ2kguojxLPw9zEJIfwwv0l9vWqcJ37IE111IjGUBQJf/ilN0NCBHyJJICfNnclc3yoK
	 GftnbPCccDcANhd8ov73wxj0pNujnmn/V1i0CwR/9dad6Yuwjcfy6bKZP/XVfY3/ixIa8
	 q/HfIS5FDNd+/Hd4PuUgbgZEJeOXLuupgpER/24wpFcfF2wYbQKe7MXSzQDIVZk24wEZB
	 gJYpyT8SeCxm16U0Cm5s3BLOwWOfl4G/kYUFkrVqfze+elRB6yjxrTYxyxcdhkiFzrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=acIGIf7e;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B92606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B92606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=acIGIf7e
DKIM2-Signature:  i=1; m=1; t=1798542176;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:CjqqLN93zjAE++xY3ZtbJhRyJjfv
   UqsS11o7+Ez4vmLxeo/7ltHfpvd2w6HivYJWvNl+Sds9J1zcRnuL55yPN/1rVPZrkRdSNkOaNWG
   KwyN8savYQ/eXZKhinF4Xqwm4wIZRO4SGdrkN4VYX7pljK4Gpw0iBaek7cYlTnh+tiPuGF8Eock
   B63pBXNLHBifP2ZnrBIxq6Aii1VHn3l9gnir2Bxeg4jo9SiMDg8ef0+YLFoJGp1aROWjwltu1tv
   Ds4ZvszZv28IJpXtTRIZ6LnPm205gnBI/WzxZC9wBh0fa7RQSUHRU9aJGp8JU9bAQtrTuHUtVnN
   FnZEYhQvOcHJLQ==;
Message-Instance:  m=1;
 h=sha256:
   XfHNlPlTdAxOIgHTW1X2vR/Et30Ljl85XUnyjT6zR7Q=:
   GzVxpdr613Po94CpLNrmFkCgzVd20ais7+yZv41O6P8=,
  sha512:
   RKz6zV/jbCxWCHepbi4MIkQFQ9r1Le7K0c69LgAPZzVt4g9zCnuPfn1kVuP/QZ3H3umUvYM4nyN1VK/wa1f4OQ==:
   QTm8kZpuYWNAid0HP56K8brDcCVZ07rrPobELCZEzWaXNUvrtWUrsZog+oHze5LlXePyFhVfGjU6oyzMF8hVug==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798542163; x=1799146963; i=jonas@jonasjelonek.de;
	bh=14EEp1X+IrViK2ShIgFIqGMHqHdeG2PVWJvOSkGuR8g=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=acIGIf7efCYENQ7U2Gv3DtmXJaVz4B/LJmnatAWlVqj5KtgLwq8mT5tVtseOhQrX
	 kduIsM8+Lh/VVmBv7Ks1/PnbB+PVog3INndS6uvBT5d43W5CDHWCNMQz8ZAZUCEbs
	 RJXJXmwoJOv+KSF3gT1DE7MwVk7wWhJPAUb2wNnRz9W35BOOYJ/nQTZu7SZFQY0x0
	 r/Oab5SJB/GCzXWP8Hc3WWPFqbVf85G77tZuLf0ToH4XQssWWsO4EIh5pdI0U5nq5
	 h7LaFkf16AWo0wQ+tjxsSaUzKeBEkfDcuoLFrTDc+JJJe9Vhw0Z34JWHJ5Xulpv9b
	 bpkKl2Lmgena9t+VUg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1M3Upe-1xhwkC3rww-002DXn; Tue, 29
 Dec 2026 12:02:43 +0100
From: Jonas Jelonek <jonas@jonasjelonek.de>
To: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rustam Adilov <adilov@tutamail.com>,
	Jonas Jelonek <jonas@jonasjelonek.de>
Subject: [PATCH v4 0/9] i2c: rtl9300: add support for the RTL9330 family
Date: Tue, 29 Dec 2026 11:02:19 +0000
Message-ID: <20261229110228.3051048-1-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:BPqQdaEgmQKIU7TcFtpyi+h1eDoQNiCCjCKmKT+hqItgs2mfAX2
 Mtz5Nu0SgFJvcemfWjUBbUdQEBuztYoMjUG1MiX4wlJNPqNJpRKMKTBQfHV6SYdCft+CpBW
 Idqw21O3U8e3VpAC/LNv9vfkN8vIi7hUD6uO+XRpfY3ol9tZCKvGVGsDKIgpl7jWSQziHe0
 fENlouCjV2vY62CecJpmg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:C+sXgLqOihE=;TqKcxE1k842wK+tMWuFxrTf/5Ei
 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

This series extends the Realtek I2C driver to support the RTL9330 family.
These SoCs have one I2C engine containing four independent controllers
with dedicated SCL/SDA pairs. The engine is represented by one node with
four bus children identifying the hardware controllers. Clients and
clock-frequency belong below the corresponding bus child.

Patches 1-4 address existing driver issues and can be taken independently
of RTL9330 support. Patches 1-3 are functional fixes; patch 4 is a
non-functional const-correctness cleanup. Patches 5-9 prepare the shared
driver and add the RTL9330-family feature.

Fixes and cleanup (patches 1-4):

  1. Select the required syscon support so that the driver does not depend
     on unrelated configuration options enabling syscon and regmap.

  2. Initialize the hardware before registering adapters, since adapter
     registration can probe clients and initiate transfers immediately.
     Initialization errors are also reported before exposing adapters.

  3. Skip disabled bus nodes, restoring the available-child traversal used
     before the fwnode-to-OF conversion. Keep adapter registration
     consistent with the available-child count used for the channel limit.

  4. Remove unnecessary casts from the OF match table. Its data member is
     already const void *, so the driver-data pointers need no casts.

RTL9330-family feature support (patches 5-9):

  5. Extract adapter registration into a shared helper so that controller
     discovery can evolve without duplicating clock and adapter setup.

  6. Separate controller state from shared device resources. Each
     controller owns its register fields, buffers, channel-selection state
     and transaction lock; the device retains the regmap and clock.

  7. Prepare the shared driver for multiple controllers per device, using
     counted flexible arrays, hardware controller IDs and separate control
     and data-buffer strides. Initialize controller contexts before
     registering adapters and propagate clock-configuration errors.

  8. Add a separate RTL9330-family binding, leaving the existing binding
     unchanged. Describe the engine's complete 0x74-byte register block
     at switch-core-relative offset 0x1000 and bus children numbered 0-3.
     Add RTL9332 and RTL9335 compatibles with an RTL9330 fallback and
     document the supported bus frequencies.

  9. Add the RTL9330 register layout and callbacks, selecting four
     controllers with one bus each through variant data. Configure the
     supported 50, 100 and 400 kHz divider encodings and allow the driver
     to be selected under ARCH_REALTEK.

The existing SDA-channel layout and DT ABI are retained for the other
variants. RTL9330 controllers have independent transaction locks, allowing
transfers on different controllers to proceed concurrently.

I am adding myself to the existing driver MAINTAINERS entry to maintain
the RTL9330-family support and am listed as maintainer of the new binding.

Tested on RTL9335 with successful client communication on controller 0.
Controllers 1-3 register adapters, but scans found no responding devices.
Their board routing is unknown and the signals were inaccessible for
measurement. Simultaneous successful transfers across controllers have not
been verified.

AI assistance was used for parts of the driver, binding, documentation
and validation.

=2D--
Changes in v4:
- bindings: fix line wrap in description
- bindings: include Reviewed-by of Rob
- rebased
v3: https://lore.kernel.org/all/20261225222611.470496-1-jonas@jonasjelonek=
.de/

Changes in v3:
- Add a separate preparatory fix restoring available-child traversal so
  disabled bus nodes do not register adapters and counting matches
  registration.
- Represent RTL9330 as one engine node with four controller bus children,
  rather than separate compatible-bearing nodes with four ranges each.
  Put clients and clock-frequency beneath the corresponding bus child.
- Describe the complete register block as <0x1000 0x74>, including the
  slave-control register, which the driver leaves untouched.
- Replace RTL9330-specific register-layout validation with the shared
  register-base path and variant-provided control and data-buffer strides.
  Derive register addresses from hardware controller IDs, preserving
  correct addressing for sparse or disabled bus children.
- Add two preparatory commits separating controller state from device
  resources and introducing generic multi-controller support. Keep the
  final support commit limited to RTL9330-specific additions.
- Initialize all controller contexts before registering adapters, ensuring
  controller resources outlive adapters and clients during teardown.
- Keep transaction locks per controller, not per engine, and use counted
  flexible arrays for controller pointers and channels.
- Move clock-configuration error propagation into the shared preparation.
- Move the OF match-data cast cleanup before adapter-helper extraction.
- Drop the unused optional clocks property from the RTL9330 binding.
- Use four-space indentation in the binding's DTS example.
- Rebase.
v2: https://lore.kernel.org/all/20261220232305.2548219-1-jonas@jonasjelone=
k.de/

Changes in v2:
- Add a prerequisite fix selecting MFD_SYSCON so that syscon and regmap
  support are available independently of unrelated configuration options.
- Add a Fixes tag to the initialization-ordering fix.
- Introduce a separate RTL9330-family binding, leaving the existing
  RTL9301-family binding unchanged.
- Describe all four register ranges per master, with explicit ordering
  and sizes (4, 4, 4 and 16 bytes), instead of only the MST_CTRL_0 offset.
  Document switch-core-relative addressing, with one address cell and
  one size cell in the parent, and require the I2C bus cell properties.
- Validate the complete register layout and resource sizes before
  controller initialization, rejecting inconsistent master resources.
  Use the matched layout's data-buffer address.
- Add myself to the existing driver MAINTAINERS entry for RTL9330-family
  support and as maintainer of the new binding.
v1: https://lore.kernel.org/all/20261214103439.870334-1-jonas@jonasjelonek=
.de/

=2D--
Jonas Jelonek (9):
  i2c: rtl9300: select required syscon support
  i2c: rtl9300: initialize hardware before registering adapters
  i2c: rtl9300: skip disabled bus nodes
  i2c: rtl9300: remove unnecessary casts from OF match data
  i2c: rtl9300: extract adapter registration helper
  i2c: rtl9300: separate controller state from device resources
  i2c: rtl9300: prepare for multiple controllers per device
  dt-bindings: i2c: add support for Realtek RTL9330 family
  i2c: rtl9300: add support for RTL9330 family

 .../bindings/i2c/realtek,rtl9330-i2c.yaml     |  99 +++++
 MAINTAINERS                                   |   2 +
 drivers/i2c/busses/Kconfig                    |   5 +-
 drivers/i2c/busses/i2c-rtl9300.c              | 418 ++++++++++++------
 4 files changed, 396 insertions(+), 128 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/i2c/realtek,rtl9330-=
i2c.yaml


base-commit: 4535c040ac4a3ca924846ae144bf874c01ad5321
=2D-=20
2.53.0

