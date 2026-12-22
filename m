Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959015;
	b=swt9Hg7Zq0f8nQmMeGkHmVpLIrldkSuOpfMdlCRGG3EVtCMqQOoTSwR3Z9eGYKGUeG+h
	 79QIEibVq5a31V6imYd8+k8p8UG97v3cIv3beCSpzJhXi2/sVBZHoqcgg0Flyx057ufSd
	 efn12h3XZ9N4GBrBgyzzrKfNUZpZW30lEVZL8YFPJLmkLKvhsZ88+39Ev3hxvEELbxqiq
	 qOit7cqSn51JyihEFm6qw9gvP3f1npTE/c1AcU6F5Ghe0Gi5twqGe5CuloNkwWWX0sxzs
	 sLUbH//UIOPfVbLM4uFuWLApz1i9SK3yk0EyUGN8h+uDExuRPogqSo5ppV3LvCa0D0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959015;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=IojyNKRyHZUcprkChE+tt56AzEC7jptbweNbml5TGlg=;
	b=0pgikK/injiQLoLCUfxa1fcvKmtaBnGRL174VnA9Ap8oTI9oQxoSV9zlaxeHw6OJsc0N
	 L9wV2SQCYiCouv/pcEaUvRMmV7zQZpGCPhNnuqVPpWlDigeyzvcK2NsFTqhRzJYj+CjS1
	 FXeO2hMvP5It3guxVdcw4HJOIuX6qQfr4KcWZVw5oBLrrjy9EKI9kKLVSBTjg+E8qmVJV
	 Dmk6pGVmq+3T09CWbB3Vof4uz9Z15yZmrbPVwF3GsG0MHBl4fl5eGa+IiSuJDaMj4QOb5
	 meuQ1aDxAf9vl2czpzwpUXwasQzleQxreH4wzsVNr1OIiYIbCBxPYpCljAlufVVOZUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=I6YC9NUR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FBkR50vS;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47410606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47410606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=I6YC9NUR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FBkR50vS
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 5FB9E1D00172
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:03:33 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 12:03:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797959010;
	 x=1798045410; bh=IojyNKRyHZUcprkChE+tt56AzEC7jptbweNbml5TGlg=; b=
	I6YC9NURKhl2TakifjW5EYP7r4q3Z6xWwQ02OtrsI2cuaaBoyNpMasl9nly1JW3x
	aBannJRSYP7dD0PQt66LecV1SE0Nuun9sFGqYzbtnsMTBhjPq7ImFjE9wx9Xv2Jd
	9WDobhRkROiqIADVmlFtWPIaomvcVu7aFfqAaxzuUP8CHRBwBbyC/wJsu1D3wLIj
	d13L+GgUo3QoQSwCBEzg/NMtVQTUvbeB7rhScLiLGtK6FsLab1oTHTVEhEMLzVgG
	kHBPrbfy1mWVez7jAs+EQWHVqBxIkFSIRIiSfIOmdXwBtjPgHDruJBAEUg2jnX8H
	ZJOPeHP54JKk/EGMUq6y0Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797959010; x=
	1798045410; bh=IojyNKRyHZUcprkChE+tt56AzEC7jptbweNbml5TGlg=; b=F
	BkR50vSOavAFWqLn+PjcmfphzUYn2zupqnORuuECU86w8HyNrJbNVU56XWjYYg+o
	qxn6XAL6Qtdas0KMcyheJpTbvEZfqdiIhMjdqcqUkVoH1BPdYdDVd7GpYr97Z+BC
	9yPxgIuRG80AVotTCFkgzgwoM4PPmn53XFkt5MZfcz4Pc5L5ZFK4kPFUtn+lBeTe
	ivTQzzvT7XjLLx2mhiyuO+PhXEr0ph4FsuRq7jBU6+LIt08ykiFydbezbH+uzqsC
	FlkcBAipThp0i2xAE9NN4afmclvE8zmYMQVK9TDrTFpPR5cnxcLzyezYKFSOQQbY
	PCGpxoAoGdstFE9Bf0j7g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797959010; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:dNEzeIx8Tl4HqLQOtI0jiBLeOwk01M5GAUFHjNg7plAIsNd
	DKIvL9FQ2YZEGRvXN/MRU3Ce1HEVsOQJM7iKpW27axCknm+iLfBEAOQV9eExcyyR
	ym3ylSUeuKh6fxQhbBwWcV4i4VZzAP3LvEri4PlixR/wBoxSe67y2Ng15EYd79h1
	y7Z8CrrgYbZQkdjHPf+XViO6s4FhVCLZvp3rOQxw8OWi7GjRJxStGkIIbL6WqgPG
	DiLedhy61U5yxGAEjfpZDGR+0Diy3CS9LOVLyEKcrzDby6TH+YcnF/2PElL8hC5K
	n9uS+D2gl84GuKE1HdFi34HIktq8ZkM8fk3CBkQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:a0csTYhQlL+uWGK0qc5HEcgtMunImCVVMvAiKB+NzWE=:yvj12uT8aga9f9kThVZ2N/2BOdEwrBmtlkaiyZcvkps=;
X-ME-Sender: <xms:YK0qa2rGvCBLp37TwUg6TyM9NzLuLnzRHi25bSvUyzvSx3urK895lA>
    <xme:YK0qa_eK6jusT9ZR_uklIdQToeo5GhdKruJ9KMcM97wDbWQNE6ZrE76OKl1WoHAvY
    UPUjnJBbM2q3Tr53ivDKE43p_I3MhmGBZ7iPyO1Bo-zsBi1rSubSNE>
X-ME-Proxy-Cause: dmFkZTE8rCBj1uG6B8uJzL17RDIbAeVS1UM4DlC1U23m5KSJZPdy7OXE0fPM42ndGlkmZ+
    NAe3BcCjP0hw3lqL9WRpxapPeWc17bThRki9CLVr+6PPRH5u/6xTgZSXbqGGqM7wMrFlWu
    NdA2U5mPagjq3jsWvmHjV0gKyJ1xhleXgbiF9iCRwI/TOURol0v0VaDrBhYYfdaUGZYZTR
    M73qVDHk5xyHJnkADMFjeDCrSAyqA13UjvxB6Rz3lB4XVLK0UYmDdDJCuiy0UYeoQxWU4/
    m1aHoFZbvNlTUw5SqKwAvlSF+LhAAMJLx9JLX3T1/BpzkomlqsM2jrN4Cdre5pNYR0YYRi
    A+nZG13bxVRTvxjDd40ATwVR5fqx+3Q1fgk8miDNhYNL70By0L2eFw1VgNRreCyS8TaMZ8
    EjKHnl2wL2/DSZOQmx6la19mZAt7LfFeM4sjzBxL8zj2OxjNIZLjuHrpyXdtj3QEeIpGJj
    OL8viV41KuSmbrFrh8oylguJO64Gn/qcQ3fzk7hIMAfMakuoHV131YmDkVCTIZqpUZPY0S
    eRtT58yh/dUUqe32490vB5CHvHLrHIh5bs7SD0l5dQW1tayYuvJnsFGgcFGqkHErGfr28z
    dda79mN1gZvVWwTnwH7rqQhg2AsdAik57iSvXhvZ5qb3yhEFYiQWe+FArp3g
X-ME-Proxy: <xmx:Ya0qawVeCpK87-gbWtinwgCEQQ4mEysjb33C9-KFHQRD2CDRW44fAw>
    <xmx:Ya0qa7dsq5xgRmn7DPF1KwopW5PGwkXAOp0vjRqoudMGGx264SDb6g>
    <xmx:Ya0qa8tGcEYWn5H6okUj6bP_bIDGH1a5vHWa9qJ8DJ0iAOyyiAqDxA>
    <xmx:Ya0qa6-wLbCxsyGrznuh8UowOAv5Vi3DZiJNodaX8cdNLOfCpLbeZA>
    <xmx:Yq0qaw9v5NOStn19iwhOIWwAampLJYHLFehCaOp42fqDpljktSbm8Kjn>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6927232A009C; Tue, 22 Dec 2026 12:03:28 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:03:08 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 soc@lists.linux.dev
