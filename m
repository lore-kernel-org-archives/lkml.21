Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537593;
	b=n2WVR4ZDdInRIV14r1dLzpCUgN4vvQ9EfKIadu52Dfy4FDs5S/jLz9Ibc65SAx/CsbJL
	 BSAswhMLA6fWoBSCPoFn0YOeTAMNt+hdaulcapfCex757+HHd5N4BmMNEu2CIB61w2UVP
	 6P/2WzJOrEkHPoBviLxWXfWhJV72+kCIa4Xih7FjDmHyN5Gp0lrWeq3MxM7u5lTnuKrxd
	 HeSI45bPRnwWE1ajoglm1XMAztZg0BEWUzyAJ4AGEabMxrNMvsYCgGzFtFYbC51h6/w7m
	 CrLlgmdsOMCT6qnj2x5grfs9bpI5p+0dzlW243X9J7SFWbYRH/9azobVLt1pnTk9wpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537593;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=H2QD4qibfg2CHvB/BGFuWem0oEtDQ7D7ZleyQwfK8yQ=;
	b=NU+cRB5zO3DPWSk6kWMhZXqaSZlGwC8GQU7rV9JpIfLcEYNoWOOAsGZ34y1uHFpF6ygY
	 QunGm+O62pdB2GCIe8fSTVRxmgAT6ASxiveLY6SPjB2eJkQVw0ItDrGz4wpUxPOS7YWW4
	 8DEfluK/8/Ck4oMKy6b2mtNAeyAqb8UpVSvbviteP5vJr3sqCt60WOx455idfIn+WTWs8
	 ol7a8tnOHgfvXW9Id7X+kmVzcxDPJIWxmhQFMV3322f1E5uj6Nhi0xBV4LY1MI2E6WihP
	 rneKg2jMMmQ09WTvBQ+ocPkrV6CuzovPrrNENzsrnC4mEd0QFhPO7n2iHy5RmB29YwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgZx4njv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4816606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgZx4njv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962CE1F000D9;
	Tue, 29 Dec 2026 09:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798537593;
	bh=H2QD4qibfg2CHvB/BGFuWem0oEtDQ7D7ZleyQwfK8yQ=;
	h=Date:From:To:Cc:Subject;
	b=FgZx4njv+36yWwmbGFT1xAhm8v/vxrviIu9cqqGl0pgedLC8te+81quYj4LDoFOdF
	 8nrqSwo1epomQyMohHiY0aJ/lbwOSuMTzZkgJyFBWGjMNTXxPiPp6JO+sTPUGV9Um2
	 4s9cfXWO84O2qyvwEmTGQ6R6SS8hOVV8LxIhNtOpKnLhnzd6XCztv2ej/QapLiySaa
	 mehMRO+pF5K6k+BoITKZf673jRQOjhzHAELoLvjZm2k7H/z/jDU4OkzpJ5vipk1iSd
	 2daZiUJZtNms17/+slv8AzQt00ZTQ8/4E0G1nYGZ4ZIUM5Kr9mOqV2eSpWsLHR8P5F
	 DUnH0j+HXTBSg==
Date: Tue, 29 Dec 2026 15:16:29 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>
Subject: [GIT PULL]: Soundwire subsystem updates for v7.5
Message-ID: <azOBdQROmpvtWhfO@parshuram>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="9oV2rr4bbi4Syj2s"
Content-Disposition: inline


--9oV2rr4bbi4Syj2s
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Linus,

Happy holidays, hope you are having a good time.

Please consider this request for soundwire subsystem. It includes bunch
of core, driver and quriks for few laptops.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/soundwire.git tags/so=
undwire-7.5-rc1

for you to fetch changes up to ecf6182f815ea328d89d31a0c918b0f0165bf6f5:

  soundwire: dmi-quirks: Add remap quirk for HP OMEN 16 board 8A4D (2026-12=
-15 14:19:01 +0530)

----------------------------------------------------------------
soundwire updates for 7.5

 - bandwidth updates for multi-link aggregation scenarios
 - DMI quirks again for MSI Modern 16S AI+, HP OMEN 16 board 8A4D, Surface
   Laptop 7
 - Bunch of sashiko fixes for the subsystem
 - Qualcomm multi-master updates

----------------------------------------------------------------
Bard Liao (6):
      soundwire: dmi-quirks: Add MSI Modern 16S AI+ quirk
      soundwire: move lane bandwidth into bus params
      soundwire: Pass prepare context to parameter computation
      soundwire: Select the correct runtime for lane allocation
      soundwire: Include the current stream when preparing again
      soundwire: dmi-quirks: Add remap quirk for HP OMEN 16 board 8A4D

Charles Keepax (2):
      soundwire: Improve channel min/max comments
      soundwire: Assume default maximum valid channel if not specified

Christopher Obbard (1):
      soundwire: qcom: Fix off-by-one error in port exhaustion check

