Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657280;
	b=V8xertvCq4CBnDZOH92WarkuvyTmIwrwiI7td3R49cnDQlZKrukiXquNnuJyIu5zqkfA
	 UsNw4Lqn0l5z5PJElzXTXiYIPpYhF3WeNDFlq1ReuTSW+yeuCEFTGzm04FJS5sfW4x0iG
	 X1hyTcY4KwR7j4HtkU2LaRNq768fhWu6/w/h3wHZWlaENLKcdTngMx1z1u5L7Vf685Q9L
	 1k+1JNGqEGcql+3crSp7enl2ezZzDVooI0S+dTvHj5BXhcfyRfNvUxrNQJxxPCecjbab+
	 VJ08ZUoz9pO3NkEr5SISJZ6wwYA4Gy99odvT9wmtDjMKtulWTtgTZaWP2ix87LQbvig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657280;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vimrky1ieAARjSIWiTsFwb/IbyVL0svlDgTZCWeDtS4=;
	b=17cOYufHO2hiqPXuYypRQ5yBPwAgLI7S83eTd9nXXccoja8CZT4Tyew+mCYhjkETMOxV
	 k8b+yjZo14F3K04qzo+FQFgniOColSDr20KVKIRFjnhWAHrQYk47ETQB51elwn+l92Mmm
	 jwhNM4itub5BvC4j5hJvyUFk3KQvNAhtgOmS21Ls3Irx6SmRWbmPzcjxj3mT7XR/iuTbQ
	 VgVz9fdzilM1jEVyPH4aFeZjHvz6fbd2eeaYMqYJi7vk2h9dseAXCRVPAxEZAxq6jqVwR
	 +HEgxxTm+zFUz6iatzgiZ9x2n268umw5cAC7Fe1Cl4PzwYjuxiaxJev1kprTRLASoFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=b3nHZlUm;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1963B606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1963B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=b3nHZlUm
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797657276; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Vimrky1ieAARjSIWiTsFwb/IbyVL0svlDgTZCWeDtS4=;
	b=b3nHZlUmOPBMTBtJ6oQTkkNCxvBYPBkVgzVBxag4i2IoHKuCDJs9+Yo1/WNJ0XTUOt5ms/oeor1TSyho7thF0RtCqUR5RvdyDA+BEuvqozYB1DIYwvE45JcOl5nj2KY4Q6DX/EZ/x7AEoQVIjrIY1Fnlt2DR6HD0GOz9cMQikSw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHg5lpx_1797657266;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHg5lpx_1797657266 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 13:14:36 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: ben.horgan@arm.com
Cc: james.morse@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	catalin.marinas@arm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm_mpam: Clean up monitor after CSU NRDY probe
Date: Sat, 19 Dec 2026 13:14:26 +0800
Message-ID: <20261219051426.3287220-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ce804404-6f9b-400c-b959-801a627ff52c@arm.com>
References: <ce804404-6f9b-400c-b959-801a627ff52c@arm.com>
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

Hi Ben,

On 18/12/2026 09:41, Ben Horgan wrote:
> I don't see any real problem. If the mpam_read/write_monsel_reg() calls fail
> then a problem has happened in the MPAM-Fb transport and MPAM will be in the
> process of being disabled and so worrying about the state we're leaving a
> monitor in seems mute as we likely can't even change its state anymore. Am I
> missing something?

You're right that cleanup after an MPAM-Fb failure is not a useful
motivation for this patch.

I also re-checked the successful probe path. A later read can match the
probe's monitor configuration and therefore skip reconfiguration, but that
is still the same PARTID/PMG measurement context. I have not demonstrated
an incorrect value or a stuck NRDY state, so the bug claim in this patch is
not sufficiently supported.

I'll park the patch rather than ask you to review an unproven failure mode.
If I obtain concrete evidence of incorrect behavior, I'll come back with a
smaller successful-probe-only change.

Thanks,
Jiangtian
