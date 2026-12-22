Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917424;
	b=IwZmMPy4FvJ67jz4qWBMs/eTcgdwO1ivE4JLKpFSD5Zt3FS8hV95cxulUbmjcl3HsG2p
	 wKwhqF2VLc5NrbLCJh76Ma03KtasHqtP79L9gOWCrCHv4oC2igz1aqLK12X1I4iHGPnJo
	 fJxUFKV3YnkDBoRH9iY+qYFTE5O1uDff+fxSeaVwAxz4I806YO5EWyS3MxRbjcgQoE1mP
	 FlPFugE03Uah/WoxanzZmG9cH2Lb4dfOdEa0o9vTopcKnwW0Q708CT+swbaujpMff+eUU
	 bNKbBOw3kZliu5twvHfh/ndAQbe+/lBp6fHiLdZjznPf1nzZ7HSKITzBYrl0Ew5ASew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917424;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q59AxKHxCfTPJ+BeohcYF+zE/uMQJ/u6SGutsNMXDcw=;
	b=JbpVWXIVjGp7MFT/Tr1a8ktbNGO+bjotsOWKg7ThjsS97yaWz1N0nPX9rMWeLAY5wo8a
	 0wGnDMQkrrWvdL3U3BLoQJsQASP6JLhqCZUqLd6r9a7xiecUvGiwu2PRCnsX6Ro4RhU4G
	 9cEVPnhjIayhCTQZ8egYo+NbI1ok7RzibTofGBy3b2rcgd3F36A+LbRw7X/SM4r5FQU6H
	 4y2DOfWhbAhdg21OhRk9iRfOsp44OpRQ95HLHttgICdlzgtwWfxheCuf/hbxuFO5jXXei
	 kmTw0z0lmk3uLGFsvq1Idv0Hev8mmugxVLLLWo7ayU3LObwJwziiB4MxVKeTkrvugUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=IUSHdaS8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iqNlW+Nc;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192D1606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192D1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=IUSHdaS8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iqNlW+Nc
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 5CA50EC02D1
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:30:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 00:30:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1797917422; x=1798003822; bh=q59AxKHxCf
	TPJ+BeohcYF+zE/uMQJ/u6SGutsNMXDcw=; b=IUSHdaS8FAzqMyH6uyaIz534k/
	MBJojbL8DF1RaRlvO+lVjFEI0yMCWUcItkNt6WQ89UkR+Epj/p3wwWSYl4x6ew1Z
	W0o0z5iLaGifZfsGoYpnavDAlatLxDLEK36FNUdsLMFvysyYYh3gz0pnsh64RYZV
	XS+un1p8kpdC/f498qO2c7XczfCbalGod1i/5y9LpF9JRwTLuYQZ03LxYijnWLNZ
	IPGcO7NgbOTj/2SmLgya4Zan/fXCl1BYoc1mBAQW7n9In245z8HMtiOBztPeIaiH
	08wgARQrU2nFpg175eGf5zwcGbSury+7bZwwYwq/yw7lSkANZqMyexB2UUYg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797917422; x=1798003822; bh=q59AxKHxCfTPJ+BeohcYF+zE/uMQJ/u6SGu
	tsNMXDcw=; b=iqNlW+NcWzBdW0lSqify4jnN2sys4NIyic1XpbL+KmXDBdOoDav
	zqj0sYrCIcj5qXfM+3oj8ejPwfAlfAlEk8OcpBASKLBgip+rORn0iYqecHvsNjiW
	2dG42lW1LLDpfY238k9ksC2tjEuI3LEUrTEtvWoRDXZQN6w6BG5xQrHN/Y/fxx44
	0wXP7riE46TmIjJbRfxrzfr7u6XqbUWibKbhR6zsdUGgXFQ7B9VJkxfEXXyYnuEj
	irROUbdQoo9xL1g7GPFe+C2spD6arPGHr8VezMbrotBl0eS25IHO9m3YDLGzS871
	d7lWdgO1oji3bJgfmRGJ+BAazx0i0+rRrkg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917422; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Ku/82P499HqHMQV82a/Z6ySPyDxQX8g5+25oI85zTEMkGvk
	PtXCD11jsme1zmnFrOFW1xoY9LT8XU2HpMIB26irn37rYZZXFgzOZ97MYsfRRZXC
	ZobDiQ7Klhn3AVMs5LbK/+r/TePGvDKet9zrCqwNFX1YYSiCe9HEIO517QlwM5Og
	7HTC7AQMudnTc4etwdyfmVuvmIchkWrG49vlHPnrRYsHtAIvG1+Nv3pRZKq8TLEX
	UsDJ8DKyiNO5CHgjSyCrHU+rsl0axF/75mgIHwUDW/UzlPJOnk+OePv/teuUB7mQ
	hsHPJy4FZn1jLEkHr7+HZjWvF6YgDmNHvxT0WBQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:9JHj21jEUikECyNvWRNWw51MPdjxM/g28GB2L8fGPwg=:bCiWG8LWG3JlGk/pTew1toVUY+M7l2icz6/htBgErw0=;
