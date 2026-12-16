Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408095;
	b=YHa/zdrPH6RvcZGzmwSg3cDrDsPrhQwbNDkDlDhi9vbn1xBiCeq7zhoz7QuefHGU8P1s
	 b/XtnTYvzItSxMsAEz/wfcznisO8nR2+Zk2ilKETh+pFuECe14uj2ptxiYC54QYaOtruU
	 deWDbE41YB2KBIkqUS0Za0hzOUA+5IAk2nxxXhrLeVUGlEYLSQ5mQSu043m659R4DMhyl
	 50G9DapYcvIHIDDWDmEpqhAu817MUlQxx8f4Z7Y6wXnoQ2ULHCvobdMw14E1mJE10hrED
	 rdDKqFoWoUc/A9WWvJdno447e2XCPhgLw9TAJgXtk2tpblEmJXjMFmKjW6vEfiyuITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408095;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=IA9VQwoHe1HbDQlVkxq+pxdaV2GsneJvm1DIfGu5RN4=;
	b=KcgQHYJABToK+mr4QUbxuBY9nRU8k/T/xrUlPlj+80eq4abjbOG8H8ScY+pOvjAPUWIj
	 4AzLi7RPpfqwvl0oNXiPAsl0Y1HZZkuc8Dp0Vs6Pq8KKAxDzt8SQGTr46GNGeaPMZ6KXG
	 wrU62oE+OpM5XYMDKPYnG9QDj81y0fLuJ96TjeN6CUKYhvlWks/4uCrpSr6fIb4ITKQ3Z
	 F+AR7y5mjOmCVB3QQCdzyXc6phcb2bX92Yte/OXuNQSea+HfxBrPXklSe7XuNwLjHNqdU
	 fr+w2f3kFF43HLuix1fcHrDIbxJsn4QRkAlK8VMJhivE4P6QIyZWpHNoukYxmIhKECQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQMW+teM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73230606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQMW+teM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B8C51F01562;
	Wed, 16 Dec 2026 08:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408095;
	bh=IA9VQwoHe1HbDQlVkxq+pxdaV2GsneJvm1DIfGu5RN4=;
	h=Date:From:Subject:To:Cc;
	b=PQMW+teMdaw0yXTxgGcueHnnax5/RRiA03NOm8r3clCMcS9kqgrILQSqx3xZKyCJl
	 Alu759MtaJsAXnAPVuubzRnFypigGSK8c44hFzLEXT1qACQqJrUSu+x8iroUpq77Oz
	 EvqX3Zp/AK69iC4aGpGm265yZASbuQw3Pj3b3KlrcBMOFgM6nmEO4v4C+8SidIkDXY
	 qN79ZtGpUtlfXnxFH0/2giubYlMn3kBIj48FtSltBBvkBrcZ+6VMYE1OPCCCOX6E2W
	 jV20rJo0dyKpqwGaNq2P6p56SnjMaoTtUriCETg4rPA+JgRQttBhiucKIk9crr8+EX
	 AMzFE3nMju5NA==
Message-ID: <28049cc6-19d1-46f6-9c4b-2de77c4bbd5a@kernel.org>
Date: Wed, 16 Dec 2026 09:01:32 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Subject: [GIT PULL] SOC FSL for 7.5
To: soc@kernel.org, Arnd Bergmann <arnd@arndb.de>
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Ioana Ciornei <ioana.ciornei@nxp.com>
Content-Language: fr-FR
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Arnd,

Please pull the following Freescale Soc Drivers changes for 7.5

Only fixes this time, they spent approx one week in linux-next.

Thanks
Christophe

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   https://git.kernel.org/pub/scm/linux/kernel/git/chleroy/linux 
tags/soc_fsl-7.5-1

for you to fetch changes up to dad67106b0653d804241bf0f90a1a23c7cdf18ed:

   soc: fsl: qbman: flush qm_set_memory() on Arm64 as well (2026-12-09 
07:50:06 +0100)

----------------------------------------------------------------
FSL SOC Changes for 7.5

Freescale QUICC Engine:
- Disable manual unbind of the interrupt controller

Freescale Queue and Buffer Managers:
- Disable manual unbind of QMan/BMan portals
- Other misc fixes

----------------------------------------------------------------
Guangshuo Li (3):
       soc: fsl: qe: Disable manual unbind of the interrupt controller
       soc: fsl: qbman: Disable manual unbind of BMan portals
       soc: fsl: qbman: Disable manual unbind of QMan portals

Haoxiang Li (1):
       soc: fsl: qbman: Free the FQ table when workqueue allocation fails

Vladimir Oltean (2):
       soc: fsl: qbman: fix race between finding and filling an RCR entry
       soc: fsl: qbman: flush qm_set_memory() on Arm64 as well

Zhu Jun (1):
       soc: fsl: qbman: Release the private memory node reference

  drivers/soc/fsl/qbman/bman.c        |  6 ++----
  drivers/soc/fsl/qbman/bman_portal.c |  1 +
  drivers/soc/fsl/qbman/dpaa_sys.c    |  2 +-
  drivers/soc/fsl/qbman/qman.c        |  7 +++++++
  drivers/soc/fsl/qbman/qman_ccsr.c   | 22 +++++++++++++++-------
  drivers/soc/fsl/qbman/qman_portal.c |  1 +
  drivers/soc/fsl/qbman/qman_priv.h   |  1 +
  drivers/soc/fsl/qe/qe_ic.c          |  1 +
  8 files changed, 29 insertions(+), 12 deletions(-)