Message-Id: <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com>
In-Reply-To: <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
 <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
 <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
Subject: [GIT PULL 3/5] soc: driver updates for 7.5
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9=
cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-d=
rivers-7.5

for you to fetch changes up to 68ab942374ed99a17bba38906cf993c8b5fc3013:

  Merge tag 'arm-soc/for-7.5/drivers' of https://github.com/Broadcom/stb=
linux into soc/drivers (2026-12-17 18:43:25 +0100)

----------------------------------------------------------------
soc: driver updates for 7.5

This is the usual set of updates for drivers that are tightly
connected to SoC platforms, these are the most notable changes:

 - common Arm firmware drivers (scmi, psci, smccc, ff-a) are now in
   their separate subdirectory.

 - several updates for SCMI, adding support for telemetry, improving
   pin control settings and reworking a number of other features.

 - platform driver updates for the Raspberry Pi platform to add hwmon
   and video features among smaller changes

 - SoC enablement patches for a number of Qualcomm SoCs, adding them
   to existing drivers, along with qseecom driver updates to add
   support for efivars addiditional machine.

 - tegra firmware support for BPMP on Tegra238

 - restructuring of drivers/firmware/xilinx, splitting it into
   several files.

 - memory driver support for Mediatek MT6797

 - reset controller updates adding support for RTD1625, zx297520v3,
   RZ/G3L, Apple SoC CIO, along with kunit tests for teh framework

 - Minor fixes across various drivers in drivers/soc, drivers/memory,
   drivers/reset, and drivers/firmware

----------------------------------------------------------------
Abel Vesa (1):
      soc: qcom: pmic_glink_altmode: Fix use-after-free of work items on=
 unbind

Aditya Choudhury (1):
      soc: qcom: ubwc: Don't use swizzle-enable values as flags for Milos

Alex Guo (1):
      bus: brcmstb_gisb: Check required IRQ lookup results

Alim Akhtar (1):
      dt-bindings: soc: samsung: Exynos8855 SYSREG compatibles

Alvin =C5=A0ipraga (1):
      reset: fix racy acquisition of exclusive reset controls

Andreas Kemnade (1):
      bus: ti-sysc: fix I2C quirk for OMAP3 variants

Andy Shevchenko (1):
      soc: qcom: cmd-db: Use %*pEhp specifier to add some sanity

Anup Vishwakarma (2):
      soc: qcom: aoss: fix cooling device use-after-free on teardown
      soc: qcom: aoss: bound the cooling devices to the binding

Anurag Pateriya (1):
      soc: qcom: pd-mapper: Add support for the Qualcomm Shikra SoC

Arnd Bergmann (21):
      reset: rzg2l-usbphy-ctrl: add power sequencing dependency
      Merge tag 'sram-soc-v7.5' of git://git.kernel.org/pub/scm/linux/ke=
rnel/git/linusw/linux-nomadik into soc/drivers
      Merge tag 'arm-fw-updates-7.5' of git://git.kernel.org/pub/scm/lin=
ux/kernel/git/sudeep.holla/linux into soc/drivers
      Merge tag 'optee-for-v7.5' of git://git.kernel.org/pub/scm/linux/k=
ernel/git/jenswi/linux-tee into soc/drivers
      Merge tag 'samsung-drivers-7.5' of https://git.kernel.org/pub/scm/=
linux/kernel/git/krzk/linux into soc/drivers
      Merge tag 'amlogic-drivers-for-v7.5' of https://git.kernel.org/pub=
/scm/linux/kernel/git/amlogic/linux into soc/drivers
      Merge tag 'tegra-for-7.5-soc' of git://git.kernel.org/pub/scm/linu=
x/kernel/git/tegra/linux into soc/drivers
      Merge tag 'tegra-for-7.5-firmware' of git://git.kernel.org/pub/scm=
/linux/kernel/git/tegra/linux into soc/drivers
      Merge tag 'renesas-drivers-for-v7.5-tag1' of git://git.kernel.org/=
pub/scm/linux/kernel/git/geert/renesas-devel into soc/drivers
      Merge tag 'zynqmp-soc-for-7.5' of https://github.com/Xilinx/linux-=
xlnx into soc/drivers
      Merge tag 'omap-for-v7.5/drivers-signed' of git://git.kernel.org/p=
ub/scm/linux/kernel/git/khilman/linux-omap into soc/drivers
      Merge tag 'apple-soc-drivers-7.5' of https://git.kernel.org/pub/sc=
m/linux/kernel/git/sven/linux into soc/drivers
      Merge tag 'reset-for-v7.5' of git://git.kernel.org/pub/scm/linux/k=
ernel/git/pza/linux into soc/drivers
      Merge tag 'riscv-soc-fixes-for-v7.5' of https://git.kernel.org/pub=
/scm/linux/kernel/git/conor/linux into soc/drivers
      Merge tag 'cache-for-v7.5' of https://git.kernel.org/pub/scm/linux=
/kernel/git/conor/linux into soc/drivers
      Merge tag 'aspeed-7.5-drivers-0' of https://git.kernel.org/pub/scm=
/linux/kernel/git/bmc/linux into soc/drivers
      Merge tag 'memory-controller-drv-7.5' of https://git.kernel.org/pu=
b/scm/linux/kernel/git/krzk/linux-mem-ctrl into soc/drivers
      Merge tag 'soc_fsl-7.5-1' of https://git.kernel.org/pub/scm/linux/=
kernel/git/chleroy/linux into soc/drivers
      Merge tag 'qcom-drivers-for-7.5-3' of https://git.kernel.org/pub/s=
cm/linux/kernel/git/qcom/linux into soc/drivers
      Merge tag 'sunxi-drivers-for-7.5' of https://git.kernel.org/pub/sc=
m/linux/kernel/git/sunxi/linux into soc/drivers
      Merge tag 'arm-soc/for-7.5/drivers' of https://github.com/Broadcom=
/stblinux into soc/drivers

Asdlerto Korry (1):
      soc: qcom: pmic_glink_altmode: Fix printing of a fwnode with %pOFn

Avi Weiss (1):
      cache: sifive_ccache: propagate IRQ count errors

Barnab=C3=A1s Cz=C3=A9m=C3=A1n (1):
      soc: qcom: pd-mapper: Add support for SM6125

Bartosz Golaszewski (5):
      firmware: qcom: tzmem: guard against IS_ERR() in the cleanup handl=
er
      firmware: qcom: scm: use __free(qcom_tzmem) to simplify cleanup
      firmware: qcom: scm: introduce qcom_scm_clk class for clock manage=
ment
      firmware: qcom: scm: introduce qcom_scm_bw class for bandwidth man=
agement
      soc: qcom: socinfo: add the SoC ID for QAM8787P

Biju Das (5):
      regulator: renesas-usb-vbus-regulator: Rename platform device to r=
zg2l-vbus-regulator
      dt-bindings: reset: renesas,rzg2l-usbphy-ctrl: Document RZ/G3L sup=
port
      reset: rzg2l-usbphy-ctrl: Introduce info struct for match data
      reset: rzg2l-usbphy-ctrl: Add RZ/G3L support
      regulator: renesas-usb-vbus-regulator: Add RZ/G3L VBUS regulator s=
upport

Birk Skyum (2):
      soc: qcom: aoss: Fix the prevent_aoss_sleep message
      soc: qcom: smp2p: Start over after a restore from hibernation

Bjorn Andersson (1):
      firmware: qcom: Allow QSEECOM on ASUS Ascent QN10

Can Peng (1):
      bus: ti-sysc: unregister notifier on driver register failure

Cheng-Yu Lee (3):
      dt-bindings: reset: Add Realtek RTD1625 reset IDs
      reset: Add Realtek basic reset support
      reset: realtek: Add RTD1625 reset controller driver

