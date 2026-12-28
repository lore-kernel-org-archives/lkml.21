Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490725;
	b=lVJBCaupoHv1gVhJeqb1+TqaMB1xwRUiWEHRIoUWUK5hzApHbhJdVdC/Xdo+WQqIglKV
	 XNnKfxzQliaEIYkuVqcIimaz8yovIqLFbUiTjTG/j3PP6cICPMgee27ODAg06P1543MuA
	 23bsMgHASsnOAi7mfJ0gQPphYDlocZ+BGgfv/agbuRhbuuIzxmhOQeXCD4l0H+GRis6D9
	 ohOGfjasRv/32ZBsxq8SHLuapnd6BXHfw8PeEPidMHaj3p4jXjwUbqM1kstWbUCiwMhxo
	 nI90wGDXUV2vq8xp8TGSd2LMAvy8LauLfI/EFEbc5b4WsOX2V5+gWPevaKbpR4AsrgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490725;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=6g2S/hp2KEaXoI8s1dcWmoPk5uYr9gFJfyG7nQPWJtc=;
	b=MDTIHKt1xwPpfK2xH5PL3gCelAOAyZeKEy8Tvzc0DWL/DLKz9VcXiassfpzDWAJ8KHRg
	 eGKXOYjwflAsXpVhTx6ACv+XOijCQmiVmzc01SymE+WAL8+84+BOPRKM8b7WmA+TGAp2g
	 0wlvDyFHFXjXo5HQd40mcI6vCWmYx6zlwWZ3NNhaMlLO164LiIVA8KXo8JPY5lNFbknKw
	 FJiyW1BYXZ5XX5CWKFQNZoK6tzKcMfRfZCKQqq1ah2pN1A7l7g4TsRTncexrQd8CPU2ef
	 k/PLfa3JZPZR83pkKZf9eYR/mztaFPgRaP8bkDmZCD4lzTVqo7niqcVswzK10jDJ6vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=AwXVl5iD;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6029606A31F;
	Mon, 28 Dec 2026 20:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=AwXVl5iD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=6g2S/hp2KEaXoI8s1dcWmoPk5uYr9gFJfyG7nQPWJtc=;
	t=1798490724; x=1799700324; b=AwXVl5iDg20CTwDfWHCGbG0Mxbsva4jDqhw3BPMEcUgEKB2
	PnJOL7oNYQ9nKuBSTpUh7njmnY/BagUoYk318gRQuXGNINrdbhmZrcvM/u9l+dYVCtDuteT1AW/FN
	nLgWB79e9fS6J5DIlfoZUlEBv1aMDCjFl+6uhrqNw7Ee0SALfI6i65TxZDdl/bCh461WHnG2O9F7U
	DM+dDJPNitkJ4iERJgJk+PUtTFYvib7rbn+yolHXDIWJ+FoYgs2e68RvC2VSJFd6xW9/F/VxaWlbE
	JjwPoaF8gmXXovMujM37GStXRDuZHuk0MQOT5BZPIYnH5UyEBm88Yy0BOVksMywg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiHaq-0000000Ej6B-1pNO;
	Mon, 28 Dec 2026 21:45:20 +0100
Message-ID: <f14c47d875780e8ec042464bf154aca22cbc7532.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: cfg80211: add SMD Transition
 offload support for driver-initiated ST
From: Johannes Berg <johannes@sipsolutions.net>
To: Veerendranath Jakkam <veerendranath.jakkam@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 21:45:18 +0100
In-Reply-To: <20261204-smd-offload-v1-1-57723db3ba95@oss.qualcomm.com>
References: <20261204-smd-offload-v1-1-57723db3ba95@oss.qualcomm.com>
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

On Fri, 2026-12-04 at 14:02 +0530, Veerendranath Jakkam wrote:
>=20
> + * @CONNECT_REQ_SMD_SUPPORT: Userspace indicates support for SMD-level
> + *	(re)association to an SMD-ME (SMD Mobility Entity), see
> + *	%NL80211_ATTR_SMD_SUPPORT. Drivers shall not perform an SMD-level
> + *	(re)association if this flag is not set. Only applicable for
> + *	cfg80211_connect() request (connect callback), and only set together
> + *	with %CONNECT_REQ_MLO_SUPPORT.

You should read and understand the code, and specifically comments, you
generate with an LLM. It made up things.

Seriously *everyone*, if you don't carefully read the code you send to
me, why should I even consider it?

johannes
