Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333182;
	b=fZx3zQ+lGBjK6I6tjxmNOICJWzrS7d2ZMoyywOu8i60elXvCEXQB9LaLFwwfbD+6TlXa
	 fLQK2Hc1yvGf+8JHVN1ZnqFt1JfqzaREt5RuvjEOdtTlfe7/HZPj0LbTJcVhjaIjWDBgg
	 A/MVqzrVFwH6ELqZWpmfq1PMrBsvgAHZJAgwofW/apDh5u6GYpQD+s9JmLU9bl+0TgLH8
	 V0Y3i08ndMHH4lCAre/ung0f3niSrotrzi3scjsmQhaaL84Q7cS3pXA9XBfMuhoUA6q4n
	 3KXg0C51OYNUIjK3Ck4eP1XZ6OmWKsGD5DzVfKTyQx4MmYho428u+oApXDWvZYVndxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333182;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3MgrNjX+f90qGbytUv7yC/8P6TYPneyOr4kA5XojoJU=;
	b=WL+vcwQk81Ax1bPUjEmrJnCXLRTM8JUbzOBYdwjj2HgqeID1TJibSE+g8BeBapIlsDg3
	 31KX2FlhDKWvs704YETAiomDBuTv4ZCDIt286n8MzHyAwEqVSK7s8PF+VQcYzJuJ+c5G4
	 mmNMkFDf5vdAI7kmvC+jM3PrbT9n0RrxTLRljm9IJG9OWOtKqAQl1M1jSYFB6nxP9iUWq
	 aQxxVK2ZV2k3FU8vdUxsXISzVN7t+nYJEFlEdxRQBfkyfrOIPm7ELAbdqc/znSM2cEVfn
	 kGKlqbwVijBlY68556QiSOSxsFpmppsF6/FlqmZot++NNYZt8U509hCGTk6i0pbjJsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.com;
	spf=pass smtp.mailfrom=yandex.com;
	dkim=pass header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=cPc4PM3X;
	arc=none smtp.remote-ip=51.250.60.162
Received: from forward102d.mail.yandex.net (forward102d.mail.yandex.net [51.250.60.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAF9606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=cPc4PM3X
Received: from mail-nwsmtp-smtp-production-main-93 (mail-nwsmtp-smtp-production-main-93.yp-c.yandex.net)
	by forward102d.mail.yandex.net (postfix) with ESMTPS id 78A8DC010E;
	Tue, 15 Dec 2026 14:12:52 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-93 with ESMTPSA id gCW1Y6HWjOs0-trL9g5D0;
	Tue, 15 Dec 2026 14:12:51 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
	t=1797333171; bh=3MgrNjX+f90qGbytUv7yC/8P6TYPneyOr4kA5XojoJU=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=cPc4PM3XNfXBY9YQu9xUxPV9izaNpcpe6Jh6WGoggtzFbr3fwKegmHYNSU7hB8NaH
	 GgDD/lJicsBzm0oxDZMQ8z91P7iKyFdV0BxDzIvZk8fj2ZoqHkSsrMbP+Cd4Rm6anx
	 K1zM5xZAM9srqQEMDLBTB9zNgcYH3+K5apGaxv9A=
Authentication-Results: mail-nwsmtp-smtp-production-main-93; dkim=pass header.i=@yandex.com
From: Alex <xnderv@yandex.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	xnderv@yandex.com
Subject: Re: [PATCH v2] drm/nouveau: idle the channel before destroying an engine object via abi16
Date: Tue, 15 Dec 2026 14:12:41 +0300
Message-ID: <20261215111241.20021-1-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261023152332.9420-2-xnderv@yandex.com>
References: <20261023152332.9420-2-xnderv@yandex.com>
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

Hi Lyude and Danilo,

Could you take a look at v2 when you have a chance? I checked today that
it still applies cleanly to mainline and drm-misc-next. It addresses the
Sashiko review of v1 by draining the channel's scheduler before idling
the channel when VM_BIND is in use.

On my GTX 560 Ti (GF114), I saw two more Chromium hangs after an Ubuntu
kernel update booted the stock Nouveau driver on 7.0.0-42.

Separately, a Quadro 6000 (GF100) owner backported just the ABI16 change
to Ubuntu 7.0.0-43 and reported that YouTube playback stopped stuttering
after rebooting. We don't know whether that symptom had the same cause.

Would a focused VM_BIND test or any other data help with the review?

Thanks,
Alex