Cl=C3=A9ment Le Goffic (3):
      firmware: arm: scmi: Stop reading past PINCTRL_LIST_ASSOCIATIONS r=
eplies
      firmware: arm: scmi: Report the pin-only and GPIO flags of functio=
ns
      firmware: arm: scmi: Add an operation to set the function of a sin=
gle pin

Coia Prant (1):
      soc: mediatek: SVS: fix device reference leak in svs_add_device_li=
nk()

Cristian Marussi (12):
      firmware: arm: scmi: Invoke proper protocol cleanup on failure
      firmware: arm: scmi: Refactor protocol allocation
      firmware: arm: scmi: Harden iterators state parsing
      firmware: arm: scmi: Additional iterators consistency checks
      firmware: arm: scmi: Make Clock attributes size deterministic
      firmware: arm: scmi: Add centralized detection of truncated replies
      firmware: arm: scmi: Introduce a dedicated SCMI Errors header
      firmware: arm: scmi: Add new SCMIv4.0 error codes definitions
      firmware: arm: scmi: Allow registration of unknown-size events/rep=
orts
      firmware: arm: scmi: Refactor __scmi_event_handler_get_ops helper
      dt-bindings: firmware: arm,scmi: Add support for telemetry protocol
      firmware: arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with missing la=
tency

Dale Whinham (1):
      firmware: arm: scmi: Don't mark OPPs as turbo without a sustained =
frequency

Dave Stevenson (5):
      platform/raspberrypi: vchiq-mmal: Reset buffers_with_vpu on port_e=
nable
      platform/raspberrypi: Add VideoCore shared memory support
      platform/raspberrypi: vchiq-mmal: Use vc-sm-cma to support zero co=
py
      platform/raspberrypi: vchiq-mmal: Support sending data to MMAL por=
ts
      platform/raspberrypi: vchiq: Register vc-sm-cma as a platform driv=
er

David Cemin (1):
      firmware: arm_ffa: Compare notify_id when looking up notifier call=
backs

Diogo Ivo (1):
      soc: renesas: rz-sysc: Remove SYS_I3C_CFG register

Dmitry Baryshkov (2):
      soc: qcom: spm: fix the SDM660 silver L2 AVS control value
      soc: qcom: spm: don't clobber the SAW control registers

Dmitry Ilvokhin (1):
      soc: aspeed: lpc-snoop: Switch to __nonnull_args() macro

Elkin Cruz (1):
      soc: qcom: llcc-qcom: reset global drv_data on IRQ lookup failure

Elson Serrao (1):
      dt-bindings: soc: qcom: eud: Add per-path child nodes for UTMI rou=
ting

Fabricio Akio (1):
      soc: qcom: smp2p: Reset the last values only when the remote resta=
rted

Felix Gu (1):
      soc: imx8m: fix clock reference leak in imx8m_soc_prepare()

Frank Li (2):
      soc/tegra: fuse: Use dmaengine_desc_set_callback()
      soc/tegra: fuse: Replace chan->device->dev with dmaengine_get_prov=
ider_device()

Friday Yang (2):
      dt-bindings: memory: mediatek: Add SMI reset and clamp for MT8188
      memory: mtk-smi: mt8188: Add SMI reset and clamp

Geert Uytterhoeven (3):
      firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale
      firmware: arm_scmi: Fix grammar s/thing/things/
      reset: rzg2l-usbphy-ctrl: Permit disabling POWER_SEQUENCING again

Gopikrishna Garmidi (2):
      firmware: qcom: scm: Allow QSEECOM on Surface Laptop 8th Edition
      firmware: qcom: scm: Allow QSEECOM on the Mahua QCB

Gregor Herburger (3):
      firmware: raspberrypi: reorder rpi_firmware_property_tag enum
      dt-bindings: raspberrypi,bcm2835-firmware: Include 'reboot-mode.ya=
ml'
      firmware: raspberrypi: Add reboot mode support

Guangshuo Li (3):
      soc: fsl: qe: Disable manual unbind of the interrupt controller
      soc: fsl: qbman: Disable manual unbind of BMan portals
      soc: fsl: qbman: Disable manual unbind of QMan portals

Haoxiang Li (2):
      firmware: qcom: tzmem: Clean up SHM bridge on pool add failure
      soc: fsl: qbman: Free the FQ table when workqueue allocation fails

Igor Opaniuk (2):
      dt-bindings: soc: qcom: eud: add the QCM2290 EUD
      soc: qcom: geni-se: skip the program RAM on minicore engines

Ingo A. Kubbilun (1):
      firmware: qcom: scm: allow QSEECOM on ASUS Vivobook S16 S3607QA

Ishu Brar (1):
      soc: qcom: ubwc: Add SM7250 configuration

Jai Luthra (6):
      platform/raspberrypi: vchiq: Store audio device in driver manageme=
nt struct
      platform/raspberrypi: vchiq-mmal: Include missing headers
      platform/raspberrypi: vchiq-mmal: Move headers to include/linux
      platform/raspberrypi: vchiq-mmal: Support ISP parameters and stats
      platform/raspberrypi: vchiq-mmal: Support bayer and gray formats
      platform/raspberrypi: vchiq: Add helpers for vchiq driver data

Jaidev Shastri (2):
      firmware: imx: scu: publish the SCU IPC handles with release seman=
tics
      firmware: imx: sm: publish the protocol handle after the ops point=
er

Jason Pettit (1):
      firmware: qcom: scm: add HP OmniBook Ultra 14-kg0xxx to QSEECOM al=
lowlist

Jay Buddhabhatti (5):
      firmware: xilinx: Request pre-allocated peripheral nodes after bul=
k release
      firmware: xilinx: Change debugfs pm_api_ret size to PAYLOAD_ARG_CNT
      firmware: xilinx: Bound debugfs clock name formatting
      MAINTAINERS: Add AMD Versal2 UFS firmware files
      drivers: firmware: xilinx: Localize firmware version caches

Jens Glathe (1):
      firmware: qcom: scm: Allow QSEECOM on Lenovo IdeaPad 5 models

Jian Hu (1):
      soc: amlogic: clk-measure: Fix AXG HIFI PLL name

Jiawen Liu (1):
      memory: stm32-omm: fail probe if runtime PM setup fails

Johnny Liu (3):
      dt-bindings: firmware: tegra186-bpmp: Add Tegra238 BPMP
      firmware: tegra: bpmp: Add per-SoC EMC clock ID
      firmware: tegra: bpmp: Add Tegra238 support

Juerg Haefliger (1):
      firmware: qcom: scm: Allow QSEECOM for HP EliteBook 6 G1q

Julian Braha (2):
      firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=3Dn
      irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64

Kaipeng Zeng (1):
      firmware: qcom: scm: Allow QSEECOM on Acer Swift Go Pro AI

Kathiravan Thirumoorthy (8):
      dt-bindings: cache: qcom,llcc: Add IPQ9650 compatible
      soc: qcom: llcc: Add LLCC configuration for IPQ9650
      soc: qcom: llcc-qcom: Use lowercase hex consistently
      soc: qcom: llcc-qcom: Fix whitespace in slice config arrays
      dt-bindings: arm: qcom,ids: add few more SOC IDs for IPQ5210 family
      soc: qcom: socinfo: add few more SOC IDs for IPQ5210 family
      cpufreq: qcom-nvmem: add support for QCF3211 & IPQ5211
      firmware: qcom: scm: Register CPU context save buffer on IPQ SoCs

Kenneth Kabogo (1):
      soc: qcom: mdt_loader: fix off-by-one heap overflow in segment name

Konrad Dybcio (6):
      soc: qcom: pmic_pdcharger_ulog: Match on SoCCP
      dt-bindings: embedded-controller: Add ASUS Zenbook A16 EC
      soc: qcom: socinfo: Add missing PMIC identifiers
      soc: qcom: llcc-qcom: Fix SM8750 settings
      soc: qcom: ubwc: Don't use swizzle-enable values as flags for UBWC7
      soc: qcom: pmic_glink_altmode: Disable TBT/USB4 negotiation for now

