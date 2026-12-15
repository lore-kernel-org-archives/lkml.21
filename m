Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368508;
	b=sU3z5aGWKBAXAJ7PbgAZz3E2cW0d6wVdHUlwo7Lf1OOCebMb/DQoFYtwUWlwiSixLEFt
	 0A7msAU8SbG120ACxDrGHd1Rh3maguMe9sgCs5DNVcc3EVVoYi552H9FJGojkfYDJtWEU
	 tAlSpKl5M49Bn3lHh4zR0qsKk4dXcd52jDQBiWF7DzlADebQt/4fwc50Jv+XWZKu+MVXS
	 cGOKYxKZywzbcdyAted+VB8tyWAxfrmFI4GXRB4GAWmPhKu0IRmMmQN3zKJwRE4xmk5jH
	 KodS5D9PNZYjzvtPR4y2dLyfKy9b+sHMAZw85GnQKID/oDdKKmEd60dTcX2/LcvCdkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368508;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-87b9d050:X-C1DE0DAB:X-C8649E89:X-D57D3AED:
	 X-Mailru-Sender:X-Mras;
	bh=Gn7stGyX6SOAnw/C6NyXHcIidUv8ZNAqefCH/otQ1NE=;
	b=P3B/xEVKYAMsl25vWPP2ojMdefHVvNaTk7SjioIzl+RjR204hraHn3W8AS17J0WsaxXM
	 B3O/mPrE5xDhYJ6zwxLGoa9wkwRD+2LUgCdNveC2W6q7Qb6NoXgfaNdC2QQ42eb9gW6yk
	 eV4URbrLQf1I3OJcuxw2SL75XdOtCRNzEtS5OpIkzHMoPDqPy9dLUC+7KRo5h12P4lTqC
	 Q/K+6OIV84j5LCcOcQXETrK6wCha+KWaf2ClcdaHPFRiek9S+SogJURhNbNaTU549nH/O
	 uNY4ATROV99/LRNADOtAuQDQQjB/kuYGDabcIu2dGNm1g/F+I4jsJgpMRbkmBNqMWxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b="sInqZ/X4";
	arc=none smtp.remote-ip=95.163.59.115
Received: from send276.i.mail.ru (send276.i.mail.ru [95.163.59.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EDF606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09EDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=sInqZ/X4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=Gn7stGyX6SOAnw/C6NyXHcIidUv8ZNAqefCH/otQ1NE=; t=1797368506; x=1797458506; 
	b=sInqZ/X4whmity3CzzU+AnuFZQMPVBS82yHI761lM9xCqwBYwnY4IbMIYOGGElL6C8FX9T/uLr2
	DHHFbaG1l0SbX4z7UiENAjkElqB5qaCgYZsV51Yl1r/vggOk1DsHE5oM5FmbUde9e/ry+ZOCt4pD9
	umUrgrwmDS+i6LzHPUZfpyOyQqhkIYyVxVlA20XaG0RmjX78QhpDToWCzh1SAgkQgtqeyTSFyJCSw
	cp8GJbAKsThmaL0t3A7AzmUaB3wk3jLOF0NC0HuKv/XAohFmBBPcZPDzylWRw59B9u/ZLFQLBtV7I
	hHDbU6hRxcuxboh/Zuhso60hKjt4cdz6l72A==;
Received: by exim-smtp-canary-30-77778bf56f-4wqk2 with esmtpa (envelope-from <s.mavlenkov@mail.ru>)
	id 1xdZeU-00000000Tbg-0Iki; Wed, 16 Dec 2026 00:01:38 +0300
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
Subject: [PATCH v6 0/2] drm/i915/display: Add quirk for unreliable link status on CH7511
Date: Wed, 16 Dec 2026 00:01:20 +0300
Message-ID: <20261215210122.12329-1-s.mavlenkov@mail.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261031182948.5605-1-s.mavlenkov@mail.ru>
References: <20261031182948.5605-1-s.mavlenkov@mail.ru>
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
Authentication-Results: exim-smtp-canary-30-77778bf56f-4wqk2; auth=pass smtp.auth=s.mavlenkov@mail.ru smtp.mailfrom=s.mavlenkov@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9235A4BBBA87F04091104E9A344CCC001565A56CCCD4EB8EA182A05F538085040891564A355D305D53DE06ABAFEAF6705E2542B75C6FA1F9691E553287458EDC63E3E97FC8DFF7329
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7A3DED2DACB82E709C2099A533E45F2D0395957E7521B51C2CFCAF695D4D8E9FCEA1F7E6F0F101C6759CC434672EE6371C2A783ECEC0211ADC4224003CC836476D5A39DEEDB180909611E41BBFE2FEB2BBBEF8871CF9111E02301AE6EDCDD7D272B291E2770B74F9106CDDB61BE4CA1ED0C819B32DFABC24A725E5C173C3A84C3A367EA73E0D98AAD117882F446042972877693876707352026055571C92BF10FF6B57BC7E6449061A352F6E88A58FB86F5D81C698A659EA7E827F84554CEF5019E625A9149C048EE9ECD01F8117BC8BEE2021AF6380DFAD18AA50765F790063735872C767BF85DA227C277FBC8AE2E8B5D9D64F11F3A190A75ECD9A6C639B01B4E70A05D1297E1BBCB5012B2E24CD356
X-87b9d050: 1
X-C1DE0DAB: 0D63561A33F958A5352AF1DCA067EE205002B1117B3ED69697421844395D3FC8B2920F75BA9A967FC21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD67B9C6E70FBE8DD8B2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF50DEB0B62E64BF45EE4EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF50F2237FE565727C05
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE1918E10F71CB4DF9F9677DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D659916E04C5A9B04C02B785435D8869C2951EFBCD4384684DE5BBDB917D427658B175095D639FC182D0B8341EE9D5BE9A0A82223D4F921CD515E1095A6E63650F9DA640AE0B50DD375652EE4E5D9E54FDA4F44A2BDFCEC9DBD838705C4085B645248947CB5EE6AA4F0FCFECA0A3B40025F483DB18EBE73F7D69
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4ZrlAo0bq3TDyw5v+G6YiroYwWvWt06DodQE=
X-Mailru-Sender: 689FA8AB762F73937C9FA53A4753B3136948A5CF262DCDC181CAAEE7AB0CE16057AEF8635E0B48F4F3CDC8BC78C4DE7BDA68109F586B92E9CCFD498835386E8A2DDEA15287B001569AA14EBBF425EE34BC7555A253F5B2000D4ABDE8C577C2ED
X-Mras: Ok

Split the DPCD quirks mask reset that was part of v5 to a standalone
patch, as requested. Patch 2/2 relies on 1/2: the CH7511 quirk
matches hotpluggable sinks, and without the reset it would stick to
whatever is plugged into the connector afterwards.

Changes since v5:
- Split the intel_dp->quirks.mask reset to a separate patch and
  removed the comment above it (Jani)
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

 .../drm/i915/display/intel_dp_link_training.c | 12 ++++++++++++
 drivers/gpu/drm/i915/display/intel_quirks.c   | 19 +++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_quirks.h   |  1 +
 3 files changed, 32 insertions(+)

-- 
2.56.1

