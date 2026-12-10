Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866948;
	b=W5mvzQ2TI968kieaM5pOg77bmmsiilB3KuBH6tKCpVz7yH7i7mNtChOPaTYPbNFKwua5
	 okPWIBjxm5Ar0rNlPg1rbX9KpMeuT0a/Ha/vhIIVle+iiWUcyM4ouTaQzhzdeDaOVvsCZ
	 lhHTlkhiTO4xBfiXm1OqdqyJKA9fdhSH47fZt/iU1HU+jiPCw16ouRG8KHs1uem7yevfa
	 HOKc/0Rw660WRguy353kcFl3jr9sFaFI/ZF+g4sFBgWlRa8lKxhb0sDagGkrHfRX535zF
	 6jgnh99wzGOg1xCAyIZAwHcFAqMNleMNxiwhqAEtnnNxow+t18dNbtc7+i/b++K4rRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866948;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T6oIcFCG8275eWGVtAGsXDvT1N7jaLEBjgeBBHKLntw=;
	b=ymhrhA+WLIj/66ThEPW1fHDQo9AsZafpouxzGnuXEH1gX2Za2q1wbgBHFRyTmqIpFqst
	 rJToN+PRxLBBzXw2nGuB8bvUKI8NHQLnyKiRxJZnz/f7Hr+aPPp71ZmbceJ8Ky7g6QTLE
	 5KDDuY2oX3osKvZKhW1h3Yi8DFoQM+8WO+Ox1YTYLL1aa2XF9x9NSevbU5Bd9Of9cEk9X
	 wMwKSFgalzhJO8Ys9R8PQDa1LpJs0F56jBSOjscYLiFeVpNmpRs+50d86M9/VCPfaF8xi
	 hXCyTleno+K5f5m7MHpOkw6NIlsqeaZpXqgYJu1C1A8MA/CPGQ8vYx+Y9ek0PsRVnPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="g/wP8QXr";
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E90C7606A31A;
	Thu, 10 Dec 2026 01:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E90C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=g/wP8QXr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=g/wP8QXrQ3GXTNKlaGQLpcyAUBzkicJ8TSTMkKiP1KFOSEPZL9rRWR8E1sO2VaENo8+XActSOJZfo
	 Mr8jWGfVnWW4NQMLEk/qJhRUUj98DXqq8l4y7iP9X3HaYXFeQYtdqPOeKxkp8Cf8ulyirUckXi6MpQ
	 CJ8fN7EqD4RNFPNQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b1a037f86b-75ad2;
	Thu, 10 Dec 2026 09:42:23 +0800 (CST)
X-RM-TRANSID:2ee46b1a037f86b-75ad2
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b1a037d10a-6e5cf;
	Thu, 10 Dec 2026 09:42:23 +0800 (CST)
X-RM-TRANSID:2ee86b1a037d10a-6e5cf
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 0/4] cxgb4/cxgb4vf: fix the W=1 name and fw_version warnings
Date: Thu, 10 Dec 2026 09:42:16 +0800
Message-ID: <20261210014221.546-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

Building cxgb4 and cxgb4vf with W=1 and the allmodconfig COMPILE_TEST
configuration fails today, because -Wformat-truncation is enabled there
and CONFIG_WERROR turns the warnings into errors:

  cxgb4_main.c:1074:48: error: '%d' directive output may be truncated
  cxgb4_main.c:1356:47: error: '%d' directive output may be truncated
  cxgb4_uld.c:141:38: error: '%s' directive output may be truncated
  cxgb4_ethtool.c:209:52: error: '%u' directive output may be truncated
  cxgb4vf_main.c:371:38: error: '%d' directive output may be truncated
  cxgb4vf_main.c:1560:44: error: '%u' directive output may be truncated

These are not only build problems: the MSI-X interrupt names are cut in
/proc/interrupts for a full length port name plus a multi-digit queue
index, and the ethtool firmware version is cut as well.

Patches 1 and 3 size the MSI-X name buffers for the worst case their
formats can produce, so the names are complete.  Patches 2 and 4 use
scnprintf() for the ethtool firmware version: the ethtool_drvinfo layout
is UAPI and cannot grow, so the string can still be truncated there, but
the call site now says so and the GCC builtin check no longer fails the
build.

Tested by building all four objects with W=1 in a COMPILE_TEST
configuration: all of them fail on mainline and pass with this series.
No cxgb4 hardware was available to exercise the drivers.

v3:
- fix the "%s-Rx%d" size (30 bytes: the queue index is an int).
- add 3/4 and 4/4 for cxgb4vf, which has the same two warnings.
- describe scnprintf() as silencing the GCC builtin check; a long
  version string is still truncated, as before.
- realign the FW_HDR_FW_VER_*_G() continuation lines.

v2:
- size the MSI-X buffer as 2 * IFNAMSIZ + 11 instead of IFNAMSIZ + 27.
- use Link: instead of Closes:, as the lkp report is about an unrelated
  thermal link error and only captured these warnings incidentally.
- add the cxgb4_ethtool.c fw_version fix.

v1:
- initial version, cxgb4 only.

Reported-by: kernel test robot <lkp@intel.com>
Link: https://lore.kernel.org/oe-kbuild-all/202604141419.a4vuNBN7-lkp@intel.com/
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>

Aibing Chen (4):
  cxgb4: size the MSI-X interrupt name buffer
  cxgb4: use scnprintf() for fw_version
  cxgb4vf: size the MSI-X interrupt name buffer
  cxgb4vf: use scnprintf() for fw_version

 drivers/net/ethernet/chelsio/cxgb4/cxgb4.h    |  2 +-
 .../ethernet/chelsio/cxgb4/cxgb4_ethtool.c    | 28 +++++++++----------
 .../net/ethernet/chelsio/cxgb4vf/adapter.h    |  2 +-
 .../ethernet/chelsio/cxgb4vf/cxgb4vf_main.c   | 20 ++++++-------
 4 files changed, 26 insertions(+), 26 deletions(-)