Krzysztof Kozlowski (16):
      soc: qcom: smp2p: Fix use-after-free of irq domain on removal
      soc: qcom: smp2p: Fix out-of-bounds with incorrect DTB of too many=
 outbound entries
      soc: qcom: smp2p: Fix possible out-of-bounds read with too many in=
bound entries
      firmware: qcom: pas-tee: Always initialize resource table output s=
ize
      firmware: qcom: pas-tee: Fix purely theoretical out-of-bounds read=
 of resource table
      soc: qcom: apr: Reject packets with header size larger than packet=
 size
      soc: qcom: apr: Fix theoretical use-after-free of GPR port on conc=
urrent RX callback
      soc: qcom: apr: Narrow critical section in error path of gpr_alloc=
_port()
      soc: qcom: cmd-db: Fix probe race with possible ERR_PTR dereference
      .get_maintainer.ignore: Add Krzysztof Kozlowski
      Merge tag 'imx-drivers-7.5' of ssh://gitolite.kernel.org/pub/scm/l=
inux/kernel/git/frank.li/linux into soc/drivers
      Merge tag 'qcom-drivers-for-7.5' of ssh://gitolite.kernel.org/pub/=
scm/linux/kernel/git/qcom/linux into soc/drivers
      soc: qcom: socinfo: Copy new SoC IDs from bindings
      dt-bindings: qcom: qcom,ids: Remove unneeded ID constants
      Merge tag 'v7.4-rc2' into mem-ctrl-next
      Merge tag 'mtk-soc-for-v7.5' of ssh://gitolite.kernel.org/pub/scm/=
linux/kernel/git/mediatek/linux into soc/drivers

Kusuma Harish Etamsetti (1):
      soc: qcom: pbs: Preserve trigger errors during cleanup

Lad Prabhakar (3):
      soc: renesas: rz-sysc: Make power sequencer auxiliary device name =
SoC specific
      soc: renesas: r9a09g05[67]-sys: Instantiate power sequencer auxili=
ary device
      soc: renesas: Kconfig: Select POWER_SEQUENCING_RENESAS_PWRRDY for =
RZ/V2H and RZ/V2N

Lee Jones (8):
      memory: atmel-ebi: Use non-devm allocations for of_update_property=
()
      memory: tegra210-emc: Stop timers on suspend and prevent training =
re-arm
      memory: stm32_omm: Depopulate child devices before disabling clocks
      memory: stm32_omm: Fix double FIELD_PREP() and clamp for REQ2ACK
      memory: stm32_omm: Avoid division by zero in req2ack calculation
      memory: stm32_omm: Shift and mask AMCR value in stm32_omm_set_amcr=
()
      memory: emif: Avoid __fls(0) and underflow in of_get_ddr_info()
      memory: emif: Clear invalid custom_configs in get_device_details()

Linus Walleij (1):
      misc: sram: Enable runtime PM

Lorenzo Golluscio (2):
      soc: qcom: apr: Install GPR callback before client probe
      soc: qcom: apr: Flush RX workqueue on device removal

Luca Leonardo Scorcia (1):
      soc: mediatek: mt8167-mmsys: fix errors in multiple-output display=
 paths

Markus Schneider-Pargmann (TI) (1):
      bus: ti-sysc: Don't reserve the system timers on AM33xx

Marouene Boubakri (1):
      tee: optee: build the Arm-specific code only on Arm

Maxim Storetvedt (1):
      firmware: qcom: scm: Allow QSEECOM on the Samsung Galaxy Book4 Edge

Michal Simek (4):
      firmware: xilinx: Use late_initcall for pm_init_finalize
      firmware: xilinx: Call va_start after pm feature check
      firmware: xilinx: Add comments about number of arguments
      firmware: xilinx: Call pm sysfs out of dev_groups

Mohammad Rafi Shaik (1):
      soc: qcom: pd-mapper: Add support for Nord

Mukesh Ojha (2):
      firmware: qcom: pas: Make MDT buffer retention explicit
      firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated=
 context

Myeonghun Pak (1):
      soc: mediatek: mtk-devapc: release IRQ before unmapping registers

Navya Malempati (1):
      soc: qcom: qcom_stats: Add support for NSP subsystem stats

Oleg Keri (1):
      dt-bindings: embedded-controller: add Lenovo Yoga Slim 7x Gen 11 EC

Oleksandr Suvorov (1):
      soc: qcom: cmd-db: bound database walks to the mapped region

Pan Chuang (1):
      firmware: qcom: Remove redundant dev_err_probe()

Pankaj Patil (1):
      soc: qcom: pd-mapper: Add entry for Kalambo in pdm domains

Patrick Fischer (7):
      memory: tegra114-emc: Stop clearing EMC_AUTO_CAL_CONFIG
      memory: tegra114-emc: Use the full DRAM bus width for interconnect=
 requests
      memory: tegra114-emc: Always restore the auto-calibration interval
      dt-bindings: memory: tegra: Add Tegra114 EMC channel registers
      memory: tegra114-emc: Program pad auto-calibration per channel
      soc/tegra: fuse: Fix Tegra114 speedo fuse offsets
      soc/tegra: fuse: Store Tegra114 CPU and SoC speedo values

Pengpeng Hou (2):
      reset: eswin: eic7700: select REGMAP_MMIO
      reset: imx8mp-audiomix: select REGMAP_MMIO

Peter Robinson (1):
      firmware: raspberrypi: Add bcm2712 revD compatible check

Philip Radford (2):
      firmware: arm: scmi: Default shared memory I/O ops
      firmware: arm: scmi: Reject drivers without an ID table

Pinkesh Vaghela (1):
      cache: sifive_ccache: Enable all ways on EIC7700

Prasad Kumpatla (1):
      soc: qcom: pd-mapper: Add support for Qualcomm Maili pd-mapper

Pushpendra Singh (1):
      soc: qcom: icc-bwmon: Reduce zone1 threshold count to 3

Ramon Jesus Miranda (1):
      firmware: qcom: scm: Keep VMIDs >=3D 32 in qcom_scm_assign_mem()

Riccardo Mereu (1):
      soc: qcom: apr: accept packets without payload

Richard Acayan (2):
      dt-bindings: soc: qcom,smp2p: add sleepstate support
      dt-bindings: soc: qcom: aoss: Add compatible for SDM670

Rob Herring (Arm) (2):
      arm64: dts: arm: corstone1000-a320: Fix GIC redistributor region s=
ize
      dt-bindings: reset: Remove orphan bt1-ccu.h

Roman Vivchar (9):
      dt-bindings: soc: mediatek: pwrap: add mt6572
      soc: mediatek: pwrap: use correct log level
      soc: mediatek: pwrap: add mt6572 support
      dt-bindings: mailbox: mediatek,gce-mailbox: add mt6572
      soc: mediatek: cmdq-helper: add legacy GCE ISA support
      mailbox: mtk-cmdq: add mt6572 support
      dt-bindings: memory-controllers: mediatek,smi-larb: add mt6797
      dt-bindings: memory-controllers: mediatek,smi-common: add mt6797
      memory: mtk-smi: add mt6797 SMI common support

Ronak Jain (4):
      drivers: firmware: xilinx: Relocate PDI library APIs to new file
      drivers: firmware: xilinx: Relocate FPGA library APIs to new file
      drivers: firmware: xilinx: Relocate NVM library APIs to new file
      drivers: firmware: xilinx: Split PM EEMI and core APIs in firmware

Safocl Stollmannovic (1):
      soc: bcm: brcmstb: fix duplicate extern declarations

Sander Speetjens (8):
      firmware: raspberrypi: Add blank line after declaration in respons=
e_callback
      firmware: raspberrypi: Fix indentation of return statement
      firmware: raspberrypi: Add blank line after declaration in probe e=
rror path
      firmware: raspberrypi: Document memory barriers in property list p=
