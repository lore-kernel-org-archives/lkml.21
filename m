Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427767;
	b=juecTcPPUlR92fcfyS6Ogniy20t030qYpQWK2L/9hkNBzFVnUdW9vxdrZ58qldAwQR3s
	 KcvauGOuexGIHv7zWcSZjwgrrmd+K+Jra/xs55j7ZJPeUAtctHhOYa2dYvPN1oZd8Bt+7
	 QqIq7FRu5u/IjspuUYfb3oer8SD6fv6j5Bhl+dNfOtK7RsIcMc7JHviu+H1/vN8MSBCTR
	 N88rzwyjulrJWhaTBw4UZnHDIXA7oftC1anVeJriTYSFW4Gbg+pthZ8wGVpRLX37gcH+M
	 DZPJ76kVHJ0S1aG23TSwZtTLo0h1zR7JeNGlIGqnwIx9qkLRtUBavl7qPlQzT9a7vvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427767;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=lSWvCmvnHl6eErT+EaR/r+LbilRKpANjuHT9Fa2juxM=;
	b=z5NmPUcY4CDsx5gsWUuXBLqvzmmCYrJxhkM4NpcNgeBvNF1fx9p8jX9hf1tXedf39kPk
	 qRV/r9Of0/fzWn765MD3bam2sOw4hrUAjO8KllWOiy6at6ZXDIVR3bYDUuDoW8Ud29qW8
	 +wfaYjz4mEpNv9+acP2HDil0Q5OJd3MUSLsVTHP6/Gw8ZOZAI0iIRvnaR2nBirYli9vc6
	 FvG2nlIHKLB2znFwI9R4dkqbJq8gqfpNvHHpgSzM6AG1naiz4Jh0l9H0H6jNp7AY3dCrs
	 jY1whrPLCHQFwlzGFw/ZlyZMa8d6s6xlXXHHV4R9Lqp5aotPlYumaageMVNiJXCJhQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=FtUbqqgU;
	arc=none smtp.remote-ip=95.163.59.116
