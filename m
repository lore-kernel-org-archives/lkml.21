Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=61.135.153.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427254;
	b=V5wfoID+LnxpdvbUkXLVVQyNtd4n1ryds1B9ZGm+OcMovvGuqwSdrlTxfIvXLnrLaszF
	 rkDb76G5aOX/szKaTI2bvzMSSX646ArTB1e0JG/D0YqHCQ0cmlX6QA8OrNG3AlKNxOpVU
	 i4UCGBAPDQ35VupgBRDELFzN9Naw2K3DjWPFsaIINOKg/z99OLrhJ7e9UcvX1EwD1DvVh
	 gjpg1dmSLZSoVTUDgpNGjUCJIYdoPwvCtjUIPD3rBjf8h+o3x7T2exGzPIPfPSLSAXTS9
	 PFPxV42XiRhTcRj3vrYeUsSq2fU3c1YSc/47xUwIgZWM49zRIRsglu5td+lJcGSN5hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427254;
	h=DMARC-Filter:Received:X-Sender:X-Auth-ID:X-SMAIL-MID:X-SMAIL-UIID:
	 From:To:Cc:References:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 Thread-Index:Content-Language;
	bh=q3VRmQD0KAmdeIO5Uy2EmOOjnW95E0KAtLvJQCnxmUY=;
	b=Re495d2zbxi3y2v3sQsUMr2mTH3A/gkaB9uA1KL1f5ns7tuTqinp+7ZhIhVmHo8RPU5W
	 DwBCSov9I2U7M4k3Qe9pRGTjFmm4/t5a4ut+8z7NAULoQwA0iCP1uGyI9zZl6PADVjyy4
	 pNlqBXpShO6NXGrgwn9szxFauuhDhZ5nQtSlHFB8bkYP5BEK9r2mgoM8/YbqTw2QuRYWb
	 coplPwZ795SWkTFypyyfkJlCh3Ubt07GGks4sq5ovsS+9vG+R7STGZChjJRAjYB5iYJFF
	 7Y//LOK1VGIr4V/elscP1+pHZj3J4R/pM900p+gKcPRYl8C0RoFYLwQdSSYDc+AsjRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=everest-semi.com;
	spf=pass smtp.mailfrom=everest-semi.com;
	arc=none smtp.remote-ip=61.135.153.175
Received: from smtp153-175.sina.com.cn (smtp153-175.sina.com.cn [61.135.153.175])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66546606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66546606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=everest-semi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everest-semi.com
Received: from unknown (HELO DESKTOPQJC4P40)([58.38.107.94])
	by sina.net (10.54.253.37) with ESMTP
	id 6B31D269000034A4; Mon, 28 Dec 2026 11:07:21 +0800 (CST)
X-Sender: zhangyi@everest-semi.com
X-Auth-ID: zhangyi@everest-semi.com
Authentication-Results: sina.net;
	 spf=none smtp.mailfrom=zhangyi@everest-semi.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=zhangyi@everest-semi.com
X-SMAIL-MID: B0CD3AFA952A4C999AD7AAE5F18D11CA
X-SMAIL-UIID: B0CD3AFA952A4C999AD7AAE5F18D11CA-20261228-110721
From: <zhangyi@everest-semi.com>
To: <alex092lap@gmail.com>,
	<broonie@kernel.org>
Cc: <lgirdwood@gmail.com>,
	<perex@perex.cz>,
	<tiwai@suse.com>,
	<linux-sound@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <20261227152631.2812750-1-alex092lap@gmail.com> <20261227152631.2812750-2-alex092lap@gmail.com>
In-Reply-To: <20261227152631.2812750-2-alex092lap@gmail.com>
Subject: =?gb2312?B?u9i4tDogW1BBVENIIDEvM10gQVNvQzogY29kZWNzOiBFUzgzODk6IA==?=
	=?gb2312?B?a2VlcCB0aGUgcGluIHB1bGxzIG9uIHBvd2VyLWRvd24=?=
Date: Mon, 28 Dec 2026 11:07:22 +0800
Message-ID: <03d601dd9678$8f217780$ad646680$@everest-semi.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQFOrS5NSlTKEcg8RALs9pZEFKW+ewGFtKAjuINnOKA=
Content-Language: zh-cn

> The last write of es8389_remove() and es8389_i2c_shutdown() clears
> ES8389_PULL_DOWN. On the Orange Pi 4 Pro the codec stops answering at I2C
> address 0x10 right after it, and its chip ID (0x83 0x89 0x01) reads back
> from address 0x12 instead. The address pin probably depends on the
internal
> pull. The next probe then gets no answer, until power is removed.
> 
> Leave the register alone. The codec still answers after all the other
> power-down writes.
> 
> Found and fixed with an AI coding assistant (Claude). Tested on an
> Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
> board support, over repeated module loads and unloads, a warm reboot and
> two cold starts.

Regarding the I2C address responses of 0x10 and 0x12, this has nothing to do
with ES8389_PULL_DOWN,
and we do not recommend modifying it in this way;
the cause of the address error is that ES8389_RESET is set to 0x7E in
es8389_init.

The address error is caused by ES8389_RESET being set to 0x7E in the
es8389_init function. 
We recommend two solutions to this issue: 1. Keep your ASDOUT at a low level
during resume. 
2. In es8389_init, use the register status to determine whether to execute
the subsequent code.

I can provide you with the test code, and then I'll provide a patch to fix
this issue.