ath
      firmware: raspberrypi: Store child devices in struct rpi_firmware
      soc: bcm2835: raspberrypi-firmware: Add PMIC ADC property tag
      firmware: raspberrypi: Register PMIC hwmon driver on Pi 5
      hwmon: add Raspberry Pi PMIC driver

Sarannya S (3):
      soc: qcom: smem: add IN_PARTITION_RANGE helper
      soc: qcom: smem: validate private entry list walks
      soc: qcom: smem: validate private item payloads

Sasha Finkelstein (1):
      soc: apple: rtkit: Add tracekit endpoint

Sasha Levin (1):
      firmware: qcom: Build the TrustZone memory allocator into qcom-scm

Shawn Guo (2):
      soc: qcom: socinfo: Correct SoC ID for Nord SA8797P
      soc: qcom: socinfo: Add SoC ID for IQ10800MD

Shengjiu Wang (2):
      reset: core: Serialize concurrent deassert/reset of shared resets
      reset: gpio: Set can_sleep for the shared reset serialization

Shirong Zhao (1):
      soc: qcom: pdr: stop on an empty domain page

Sneh Mankad (1):
      soc: qcom: smd-rpm: Avoid out-of-bounds write on empty error messa=
ge

Sreeshankar K (1):
      dt-bindings: firmware: qcom,scm: Document SM7250 SCM

Stanislav Aleksandrov (2):
      dt-bindings: firmware: qcom,scm: Document Halliday SCM
      firmware: qcom: scm: Detect Gunyah by Qualcomm's hypervisor UID too

Stefan D=C3=B6singer (1):
      reset: zte: Add a zx297520v3 reset driver

Sudeep Holla (17):
      firmware: arm_scmi: Avoid protocol devices in exclusive raw mode
      firmware: arm_scmi: Skip requests for standard protocol devices
      pinctrl: imx: Match the standard SCMI pinctrl device
      firmware: arm_scmi: Skip unused performance-domain devices
      firmware: arm_scmi: Drop redundant ACPI configuration guard
      firmware: arm_scmi: imx: Track copied syslog words
      firmware: arm_scmi: imx: Validate MISC control response size
      firmware: arm_scmi: Unregister notifier on enable failure
      firmware: arm_scmi: Free mailbox state on mapping failure
      Merge branches 'for-next/smccc/fixes', 'for-next/scmi/fixes', 'for=
-next/ffa/fixes' and 'for-next/juno/fixes' of git://git.kernel.org/pub/s=
cm/linux/kernel/git/sudeep.holla/linux
      firmware: arm: Group interface drivers under arm/
      firmware: arm: scmi: Fix fallback to short name in scmi_pinctrl_at=
tributes()
      firmware: arm: psci: Fix unused variable warning
      firmware: arm: smccc: Mark smccc_soc_id_{version,revision} as stat=
ic
      firmware: arm: ffa: Share FF-A register field definitions
      ACPI: FFH: Support FF-A direct request 2 calls
      Merge tag 'scmi-pinmux-updates-7.5' of git://git.kernel.org/pub/sc=
m/linux/kernel/git/sudeep.holla/linux

Sumit Garg (3):
      firmware: qcom: pas: Add optional video memory protection op
      media: qcom: Use PAS API for video memory protection
      firmware: qcom: scm: Drop export of qcom_scm_mem_protect_video_var=
()

Suyuan Wang (1):
      firmware: samsung: acpm: Don't use pdev after putting it in acpm_g=
et_by_node()

Sven Peter (3):
      dt-bindings: reset: Add Apple SoC CIO reset
      reset: Add Apple SoC CIO reset driver
      soc: apple: Fix swapped paddr and size shift

Thierry Reding (1):
      Merge branch 'for-7.5/dt-bindings' into for-7.5/firmware

Tomasz Unger (1):
      platform/raspberrypi: vchiq: Fix kernel-doc Return section

Tommaso Merciai (1):
      reset: rzv2h-usb2phy: Add suspend/resume support

Tony Truong (1):
      soc: qcom: smem: ignore multi remote host partitions

Triet Hoang (2):
      memory: atmel-ebi: Convert to DEFINE_SIMPLE_DEV_PM_OPS()
      memory: pl353: Convert to DEFINE_SIMPLE_DEV_PM_OPS()

Tzung-Bi Shih (1):
      reset: Add KUnit test cases

Valentin Haudiquet (1):
      memory: mtk-smi: fail larb runtime resume until component bind

Viken Dadhaniya (4):
      soc: qcom: geni-se: Split IRQ status clearing from mode selection
      soc: qcom: geni-se: Avoid redundant transfer mode selection
      soc: qcom: geni-se: Leave resource management to protocol drivers
      soc: qcom: geni-se: Silence firmware load warnings during probe

Vladimir Oltean (2):
      soc: fsl: qbman: fix race between finding and filling an RCR entry
      soc: fsl: qbman: flush qm_set_memory() on Arm64 as well

Waiman Long (1):
      firmware: tegra: bpmp: Make atomic_tx_lock a raw_spinlock

Weibin Liu (1):
      firmware: qcom: uefisecapp: Fix GetNextVariableName overflow

Wentao Liang (2):
      soc: microchip: mpfs-sys-controller: put the flash device reference
      soc: imx8m: unregister the soc and cpufreq devices if action setup=
 fails

Xilin Wu (1):
      firmware: qcom: scm: Allow QSEECOM for Radxa Dragon Q6A

Yige Jiang (1):
      soc: qcom: llcc-qcom: Unregister the EDAC device on unbind

Yureka Lilian (2):
      dt-bindings: iommu: apple,sart: Add apple,t6050-sart compatible
      soc: apple: sart: Add SART4 support

Zhentao Guo (2):
      firmware: meson: sm: video firmware loading via secure monitor
      firmware: meson: sm: Add video firmware loading SMC call

Zhu Jun (3):
      bus: ti-sysc: Put the OCP node after checking compatibility
      soc: sunxi: sram: Release node references when claims fail
      soc: fsl: qbman: Release the private memory node reference

