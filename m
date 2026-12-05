Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489387;
	b=A8JcfnDD1YF1zjaDqBhTUbqmy93AI+wp2Xru4mSojuiFd/PyUaPpXcGIZaxB2Od9Anxj
	 9Na4Bqj2Fty1oBHuHNn4NAJVGdLY0AVCi2CuwX0OV4Wtz6I2QyNaKTDN2K4VQoQ5gsKQ8
	 bleO7o6EOXXL9qiXJZQatCOSfQBFpFq3a0JnQi5RRaeBTt3aA1fKG0XpnWvtSOnAGh/ZG
	 YNnGRhfpKZpaNtMd6tbcLJJMTQr3KzpjwvrHXp+QEia9OpghMyZuwJ6ZsCWpg+wi/68z4
	 0ICYX9+I0DA2s7j4QeDjDbfC8EMP3BhALQoHp2HGptUlNqWpkMamhTDY2+lbBZ9vYFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489387;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fAsl91gRET/7Lkz4Vqfdf7Ma9MLWS0IBunG0Paib//I=;
	b=OjRNa+wOpN5xb/y231uWZp4/b9GjhKGR+anDmrlu6bYXOUZqJhZirNocvZ34XRMmJY2b
	 2v50Ed0LKuSOVaBYt2ioQKTiuh7jaAw8jgNPxqBcXGZCs+pAIIsOhWLmj+VoxnHmT/DZc
	 Y9aybNojb9sUjFcEJcq1Bp/UP5AGPAr8EedSgs0nKVVNks90PfghkIPdXJtFtWUXQW0HZ
	 cFecCtfDXO073oJSNYaK7sjSq/70dYksv2NB9MbvHRg7llBwyJJlZfeLp8efGxDBqGw1e
	 OOD6CEzdHabiH4e7ny8/zcPyX6Nda94lz50IPvyAwsZG/2JjWiKdvDgU9xPycXjhCIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42A00606A322;
	Sat,  5 Dec 2026 16:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A00606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=fAsl91gRET
	/7Lkz4Vqfdf7Ma9MLWS0IBunG0Paib//I=; b=DKeKdmKveujgkTyQXYS3J+ktp+
	WCAx8BwcTRHbqlprYlVNkic6EeXq1xcUtz5EX5dVSisMyrU320/8X23rI+tjRUNf
	n8utXMLAAyR3ypWYx2Y8hGYi5HGs+8W8g9r/Cu1Sdij/V4BcLNDLKmUBn7lAi9H7
	5q0LyBRV3EtDf8QWg=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkC2vP+jQBRrYW6UAg--.38777S2;
	Sun, 06 Dec 2026 00:49:40 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] wifi: brcmfmac: avoid WARN on unexpected PNO result metadata
Date: Sun,  6 Dec 2026 00:49:39 +0800
Message-Id: <20261205164939.4080-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkC2vP+jQBRrYW6UAg--.38777S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAw45uF1fJr4xtFy5WryrXrb_yoWrJw13pa
	43JFyYyrWUGa129w4fXanFyF4Yqws7J3sYkrW2kr9xuF98uFn8Jr4UtFyF9r1qkrZ5A3ya
	vF4vyw1UGrWDWa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUs8nYUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUSD2sUK00HugABs-

brcmf_notify_sched_scan_results() and brcmf_wowl_nd_results() parse the
PNO scan results reported by the firmware.  Two fields of the result
header are currently validated with WARN_ON(): a status other than
BRCMF_PNO_SCAN_COMPLETE, and a result format version other than 1 or 2.
Both are device-provided values, so a malformed or newer firmware event
can trigger the warning and taint the kernel.  The unsupported version is
additionally parsed as a version 1 result, which yields a wrong offset to
the network information.

Handle these cases the way other invalid firmware data is handled in this
driver (see brcmf_inform_bss()): report a partial result through the scan
debug channel and reject an unsupported result version with bphy_err()
instead of warning.  A version 1 or 2 result is processed as before.

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 .../broadcom/brcm80211/brcmfmac/cfg80211.c    | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 62d072b6369e..8d78c2e75da3 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -3850,9 +3850,6 @@ brcmf_get_netinfo_array(struct brcmf_pno_scanresults_le *pfn_v1)
 	struct brcmf_pno_net_info_le *netinfo;
 
 	switch (pfn_v1->version) {
-	default:
-		WARN_ON(1);
-		fallthrough;
 	case cpu_to_le32(1):
 		netinfo = (struct brcmf_pno_net_info_le *)(pfn_v1 + 1);
 		break;
@@ -3860,6 +3857,8 @@ brcmf_get_netinfo_array(struct brcmf_pno_scanresults_le *pfn_v1)
 		pfn_v2 = (struct brcmf_pno_scanresults_v2_le *)pfn_v1;
 		netinfo = (struct brcmf_pno_net_info_le *)(pfn_v2 + 1);
 		break;
+	default:
+		return NULL;
 	}
 
 	return netinfo;
@@ -3904,9 +3903,10 @@ brcmf_notify_sched_scan_results(struct brcmf_if *ifp,
 	status = le32_to_cpu(pfn_result->status);
 
 	/* PFN event is limited to fit 512 bytes so we may get
-	 * multiple NET_FOUND events. For now place a warning here.
+	 * multiple NET_FOUND events.
 	 */
-	WARN_ON(status != BRCMF_PNO_SCAN_COMPLETE);
+	if (status != BRCMF_PNO_SCAN_COMPLETE)
+		brcmf_dbg(SCAN, "PNO scan not complete: status %u\n", status);
 	brcmf_dbg(SCAN, "PFN NET FOUND event. count: %d\n", result_count);
 	if (!result_count) {
 		bphy_err(drvr, "FALSE PNO Event. (pfn_count == 0)\n");
@@ -3914,6 +3914,12 @@ brcmf_notify_sched_scan_results(struct brcmf_if *ifp,
 	}
 
 	netinfo_start = brcmf_get_netinfo_array(pfn_result);
+	if (!netinfo_start) {
+		bphy_err(drvr, "PNO result version %u unsupported\n",
+			 le32_to_cpu(pfn_result->version));
+		err = -EOPNOTSUPP;
+		goto out_err;
+	}
 	datalen = e->datalen - ((void *)netinfo_start - (void *)pfn_result);
 	if (datalen < result_count * sizeof(*netinfo)) {
 		bphy_err(drvr, "insufficient event data\n");
@@ -4076,6 +4082,11 @@ brcmf_wowl_nd_results(struct brcmf_if *ifp, const struct brcmf_event_msg *e,
 	}
 
 	netinfo = brcmf_get_netinfo_array(pfn_result);
+	if (!netinfo) {
+		bphy_err(drvr, "PNO result version %u unsupported\n",
+			 le32_to_cpu(pfn_result->version));
+		return -EOPNOTSUPP;
+	}
 	if (netinfo->SSID_len > IEEE80211_MAX_SSID_LEN)
 		netinfo->SSID_len = IEEE80211_MAX_SSID_LEN;
 	memcpy(cfg->wowl.nd->ssid.ssid, netinfo->SSID, netinfo->SSID_len);
-- 
2.34.1