X-ME-Sender: <xms:6woqa7DX9Ple4MskZ0yiidT5cc7-blf9c8Hj5GCEg2QIXeAu-Zr_FA>
    <xme:6woqa77duHuD7EMCrxyd0QKpA1oGF8Gyiw4adOXrvmQr8F5Ej0Kw1x09PdNwOEa-o
    Z2YTOtmHDZZsdMeNw4c3xK_DTovFepvr8rqq1EVIrLaqxODdcC34zXL>
X-ME-Received: <xmr:6woqayKf8I935FQAwUIGQzKNQk6BE5-ozCmVJNl3izQ3o11seRJigXIBtC2Z2PjMfYapI_na9htzHjib_aTSV-vcRvF1hIYbHodIYdFFSw>
X-ME-Proxy-Cause: dmFkZTF5RW8PzTUkhGWSEuDSrfSefKB9W8euKILZDndRB6X6F+3cdvX2qGlvb3u8YljfEC
    I337uClvH93wlvx5PYKt/dzyIIyISVK/fw3sawBm1lg3quLSHtMK8eYNkNWOle8RcPZaH0
    G7xyE1QMBezPLzY+ZY4Jk1bjdYBCAlqA8sLFMDizFtgAPCjNZQQI/eVw1P/acc/a3Y8AN8
    gKAlNZBqo0kwS8mspWbox8U0BSOmuTOjjZRNjbqvMifyH663KjOhSCdygpBGVqzIqVWDug
    lEYa1G646LcUzY40pilurwmiOD71mlWJqAqdN+Ct5Q56nBZxnKOBSUwe3A05EzfEU/TSBp
    2dSZzURHMw6G9G7oVtXmoPYheYJBsZih17Nqa2Bc5nMUuRoZXNzXPti4XiLsZa2+P7XbK+
    jhyDD5jKp+zCfuqGHyj3RWyX2eRD0wgQcXvAnexKeLnZUS0E1IJ4eRnyW99zfwK56kOAhn
    9guSHoUeSU0pD2qxJXiSC/8j75QpZbZ0zGGreP1MZfST7HMCkPTLNd1dAOumGvbgg8AaTY
    PP9PhHIRH0YGMV/zzNc1YOUFwWNy8JUJHeU54OHGYS7amoND0gjqq1eAbhevSt0V8jGlMA
    ZgTfWdtuh4Wpb1A7isydBdyxNO2ZkEFcEpvam+qG9Oz/IzRnKoYsiS1ZiSMw
X-ME-Proxy: <xmx:6woqa3wIZPVzNZ-bs3GvLW8-fdzYld6uOEr-4HUBpi5NTY_qPFofcA>
    <xmx:6woqa6GWv4SLp2hLWweeDckXFXyks5LzVM7Lkz-U4f4FWMNxDl6q5w>
    <xmx:6woqa_mUe_OBJSdOPObEba0dNNQo6WDC2_7roDmq5ZOPB3bShGsBqQ>
    <xmx:6woqaxHc6QDarSjjBRLVXcQ4M95X8C3HUkb13Jj3X0iaVTOdJsIlqg>
    <xmx:7goqa8s-AStg4G_YquapXBHdJ_SjTqC8ckVJwNEh0i8OvsWmtp_Z9XX->
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:30:12 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com
Cc: ddrake@baylibre.com,
	royalnet026@gmail.com,
	sidong.yang@furiosa.ai,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v19 0/7] accel/rocket: RK3576 NPU (RKNN) enablement