David Lin (1):
      soundwire: stream: Fix bandwidth leak in multi-link aggregation failu=
re

Ivan Verbovoy (1):
      soundwire: qcom: enable CPU interrupts only for MMIO controllers

Lee Jones (10):
      soundwire: bus: Hold bus_lock when looking up slave devices
      soundwire: sysfs: Use sysfs_emit_at() in array show callbacks
      soundwire: stream: Prevent m_rt_count underflow in sdw_stream_remove_=
master()
      soundwire: stream: Clean up allocated runtime resources on config fai=
lure
      soundwire: intel_ace2x: Protect bus.bpt_stream with bus_lock
      soundwire: qcom: Prevent pconfig buffer overflow in qcom_swrm_stream_=
alloc_ports()
      soundwire: qcom: Disable runtime PM and avoid clock underflow in qcom=
_swrm_remove()
      soundwire: qcom: Check clk_prepare_enable() return value
      soundwire: qcom: Serialise ctrl->intr_mask updates
      soundwire: qcom: Prevent stale broadcast IRQ from completing subseque=
nt command

Manuel Ebner (1):
      docs: soundwire: stream: harmonize diagrams

Otto Corley (1):
      soundwire: dmi-quirks: add ADR remap for Surface Laptop 7 (Intel, SKU=
 2108)

Ravi Hothi (1):
      soundwire: qcom: skip offset2 write when unset

Srinivas Kandagatla (7):
      soundwire: stream: skip bps mismatch check for PDM streams
      dt-bindings: soundwire: qcom: describe multi-master
      soundwire: qcom: add multi-master support
      soundwire: qcom: program MM_SYNC for multi-master
      soundwire: qcom: always set master port_params.num
      soundwire: qcom: fan out broadcasts on multi-master primary
      soundwire: qcom: program SSP period on multi-master primary

Yuanfu Xie (1):
      soundwire: master: set md->bus before device_register()

 .../bindings/soundwire/qcom,soundwire.yaml         | 108 ++++-
 Documentation/driver-api/soundwire/stream.rst      |   8 +-
 drivers/soundwire/amd_manager.c                    |   3 +-
 drivers/soundwire/bus.c                            |   6 +-
 drivers/soundwire/bus.h                            |   3 +
 drivers/soundwire/dmi-quirks.c                     |  41 ++
 drivers/soundwire/generic_bandwidth_allocation.c   |  81 +++-
 drivers/soundwire/intel_ace2x.c                    |  20 +-
 drivers/soundwire/master.c                         |   5 +-
 drivers/soundwire/mipi_disco.c                     |  14 +-
 drivers/soundwire/qcom.c                           | 508 +++++++++++++++++=
++--
 drivers/soundwire/stream.c                         | 148 ++++--
 drivers/soundwire/sysfs_slave.c                    |   6 +-
 drivers/soundwire/sysfs_slave_dpn.c                |   8 +-
 include/linux/soundwire/sdw.h                      |  17 +-
 15 files changed, 829 insertions(+), 147 deletions(-)

--=20
~Vinod

--9oV2rr4bbi4Syj2s
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE+vs47OPLdNbVcHzyfBQHDyUjg0cFAmszgXUACgkQfBQHDyUj
g0cnPxAAzldorI2pSIiiJLYjB022VbPPPOr3Lu3up/tWYG5h4bo5w/FuFwny+CBt
upNJoAvmyjt2V6fH8542yvgX8pI4cinkUoNFTzNpZ4gWdV+1fpBGTadTXKqVQbD3
hhpUvKLS7481qoZ81yOnP1hDyviBZ1Hdozb63XLFjjVY3uAp/MTlwVYT8m0YA78L
C8kd4JObOr+I/GSIB+4mWSks8+1wmS6S+y+hL95iFUER8rwNH0JDUIRdS9tWcTkP
ISx7b175cKux+vcNm7xjI3WW40nnIx+auRjNNIvH3PqvKQ6dAzMSX0hkB9P+KzF4
gA6RFD9JvnviehA/QtzMMh6cdxCV1jhLT2vWDRaSM5BPVPcAyH2FctH/XzjDEKgU
tEfOZaCIlQJFozjrhMDt2Gle/b98CbxJa8hsJmxuMl8dpSHvgvLyI//AoTl1JBDw
smLj3Flu1sWjrs2cx0Gv8mdXKMIvcWsVa4R6ujjfZxkXit6jUZhtZouf9yAe/b9P
Rlptl66yK7VdpnKZuOaDMMVFt6FKoEE2CBhhOxHz3qdzyYEQW2qZW5AGrJg193tC
jUcV1Iz48WntCMsEeMfl0KluqzLKQatP06x1yIH4dvYZ0r9nbmA/a30xziXpSNLh
CRYVYfYBKNng2rzCi9u6XG52ZtEajEJoOsBnxbEbRlnRFTzAF5I=
=mO/R
-----END PGP SIGNATURE-----

--9oV2rr4bbi4Syj2s--
