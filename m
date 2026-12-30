Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635602;
	b=Mk+EL0ZeLAtbNzf7VoNIuBgUBDTXLeYcs4k3VxzAutILT/2RExE3nBGX6KCuzv5SIZsf
	 pQCV31MCbO4+UsrOOi/SWdFAkBM8nVMsAgbtM801FFEPkFIcZLD9JoX8EBNNhn1asGiB0
	 gFAVyoMFtcmlnRo+cvkGdt9Y5n3FWXTZHZoQDnsitSJSBM8qIU5tCqwUT7eGLk58H3NIH
	 WuY1RAvF6EWvMAXE2aGduMhjMMaPweSDbVzXn+YF5AsuPOSv896pHxCrf5kKYz2aaLJ1k
	 qfjMRUJ6/qxPvY3/dVAx1NGxU5CtORsf+JCHCODeOvvRejfmjtuwO1B1SfytcLWIlvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635602;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=ewrRSW1FIvCIr6nFCyKoJceGKca4fhijlVsaa/kyxtE=;
	b=fiuGs5S6GWRhbtONDDZOgH1l06gzI9zM3Z3aYWNk9AfYUdgA+Xp8uVpHn0b8KU0IXi//
	 YcI4G5Lc5WqcSK9lNfLDhUO+8bPO5HhA1A8YXhf9HBR8mIyPFDGB6lnbyRdHK2FgPcljJ
	 PRu/MpUnAPHEpnkApTDMHb2KJsmGHZbfQUK7GwQwhgw//qSlqnc+mNslj8VR07sXTaE63
	 6C9tHrLcQYGKE0e//7GSIHM83IeBXRuhR96qDD9EYgGxfxKJ4UWEkyBXVUGtVj/i3cbPs
	 412q5NfO93FjEjUGCtFsl02XMO4L4YqswNQXecGUoDgTm/k+XpM+2jsIUuo1S18zSWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Cu+CFhMc;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1721E606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1721E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Cu+CFhMc
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c05c6ea;
	Wed, 30 Dec 2026 20:59:54 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ben.horgan@arm.com
Cc: james.morse@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	andriy.shevchenko@linux.intel.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH v2] arm_mpam: Fix potential per-CPU memory leak on probe failure
Date: Wed, 30 Dec 2026 20:59:50 +0800
Message-ID: <20261230125950.1743306-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ff25b6b2-f11b-42ee-9ab9-ee997a8682ad@arm.com>
References: <20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn> <fb3fb17f-efc5-40db-8b03-99f57f2dcd16@arm.com> <135c870a-813e-4d61-98b0-388988a6fa4c@arm.com> <20261210124927.180571-1-liguangshuo@mail.sdu.edu.cn> <ff25b6b2-f11b-42ee-9ab9-ee997a8682ad@arm.com>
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
X-HM-Tid: 0aa2c7091f4803a1kunme2847f039e7e2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSE9NVk1NSE8fShkdGhodQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=Cu+CFhMcdnlUR3AAT+H0aUGGQLC25U5gV8k///fbwtlPsd+AS8MlkFq0UFU9AWkiFu3RO5Lw7nRZ3ZV4Io+QbGrHQGgjQys+c/eFSGtPJ3P146dEzgZt63/FP+htDK1jM1ihMrE5vT9qW0HJ6s2YoO2mcclKiTYnHgf6HU5QiHA=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=ewrRSW1FIvCIr6nFCyKoJceGKca4fhijlVsaa/kyxtE=;
	h=date:mime-version:subject:message-id:from;

Hi Ben,

On Mon, Dec 14, 2026 at 02:02:17PM +0000, Ben Horgan wrote:
> I think you could see if we can get [1] reverted and so can use devm_free_percpu() in the mpam_disable() case. This
> could be a two patch series, the revert and then the MPAM patch.
>
> [1] https://lore.kernel.org/all/20251111144104.910241-2-andriy.shevchenko@linux.intel.com/

Thanks for the suggestion.

I have sent v3 as a two-patch series (CC'ing Andy and the driver-core
maintainers): patch 1/2 reverts commit 4d24145a7833 to restore
devm_free_percpu(), and patch 2/2 switches __setup_ppi() to
devm_alloc_percpu() and calls devm_free_percpu() in mpam_msc_destroy()
(after mpam_unregister_irqs() frees any requested per-CPU IRQ in
mpam_disable()), while dropping Cc: stable.

Thanks,
Guangshuo
