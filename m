Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498261;
	b=Mvzvdh2ZC+1MUbEGLPUugZMI+HrK0kXAEiKFDTz5pPKivV/kkm469IcznHnFS1fIYMqo
	 o/WSKgPEBCq5G86lczPBRxegVRKYh9Zh2GipY24hhkyDBtQzBRiuNbwp90B6+bV3KSIdp
	 kfKzhhJUDkMH+xewrfQmQ9Sf5U8yXw9muSsFWz8qIZ6op0XDurjS0HWpU4nOzcOtX+HCh
	 hhuRgtnE4W7RgvLIGJTY9XzGxGwZmkRiEn7crv9El9vObWUmojOdrHLDCD4KN+UegwVnr
	 VR48Q80FqxjDl21vtSC9Zs/DF4cThw2q7MKDUy0mMHFM9zRB+wb7KPkDM5ggw3wtA4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498261;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=PyihE9t4KJ+2Krc6e1zqAKg9hxRmGBHRk2dRUNH3l9I=;
	b=nyRrBUjy4PcVt4n1Q3RMY5MRhYzP1r7gtMqHE8bHzc0lomQ/+CJvAXzvsGyfJW0Q9Xrf
	 hPlkaj+06BeEI6j+cCNM4OxagGv5UKJJeDxfHdhWhMzkAQX8+MmwAXGJHR0lCz0Vz9byi
	 oYJS8k5/351Iza/SgQK8aNMOT1yacmpG0rmPlqD0iXg+o8VMInEEBExA6fPZGmCnpgXhU
	 /kaRTBJnDOosCXLU8qHfId+GRqCW39zDEwZdLQloPRKUf6iCGvz/eHeg9+jMn5MPkfxPo
	 agKD0Pg96Hx6o5TZakD9ONH1mS3o+obIR3iv5pee1PU8g7VztMfQEODn6W4waglACnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=IjAQrWxL;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38295606A31F;
	Mon, 28 Dec 2026 22:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=IjAQrWxL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=PyihE9t4KJ+2Krc6e1zqAKg9hxRmGBHRk2dRUNH3l9I=;
	t=1798498260; x=1799707860; b=IjAQrWxLHc2S5wd4ocP4bLsQN21ld45LUeiEMKe3Ij6LKsE
	vgz+J836o+hneYmFcRZiP3qeeU+D9VX4K9mhIbfHSdB8csPhP8zmpJlQcsVlIs9XJ1u9f1OAN5X5E
	BQqXyGnCEpmBgCZ5zUohAEaxLZaDLRPxlLsoimjWAFtfxZ8KtCgRC1gQysb9eQvABWPiBz8pWnxJJ
	tkXz6N/hoU93jFu6+75+TE4DQ2aCLXTBGLpkcYs/ev3XO2T41rzncX1QhCIyNsF/bRUk7tH9ARyTv
	wrDEIpjO0WT47qZrwrCBVQ40jsOO+S0q+i4i9OYBJbZ+aeLuShCA6ADbueW3S/qQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJYO-0000000Fk0g-3Sq4;
	Mon, 28 Dec 2026 23:50:57 +0100
Message-ID: <86b8a5beee4b811ac38c53f206288247b7e77e27.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 08/19] wifi: nl80211/cfg80211: pack ST
 dynamic context along with frame
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 23:50:56 +0100
In-Reply-To: <20261202-smd-v5-8-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-8-1b020be65c7c@oss.qualcomm.com>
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
>=20
> -	msg =3D nlmsg_new(100 + info->len, gfp);
> +	msg =3D nlmsg_new(NLMSG_DEFAULT_SIZE, gfp);

I guess we could keep it smaller for the non-ST case?

nlmsg_new(info->st_info.ctx ? NLMSG_DEFAULT_SIZE : 100 + info->len, gfp)

or so?

johannes
