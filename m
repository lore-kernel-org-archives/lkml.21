Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532155;
	b=TrRorD858Pg9b5uO6zh8eEgwOiMeZHJevBrJybMUesCqf7Uw5F4TExAoKEyAHuUnR5Et
	 0c+Ko6KCeVwxcOVv4VBMRZMXSTKyc0+pkQh/eZhmoRC9JSwtBGVhhGfVGzBbLY4OO2iEG
	 GqDdbX88DyuaCwWpouyqu7zNJrmUIX5ZKvyX60x3EcB1SZb6a1dy0VJB0eV72clfrIDwb
	 vM5NLsuwuPWBp03JNFwACyEdEeahYSjOhdZHD+BkHeKsAwnzhNypyz+qC44w+iC15grF5
	 Lx44Rub6YdZ6hfDJbqUuvl5IWxirLhBNt7iInyN3FAxqXfW1jD12ceZe07Zh/J5KCDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532155;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=MnzVxtkjM0x0Ow5bftVvxfl9nQU3z8ied+GfVsFScjw=;
	b=EmqKQ+Vw7tIWPe5YlKKiqiBfP8XoDc5vgVOh58+zUs2ypiXgIWbyAvSMlnZa/BaTCTjQ
	 g4m0k7GMwhH8wIN+A4H+tpr4JuAZMuypP293Z8MSq1i+iE+yy3Hfm6nKudpKKHgvbOGVm
	 Sa4s7XCycOWL7oKmk8cVuzfISnSZvKlQAFO9D3QdxT1NetDeuS0Ut/DlG852C7oOx/qFt
	 AJppZbGE242rQRos1eoF6sYQtVPDBjSU4pv4wa6lLFcO8smHwTMnKQO7vL4fu750gYgVD
	 NzS5GlLni1Ogj8RWWYInAG9IsxEXzFEFEsS/cCVH/qTVheAJPoVar6yKeYGlPqB/Bww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=XLwW5jhn;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E256606A31F;
	Tue, 29 Dec 2026 08:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E256606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=XLwW5jhn
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jz5cb2bkfzLmdD;
	Tue, 29 Dec 2026 09:15:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798532143;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MnzVxtkjM0x0Ow5bftVvxfl9nQU3z8ied+GfVsFScjw=;
	b=XLwW5jhnZKWfIXH602DMrPyDHP+7U5ghtmanj4FzLOlCgkdO0TxDW8nlarQumKSuiBPCKR
	/1JSfADGm2/EqdhyhmuW+pLFqx+Kzemw4paaXIpw7cW4Y1yPOWJKwJfp2zjHHRB86GS5z9
	fSlhQcX1EI/cj/sT+BlZm4KwSdgYknoL5AoDjkKxugHwTV9LQlhpWPhMtruJqMDxka+hEB
	wxaulNBo5xe7BJSrq3sAqKipcaxrk+XBrw31V9Dm80lHlGgsrDbCq0yb5R+YzAMSim7a6p
	zhur8ZHWZLMhBoRnKuz4YnjB7pyJEgJ257rtQ1hao/s4oKcpQ12MTTOEwd2FeA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org,
	dsahern@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	antonio@mandelbit.com,
	andrea.mayer@uniroma2.it
Subject: Re: [PATCH net-next 1/4] ipv6: advance the generation when a nexthop-object route is deleted
Date: Tue, 29 Dec 2026 09:15:35 +0100
Message-ID: <20261229081536.52447-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227174846.GA24261@shredder>
References: <609eaf1082df24964e5ef91b4bb9b9ea356a028d.1797513940.git.ralf@mandelbit.com> <179772747474.3147.2724439761969435975@kernel.org> <20261227174846.GA24261@shredder>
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
X-Rspamd-Queue-Id: 4jz5cb2bkfzLmdD

On Sun, 27 Dec 2026 19:48:46 +0200, Ido Schimmel <idosch@nvidia.com> wrote:
> On Sun, Dec 20, 2026 at 12:44:34AM +0000, netdev-bot+sashiko@kernel.org wrote:
> > Would it make sense to also give exception dsts of nexthop-object routes
> > a sernum, or to flush or invalidate N's shared exceptions when any route
> > using N is deleted?
>
> These are not good solutions. Unlike per-CPU dst entries, exception dst
> entries contain state that cannot be easily recreated. IOW, it's not
> cheap to invalidate / flush them.
>
> Instead, for dst entries that are not stamped but whose FIB entry
> uses a nexthop object (i.e., exception / uncached dst entries), the dst
> holder can take the cookie from the global serial number and validate it
> against the global serial number.
>
> Then, any FIB change forces another lookup, but the dst entry itself
> survives since it's not stamped (unlike a per-CPU one).

Right, this is indeed the fix I was planning too, although I was
applying the rule to exceptions alone. But including uncached entries is
simpler than special-casing exceptions, and harmless for the uncached
ones.

> This can be another patch in this series after patch #1.

Since it needs the helper from patch 2, moved and renamed as you suggest
there, I'll add it as patch 3.

-- 
Ralf Lici
Mandelbit Srl
