Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510883;
	b=sW0zVpkg1jG+8cpwkA49RdgNYl2xaRIwQbRxACIGykcl3ZC/AmqA6gAkK1cvd/sFRhEy
	 N4cQ9VVpbdLoOFChTzqNAxPK6cIxifF09VfJ0WVVn4op/JN9K3D57YBZGGV1VPmJn/Nnu
	 l1bPtv4Y6cYRkAR81FZz1q3C/rnqK++BLc1e2GMVEx5K1vpGOdlymy56X2kjOGKjxgKrn
	 7tm5wEYxANYQ9kHUXQ3qHfjMGn4gXbnazwL3IZq/tOdSSpiivXSEgzUnlqGFfm9eSCJcN
	 UkHiZpAbMPUfjWM0rXKqjTh9SBl999Y3kXfKJcJBFA0qi+0Lumazgxg3zEDYt4kD5yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510883;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=HWUTyDolLVAKy/tybmfG1PkW2+QWPnjSh13zJfzg1DI=;
	b=tHTc1E+/GVLKFxQEIMsrpdhfmNSurEXcsGDWznyaHSegej4wJGts0pDI8FTFgN9FOiJC
	 /oUVw2PTAzjIgPYnO7ez5hndmq7T6HcL0giEUXYcbwLkWZv6ARShhBFeN/yWUwktY7Vgm
	 cxGBO37NCkDefYxQkx0G9fMOCCLdF4Sur/3DBTdvZzhn/a6nBzOkfjadMMnFEnaVQTBMm
	 mDOrzMBvbfmzusrVK27hPjPaY8zgmorSAoxPWaT0b/cOx7cqVATzKMALyhxd8iPwJZLwc
	 gs0jszK/IjhbQt+tHYld5jHWKqbUP6GND5CautRASgUypPKTS/dWgzhkpZ5haPlUzfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b="hz+AH/Ff";
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E1F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=hz+AH/Ff
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1798510593;
	bh=HWUTyDolLVAKy/tybmfG1PkW2+QWPnjSh13zJfzg1DI=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=hz+AH/FfWaQ7rUu3ST43moOYz7/+8eLNwUfAKVfQN7Su+WYARBDQOuuyw8l6leU2c
	 21L50ls75Jnw9DWEPCgK+T1KVyKs92axQ7R6MpkZ8DEqxNZBu0KFYZH04pGK6AzHDP
	 MT1YnJe02h5p8/r/N96oGzcgoNAm6EwV7J8QWLZA=
X-QQ-mid: esmtpgz14t1798510587tfc2bd220
X-QQ-Originating-IP: BNOvPIfQ/KrKCbXwpTQ7GR+Xeg2v28fpFwmnMSHU9U0=
Received: from localhost.localdomain ( [124.126.19.250])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 29 Dec 2026 10:16:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 9498523638043516151
From: xuehaolin <xuehaolin@uniontech.com>
To: Alexander Aring <aahringo@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	gfs2@lists.linux.dev
Subject: Re: [PATCH v4 0/3] dlm: fix out-of-bounds read triggered by short rcom messages
Date: Tue, 29 Dec 2026 10:16:20 +0800
Message-Id: <20261229021620.160854-1-xuehaolin@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261214020849.550590-1-xuehaolin@uniontech.com>
References: <20261214020849.550590-1-xuehaolin@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M6x2tnEVru4e/aFWwxeSCMyk7vVhIuYfnIzMhZcYusPtxT6zQwGblxRY
	AjkJ1qPYNvMmyG/LYBQYjRkP+3A4zHbBuX35Lih+wKgjax+zcfexBwKOJl3W9iNc0/W4265
	9knJtNcS+DDXuLz858nMriKwRPFFA4yuPVfmQnuFh4c8WwtV3LsyKze8Avu91DVToWTsxZl
	Q1vfLTUofKpKD+PBFBR1epdbvWxez6a/G+3kB73r1DmTlD5e915a6MWiPjc5aWCHk77Nq1W
	HtyQLdGN9dN59coIWf+AYbXOgevXPguM6Xiu05ndi0bztnX8q/7JXNkrYTYzNDSXiOzArKN
	QbBqVbQxjt0qdkxddnAyEfLyOFUn2chUhyHkIRxqfBBeFbDz58Oaiu/MpcNUzxlzuwpdV48
	0UuTDiNZZaFmwEq4712DEfcuKzcTfAsBgtHEphbxtNmqv3KE2zo6RF//WQ4p07or5tNMZmY
	X6CqXV5pcLfufi1QsKOhRtlsWaWLaD7kfDhND+UGujkNrkpsDKH+3TBXJlIRnea++ZVqWhd
	ikDLYihoPpGzWuCxpBYuzU/Sdd89I11rkJO7dsWYx2cSbNxN0ku1QS3DXeyjP81HsCNClsz
	W0trgS77My01fjhVE4SlTtaC9Pj0AQsa8/DyjDzJXLtFpBhRxDJhhbMbGa+53Bs39LShm+U
	fTyM7IEcwY2Nm4sBKiPL3KQaB707ArLqgZZn6Q2ib8Wv4n4ay1FBvKekEVga4UKiF4Z5BB8
	tOYh8D4Z532CL4BmRfzPCZz7rWvrp/TSEt3doO8utTsvVqz+eEQ/+p7H1naONKRLCG/F2lk
	a/3ycTQnnD9oVvpqfgyLionos5MaCCMNHR1WulA2Z6eo/5Y3WcdqkeomnH1NxyUZ4Xd+Y5+
	8GDI+QqnJz5KOrfZkiddykVMeLlIxh4EKkGTdB5+iNuYdzGEimK9QQYol4lHP6pKU0fKCO3
	8jcnrkPqHkMOi9gLVUcwxElwdgxXWwp0v597L7Ku5HuNePAtkcLvubgtYp3XuMA6I1c7oIj
	9ifA/6Fw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

Hi Alexander,

Gentle ping on this v4 series. I've addressed both review comments
from your v3 feedback:

  - Split the single patch into three, each with its own Fixes tag
  - Changed _dlm_master_lookup() len parameter to unsigned int
    instead of adding a "len < 0" guard (marked Suggested-by: you)

Please let me know if there's anything else that needs to be changed.

Thanks,
xuehaolin