Date: Tue, 22 Dec 2026 18:29:39 +1300
Message-ID: <cover.1797916149.git.gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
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

This series adds RK3576 NPU (RKNN) support to the mainline rocket
driver.

Changes in v19

v18: https://lore.kernel.org/all/cover.1795478392.git.gahing@gahingwoo.com/

- Rebased onto next-20261221, no conflicts.

- The IOMMU binding (3/8 in v18) is now sent on its own, as Heiko
  suggested:
  https://lore.kernel.org/all/20261222041731.2543354-1-gahing@gahingwoo.com/

- 4/7: dropped the check that all cores have the same hardware version,
  as Daniel suggested. A devicetree that mixes the two kinds of core is
  wrong in itself, so the driver does not need to guard against it.

- 6/7: rewrote the explanation of the 594 MHz clock along the lines
  Daniel gave.

- 7/7: dropped the paragraph on the domain-supply dependency; it is now
  under Dependencies below.

- Added Reviewed-by from Daniel (3, 4, 6) and Tested-by from Sidong
  (3, 4, 5).

Dependencies

- 6/7 uses the compatible added by the IOMMU binding patch above.

- 7/7 needs 18cf7c17d7eb ("pmdomain: rockchip: manage the RK3576 NPU
  domain supply"), which is already in mainline and will be in v7.5-rc1.

Testing

I tested this series on a TaishanPi 3M (RK3576), on top of
next-20261218, with two extra patches for that board only: one enables
the NPU in its dts, the other adds its Ethernet PHY driver from Armbian.
Both cores probe, GET_PARAM returns RK3576, and invalid requests return
-EINVAL. MobileNet V1/V2 and two Qwen3 models give the same results as
on the Armbian 7.3.8 kernel the board normally runs, and the kernel log
has no NPU or IOMMU errors.

I did not test recovery after a job timeout again for v19; Sidong tested
it with v18 on the RK3588. The ROCK 4D was last tested with v18.

Known issue

The reset after a job timeout can leave paging enabled in bank 0 of the
IOMMU, and the NPU then does not recover. The fix has been sent
separately and is waiting for review:
https://lore.kernel.org/all/20261123235154.315460-1-gahing@gahingwoo.com/

Notes

- Register definitions (Tomeu, v18 6/8): agreed. This series keeps the
  single TASK_CON_RK3576 addition, and the header can be synced once
  Mesa has a better way to handle variants.

- npu-supply (Daniel, v18 8/8): the binding has required it since it
  was added for the RK3588. The driver does not use it yet, but it
  describes the rail that feeds the cores, which voltage scaling will
  need.

- Midgy's RK3568 series also changes the rocket driver. Which one goes
  in first is up to Tomeu; I will rebase if Midgy's goes in first.

LLM-assisted.

Jiaxing Hu (7):
  accel/rocket: factor the completion tail out of the IRQ handler
  dt-bindings: npu: rockchip: add rockchip,rk3576-rknn-core
  accel/rocket: take the core clocks and resets from the devicetree
  accel/rocket: add a GET_PARAM ioctl for the hardware version
  accel/rocket: add RK3576 NPU (RKNN) support
  arm64: dts: rockchip: add NPU (RKNN) nodes to rk3576
  arm64: dts: rockchip: enable the NPU on rk3576-rock-4d

 .../npu/rockchip,rk3588-rknn-core.yaml        | 40 ++++++++++-
 .../boot/dts/rockchip/rk3576-rock-4d.dts      | 22 ++++++
 arch/arm64/boot/dts/rockchip/rk3576.dtsi      | 70 ++++++++++++++++++-
 drivers/accel/rocket/rocket_core.c            | 25 +++----
 drivers/accel/rocket/rocket_core.h            | 13 +---
 drivers/accel/rocket/rocket_device.c          | 11 +--
 drivers/accel/rocket/rocket_device.h          |  6 +-
 drivers/accel/rocket/rocket_drv.c             | 49 +++++++++++--
 drivers/accel/rocket/rocket_job.c             | 45 ++++++++----
 drivers/accel/rocket/rocket_registers.h       | 32 +++++++++
 include/uapi/drm/rocket_accel.h               | 43 ++++++++++++
 11 files changed, 300 insertions(+), 56 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0