zhang jiao (1):
      cache: sifive: Add bounds check for interrupt count in probe

 .get_maintainer.ignore                             |   1 +
 .../devicetree/bindings/arm/apple/apple,pmgr.yaml  |  12 +
 .../arm/bcm/raspberrypi,bcm2835-firmware.yaml      |   9 +
 .../devicetree/bindings/cache/qcom,llcc.yaml       |   2 +
 .../asus,zenbook-a16-ux3607oa-ec.yaml              |  64 ++
 .../lenovo,yoga-slim7x-gen11-ec.yaml               |  56 ++
 .../devicetree/bindings/firmware/arm,scmi.yaml     |   8 +
 .../bindings/firmware/nvidia,tegra186-bpmp.yaml    |   1 +
 .../devicetree/bindings/firmware/qcom,scm.yaml     |   3 +
 .../devicetree/bindings/iommu/apple,sart.yaml      |   1 +
 .../bindings/mailbox/mediatek,gce-mailbox.yaml     |   1 +
 .../memory-controllers/mediatek,smi-common.yaml    |   7 +-
 .../memory-controllers/mediatek,smi-larb.yaml      |  23 +
 .../memory-controllers/nvidia,tegra124-emc.yaml    |  11 +-
 .../bindings/reset/apple,t8103-cio-reset.yaml      |  61 ++
 .../bindings/reset/renesas,rzg2l-usbphy-ctrl.yaml  |  41 +-
 .../bindings/soc/mediatek/mediatek,pwrap.yaml      |   1 +
 .../bindings/soc/qcom/qcom,aoss-qmp.yaml           |   1 +
 .../devicetree/bindings/soc/qcom/qcom,eud.yaml     | 163 +++-
 .../devicetree/bindings/soc/qcom/qcom,smp2p.yaml   |   2 +-
 .../soc/samsung/samsung,exynos-sysreg.yaml         |   8 +
 Documentation/hwmon/index.rst                      |   1 +
 Documentation/hwmon/raspberrypi-pmic-hwmon.rst     |  49 ++
 Documentation/tee/ts-tee.rst                       |   2 +-
 MAINTAINERS                                        |  73 +-
 arch/arm64/boot/dts/arm/corstone1000-a320.dtsi     |   2 +-
 drivers/acpi/arm64/ffh.c                           | 235 ++++++
 drivers/bus/brcmstb_gisb.c                         |   6 +
 drivers/bus/ti-sysc.c                              |  38 +-
 drivers/cache/sifive_ccache.c                      |  36 +-
 drivers/clk/qcom/apss-ipq6018.c                    |   2 +-
 drivers/cpufreq/qcom-cpufreq-nvmem.c               |   3 +
 drivers/firmware/Kconfig                           |  57 +-
 drivers/firmware/Makefile                          |   9 +-
 drivers/firmware/arm/Kconfig                       |  56 ++
 drivers/firmware/arm/Makefile                      |  11 +
 drivers/firmware/{arm_ffa =3D> arm/ffa}/Kconfig      |   0
 drivers/firmware/{arm_ffa =3D> arm/ffa}/Makefile     |   0
 drivers/firmware/{arm_ffa =3D> arm/ffa}/bus.c        |   0
 drivers/firmware/{arm_ffa =3D> arm/ffa}/common.h     |   0
 drivers/firmware/{arm_ffa =3D> arm/ffa}/driver.c     |  59 +-
 drivers/firmware/{arm_ffa =3D> arm/ffa}/smccc.c      |   0
 drivers/firmware/{ =3D> arm}/psci/Kconfig            |   0
 drivers/firmware/{ =3D> arm}/psci/Makefile           |   0
 drivers/firmware/{ =3D> arm}/psci/psci.c             |   2 +-
 drivers/firmware/{ =3D> arm}/psci/psci_checker.c     |   0
 drivers/firmware/{arm_rmm =3D> arm/rmm}/Kconfig      |   0
 drivers/firmware/{arm_rmm =3D> arm/rmm}/Makefile     |   0
 drivers/firmware/{arm_rmm =3D> arm/rmm}/rmi.c        |   0
 drivers/firmware/{arm_rmm =3D> arm/rmm}/rsi.c        |   0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/Kconfig    |   6 +-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/Makefile   |   0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/base.c     |   0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/bus.c      | 116 ++-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/clock.c    |  32 +-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/common.h   |  39 +-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/driver.c   | 118 ++-
 drivers/firmware/arm/scmi/errors.h                 |  56 ++
 drivers/firmware/{arm_scmi =3D> arm/scmi}/msg.c      |   0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/notify.c   | 106 ++-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/notify.h   |   8 +-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/perf.c     |  10 +-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/pinctrl.c  |  59 +-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/power.c    |   0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/powercap.c |   0
 .../firmware/{arm_scmi =3D> arm/scmi}/protocols.h    |  15 +
 drivers/firmware/{arm_scmi =3D> arm/scmi}/quirks.c   |   2 +
 drivers/firmware/{arm_scmi =3D> arm/scmi}/quirks.h   |   1 +
 drivers/firmware/{arm_scmi =3D> arm/scmi}/raw_mode.c |   1 +
 drivers/firmware/{arm_scmi =3D> arm/scmi}/raw_mode.h |   0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/reset.c    |   0
 .../{arm_scmi =3D> arm/scmi}/scmi_power_control.c    |   0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/sensors.c  |   0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/shmem.c    |  11 +-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/system.c   |   0
 .../{arm_scmi =3D> arm/scmi}/transports/Kconfig      |   2 +-
 .../{arm_scmi =3D> arm/scmi}/transports/Makefile     |   0
 .../{arm_scmi =3D> arm/scmi}/transports/mailbox.c    |   7 +-
 .../{arm_scmi =3D> arm/scmi}/transports/optee.c      |   0
 .../{arm_scmi =3D> arm/scmi}/transports/pcc.c        |   0
 .../{arm_scmi =3D> arm/scmi}/transports/smc.c        |   0
 .../{arm_scmi =3D> arm/scmi}/transports/virtio.c     |   0
 .../{arm_scmi =3D> arm/scmi}/vendors/imx/Kconfig     |   0
 .../{arm_scmi =3D> arm/scmi}/vendors/imx/Makefile    |   0
 .../scmi}/vendors/imx/imx-sm-bbm.c                 |   0
 .../scmi}/vendors/imx/imx-sm-cpu.c                 |   0
 .../scmi}/vendors/imx/imx-sm-lmm.c                 |   0
 .../scmi}/vendors/imx/imx-sm-misc.c                |  18 +-
 .../{arm_scmi =3D> arm/scmi}/vendors/imx/imx95.rst   |   0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/voltage.c  |   0
 drivers/firmware/{arm_scpi.c =3D> arm/scpi.c}        |   0
 drivers/firmware/{arm_sdei.c =3D> arm/sdei.c}        |   0
 .../firmware/{arm_sdei_nmi.c =3D> arm/sdei_nmi.c}    |   0
 drivers/firmware/{ =3D> arm}/smccc/Kconfig           |   0
 drivers/firmware/{ =3D> arm}/smccc/Makefile          |   0
 drivers/firmware/{ =3D> arm}/smccc/bus.c             |   0
 drivers/firmware/{ =3D> arm}/smccc/kvm_guest.c       |   0
 drivers/firmware/{ =3D> arm}/smccc/smccc.c           |   4 +-
 drivers/firmware/{ =3D> arm}/smccc/soc_id.c          |   0
 drivers/firmware/imx/imx-scu-irq.c                 |  18 +-
 drivers/firmware/imx/imx-scu.c                     |  14 +-
 drivers/firmware/imx/sm-cpu.c                      |  24 +-
 drivers/firmware/imx/sm-lmm.c                      |  24 +-
 drivers/firmware/imx/sm-misc.c                     |  24 +-
 drivers/firmware/meson/meson_sm.c                  |   1 +
 drivers/firmware/qcom/Kconfig                      |   8 +-
 drivers/firmware/qcom/Makefile                     |   3 +-
 drivers/firmware/qcom/qcom_pas.c                   |  65 +-
 drivers/firmware/qcom/qcom_pas.h                   |   5 +
 drivers/firmware/qcom/qcom_pas_tee.c               |  12 +-
 drivers/firmware/qcom/qcom_qseecom_uefisecapp.c    |   6 +-
 drivers/firmware/qcom/qcom_scm.c                   | 339 ++++----
 drivers/firmware/qcom/qcom_scm.h                   |   3 +
 drivers/firmware/qcom/qcom_tzmem.c                 |   3 +-
 drivers/firmware/raspberrypi.c                     | 118 ++-
 drivers/firmware/samsung/exynos-acpm.c             |   2 +-
 drivers/firmware/tegra/Makefile                    |   1 +
 drivers/firmware/tegra/bpmp.c                      |  69 +-
 drivers/firmware/xilinx/Makefile                   |   4 +-
 drivers/firmware/xilinx/zynqmp-core.c              | 797 ++++++++++++++=
++++
 drivers/firmware/xilinx/zynqmp-debug.c             |  13 +-
 drivers/firmware/xilinx/zynqmp-debug.h             |  20 +
 drivers/firmware/xilinx/zynqmp-fpga.c              |  89 ++
 drivers/firmware/xilinx/zynqmp-nvm.c               |  35 +
 drivers/firmware/xilinx/zynqmp-pdi.c               |  27 +
 drivers/firmware/xilinx/{zynqmp.c =3D> zynqmp-pm.c}  | 894 +-----------=
