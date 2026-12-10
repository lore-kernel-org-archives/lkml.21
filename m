Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915857;
	b=Ke+Bor2C72x+hgfIx4dN8Ju1XhmHZ71QnMm4lpXwpoZg5C8jhRSNCy5kLCFrLAH3Ajvt
	 foSh7NHL1ntBW399LCokrY3+IZg0bE/Aah78xvwQhNH60H/2FlEqtSrDNFepXqctVeSyR
	 2yW/uS4y2/lIBGYj6Q0YcSzHSBMLNpNR45HclWRwNr3aSYtkbK5nbufA+lmcSpjDD9JLP
	 VoDsFCrHkyBoFW2q9gU//0oIdRgNoydWj3KsexVZ/VUrQw4ixAmw0l4jo0AUxUgrnQj+o
	 XeRt4WQ3fCAf+oXBe8eVn2/AHpXo1lIYHU0MlR+tnc3IRvcuX5s9EQp2Mds3W0oA/TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915857;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=DmGej0iJK7qAnleOEMtWhLaWxbkz72d8uJyJZy9pOTU=;
	b=DTDWOL0vniaEzXLOEZAcG1YTyD7RWgsjd++tl2bX6eTvdbvzTHRQRTWbEh9xX25YtlnV
	 80NiVjV4kuZrU8VP132pE0D0zS3UAg8bek0tuRdg58pylnlFYCqnoXUTewsWvucMgMPtm
	 C7Qgsooq0TdYnzKJFkcwibalgV1TVmZAvc9eargg0fmD1GujKq06Ffq5R69j9ZeTre+Nv
	 kDIU0aDFrx5JTiQ/L0wKyiIrCd5hEvYdX6ARU9Oo1khLV1qydbFk+544KTERMfTZoB7dx
	 cnkCTrDq6ZIGKINqmjxTFO+znWTiJqWaIf/gtGI2Dz98bo8OhpBVXdPiK7CyEayPEHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=BgwzlH2Z;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF2F606A688;
	Thu, 10 Dec 2026 15:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF2F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=BgwzlH2Z
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079ad4a2;
	Thu, 10 Dec 2026 23:17:31 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: anthony.l.nguyen@intel.com
Cc: przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	alice.michael@intel.com,
	piotr.marczak@intel.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] i40e: Fix potential VSI array leak during recovery setup
Date: Thu, 10 Dec 2026 23:17:30 +0800
Message-ID: <20261210151730.429354-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26087f21603a1kunm32992a449a583
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGkNKVhhOS00eHx0dHx9DTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BgwzlH2ZAvkQB3SEfL1YRc9TkHOzUTVnHPBn5rV4hDyekaE9gUvF4cgxZ2qKy+60B+blluRVNuZ1KOebc/xm4kUK6+CWzpG3cMpw3dQokAu8yTCz6vh08cvum1ppUGHIDC4LXbZrCzvxijPrqQadVB5/kgXU3k6gHY674frWH/k=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=DmGej0iJK7qAnleOEMtWhLaWxbkz72d8uJyJZy9pOTU=;
	h=date:mime-version:subject:message-id:from;

Recovery-mode setup allocates the VSI pointer array separately from the
PF. Its error path frees the PF without freeing that array, including
when the following VSI allocation fails.

Free the array before releasing the PF on setup failure.

This issue was found by our static analysis tool under development.

Fixes: 4ff0ee1af016 ("i40e: Introduce recovery mode support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index 0cd0e5597c90..7de97d747fd1 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -15493,6 +15493,7 @@ static int i40e_init_recovery_mode(struct i40e_pf *pf, struct i40e_hw *hw)
 	iounmap(hw->hw_addr);
 	pci_release_mem_regions(pf->pdev);
 	pci_disable_device(pf->pdev);
+	kfree(pf->vsi);
 	i40e_free_pf(pf);
 
 	return err;

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
