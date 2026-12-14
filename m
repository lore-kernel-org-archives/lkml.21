Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=25BHEeFVMagFJZ/EZ0fYZ5aCoyfUMyCYI/u3vihqPnRpu4xDbiXSM8K1v5f7oY+WtJYn
	 PepEjuJUoVVbU94yZoBf0FZLBOyqJhz7XxMdTVJ/yHSbPbxdrHfWGpMBjWgPNC9TNUQXe
	 nbuatTxMbJGUVFhLtedzKesVYv2BP6MS6JRvw5aaBVAQrpkp2umU4ZdoLbaK8ZlL8uJJe
	 w5iXP5DQklRS7Vl0q02r6SPRHl/2Yd891gL93oaEAyNWdrLeOFFfo3LEhDlAarhl6gEgl
	 7DCZurvzNg8evlC2dKtBI/VsaIB/GIdovUSRElOBolbtCYOboWXJ/jlajQz/4xi8kEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1QSiirqGZok8n0eI2b6tjwmZ/3iJjrw2QOvtZGZ4AGw=;
	b=Pj/fm5euI5oSN1w6B1/Ff1Oldc/xNZx3FusKqJWyWpPKUAo5Ib3W3U0pYIf8BSNHjZ28
	 fVYFkIYFeeSuwnJwZTtQZKmsWBQhvx80Z7JcYHz0eg0MCHEtpb3U+TRI8+k7Bq/yALbIO
	 5deuKaUKDVZWc1fzoKyK7z2K1rSy1BISsKd0v10YEbtr7GMhjWcYqjvBdTQTD6X/krC5z
	 rhAslu/2WXxK/aR5qZufinDVHcV7lhvsS74KzNrMwO0pRcbFljtczGCPcpN35M9WMdpVM
	 MCPNvQi7Fs70KwiPzxSKCAWodwOuETDGiqur3W5Uxj+2a409MCVeA3Zy+vA67RCAcWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="glugrB/e";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE6260A2608
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE6260A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=glugrB/e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259121;
	bh=1QSiirqGZok8n0eI2b6tjwmZ/3iJjrw2QOvtZGZ4AGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=glugrB/ecBI18GO5sKwI9P1EaWVtNwJyAbpAEzoIFz0frEZIwDiudkimLpMt5+fKS
	 fNSf/Vm3gYarxUJNS7apS6gVZa02GSl9wt9KuqKnaGp6LRGcog4LbeQpCuzzbVQUkO
	 QIJxHEMavXv81EeZyDjJbn2vnX6nhPLIsV6xiAiN+vA/JK2J5HHaVfsArn2fGLK/l5
	 qweD4/gTHBxhdpb6UrfcrvbZyuqcDtLbmS+TdfVv/EVPWPQ6cMLCRB5EfjLuWgpvcP
	 tjg92pYsbk5uvnxjIr2+bxdhGnvmMSnNut4+qdvk+mMAJweoFcSBwZlXLGLgVpozOO
	 YZKwOn/9Vo+9Q==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP3fTzzgNF;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 43/58] sched/deadline: Check the runtime of a task that comes back runnable
Date: Mon, 14 Dec 2026 09:38:26 -0500
Message-ID: <20261214143837.763930-25-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264216@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <e6088c93719acc3a1f5c2e8f83f0c900c9fc4393.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264216@kernel.org>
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

> Can keeping (flags & ENQUEUE_CLASS) here cause enqueue_dl_entity()
> to drop the runtime debt fitted by dl_setattr_period() later in this
> series?

Yes. update_dl_entity() works on values scaled down by DL_SCALE. On a
period that dl_setattr_period() has just fitted, the rounding can find
an overflow. The check then starts a new period, and the debt is lost.

In v16, patch 48 will run this check on dl_new_params alone, and drop
ENQUEUE_CLASS from the condition. A task that comes back to the class
with the same parameters gets the flag set. __setparam_dl() clears it
once dl_setattr_period() has fitted the period.

Thanks,

Mathieu
