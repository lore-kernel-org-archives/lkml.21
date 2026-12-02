Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197030;
	b=MBmkjGP2Y/P94o6qeamFHyqTPbxJeNEP/tiLtC5faZneHRvusMCpbE8oPLdNni/qOJwI
	 dmjj0ANGlMerHrALFNNlt1GPEskExZLsfOzOmIjBDaY6MRs1a+I5nvTNrf1S+q6EeireF
	 zZ0KrUdK1KDpkGVrY6UUSTbTNvQCRzA2smEI+Rrn2FFWopObBMfct7FJzSXedxeB9qpj8
	 ip9NTtjj0h2kKLyKAR7SqWY+g4ISEgoJheberyZMrOS6pk9so83PvWjYtOEmLfgp8tEAc
	 03X8UbFgJZTcQTKYen7nt9bKonwgAfGqg8XJZrM2QXh6ahscUFx16mOAABkqcgxtFtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197030;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=D0K7Sbi0DSkBk5aaEMaQi9w3bQzMF2ReipPLCCtdzm8=;
	b=H++7OFCvhfUMggbz30hpw5nLRBQJPjJmooT1yJxfFa5P7XUKzaxRFnosQLDvVRNn7OQD
	 0Ta0VLBuOR+VMAp8p4MOFs13RsBvnlnljxtY4MhWFebayjgu39dAzckRjdBeLNu1KiKOL
	 Vb9qQZ2PZzDllCgVmt0v5MgT64M+1e5U8pDe9W7BYlnNoEByp94VbLzxTwU/GT9SZ4Z9K
	 i7a7QX0c5Kbm+ErQBDsCoKp91pC6n8ajlWuAicOrnMk3Ek2bPnRxv2zOdgR9cgg4ZNSe4
	 4thL5rYeWnWPpzZSIkWL9RWkfgaYT1b0FJH2GpXD36/3SmnAfp9DVw3gJ4z9Q+X9lYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QczmKaFU;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A73606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QczmKaFU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796197030; x=1827733030;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=D0K7Sbi0DSkBk5aaEMaQi9w3bQzMF2ReipPLCCtdzm8=;
  b=QczmKaFUNrSYdJ+aVvlFuNTJITC8lNL0vpAXwbkZod0HfFazoc5jWT6J
   eI9Je6geGHlU4cTchdiGlPHSwpul8QFAo/7YGu6oIyNa6ccjPnCSr+s2w
   hRGTiRxuD5ITtkCkRP7lGnVLDL0CSK47noTDRV57a7WmbiJ5R/L3pOAM4
   TsLCBJeSGkAyFrmCLa3iRBkXmUH5s6KbHgQWW0zWuYUdCkey5LnTKLrks
   /vUqr3Cqy6UE1DX8ZwKY3rtBHIcAKyQxXYahzQY+L235UWshR+nXNIEDr
   stUkZ4sNa3Czx1Y/LBxxXAOD5IfGrslaP0EtDaE+wiM/eIlDfRqMG3Om5
   w==;
X-CSE-ConnectionGUID: 98zvFrf/R/WZzywg88gT6Q==
X-CSE-MsgGUID: xatFKe97SVCi0SIaiBMOBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4960218"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4960218"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:37:10 -0800
X-CSE-ConnectionGUID: TCKCbwvYQzGK7sIqsduE7w==
X-CSE-MsgGUID: TgfFPAYDRfS0quXvd4ZDcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13776626"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:37:08 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Wed, 02 Dec 2026 09:36:47 +0200
Subject: [PATCH char-misc-next] mei: bus: speed up firmware version
 retrieval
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
Message-Id: <20261202-optimize_version-v1-1-05881df84011@intel.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2M0QpAQBAAf0X7bOvuRPErks5Z7IOjPeki/+54n
 JqZGwIJU4Amu0Ho5MCbT6DzDNxi/UzIY2IwylRaFwq3/eCVL+pPkk9GWzlbm1KVepggZbvQxPF
 ftt9DcOXg0FM8oHueF6+6RqZyAAAA
X-Change-ID: 20261130-optimize_version-a6ca925051bf
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Menachem Adin <menachem.adin@intel.com>, linux-kernel@vger.kernel.org, 
 Alexander Usyskin <alexander.usyskin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796197027; l=1879;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=A1/E3KPQF2lL6ONGY3bN2uFTT6294gqEXrajRty+y0M=;
 b=tX1xuyJh3DRhqoIjCZMOkeySLvJAYxThd3HlP1HXyMVJEoEf4aUq935CHfnwwE0g5VPReJxCe
 Ld2z7XSitNMD4UMB/aX8nvxLvSxRNpGrbnP/oIBT3n9sSYHhWQjn19B
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

Firmware clients are added to the head of the client list. During the
initial scan, this causes static clients (which have lower client IDs)
to end up at the tail of the list.

When querying the firmware version, it is preferable to use a lightweight
static client. Iterate over the firmware client list in reverse when
populating the bus so that static clients are processed first.

Additionally, add a check during static client version retrieval to avoid
a redundant second read if a static client arrives after a dynamic one.

Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
 drivers/misc/mei/bus-fixup.c | 3 +++
 drivers/misc/mei/bus.c       | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/misc/mei/bus-fixup.c b/drivers/misc/mei/bus-fixup.c
index bea7a47d216e..f25de4535b61 100644
--- a/drivers/misc/mei/bus-fixup.c
+++ b/drivers/misc/mei/bus-fixup.c
@@ -282,6 +282,9 @@ static void mei_gsc_mkhi_fix_ver(struct mei_cl_device *cldev)
 		goto out;
 	}
 
+	if (cldev->bus->fw_ver_received)
+		goto out;
+
 	ret = mei_fwver(cldev);
 	if (ret < 0)
 		dev_info(&cldev->dev, "FW version command failed %d\n",
diff --git a/drivers/misc/mei/bus.c b/drivers/misc/mei/bus.c
index cfb87ab8667f..a739e467fa33 100644
--- a/drivers/misc/mei/bus.c
+++ b/drivers/misc/mei/bus.c
@@ -1552,7 +1552,7 @@ static void mei_cl_bus_rescan(struct mei_device *bus)
 	mutex_lock(&bus->cl_bus_lock);
 
 	down_read(&bus->me_clients_rwsem);
-	list_for_each_entry(me_cl, &bus->me_clients, list)
+	list_for_each_entry_reverse(me_cl, &bus->me_clients, list)
 		mei_cl_bus_dev_init(bus, me_cl);
 	up_read(&bus->me_clients_rwsem);
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261130-optimize_version-a6ca925051bf

Best regards,
-- 
Alexander Usyskin <alexander.usyskin@intel.com>

