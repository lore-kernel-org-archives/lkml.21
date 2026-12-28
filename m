Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499679;
	b=b3OqEunF12zXiejDmzHHxQjOaQOcCo3fEWQ/LApWQ+SRz7iveQTg6HuWx/YvrH9Bt/AD
	 8ii/4NvucwXNOU8hR5yknWk1lD4a92nTMtMekmV4oIqYEW5B4a3UufE1xv7C98y5GldmO
	 TxYA6NzacFfv+SkT2oCtE1twr+kvNS/vpKKqkEtkCcAS7jVPZ/+Ah1j4gzx0nsWpEg5fK
	 1pEYLhHUA+n3JqyhNeE0x4uKkuI+vAT8cNHtEJZ2ibj/RL5MYF8jcKwkksqvUJ67zA/vg
	 4rT7GQIFS/L/LQ5SD0sg3bMsZTWlIxha7k2PqUKr1AmXMeOQUpDeSDfTrSlftLt95zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499679;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=EDyqLmYcKLOkY/EOrtcA6XssaZWPd7JzlKEQInXsd+M=;
	b=T3EWBYdtZVh+t97la4jL8F3TlR4rAj8YAJ8tAlo46TXSxLy1GxgMRrpwjZFTluIwwHXk
	 LXHkmOY6HiK2CL4UWo3el77HL0olBTi7v69Qc2I7s3suksLlA73Rt8gT7jDtgOYQ+8ToA
	 0c9OWeESrPw4f8NInfqGtYX39XlKxLTdiCReuOMvKJd7dZZpeo/H2J61iRI/ps3T/Hzns
	 i/u32ZXeJa6qiMbTgK+7sYrKBoQZOtRCJhHpt8pI0oCOrANX1qVDFg0C4qulKXqu5UucR
	 S7mXlY5pIEeSE1ijIwU6wTqC1qlg29ao+guYNU8i+ydWimmaORQFoz8QRXqYWNWzbag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Y6RmEcBq;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84A1606A684;
	Mon, 28 Dec 2026 23:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Y6RmEcBq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=EDyqLmYcKLOkY/EOrtcA6XssaZWPd7JzlKEQInXsd+M=;
	t=1798499678; x=1799709278; b=Y6RmEcBqk+818nVcP4HQGpp4cDOIP3M4rcr6JeFbRwKKJJp
	sNytJVV8EV4hP1y1/8pH8XWIhowcsxLcs2p3VmXtZSLtS+7KVLiAXaqaVT1piGp00CG6nv6NF/Wsh
	XMvPR+GKQhN8XMQSdcwbNO42POXy6MoLa1vOJFOkCywOvUShtlxBb5QWC2SrDkcx565LNNex9nnCo
	xrjeqFb0HnCUKVN67sWCQcUMHpgeOEYmdtQc5V9/zmeFtV05ml6PcTDroLk1sMGTlO/qYdiaTaqMR
	Czqxl7W/RzW7H1odt+McfJBOJvi/P14pvYWfT4xMdLoVZ1L6k+0JEA+NXsEBKWpA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJvG-0000000FuX5-3LKQ;
	Tue, 29 Dec 2026 00:14:35 +0100
Message-ID: <0f04c780950019c311f689606a894251fe6e3381.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 07/19] wifi: ieee80211: define API to
 check if frame is class 3
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:14:33 +0100
In-Reply-To: <20261202-smd-v5-7-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-7-1b020be65c7c@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Wed, 2026-12-02 at 15:58 +0530, Pooventhiran G wrote:
> IEEE Std 802.11-2024, subclause 11.3.3, classifies a list of frames as
> class 3 and these frames are expected only if the STAs are at least
> authenticated and associated. Define an API to check if a frame is class
> 3 according to these conditions. This can be used to filter frames in
> both TX and RX. The API simply classifies the listed frames as class 3
> and does not check if the STAs are in expected states.

Is this right? There's also class 1a (SA Query, etc.). I guess it
doesn't matter for how you use this now, and SA Query doesn't make sense
during ST anyway, but not sure?

johannes
