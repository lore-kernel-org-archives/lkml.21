Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010123;
	b=W/h9Jg5mkyRczv7njcwyAtRiJaz4YpZxLBXD8NYOxmMwswlUM0FyrR9kyTt2CPqTb8IU
	 ZTPDvd5ZmDT1A81xrZMnLm2AWQMhxTc1np3D07ywD0Tae8al2jb9vQBbh9/MG7OtBQbXO
	 4cNHj5mKKJD0N466dcJmNAenA3WV9KbCWVZbwJutmUagb0seVshVcyqCwISvB/3tRJy1v
	 t6v6RTKPfXkoVz15Wu52TBTrpJ/E8CCUOH0Y0D/cNXGUdazZidVPnhFn0q4Xq28fjZnYw
	 xarVzgmYJCFxojlgD317eXAH+Yl7Fba8Ui6WPOO9aWmW0rO51v/mcAKB9NBJ3dbLX9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010123;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s6otI8ahxr6fWLXM1cQjry9o38GSpsR133CcK0SNa2Q=;
	b=oJascJlBF3A9fFK3sQcaMeqjDERvPbl3OsHt4c8O1h+OS3DK21noauidOImsNtdboFmj
	 AXAU4ylQHMRSPAwWFeoWv9om2/dcuiYHxxEQsk3ISdlUSxtfo2o5ZqnMZrdpvz2u+/wNs
	 R4u5aHLESyp+bchw0Z3lZwXs65idSDmKhyopxZwTeeCnQ1JMBnT0iSpodaubXUT29AVEA
	 v/Op+h4IKx5jga17iSqukpqFJvTAMPUjhg721XB4TXG+q8avUVXvuUbzXzKxBjD7QmaHG
	 vZXiBzbtBdhvvSFJJjC1qAi2gOcrInUKu1EJSQBsFSAd8djA6jsUgaeNoMt/6Ne5BDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AcH3NJ2C;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A134606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A134606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AcH3NJ2C
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796010119; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=s6otI8ahxr6fWLXM1cQjry9o38GSpsR133CcK0SNa2Q=;
	b=AcH3NJ2Cnu4uv0adRbfS91N+JqLxQkDzXcH4qE9GYBbGZlFKJR72RUFwBDjgihiIg8CQIT4i/NeIfFB7j6qD/je4mL8TLyeBM/vpTfKqy1HJG670pKP6Ci7i2xq4/uhPX54E35sUlp3q/heKAWJIABHYZmWRG+PxWG+kiTFS0aI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=30;SR=0;TI=SMTPD_---0XFeJH9z_1796010108;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XFeJH9z_1796010108 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 11:41:57 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: tianruidong@linux.alibaba.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	rafael@kernel.org,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	vincenzo.frascino@arm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ryabinin.a.a@gmail.com,
	glider@google.com,
	christophe.leroy@csgroup.eu,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	tglx@linutronix.de,
	mingo@redhat.com,
	ashok.raj@oss.qualcomm.com,
	nikumbh.adi@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com
Subject: Re: [PATCH v15 0/8] arm64: add ARCH_HAS_COPY_MC support
Date: Mon, 30 Nov 2026 11:41:45 +0800
Message-ID: <20261130034145.3949645-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260618092124.3901230-1-tianruidong@linux.alibaba.com>
References: <20260618092124.3901230-1-tianruidong@linux.alibaba.com>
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

Hi Ruidong,

On Thu, 18 Jun 2026, Ruidong Tian wrote:
> This series continues Tong Tiangen's work on arm64 ARCH_HAS_COPY_MC
> support. We encounter the same problem, and from a forward-looking
> perspective, large-memory ARM machines will suffer more from this class
> of issues, which motivates us to push this feature upstream.

Are you still planning to respin this series?

I would like to help move it forward. Ashok's July 2 comments appear to
need addressing in the next version:

- Patch 5/9: satisfy the tree-wide caller audit condition attached to
  Ashok's Reviewed-by for the highpage return value change.
- Patch 6/9: address the ACPI_APEI_SEA Kconfig dependency, MOPS
  documentation, build and fixup issues, MTE failure state, and poison
  queue/offline ordering.

There is also Adi's non-APEI copy_mc_to_kernel() patch:

  https://lore.kernel.org/all/20261028045028.72644-1-nikumbh.adi@gmail.com/

It conflicts with v15, but Adi has offered to rework it on top of your
series. So far it appears to have only automated review, not maintainer
acceptance. Would the maintainers prefer non-APEI recovery to remain a
separate follow-up, or should its requirements be considered in the next
version of this series?

If you are already preparing v16, I can help with review, the caller
audit, and build/KUnit coverage. If not, would you be open to me assisting
with a respin? Any such respin should preserve the original authorship and
existing tags whose conditions still hold, while major rewrites should
receive fresh review. The per-version changes and review history should be
documented in the cover letter.

Best regards,
Jiangtian
