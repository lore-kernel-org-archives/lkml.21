Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415885;
	b=UNtUy/L58HvYAz1ZvQ4h2w4vmkz20qC5b9gt824NOaBq7xyTCqRztcJ3wnnSxpXMOv9v
	 Z2KI1c8P3FLUsd3WE//Cl4q3E8410BjgX/k5OdvOUoFs/m4TloltHpkwQAi1pgbLJYCwY
	 KKDctu3FKuW9g53Jo9uEkda/v05nPWhCrsERmOqvDtQrduoty+hFuC5Cnkx2e7z9bwJ/D
	 zTCAJx6gg/V61KczSZV2TLTrGH4Tg0P7SggdIFpIfC/vN3ecp98IUWBkPg+5nCv3zQ1WA
	 btnfLrIp4s3lcZ3bl03K5Sq2/RroHxkkny7kM5SQgOC3cHsk2qH6cWZaGgm1OxGaFbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415885;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h1Iftq3+9Ujmj/qWGDsRtDvoMPXMCLkpGxyIb0FSFo4=;
	b=bh+sKuk999q+RAmNO8fsRXcDhOzxP28zVaRS4mkPGuOmXzg+h4ghA8B4zDb8wXBnH63m
	 UryAryTeJGMQpN8YycudhAp2KGPnmtZWEGhZjkq2OD+GLio4gw21lp0Huxj42Swhhf9pc
	 r7ifC0LxLZ65xx3klDOS6atJk1iB9raxelnJWmU8LxYbajUUx6hjH3iWFKREak/8xwDV6
	 kvg1ElZIq07jizl9IFrCQ31QcqHNh+L4yulRW1nSz8jZEQNQLd/hGeh79131LwAIMNL/p
	 WIjo8rBis0rjQqPo+iPC3Wpgo8Fbk1YC2ZlutNKSGJCGEIMb4Sny/v4kXO2nL+FlA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3452D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3452D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 09e2d504f93911f19a56ed5b684f684d-20261216
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:9a841c66-6436-4e1c-91b6-f43bda10d2e1,IP:0,U
	RL:0,TC:0,Content:-5,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:3e64935a8d80c608bc48efcdd861f23b,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|865|898,TC:nil,Content:0|15|50|99,EDM
	:5,IP:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA
	:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 09e2d504f93911f19a56ed5b684f684d-20261216
X-User: fangqiurong@kylinos.cn
Received: from fqr-pc [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <fangqiurong@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1148236473; Wed, 16 Dec 2026 18:11:19 +0800
From: Qiurong Fang <fangqiurong@kylinos.cn>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 1/1] sched: Replace nr_pinned offset hack with a dedicated per-CPU counter
Date: Wed, 16 Dec 2026 18:11:17 +0800
Message-ID: <20261216101117.863042-1-fangqiurong@kylinos.cn>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <680d6b6b-341e-4f07-8a3d-9692e77239b7@kernel.org>
References: <20260825041320.2486529-1-fangqiurong@kylinos.cn> <20260825041320.2486529-2-fangqiurong@kylinos.cn> <ac2bb3d8-1786-4c49-9b46-845dd09738d9@kernel.org> <680d6b6b-341e-4f07-8a3d-9692e77239b7@kernel.org>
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

Hi Vincent,

Thanks for the review, and sorry for the slow reply. I've just sent a
non-RFC v2 with your comments addressed:

https://lore.kernel.org/all/20261216100618.853347-1-fangqiurong@kylinos.cn/

Thanks,
Qiurong
