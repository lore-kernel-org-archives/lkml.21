Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999568;
	b=vxvD2EwjxAz2ikC+DQO5yIyxG9AcCMlMPVlBUJFawv52yOX7PJu/U+dRdx1EvnhneAgK
	 loj73cK87kbjeUPqVPsSkyK8um9Jhktmx2ZvZpOmeT5VBynL0AQPtFsOsJX9SjKlFL44f
	 mYag8h3pUGHcwO1+0StT5lX9YCTUAV7jIXOlZ5UtGQmtNwBWyXF8+Zmz0G2imq1wKxVfF
	 TW1xNZkUYu4nGLSeizK+S4HgsaVdN/vj8YE7vmOBj9TUCzrhjg7b0T4pQuMFX5zaeoaTQ
	 TADxihE79B2BtmA4nin4qAbyAWL3fOujgrCu8GG57a9e0n6ag0sC5K6Elj5kYibWkbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999568;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZjNFZ02SoG2GZspfsklnd+wkRvLkWtClbrNgk/4vfIg=;
	b=dqZF2/vtyzfeBHwFPnbuaKb4LGxZciVf1f2UcVEeUXQpYoMgv8m38irzZjA8Iw0sMmfm
	 4lwq1EF+fGJgD9n80VpTFvsi4r6ekfCK30ee7nQX+jeQNu05rMakQ8rw3hQaQlXSVcsgx
	 wMCXegBMv4UJmo5kig7ipM4otHDDKKDXv8OMuV9HYWiUvE1Bjuv1yFSQe883FUJwV4C1g
	 roWItc2y+E1FPLhQuLtM7hpI9SK621FgTIN7qLlwcIZ+fjKP0j/A7te8u5Abwat1w6mKt
	 YAqjQwW10q7rZz3YkEJ4BS6YTTMNuTSgGasMlNeWtTshSuULYX44fWLFc7Aqa8BOF9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="zlb/rkYC";
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67535606A689;
	Fri, 11 Dec 2026 14:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67535606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=zlb/rkYC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=zlb/rkYCZw/4i4gtHQ3aVHyuLQDFKOynrgWi9zzpskCV5KJZNn3M6RXSwaQ5kXZtGjdpDOYpXaStS
	 AG/51ndn9G1CiumVDN52TMpdJM9csqYsVhyiLXuDiSu0e2MjiZkDOSt3fMUhpg1PfFdtr38JXIN9cH
	 ARJLPINpx+czr/5o=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b1c098624e-246a8;
	Fri, 11 Dec 2026 22:32:38 +0800 (CST)
X-RM-TRANSID:2ee26b1c098624e-246a8
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b1c097621d-07263;
	Fri, 11 Dec 2026 22:32:37 +0800 (CST)
X-RM-TRANSID:2ee26b1c097621d-07263
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Eugenio Perez Martin <eperezma@redhat.com>
Cc: netdev@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] virtio_net: restore the receive filters on resume
Date: Fri, 11 Dec 2026 06:32:12 -0800
Message-ID: <20261211143216.5352-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAJaqyWfr1V21vrDMvur3sLeum=Jp7V87fikLAreGsJN-rveXcw@mail.gmail.com>
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <CAJaqyWfr1V21vrDMvur3sLeum=Jp7V87fikLAreGsJN-rveXcw@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 08:59:55AM +0100, Eugenio Perez Martin wrote:
> virtio-net needs to restore a lot of other features then: rx mode,
> guest offloads, coalescing... Do you want to also send a patch for
> them?

Yes, I will look at guest offloads and coalescing next, and at the RSS
configuration, and send them as a separate series once I have reproduced
each one. The rx mode is already sent again on resume since commit
123470748205 ("virtio_net: atomically disable rx mode work").

Thanks!


