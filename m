Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074923;
	b=RB1apFpygFrbBWbKBYfoV/PTtg5isSkXET06sQsG1hO3h2YTmBgez6d4ktukM3GCEqZN
	 GjjsqOv0e5uISSX4M11Swh3jW2pU30XQinr2iN1ACQjYislxyoc4pPvkEF2WgetJF39pL
	 /RNcZaha5WC5ZTLVcKaOQigxjaYOUiYVzegI9zuNgtqIYQ4SRjBuzXTj9tzoiAAjcG6WQ
	 64xEXnxtggJXrArAOqBMeg5qlXYU0Io6yweJdvqZ1p8qV/LB9IDfjcSPrYYJnTBBQPkeY
	 apo2QQIMpG9E03yMLGfXF7HWC397hEAG+uz112NlowwyMWuxX9P8BL0jZfP308kSl6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074923;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=67CvC72d4ev9bzSi9aukSAKiJcDHxZwUo+uT95L4M1A=;
	b=uDqpqkp9f2tHoBzIaGrpuwFsMtU1iV/nmjGv79C+yMnfhuFCg6lyYD/xfDrP65p8gq3d
	 DBm8pF3wbwpYHiBGzojmGRDyDd/gD050c3yeLeir2oqj8XVQq93SggTwQHGWMQT5DGvwo
	 FYdKBDksnXkRvl1xvXgQyYF5kHcatmO/nHmBLQ44Xwb34mp1oKADRcmpLMVYVmtf/j4gl
	 ubp98LEzq+CZAt+FpE7Rqc1+nPnFvWmCPeXZMB5H0Cvk8aqExHLqR+PPXbu5A4MjMALT6
	 jjbkIhZdISgcxpuU8yu6vnsj7r+iC7Zk9JFQHcJrPa8dYYi9RgHu0T2c4v9ikTFo84Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5824C606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5824C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 78619dd6ff3711f19a56ed5b684f684d-20261224
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:6dd4dd60-e584-4442-a634-b1389427a2d7,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:d3cdad9de729bb6cddad8147032221aa,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|865|898,TC:nil,Content:0|15|50|99,EDM
	:5,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,
	AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 78619dd6ff3711f19a56ed5b684f684d-20261224
X-User: fangqiurong@kylinos.cn
Received: from fqr-pc [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <fangqiurong@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1173092917; Thu, 24 Dec 2026 09:15:13 +0800
From: Qiurong Fang <fangqiurong@kylinos.cn>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] sched: Replace nr_pinned offset hack with a dedicated per-CPU counter
Date: Thu, 24 Dec 2026 09:15:10 +0800
Message-ID: <20261224011510.267729-1-fangqiurong@kylinos.cn>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <c3aa06df-22e2-4f41-81d4-c8322e479d50@kernel.org>
References: <20261216100618.853347-1-fangqiurong@kylinos.cn> <c3aa06df-22e2-4f41-81d4-c8322e479d50@kernel.org>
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

Thanks. I'll fold the Kbuild change in and resend a v3 after the v7.5
merge window.

Qiurong
