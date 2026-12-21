Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=154.81.10.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818114;
	b=cyl0Vs9IfPMt+fltHFRB6+M8SBbH+VuAXDWGBqgy/AA4mxOMtteacyjUNxr4RLF5Wpmt
	 FLSTnN0U/90cbYmYiRI2Zp7VDAbHnes78fJSkhRn/rChdNXtFkLFVqgHEZNfwCu04eE4o
	 zfnNrxN39zksF8DvJA6/WzF8efcmlw649WhCaCCdZZ/BgDeCf+lliOgzIEMx16Cbn1nsM
	 8zqvg7xSHx1DEBeGkdEFzJWpka+6GOfeZPXdWQgMjxRq5cQhPVJhNvzpVxntivsaLSLgP
	 7dgZNneb6nNy7PXl9iDgKj92lgtGIGFVMkRSgetfdKQ3O3aahiq1ZRQxd9vfAPCTyqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818114;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=dR9XHVoiwvp9S+pd5h0wM44L5pdYR8MQNw46K8z1Qwc=;
	b=sKasLz/1+7HYlm0nmNh5b1D3EZJg0spkgR6TIPwOjaYibSdpNKHkEIFHnR/lRKqj/2GU
	 RPkPzEFUdEr9kKjO/Ke8n1cRYNU9gT9tftBYsjSQzalokry98MS84LzWJQT8GAxtrzkji
	 hD8jzCUCE4rg700SUPCS7dIRxOliJ2Lf9drdPhtCtMpqZFYGkJBym5KOrLzQxy3flUeiH
	 YktPh4yFGv7CAu7sAaQgee/m1EjTeAwZyy/WLqjnUsalbya/U9mHJ0/Mgr9WLLtJXsOr0
	 J/RRyjHGlHzSI57gpMZSW4dpMnSFvBmQxUPn4TXMg2VTxkpVHdFHOHV5hpFvUhZrMnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hj-micro.com;
	spf=pass smtp.mailfrom=hj-micro.com;
	dkim=pass header.d=hj-micro.com header.i=@hj-micro.com header.a=rsa-sha256 header.s=default header.b=EUFvZpSy;
	arc=none smtp.remote-ip=154.81.10.166
Received: from mail-m10166.netease.com (mail-m10166.netease.com [154.81.10.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5E8606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D5E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hj-micro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hj-micro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hj-micro.com header.i=@hj-micro.com header.a=rsa-sha256 header.s=default header.b=EUFvZpSy
Received: from 1clarkelill.hj-micro.com (unknown [122.224.241.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 719b4bfca;
	Mon, 21 Dec 2026 09:55:01 +0800 (GMT+08:00)
From: Hongnan Li <clarke.li@hj-micro.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	Andre Przywara <andre.przywara@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Gavin Shan <gshan@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
Date: Mon, 21 Dec 2026 09:55:00 +0800
Message-ID: <20261221015500.7289-1-clarke.li@hj-micro.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <00a2eba7-0630-4e4c-8d76-1eeba57dff57@huawei.com>
References: <20261126020029.686144-1-clarke.li@hj-micro.com> <00a2eba7-0630-4e4c-8d76-1eeba57dff57@huawei.com>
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
X-HM-Tid: 0aa2964f2ec909d6kunm5429f9a2272c11
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGEkdVkJLTEsfSBpLH04eS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUlVSUlPVUlPSlVIT1lXWRYaDxIVHRRZQVlPS0hVQk
	JJTktVSktLVUpCS0JZBg++
DKIM-Signature: a=rsa-sha256;
	b=EUFvZpSypvM2F7u3OiTCAeiTfBEDdSGDiTAOBit13Hgt1U1qpIW74rjxwKRbsB1TxbX1tLtYjKw+jGEowdO1sNnrH84uEg3ldstfQNkjiBRREwICGtF3rzbRfCC5Q15Wzv6u8KaD8RO4JbkzOzHrJck0nYqkWluaJAxdSwItyUU=; s=default; c=relaxed/relaxed; d=hj-micro.com; v=1;
	bh=dR9XHVoiwvp9S+pd5h0wM44L5pdYR8MQNw46K8z1Qwc=;
	h=date:mime-version:subject:message-id:from;

Hi Jinjie,

Thanks for the patch.

I applied it to the local kernel master (v7.4-rc7) and tested it on
our arm64 platform, where 128 MMIO cache MSCs share one error
interrupt. Your approach does solve the 64-MSC limit for our MMIO
MSCs: all 128 register on the shared error IRQ and MPAM initializes
successfully, instead of failing with -EBUSY at the 65th MSC. It is
also simpler than grouping all MSCs under one IRQ action as in my RFC.

I saw Ben's comment about MMIO and MPAM-Fb MSCs sharing an interrupt.
Our platform only has MMIO MSCs on these shared error IRQs, so this
works for us; it would be good to confirm whether mixed sharing and
more than 64 MPAM-Fb MSCs are acceptable limitations for now.

Thanks,
Hongnan
