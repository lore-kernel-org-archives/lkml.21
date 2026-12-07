Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612189;
	b=YHKZ+zX4qsxbdn9IBE/AiSnDcXDCqvCKVS7lwADVrcGxhJgbT7zoifFq50do3gmhHMCU
	 gyKAEipLADDpT0oTbetUXiDptU8kpK5lEMpPMc/6o9XG9GLQJ5s1ibyZ7Nj5DhslBgp+o
	 mAMf5vwITObRvT1W83BdA24mzi+LdG9Aca8mldPep2N8g7UGKOjjOPOxkiEPsLK+LTi5G
	 rZWguymDlOHDNKy7S5LqutTh3o4hN9rLsWQwgttDgopz+lAd9QjILICbU57rMeWOf5Bm1
	 UAUwEc5Ml83nn1/HPq43mKgFoMJGaRERKxZ3cLvQE4h20Q9WhABeQ0VM3RZZsLXwJGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612189;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=P/fxoRTjAm/fToQWegbRO0EbP9FyGWpI+lJn4jejTNw=;
	b=ZGllBERvu0X3z/YYpc7azuEwOCgwCmTqRieauTnU+44T/yKrhMnoTz5jo1oznOPFfHZC
	 2VZTMUDY13JevCPxgcyBJxvfXuFq++gn8sf90dDViCwg2512NOvG/wy9W3GQE36+LadeS
	 OArH/MIow2y63xIWKjL5UsByX1pVE2WCW/3ZczbRWS6xTUe12HR+fhJDTlHaSYOwH8A+H
	 BjcLOoyILY5sc6Fxy4V9oteqRWF47TDppTOWBiVmmYzGNQ8oGYmSl5HiV8W/UtUNH0f/s
	 RuBX8l28noFMl4b1gD5eK6S4bV7bdt8NpV1YdoUlQKq+Rd65KAc+vIXB6YMbPofVPiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hj-micro.com;
	spf=pass smtp.mailfrom=hj-micro.com;
	dkim=pass header.d=hj-micro.com header.i=@hj-micro.com header.a=rsa-sha256 header.s=default header.b="fhLa/+5S";
	arc=none smtp.remote-ip=160.236.53.157
Received: from mail-m16023653157.xmail.ntesmail.com (mail-m16023653157.xmail.ntesmail.com [160.236.53.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7E1606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hj-micro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hj-micro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hj-micro.com header.i=@hj-micro.com header.a=rsa-sha256 header.s=default header.b=fhLa/+5S
Received: from 1clarkelill.hj-micro.com (unknown [122.224.241.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fed6e4d4;
	Mon, 7 Dec 2026 10:56:15 +0800 (GMT+08:00)
From: Hongnan Li <clarke.li@hj-micro.com>
To: james.morse@arm.com,
	ben.horgan@arm.com,
	andre.przywara@arm.com
Cc: reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	srivathsa.rao@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	gshan@redhat.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
Date: Mon,  7 Dec 2026 10:56:15 +0800
Message-ID: <20261207025615.1155394-1-clarke.li@hj-micro.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261126020029.686144-1-clarke.li@hj-micro.com>
References: <20261126020029.686144-1-clarke.li@hj-micro.com>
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
X-HM-Tid: 0aa24e6e37c909d6kunm8456087434fbdc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSRhDVk0ZHx1KSh8aGBkdSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUlVSUlPVUlPSlVIT1lXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=fhLa/+5SIAfgj10ccljUU6ghu0MaQ8MR4J7PV65lDtj5aj8GZEwQwaqQTWbH+HOGLdfZ7890XLOabE0H7Lh05Ygle1QtWowo6VSCnqXoZhZLhnM9v3HzdGmdQSdxWeCc2SuYgW/A4ubVKk/9iR3XvFd16r1CRxaJ5lvWfqmLQZw=; c=relaxed/relaxed; s=default; d=hj-micro.com; v=1;
	bh=P/fxoRTjAm/fToQWegbRO0EbP9FyGWpI+lJn4jejTNw=;
	h=date:mime-version:subject:message-id:from;

Hi all,

A gentle ping on this RFC from 26 November, just to make sure it did not
get lost in the current MPAM/resctrl traffic:

  https://lore.kernel.org/linux-arm-kernel/20261126020029.686144-1-clarke.li@hj-micro.com/

The question I would most like an answer to is the one at the end of the
commit message: whether the driver should support platforms where more
than 64 MSCs share a single error interrupt, and if so, whether collapsing
the per-MSC IRQ actions into one action per shared Linux IRQ looks like a
reasonable direction.

If the conclusion is that such platforms are out of scope, that is a
perfectly good answer - we can simply drop the series. Otherwise I am
happy to rebase, split or rework it whichever way you prefer; I will bring
it up to the latest tag before any resend.

Thanks,
Hongnan
