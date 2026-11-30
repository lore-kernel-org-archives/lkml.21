Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007345;
	b=I11yXqrG1xQmxe2Z0+1dZgywI8l2wS9lXN8jvK/qABmuca4zGc3+mnC2VOl4JNdJZtZf
	 lnLftkaD4ny2esdP/tFNpzCQneEUEW+ZHuuVQBofVk+YwVKXHVkMHLydJdwd60mcHDf8k
	 O8OgcEm/PPBtFgQwwW5AuEZhAzPw04mzELdid+wcjnlILAR9tNAmg5MyLZAAs4nYrw2ga
	 l/O4v7A4ov8gI8vSIpY0c60DJNsDTtaaj4h6A7mOCwROAEYrQKvcCI07uIRMxu9EOYAPO
	 xKeJSmtMBfnyEpBgFrMuGj0Huae3atDRRe/qIPT/OLzNQEEDd2AtWHL6Hk5cXWbSCOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007345;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=ly7nqmRso0G1xi2JW39KrU/A2VdPDbqA2xrGrMdMEZ0=;
	b=OhJY4h9AtH2Yl2UjcXBlL4vlUE8JKC3t2bdAkQ5rK5I3aoWqHYjoYj8yuOXJlKaBLorn
	 mnHr7+Fxd4x8wvw9KmjmvJNoQKedwe3ygvRciuXdPQhKm/PQR9cWz0DExrPyUH6SdrGYB
	 U7AV2EtUuFrMNY7ehOny4yo+rQ4/jyLMoBBaXzFNM9jDZXUwH99w/UqDH/Azn8X4dMZQL
	 bbw/pXjcVhn2wono8oDuBTjveSHtbRgImAWf1EzQ8nUKwRjCSaeiOxoA3dhTa6J5Ql/iG
	 YXSXdQblRA+R/ZdfJhQS1MuuxFAbU+AyGLUfhCOKfUA6ibYBU2Qlrum1MhZHmoWJW2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CD0606A31C;
	Mon, 30 Nov 2026 02:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62CD0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpsz7t1796007336tba33a015
X-QQ-Originating-IP: 2U4ULgQP06xuUUSt5ZT55cy0zK+i/XzvDIeYJZIf/YM=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 10:55:34 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1848598217170501387
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: Stanislav Fomichev <sdf@fomichev.me>,
	David S. Miller <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] xsk: Fix locked_vm leak on partial pin in
 xdp_umem_pin_pages()
Date: Mon, 30 Nov 2026 11:55:32 +0900
Message-ID: <7E0188A1F2D2B61B+1796007332.199083-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: OPZaYMzr2GThUey17AX9Q9cNjMGPlpGhQIqySvryzwoDv6UMcPSGPWA6
	FL12fIV1mUg0oDYp+3ZcbbuzXCPHNWoVDZJzrFpvI1aysrcJw2ulYEYj6tZKDO+iNlcsh/F
	sApjt49RG7D6N7Wz5coCFC8kKXeWAMrM5rgM8uDP99QaFijTgnhFnVSOs2Hct2Mo/+mgRp6
	wn4vdeDvZB6m3y1NxIAkKmIBctul6N2wK4HOTm46mjxnxfwycjVsTrQbuDXa+yn0+8E+miB
	1iRda3PDuRRBmM4lfLBotGfcybUImmLtBGT1Mv57tO/SzgVv/qzq3uqu9KeTJNPQcTDqd+K
	ZnrZI8okl2DY1frweqS0CrncAGc9s7+GhM66cdASQrwVxt3Cnu0zv2iGTgSZHP+7sev7Nwt
	1iW6jb//w8HRFe6nbB+bx2Y/fx9pcmnAULUXNzIVgJKmWv7xezaGk3gGd+ajgM2Q5t3hppP
	1hHmOL4eVzjs4/SjPUAEk5uKZEdhfzYXXGaOw1ABbMs7cigVofWyNZeBv8SX48Zu8ze2eSq
	+1GkAU0ZI9OvmR+s9BWmn/efiO8Hj7fI1JHB136fDUZ+r+c1OjJjMrs+kr8EnSn8llBLXDf
	1N684sRAFe8fpMTMtJReBYep8MDMz0ha3qDLxG6Edtfqz2AyMvbXojLB/JbpmSbHjMB+dch
	UG/PXwq+nf4pBMY/+WtKwnvXeZpzEsgziTTQkbImzUJXwgv2InvYPS8hz+XR9hx7hWbcHKy
	GrQE1q+PZDxL0GEw/qhIBRVGfKshUZusLTkkNJdEF4D7s7DlNJcoTvsqZdbYPMxnAojVYRG
	x2O7xLM8E5iPcqIwkFTxq52fdRQdQbfFpLwV85gLuWuJIa0oF2xOmRkGSga1ApHFyZulwfJ
	zlXZwteyfPV19jOdFyLLyaTeJ7O53Ggx77L1VPDrQpf+HwRL8m5pxqV9eEz2X7vHE2I6Be2
	k8EtuWcLa0u7xfrH1iB8EUzkRX+giBlUS1JuXecI0S6ascpLOyGEjLD1VCxjX6qv/0CQl9N
	5HVjZ2G1JNDSQt4n3uBLiiTm9ytwuZKxfG1cEm3lHBQk6dGfVXudZGxgMdF30=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

xdp_umem_reg() accounts umem->npgs pages against user->locked_vm via
xdp_umem_account_pages() before calling xdp_umem_pin_pages().

When pin_user_pages() pins fewer pages than requested (0 <= npgs <
umem->npgs), xdp_umem_pin_pages() overwrites umem->npgs with npgs before
returning -ENOMEM. xdp_umem_unaccount_pages() on the error path in
xdp_umem_reg() then subtracts the reduced count, leaving the remaining
pages permanently charged to user->locked_vm.

Unpin the pinned pages directly without modifying umem->npgs and drop
the now unused out_pin label.

Fixes: c0c77d8fb787 ("xsk: add user memory registration support sockopt")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 net/xdp/xdp_umem.c | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/net/xdp/xdp_umem.c b/net/xdp/xdp_umem.c
index cd86433..2477746 100644
--- a/net/xdp/xdp_umem.c
+++ b/net/xdp/xdp_umem.c
@@ -108,18 +108,13 @@ static int xdp_umem_pin_pages(struct xdp_umem *umem, unsigned long address)
 	mmap_read_unlock(current->mm);
 
 	if (npgs != umem->npgs) {
-		if (npgs >= 0) {
-			umem->npgs = npgs;
-			err = -ENOMEM;
-			goto out_pin;
-		}
-		err = npgs;
+		if (npgs > 0)
+			unpin_user_pages_dirty_lock(umem->pgs, npgs, true);
+		err = npgs >= 0 ? -ENOMEM : npgs;
 		goto out_pgs;
 	}
 	return 0;
 
-out_pin:
-	xdp_umem_unpin_pages(umem);
 out_pgs:
 	kvfree(umem->pgs);
 	umem->pgs = NULL;
-- 
2.43.0

