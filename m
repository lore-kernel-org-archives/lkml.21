Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236557;
	b=5lar7CZzC0vmBsAb6lYVqQeUmdqDIGHd0zXHB9DwkIzrKcKcqnqzOGh5QNMwbyAANRH0
	 RLzMQnEuh5rsl1gD8fmRlskUPynBmQ+07jpJInP6du2ahVKAYKluxs9KbF7s+c0hGJKtQ
	 YmsFNQzZhjlD1B6bpwg21ypX7SIVvEFAeMcZ5ddYGM/+J1KuB5c/3rI5KmwwIxLTSvnky
	 Kbxx0hGEnr2f9nwGnY/rZ5VTsm6j5Pmzyr5pTBS6HYchqqyJflHxkm9sqA6Atm+RKQQqj
	 d5L6VWb7pG2LWIb0kj/i+lHRoC1uk0EKtsXQGC/Iz0MBVQtaFP6C+/RxZvMmnFksKKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236557;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MyIfeBD3A4exzV4YzbTHVyeMFbWDdwc8ajWoOrVf858=;
	b=RKx1dtjS7wPednlrNFMW9Pmr/940V2NOlR9t+hNSrsyqKsiTQO+KBKqwTa1VmMdvwZ7m
	 vhk7pp56kE71XL+jCMxn9W0Mn5UJvhVjf+APDvP7K3oRtnYcvkVw9egfCGY2Mo5Fo3VPI
	 BQPJg+w5LKEhsVxeOekOR4hS74CXinrtydbpk+vxEj3UQBx8LC/3nAtr1x1fzDQpmc1Wv
	 bPdUpnn/ZbkgQV28Wxd/Yhx1fW17PqG7f2Ab59entcFJX5/ArlOPFbvZQraGnrLxo2urX
	 raTmEqITlKMnYFc6zDAFbknRNgmIaKM17HsCnWHyPWfCAAp53KJjILIyCv3gTHA02fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="Ca/cOZYM";
	arc=none smtp.remote-ip=115.124.28.195
Received: from out28-195.mail.aliyun.com (out28-195.mail.aliyun.com [115.124.28.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E587E606A681
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E587E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Ca/cOZYM
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236548; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=MyIfeBD3A4exzV4YzbTHVyeMFbWDdwc8ajWoOrVf858=;
	b=Ca/cOZYMJf72EPO2DFgqD+Ts0KES/R4WaTppG5OT6s5CwYaeLtPT4ltS3Ksmh9zRA10CAjN0va/OTQP5Bdx/OSrqLSrtUSuXJhmaD36dvUm3pRu7Yk/EfrJnU43pXr6P6dMIXGiD/iYnihQwWUmOfi++nlwF4ACsWbZsTMjLtsc=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2011337|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0315487-0.000796401-0.967655;FP=14079224810011971846|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=2;RT=2;SR=0;TI=SMTPD_---.kNPo-td_1797236547;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNPo-td_1797236547 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:27 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: linux-kernel@vger.kernel.org
Cc: Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] firmware: gsmi: check the variable data against the SMI buffer
Date: Mon, 14 Dec 2026 16:22:27 +0800
Message-ID: <20261214082227.52586-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101647.1859726-1-zhugl3@xiaopeng.com>
References: <20261211101647.1859726-1-zhugl3@xiaopeng.com>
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

A correction to the note below the diffstat of this patch.  It says that
the change was verified by compiling an x86-64 allmodconfig kernel.
That build does not compile this driver, so the statement was wrong.

The change has now been compiled in an x86-64 allmodconfig build (zero
warnings).  The path it changes has still not been exercised at runtime,
as the note says: it requires the Google EFI SMI callback interface.