Received: from send277.i.mail.ru (send277.i.mail.ru [95.163.59.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A81606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=FtUbqqgU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=lSWvCmvnHl6eErT+EaR/r+LbilRKpANjuHT9Fa2juxM=; t=1797427765; x=1797517765; 
	b=FtUbqqgUUeCHUsuUvhRqa7u484yjzsP001Uu2EgJhQ/gCDS7v7UPdP37+ABxjaWeTEd+4jVHwRx
	h1lc+7QRKj6uDDIs5XyHHsRk6hnLGBwaEQzVwc19F2Lvq3gt+oj6+jEejd1sJDHfrxoTT0YvilA7E
	ii6TzVdG5LMJRuVFNOeRT8TMUMkd72A6tGt2Jm4aohMaQCjDtasXBRk03c5meqGuNAzOUYu5E+CCf
	7QL+B9M7eYNl+tZr81OGMTuhzf1hwggtd7qMpZP1Ct1saIXMeQFaQrbHqosgwBtWQhb5JnXUq9Ewy
	5Jup6YBfMoFr2C0yEAhI6U4PwCFk0Bv3EKvA==;
Received: by exim-smtp-bb7b48ccf-bhj42 with esmtpa (envelope-from <s.mavlenkov@mail.ru>)
	id 1xdp4H-000000007ax-28gM; Wed, 16 Dec 2026 16:29:17 +0300
From: bitey <s.mavlenkov@mail.ru>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Patrik Jakobsson <pjakobsson@suse.de>,
	bitey <s.mavlenkov@mail.ru>
Subject: [PATCH v7 0/2] drm/i915/display: Add quirk for unreliable link status on CH7511
Date: Wed, 16 Dec 2026 16:28:55 +0300
Message-ID: <20261216132857.10189-1-s.mavlenkov@mail.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215210122.12329-1-s.mavlenkov@mail.ru>
References: <20261215210122.12329-1-s.mavlenkov@mail.ru>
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
Authentication-Results: exim-smtp-bb7b48ccf-bhj42; auth=pass smtp.auth=s.mavlenkov@mail.ru smtp.mailfrom=s.mavlenkov@mail.ru
X-Mailru-Src: smtp
X-7564579A: B8F34718100C35BD
X-77F55803: 4F1203BC0FB41BD9235A4BBBA87F040999658E78619E54989F3ECAA67C3896BC182A05F538085040D2498E7BDF327C223DE06ABAFEAF670546624DCA1CE2F435053AF25F80988F9211835EED5C149C5A
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7544B1CCE26E01C74EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB55337566E348064C9C6942FC40D38930BAB94B9EEF57F7AAB7118D63C8B72CD564827D328EEF46B7454FC60B9742502CCDD46D0D78444BBB7636F62AF6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C0565C7A4E90E531F78941B15DA834481F9449624AB7ADAF372E808ACE2090B5E14AD6D5ED66289B5259CC434672EE63711DD303D21008E298D5E8D9A59859A8B6B372FE9A2E580EFC725E5C173C3A84C360781E301B93023135872C767BF85DA2F004C90652538430E4A6367B16DE6309
X-C1DE0DAB: 0D63561A33F958A580060330D4B102195002B1117B3ED6965AD8C507DC06FBC81BDDAE3D1EA49BEAC21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD67B9C6E70FBE8DD8B2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF5077CE9183022092A84EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF50F2237FE565727C05
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE1918E10F71CB4DF9F9677DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D6590EBCF9ABD8EF9A29488E1406872D8CD006448F0C54604C4F4A9D47E1013FB7A0E29BD13AD3A4A4F8B8341EE9D5BE9A0A303A3593A770887D5A008DE6DC61116F4B950EEBFA7034EB52EE4E5D9E54FDA4F44A2BDFCEC9DBD838705C4085B645248947CB5EE6AA4F0FCFECA0A3B40025F483DB18EBE73F7D69
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWIuxt1fBp6zPnNR0l9D9uPM=
X-Mailru-Sender: 689FA8AB762F73937C9FA53A4753B313775249AEA4251026713FC042F0304CAFBCD478380682FC9EF3CDC8BC78C4DE7BDA68109F586B92E9CCFD498835386E8A2DDEA15287B001569AA14EBBF425EE34BC7555A253F5B2000D4ABDE8C577C2ED
X-Mras: Ok

Address the Sashiko review of patch 1/2: publish the DPCD quirks mask
with a single store instead of zeroing it first, and add the Fixes tag.
Patch 2/2 still relies on 1/2: the CH7511 quirk matches hotpluggable
sinks, and without the reset it would stick to whatever is plugged into
the connector afterwards.

Changes since v6:
- 1/2: Collect the quirks in a local mask and publish it with
  WRITE_ONCE(), and read it with READ_ONCE(). Zeroing the mask before
  matching the quirk table opened a window in which the lockless reader
  on the AUX transfer path could miss an active quirk (Sashiko)
- 1/2: Add Fixes tag (Sashiko)
- 2/2: Adapt the hook to the new signature, no functional change

Changes since v5:
- Split the intel_dp->quirks.mask reset to a separate patch and removed
  the comment above it (Jani)
- Rebased on top of v7.4-rc7

History:

v5:
- Rename the quirk to QUIRK_DP_LINK_STATUS_UNRELIABLE and drop the
  commit subject mention of the interlane align bit, since the quirk
  now covers the whole link status (Sashiko)
- Skip the link status check entirely for quirked sinks instead of
  synthesizing link status bits (Sashiko)
- Clear intel_dp->quirks.mask before scanning the quirk table to
  prevent stale quirks from a previously connected sink and repeated
  quirk messages on connector re-detection (Sashiko)
- Use drm_info_once() for the quirk message (Sashiko)

v4:
- Also force the per-lane status bits (CR_DONE / CHANNEL_EQ_DONE /
  SYMBOL_LOCKED). On Ivy Bridge the CH7511 zeroes the entire lane
  status registers after training (ln0_1 = ln2_3 = 0x00), so forcing
  only the INTERLANE_ALIGN_DONE bit is not enough to stop the retrain
  loop.
- Rebased on top of v7.3

v3:
- Match on all devices with a CH7511, instead of only VLV
- Rebased on top of drm-tip
- Additional "Closes" tag


bitey (2):
  drm/i915/display: Reset DPCD quirks on re-detection
  drm/i915/display: Add quirk for unreliable link status on CH7511

 .../drm/i915/display/intel_dp_link_training.c | 12 +++++
 drivers/gpu/drm/i915/display/intel_quirks.c   | 46 ++++++++++++++-----
 drivers/gpu/drm/i915/display/intel_quirks.h   |  1 +
 3 files changed, 48 insertions(+), 11 deletions(-)

-- 
2.56.1

