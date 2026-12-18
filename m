Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561668;
	b=cAvPjRPYnNOszJha7614ZnPsCI5p1F7MD1Comi2QThEnSp6DU0q+c6FJfMQ09hyWm+LA
	 7pL2hIVj0NjCNyf6H4kpP6VnwUW0aZZfpx4jiaAV3euRfAc5TZDsQTI0REy0YxfqInlbU
	 L9s5jCU7houg2m4XRgX0pHhH3/LLyre06/toarYtIX27b7Yz+H9KKmONP5vR1tFPUmvXk
	 6m+ZjAA9QHDlnBJ0FX2sCb3YbFUkXFnbeSEi8jI6CxfIHm9uiWMeYkiaZyU2qyqnfd7dz
	 Fj6gmi6zuCjhMQLQxcqsPBqDb2W0R/+LUItFwBItZTrnv/oxBcqlBX6z/RX3DWFU/DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561668;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=1RCciycrN4yR61XFheZogM0NSLykzhfb8LL16r1f/68=;
	b=lS6t6VfyigDQuSvbOJQlbPuVjkxu0Lk0x4vHtdGwCgWb9AuGq/W8Bf1i/Jv8F/ghMk8V
	 HJ5iaOipAW4PVjxzL7CzN8EJ34+hjRRJuWBAMXKl80hQb0s8IKoP6o3wRqOVKjVXFEily
	 hU82ZxgqQ/P1C41hBW05km/X/qOKETvhoVQaS3z0z1aWNORP7Jr6eJNKcZtpYNsMSYgwv
	 f/atv9y2brzpJa8r44CMPzJ9ZLnoXtUjANXUzCyEWnkGmXQ1/w7cAjNjMxIKiWxKFu5GT
	 tEvTUxa3/QQ1KTfqrpu6cDWCM3Zav+q5Qw78euKmJniECrvaiV95DJkWkJQdshM65mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hj-micro.com;
	spf=pass smtp.mailfrom=hj-micro.com;
	dkim=pass header.d=hj-micro.com header.i=@hj-micro.com header.a=rsa-sha256 header.s=default header.b=NMQhMKWV;
	arc=none smtp.remote-ip=210.79.60.203
Received: from mail-m60203.netease.com (mail-m60203.netease.com [210.79.60.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C9F606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C9F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hj-micro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hj-micro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hj-micro.com header.i=@hj-micro.com header.a=rsa-sha256 header.s=default header.b=NMQhMKWV
Received: from 1clarkelill.hj-micro.com (unknown [122.224.241.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715f2c3f9;
	Fri, 18 Dec 2026 10:40:56 +0800 (GMT+08:00)
From: Hongnan Li <clarke.li@hj-micro.com>
To: ben.horgan@arm.com
Cc: james.morse@arm.com,
	andre.przywara@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	srivathsa.rao@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	gshan@redhat.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
Date: Fri, 18 Dec 2026 10:40:55 +0800
Message-ID: <20261218024055.3550-1-clarke.li@hj-micro.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <c7b274b1-1fe9-487e-aacc-9aeafb2ee8e2@arm.com>
References: <20261126020029.686144-1-clarke.li@hj-micro.com> <c7b274b1-1fe9-487e-aacc-9aeafb2ee8e2@arm.com>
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
X-HM-Tid: 0aa2870624a309d6kunm38f3165b57fd1
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkgdVkNJTUhITkNITEJLSVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUlVSUlPVUlPSlVIT1lXWRYaDxIVHRRZQVlPS0hVQk
	JJTktVSktLVUpCS0JZBg++
DKIM-Signature: a=rsa-sha256;
	b=NMQhMKWVakImIvbOiqQ4JjvHevRdsMOhRP3ceTIISjOElEBJxAlqzkqAo2pUQG8fksNFcw9rhbnou/SycWiVpsnBzVWTtxtWCfefcfbbucGz1dpuJ025qTZ9OS4fSAHAvp5AfE5lLft1RqQCBKzdQv1yW9agyCyqoO57CQzCA/U=; s=default; c=relaxed/relaxed; d=hj-micro.com; v=1;
	bh=1RCciycrN4yR61XFheZogM0NSLykzhfb8LL16r1f/68=;
	h=date:mime-version:subject:message-id:from;

Hi Ben,

Thanks for the reply, and for keeping the list in Cc.

> Do you have an existing platform that shares an error interrupt with
> more than 64 MSC?

Yes. Our arm64 server chip has 128 cache MSCs sharing one error
interrupt in hardware. With the unmodified driver on a kernel
based on v7.4-rc4, registration fails at the 65th MSC on the shared
error interrupt:

  mpam_msc.195: error -EBUSY: request_irq(58) ...
  mpam_enable_once: Failed to register irqs: -16
  mpam_disable: MPAM disabled due to Failed to enable.

With a test-only workaround we can see all 128 MSCs attached to the
same Linux IRQ in /proc/interrupts. So the >64 sharing is a real
configuration for us, not a theoretical case.

> Have you looked into changing the oneshot mask to a reference count
> and allowing more shared ONESHOT interrupts in general?

No, not yet. I will look into whether replacing the per-action oneshot
mask with a reference count is workable, and in particular whether it
can be done without changing the semantics for existing shared
ONESHOT users, and report back before taking either approach further.

Thanks,
Hongnan
