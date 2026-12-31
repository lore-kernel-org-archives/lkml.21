Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695781;
	b=CLW1tvyh4hOobLAjIfKhrm+MWz9CfiyzFsJl8UNhHFE3Rx6yqK2NLtYb1LGcsXRgA3yW
	 9s6RCcz9UOrCCIyWI6KQ40upXwz75CK8/x1Hv/cf77BS+oRakeYiNcpWs2Cs4CLjQxkrc
	 WVAgQ0Hq57F3wES9iX6+CAnebkZo+u+gq+7Vy2cdCWcphj0uahSGnWTBcjaSVkycCyp0M
	 tw4VPQ6Baacv96PabCqpNy2XGORnJY1xdq/Q7QR+i0b1WmgEUoTL0BO4XIeGpiN0Kuom3
	 kVx5QEPiI/o59GGljxB4bLM1v3rNMnpejQ0/iolg3/OamHO8l+GekQBj1HNCoFCsFOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695781;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9QmLIIm2Y/QU5wq38XfC48n2rvxm0I8MiyFbpi7OzG8=;
	b=lfSeM1whRnJDh/Do2jbH4DSoEGUniZrR1PFovlvK/Z/ttvvD5aWyQQL8G3ne+a53BpJL
	 sp87yTbYdSsqbm1bO7Br12HTnMHY63WSNLqDbS66uA7B3wvHZpOA8qJC7DA/K9kSSNTVq
	 vrcNuCZ8JMvNxye+WE+3w4NJ189Xq+/IaXpFncxjmubAnprtfxe/grpoLYcE/FIjySdB1
	 jHr3EdY4OJuMASS4m+wloFvgBllxE+5NTadNRlUome19IYyV9ZYGfeCh6Ro4G3w6xH7mH
	 5Qr7/mXUcVjAgePJ4x7N4iRrrck+oadtgHagXFTsohrRXNpS+l7pvP2HMxLPaDK3krA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C13606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C13606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0556520e04dd11f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:838cc0a2-220a-41ba-a551-8a4ae1262f2b,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:002f948b2ca61a51db78d1b1bc604b96,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|136|865|898,TC:nil,Content:0|15|50|99
	,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OS
	I:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0556520e04dd11f29a56ed5b684f684d-20261231
X-User: xiongweimin@kylinos.cn
Received: from xwm-tianyi510pro-14imb.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <xiongweimin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 127998380; Thu, 31 Dec 2026 13:42:52 +0800
From: Xiong Weimin <xiongweimin@kylinos.cn>
To: akpm@linux-foundation.org,
	david@kernel.org
Cc: ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	surenb@google.com,
	mhocko@suse.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/cma: use debugfs_create_u32() for order_per_bit
Date: Thu, 31 Dec 2026 13:42:52 +0800
Message-ID: <20261231054252.1519816-1-xiongweimin@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231023059.1446106-1-xiongweimin@kylinos.cn>
References: <20261231023059.1446106-1-xiongweimin@kylinos.cn>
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

Thanks for letting me know. I was unaware that the same patch had
already been submitted and queued in mm-new.

Please disregard my duplicate submission. I will not resend this patch.

Sorry for the duplicate and for sending it during the holiday period.