---------
 drivers/hwmon/Kconfig                              |  11 +
 drivers/hwmon/Makefile                             |   1 +
 drivers/hwmon/raspberrypi-pmic-hwmon.c             | 298 +++++++
 drivers/irqchip/Kconfig                            |   2 +-
 drivers/mailbox/mtk-cmdq-mailbox.c                 |  11 +
 drivers/media/platform/qcom/iris/Kconfig           |   1 -
 drivers/media/platform/qcom/iris/iris_firmware.c   |   5 +-
 drivers/media/platform/qcom/venus/Kconfig          |   1 -
 drivers/media/platform/qcom/venus/firmware.c       |   3 +-
 drivers/memory/atmel-ebi.c                         |  46 +-
 drivers/memory/emif.c                              |   6 +-
 drivers/memory/mtk-smi.c                           | 163 +++-
 drivers/memory/pl353-smc.c                         |   8 +-
 drivers/memory/stm32_omm.c                         |  33 +-
 drivers/memory/tegra/tegra114-emc.c                |  37 +-
 drivers/memory/tegra/tegra210-emc-core.c           |  37 +-
 drivers/memory/tegra/tegra210-emc.h                |   2 +
 drivers/misc/sram.c                                |  21 +
 drivers/pinctrl/freescale/pinctrl-imx-scmi.c       |   2 +-
 drivers/platform/raspberrypi/Kconfig               |   2 +
 drivers/platform/raspberrypi/Makefile              |   1 +
 drivers/platform/raspberrypi/vc-sm-cma/Kconfig     |   9 +
 drivers/platform/raspberrypi/vc-sm-cma/Makefile    |   5 +
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c     | 813 ++++++++++++++=
+++++
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.h     |  64 ++
 .../raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c         | 513 ++++++++++++
 .../raspberrypi/vc-sm-cma/vc_sm_cma_vchi.h         |  64 ++
 .../platform/raspberrypi/vc-sm-cma/vc_sm_defs.h    | 304 +++++++
 .../raspberrypi/vchiq-interface/vchiq_arm.c        |  13 +-
 .../raspberrypi/vchiq-interface/vchiq_dev.c        |   2 +-
 drivers/platform/raspberrypi/vchiq-mmal/Kconfig    |   3 +-
 .../platform/raspberrypi/vchiq-mmal/mmal-vchiq.c   |  92 ++-
 drivers/regulator/renesas-usb-vbus-regulator.c     |  75 +-
 drivers/remoteproc/qcom_q6v5_pas.c                 |   3 +
 drivers/reset/Kconfig                              |  32 +
 drivers/reset/Makefile                             |   5 +
 drivers/reset/core-test.c                          | 365 +++++++++
 drivers/reset/core.c                               | 215 +++--
 drivers/reset/realtek/Kconfig                      |  19 +
 drivers/reset/realtek/Makefile                     |   3 +
 drivers/reset/realtek/reset-rtd1625.c              | 262 ++++++
 drivers/reset/realtek/reset-rtk-common.c           |  73 ++
 drivers/reset/realtek/reset-rtk-common.h           |  29 +
 drivers/reset/reset-apple-cio.c                    | 200 +++++
 drivers/reset/reset-gpio.c                         |   1 +
 drivers/reset/reset-rzg2l-usbphy-ctrl.c            |  92 ++-
 drivers/reset/reset-rzv2h-usb2phy.c                |  61 +-
 drivers/reset/reset-zte-zx297520v3.c               | 237 ++++++
 drivers/soc/amlogic/meson-clk-measure.c            |   2 +-
 drivers/soc/apple/rtkit.c                          |   2 +
 drivers/soc/apple/sart.c                           |  49 +-
 drivers/soc/aspeed/aspeed-lpc-snoop.c              |   4 +-
 drivers/soc/bcm/brcmstb/pm/pm.h                    |   6 +-
 drivers/soc/fsl/qbman/bman.c                       |   6 +-
 drivers/soc/fsl/qbman/bman_portal.c                |   1 +
 drivers/soc/fsl/qbman/dpaa_sys.c                   |   2 +-
 drivers/soc/fsl/qbman/qman.c                       |   7 +
 drivers/soc/fsl/qbman/qman_ccsr.c                  |  22 +-
 drivers/soc/fsl/qbman/qman_portal.c                |   1 +
 drivers/soc/fsl/qbman/qman_priv.h                  |   1 +
 drivers/soc/fsl/qe/qe_ic.c                         |   1 +
 drivers/soc/imx/soc-imx8m.c                        |   8 +-
 drivers/soc/mediatek/mt8167-mmsys.h                |  32 +-
 drivers/soc/mediatek/mtk-cmdq-helper.c             |  57 +-
 drivers/soc/mediatek/mtk-devapc.c                  |   3 +
 drivers/soc/mediatek/mtk-pmic-wrap.c               |  71 +-
 drivers/soc/mediatek/mtk-svs.c                     |  12 +-
 drivers/soc/microchip/mpfs-sys-controller.c        |   4 +
 drivers/soc/qcom/apr.c                             |  42 +-
 drivers/soc/qcom/cmd-db.c                          |  83 +-
 drivers/soc/qcom/icc-bwmon.c                       |   4 +-
 drivers/soc/qcom/llcc-qcom.c                       | 187 +++--
 drivers/soc/qcom/mdt_loader.c                      |   7 +-
 drivers/soc/qcom/pdr_interface.c                   |   7 +
 drivers/soc/qcom/pmic_glink_altmode.c              |  46 +-
 drivers/soc/qcom/pmic_pdcharger_ulog.c             |   1 +
 drivers/soc/qcom/qcom-geni-se.c                    | 102 ++-
 drivers/soc/qcom/qcom-pbs.c                        |   7 +-
 drivers/soc/qcom/qcom_aoss.c                       |  54 +-
 drivers/soc/qcom/qcom_pd_mapper.c                  |  33 +
 drivers/soc/qcom/qcom_stats.c                      |   5 +-
 drivers/soc/qcom/smd-rpm.c                         |   5 +
 drivers/soc/qcom/smem.c                            | 105 ++-
 drivers/soc/qcom/smp2p.c                           | 153 +++-
 drivers/soc/qcom/socinfo.c                         |  31 +-
 drivers/soc/qcom/spm.c                             |  10 +-
 drivers/soc/qcom/ubwc_config.c                     |  10 +-
 drivers/soc/renesas/Kconfig                        |   4 +
 drivers/soc/renesas/r9a08g045-sysc.c               |   2 -
 drivers/soc/renesas/r9a08g046-sysc.c               |   3 +-
 drivers/soc/renesas/r9a09g056-sys.c                |   2 +
 drivers/soc/renesas/r9a09g057-sys.c                |   2 +
 drivers/soc/renesas/rz-sysc.c                      |   6 +-
 drivers/soc/renesas/rz-sysc.h                      |   2 +
 drivers/soc/sunxi/sunxi_sram.c                     |   2 +
 drivers/soc/tegra/fuse/fuse-tegra20.c              |   5 +-
 drivers/soc/tegra/fuse/speedo-tegra114.c           |  16 +-
 drivers/tee/optee/Kconfig                          |   1 +
 drivers/tee/optee/Makefile                         |   4 +-
 drivers/tee/optee/ffa_abi.c                        |   8 +-
 drivers/tee/optee/notif.c                          |   1 -
 drivers/tee/optee/optee_private.h                  |  39 +-
 include/dt-bindings/arm/qcom,ids.h                 |  89 +-
 include/dt-bindings/clock/nvidia,tegra238.h        | 279 +++++++
 include/dt-bindings/mailbox/mediatek,mt6572-gce.h  |  52 ++
 include/dt-bindings/reset/bt1-ccu.h                |  34 -
 include/dt-bindings/reset/realtek,rtd1625.h        | 171 ++++
 include/linux/arm-smccc.h                          |   7 +
 include/linux/arm_ffa.h                            |  19 +
 include/linux/firmware/imx/sm.h                    |   6 +
 include/linux/firmware/meson/meson_sm.h            |   1 +
 include/linux/firmware/qcom/qcom_pas.h             |   5 +
 include/linux/firmware/qcom/qcom_scm.h             |   2 -
 include/linux/firmware/qcom/qcom_tzmem.h           |   2 +-
 include/linux/firmware/xlnx-zynqmp-fpga.h          |  55 ++
 include/linux/firmware/xlnx-zynqmp-nvm.h           |  28 +
 include/linux/firmware/xlnx-zynqmp-pdi.h           |  34 +
 include/linux/firmware/xlnx-zynqmp.h               |  55 +-
 include/linux/mailbox/mtk-cmdq-mailbox.h           |   1 +
 .../linux/raspberrypi}/mmal-common.h               |   8 +
 .../linux/raspberrypi}/mmal-encodings.h            |  67 ++
 .../linux/raspberrypi}/mmal-msg-common.h           |   0
 .../linux/raspberrypi}/mmal-msg-format.h           |   0
 .../linux/raspberrypi}/mmal-msg-port.h             |   0
 .../linux/raspberrypi}/mmal-msg.h                  |   0
 .../linux/raspberrypi}/mmal-parameters.h           |  86 ++
 .../linux/raspberrypi}/mmal-vchiq.h                |   1 +
 include/linux/raspberrypi/vc_sm_cma_ioctl.h        | 105 +++
 include/linux/raspberrypi/vc_sm_knl.h              |  76 ++
 include/linux/raspberrypi/vchiq_arm.h              |   9 +
 include/linux/raspberrypi/vchiq_bus.h              |  10 +
 include/linux/reset-controller.h                   |   4 +
 include/linux/scmi_protocol.h                      |   8 +-
 include/linux/soc/qcom/geni-se.h                   |   7 +
 include/linux/soc/qcom/llcc-qcom.h                 |   1 +
 include/linux/soc/qcom/socinfo.h                   |  95 +++
 include/soc/bcm2835/raspberrypi-firmware.h         |  23 +-
 include/soc/tegra/bpmp.h                           |   3 +-
 264 files changed, 9088 insertions(+), 2126 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/embedded-controlle=
