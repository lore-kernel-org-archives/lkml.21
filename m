Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195760;
	b=UhTaZ6XzBAQ1pwkBnr/VB5tvkArSGBEw0ss6JTqdkin/TSe5YgUpOtBI2Hftr38/U/0P
	 MFqmVXJoh+0KsZHIpQOmychbLKbPjrzoqVsxOt2U7uSKxHhSJIu6b6KflPUK0HuJi4RBS
	 WRbMn7pkreBD6UGVsuqcSUefW7E4WreBioPrqEPilRWu9SGGueBg2Set5inkCVBYiMZnZ
	 SzPVS8jcLkG+Zy8DUL8Dnj6UE5Yve1gNgchuNaXcbJNmzu/UywxpvALg/Di6JgUbZQUsZ
	 Ac8yEZNnurKd64hHGE46IH3TlGEqzE37YLohpR5C3vuwqQZQwwCX7iBCYA5q5BFdUuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195760;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=oW01PLjgY/Zi3qwErRB+k32b79EmBis229QL7lUlC9s=;
	b=utToe0rbFU2bhhUwc2vn6/WpCjEq36bh+4Pnlfj0sdbW8bKKij3yOLDa4g4hrVv2WaVP
	 0iQbV720PyBCnR78vx9Pk5w29KHIDdSz4/ukPTaxaH3l1SKOzdEA2wRnTC+D0FITL/dNg
	 5UMwCQMDT+gF9UcgwlT1Af4PBB2bLABoewpHQaLKxi/gWQIZXGMZv86IqwM8kdX2t4xTF
	 2wTOpSMA97rOJ19ohgRf/W/pVByizycRMzs6RQHb9eHusldpS+UNASNpyvhOubnDy8tvY
	 VjBVFP7aAHmNZPTmmRjFJas6t2OUgF7RMp9+91D7jRv6pYD5P/YgoHQAHI0w0n0PzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kEt2JbE9;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DF3606A329;
	Sun, 13 Dec 2026 21:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DF3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kEt2JbE9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=oW
	01PLjgY/Zi3qwErRB+k32b79EmBis229QL7lUlC9s=; b=kEt2JbE9Xc3Xua3CHB
	ugC+S5tzyTTaiXx0xMJKznTs4IO80EJpY2C3/ivB2IXwsu9zN5WjnR2/chghNIjh
	hNntr94W+zM95nYgm0NraG0QuPXRp3gAiCuJbDC8G/w7/kS8Fq6cMGTeW6p1IMam
	Nx4xJQiDKwgX8sw0lRxxLjRNc=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3dxPkBx9rurbhNw--.64348S2;
	Mon, 14 Dec 2026 05:02:28 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH v3] arm64: dts: qcom: sm8550: fix the swr2 port configuration
Date: Mon, 14 Dec 2026 05:02:27 +0800
Message-ID: <20261213210227.26684-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213172722.9618-1-zy349931@163.com>
References: <20261213172722.9618-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3dxPkBx9rurbhNw--.64348S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUesjjUUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gWdomsfB+WaVAAA3I

Hi,

This change is meant to be folded into 0d3ab4b8d41e ("arm64: dts: qcom:
sm8550: fix the swr2 port configuration"), together with the four boards,
so it does not need a Fixes: tag and will not stay as a separate commit
with the same subject.  You are right that the revision notes belong below
the tear-off line; sorry about that.

Yong

