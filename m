Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440221;
	b=SYF1wfWHZ11SKJNH1Fj2kJwQf+cWU/VzgHzdSw947U9ycn/lkgCA/xIOFeyZjw1ZfkX8
	 zvoQEGf9niGTQwuP1R3VOqdica9AvRMPuKLX1zIXxfcCnCVflT3Cc3AjfGMtNQoILVkHm
	 j6/DHc3398bSXMPLiKggEJGlheNyLayj9nSlD8ORpi83/cuyn9dk5uHkVoepkIFE4l8Ax
	 iB+d06oVnwL1zWYL/XUSt7/kjtNXYgn3Cyv88ea1X/JtdoPZwK4BkWmSTWsKtQFOgsGlR
	 4nMo2nZDz4N3i4ChISFsNPxmiys8yIscrgKtliKRg7m6r9lpwQJpVhyYUdkwU4ZbuAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Feedback-ID:X-Infomaniak-Routing;
	bh=9h6fhDMkvn2/2PKOI73f0paSQCqERIzQVwq95N7pTBE=;
	b=4n0BzBCAAgesQkbB+feshgQjbwSzK0ks/yYSP2U1w4WgHEkvH8S6ZidcmuuWXfFOj8EU
	 oAr7oUpc7u2marLQYkno6uypmCicdrrw0kTqTd8lORKoIff2fVlHl6qFzDtXmxSt5rzyb
	 O2xzd8S+RHXo4smf4qFKBrP2EXdI+aYEnXuYZ3+DxTpzBzdf7rBoV47blqitGW3zFuWvU
	 M0aDduUF9X+lOV/ZrfP130sXo5ZZpIVXUOWPbhMhALOqFP9DqNJAneAM3vPLP3Cy3GpnN
	 mVD/vpWMl+ESiu0FW/wWmkQeQkHey8llt5PLe8LwVcpi8bEFE7fFLjPZ37YXKT1YzPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=etik.com;
	spf=pass smtp.mailfrom=etik.com;
	dkim=pass header.d=etik.com header.i=@etik.com header.a=rsa-sha256 header.s=20210927 header.b=g4ln8BwX;
	arc=none smtp.remote-ip=185.125.25.13
Received: from smtp-190d.mail.infomaniak.ch (smtp-190d.mail.infomaniak.ch [185.125.25.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7157660A2637
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7157660A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=etik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=etik.com header.i=@etik.com header.a=rsa-sha256 header.s=20210927 header.b=g4ln8BwX
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch [10.4.36.107])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqKp03KfKz93R;
	Wed, 16 Dec 2026 17:56:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=etik.com;
	s=20210927; t=1797440216;
	bh=9h6fhDMkvn2/2PKOI73f0paSQCqERIzQVwq95N7pTBE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=g4ln8BwXQFZP5sccqvlAOPnUmFLcrAVHRICMXq3HIgXQTBYihYvC75dlAgDdQfwj8
	 VyWX6F7SDAqLgU9x2yc/AfUhbdWwUnswsD61Ta9qsFKtKGgv7h7ZHfn/rxbpXaavQI
	 RyL5LUYqLf75HchWiaOYrsF5HB71MJ9x04FHbvrY=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jqKnz321yzMSV;
	Wed, 16 Dec 2026 17:56:55 +0100 (CET)
From: Eduard Hart <eduard.hart@etik.com>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: use smaller DP rings on low-memory systems
Date: Wed, 16 Dec 2026 17:56:27 +0100
Message-ID: <20261216165627.123-1-eduard.hart@etik.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20260930165052.4998-1-eduard.hart@etik.com>
References: <20260930165052.4998-1-eduard.hart@etik.com>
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
Feedback-ID: :df975dad7d14b05:ham:e0a7e91052d2b43
X-Infomaniak-Routing: alpha

Hi Jeff,

gentle ping on this patch. It is the last missing piece for Wi-Fi on the
TP-Link RE700X (IPQ5018 + QCN6122, 256 MB RAM) in OpenWrt: device support
was merged there in October, with Wi-Fi kept disabled until this lands.
Since I posted it, an independent user has also run it on a second RE700X
with both radios serving clients.

Happy to respin if you would like any changes.

Thanks,
Eduard