r/asus,zenbook-a16-ux3607oa-ec.yaml
 create mode 100644 Documentation/devicetree/bindings/embedded-controlle=
r/lenovo,yoga-slim7x-gen11-ec.yaml
 create mode 100644 Documentation/devicetree/bindings/reset/apple,t8103-=
cio-reset.yaml
 create mode 100644 Documentation/hwmon/raspberrypi-pmic-hwmon.rst
 create mode 100644 drivers/firmware/arm/Kconfig
 create mode 100644 drivers/firmware/arm/Makefile
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/Kconfig (100%)
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/Makefile (100%)
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/bus.c (100%)
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/common.h (100%)
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/driver.c (96%)
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/smccc.c (100%)
 rename drivers/firmware/{ =3D> arm}/psci/Kconfig (100%)
 rename drivers/firmware/{ =3D> arm}/psci/Makefile (100%)
 rename drivers/firmware/{ =3D> arm}/psci/psci.c (99%)
 rename drivers/firmware/{ =3D> arm}/psci/psci_checker.c (100%)
 rename drivers/firmware/{arm_rmm =3D> arm/rmm}/Kconfig (100%)
 rename drivers/firmware/{arm_rmm =3D> arm/rmm}/Makefile (100%)
 rename drivers/firmware/{arm_rmm =3D> arm/rmm}/rmi.c (100%)
 rename drivers/firmware/{arm_rmm =3D> arm/rmm}/rsi.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/Kconfig (95%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/Makefile (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/base.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/bus.c (93%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/clock.c (97%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/common.h (95%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/driver.c (97%)
 create mode 100644 drivers/firmware/arm/scmi/errors.h
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/msg.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/notify.c (96%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/notify.h (93%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/perf.c (98%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/pinctrl.c (93%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/power.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/powercap.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/protocols.h (95%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/quirks.c (98%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/quirks.h (95%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/raw_mode.c (99%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/raw_mode.h (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/reset.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/scmi_power_control.c (=
100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/sensors.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/shmem.c (97%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/system.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/Kconfig (98=
%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/Makefile (1=
00%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/mailbox.c (=
99%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/optee.c (10=
0%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/pcc.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/smc.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/virtio.c (1=
00%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/Kconfig (1=
00%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/Makefile (=
100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/imx-sm-bbm=
.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/imx-sm-cpu=
.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/imx-sm-lmm=
.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/imx-sm-mis=
c.c (97%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/imx95.rst =
(100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/voltage.c (100%)
 rename drivers/firmware/{arm_scpi.c =3D> arm/scpi.c} (100%)
 rename drivers/firmware/{arm_sdei.c =3D> arm/sdei.c} (100%)
 rename drivers/firmware/{arm_sdei_nmi.c =3D> arm/sdei_nmi.c} (100%)
 rename drivers/firmware/{ =3D> arm}/smccc/Kconfig (100%)
 rename drivers/firmware/{ =3D> arm}/smccc/Makefile (100%)
 rename drivers/firmware/{ =3D> arm}/smccc/bus.c (100%)
 rename drivers/firmware/{ =3D> arm}/smccc/kvm_guest.c (100%)
 rename drivers/firmware/{ =3D> arm}/smccc/smccc.c (95%)
 rename drivers/firmware/{ =3D> arm}/smccc/soc_id.c (100%)
 create mode 100644 drivers/firmware/xilinx/zynqmp-core.c
 create mode 100644 drivers/firmware/xilinx/zynqmp-fpga.c
 create mode 100644 drivers/firmware/xilinx/zynqmp-nvm.c
 create mode 100644 drivers/firmware/xilinx/zynqmp-pdi.c
 rename drivers/firmware/xilinx/{zynqmp.c =3D> zynqmp-pm.c} (64%)
 create mode 100644 drivers/hwmon/raspberrypi-pmic-hwmon.c
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/Kconfig
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/Makefile
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.h
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vch=
i.c
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vch=
i.h
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_defs.h
 create mode 100644 drivers/reset/core-test.c
 create mode 100644 drivers/reset/realtek/Kconfig
 create mode 100644 drivers/reset/realtek/Makefile
 create mode 100644 drivers/reset/realtek/reset-rtd1625.c
 create mode 100644 drivers/reset/realtek/reset-rtk-common.c
 create mode 100644 drivers/reset/realtek/reset-rtk-common.h
 create mode 100644 drivers/reset/reset-apple-cio.c
 create mode 100644 drivers/reset/reset-zte-zx297520v3.c
 create mode 100644 include/dt-bindings/clock/nvidia,tegra238.h
 create mode 100644 include/dt-bindings/mailbox/mediatek,mt6572-gce.h
 delete mode 100644 include/dt-bindings/reset/bt1-ccu.h
 create mode 100644 include/dt-bindings/reset/realtek,rtd1625.h
 create mode 100644 include/linux/firmware/xlnx-zynqmp-fpga.h
 create mode 100644 include/linux/firmware/xlnx-zynqmp-nvm.h
 create mode 100644 include/linux/firmware/xlnx-zynqmp-pdi.h
 rename {drivers/platform/raspberrypi/vchiq-mmal =3D> include/linux/rasp=
berrypi}/mmal-common.h (85%)
 rename {drivers/platform/raspberrypi/vchiq-mmal =3D> include/linux/rasp=
berrypi}/mmal-encodings.h (64%)
 rename {drivers/platform/raspberrypi/vchiq-mmal =3D> include/linux/rasp=
berrypi}/mmal-msg-common.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal =3D> include/linux/rasp=
berrypi}/mmal-msg-format.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal =3D> include/linux/rasp=
berrypi}/mmal-msg-port.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal =3D> include/linux/rasp=
berrypi}/mmal-msg.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal =3D> include/linux/rasp=
berrypi}/mmal-parameters.h (88%)
 rename {drivers/platform/raspberrypi/vchiq-mmal =3D> include/linux/rasp=
berrypi}/mmal-vchiq.h (99%)
 create mode 100644 include/linux/raspberrypi/vc_sm_cma_ioctl.h
 create mode 100644 include/linux/raspberrypi/vc_sm_knl.h
