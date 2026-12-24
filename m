Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103250;
	b=ngMl6X8W17lsONTF6KcotGfec/rTeUGz/9nIUY44hlrYehQ6UGmVGmtnVEHeQMwkyMLP
	 dC4UZlw70w6EjQaIH+oUBt5pCUEqPJC6f9NdbIXOZLK5QJDcpW9KCpTkLrp5FdtK0T1ZK
	 2k8cwgkNeqlTSHRg2BGWhJ/KcD54Xo6wuxUD35Io3xln4sHGxOWWAN5wC31nplhd65gM2
	 09Eff/ZKquCI4mIFyqDrhjOIUKoRltSk02vuIURsHJPJ0hCsZmSFn1EvSqhIAhQehVOV2
	 a49x670+OGgNYXjDK4PjHPBIF8/E9771mgCTqCJYJ1H2hDDcfG46ONqqqXk3WE45fkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103250;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Ye8AlvKeqEQMGvLlNprh00cNqOdG2OP+AQd4Fj50/wg=;
	b=xrcPBovigxIHevxnLjBOh0/O3ZulM0lPmiudbaUETPIdCVkwIB64/N4Tg9nTfsjKzx+L
	 bKrQua7Q1r7qHTumlRomjnmHnzv0FRsdI3TZ5Omw3VVRHD7pv9IgvF/SrUBrXcDP4gYMa
	 tq1HlkETT8n785O46GX2Vb3VHFFra0h2BkGBH8pgggatFExuQ1oNO89M/sXIcll5Hm8w9
	 PEUnR2h+44pW9G2eny7Ad6aW4HYMpCgpeOYVA0UcWb3gAIjr06EW+U/9zoZ+7mFtlRalW
	 jhA1JgWy4YlsloL6+27Sta1mdBKc1dv6BvieBEPutseZ07PU5qCb1QOrhF1jCwc2jxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kUOKb8eF;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCF3606A31A;
	Thu, 24 Dec 2026 09:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kUOKb8eF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=Ye8AlvKeqEQMGvLlNprh00cNqOdG2OP+AQd4Fj50/wg=;
	b=kUOKb8eF/frP3QEopTcg0BAiSDQn9e4T7iToWq/eM9zTP2E8HD5Ib617OfDDSf
	VRN1DxDqWUKIkqIPTeacE6PpOblt/EZO+5BNZLAtH/Ufp9ND6q3iMK9ORPofm/de
	PfuAg54FcYKrzkFpFXFXGbOp1K1cag3QWomhO1n2mzaHA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3Rx6q4CxrrvdZRQ--.29132S2;
	Thu, 24 Dec 2026 17:06:51 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] e1000e: close interface if reopen fails after offline self-test
Date: Thu, 24 Dec 2026 17:06:50 +0800
Message-ID: <20261224090650.230714-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179804091342.179043.97271594620538072@kernel.org>
References: <20261220084649.83189-1-zihengw03@163.com> <179804091342.179043.97271594620538072@kernel.org>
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
X-CM-TRANSID:_____wD3Rx6q4CxrrvdZRQ--.29132S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7JF1xWrW3tFWrGFWrur4rKrg_yoWxuFbE93
	WkCFsrJ3yUXrWYya1Skry8ZFZxtFWUuryjqr1vvw10qrW5ZFZ5WF4S9as3Zw1vva93CrZ0
	kFWrZrZ8Gw4F9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUPfHUUUUUU==
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gtImGss4KvGcQAA3O

On Wed, 23 Dec 2026 15:48:33 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] When e1000e_open() fails after an offline self-test, the new
>   recovery path leaves the PHY powered and the link possibly up, even…
> - [Low] The patch has `Cc: stable@vger.kernel.org` and `Fixes:
>   d5ea45da1f04`, a 2016 commit, so every maintained stable tree is a…

Thanks for the review. I have sent v3 as a new thread removing the
premature e1000e_release_hw_control() call and setting if_running = false
after netif_close() so the existing !if_running block resets and powers
down the PHY and releases AMT control, with a backport note about
dev_close() for older stable trees.

pw-bot: cr

