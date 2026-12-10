Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943089;
	b=aTpuRCCxaK5k5X7jgHKwYAVjhskQ1dlaaChGAWP5m6GMpIarEF7Qhf5Wlz0hsHqs53Nv
	 QCbVvfaFQ1yc/qirHfc4m4b/Gz4jGptFqaAkrDSTTL/sqFwWezmqm3rVEVZJxQFQfeKx5
	 NgULtnEZLa0UrdlmbH3TKJoWw3i5rHs/2KNn2h3W6k5e7gOaG4RSIP/gfGesw6/u1cg10
	 JlhzXmqoaQyzVQZULi1zmqnfX1eUNk0Uuf2SE2DrL0wwXv4yuazLF+S/m3xdsjm098RoE
	 HLScISe6rBY4QpqHSz2RbnbzHiBB9h/d7tAy4y2gl3K1MdEnejX6F1Ip6DpMjsNa6ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943089;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=4n+y+NRJa01eZTQznXJpw+NdSmqTJ84bDVoLt5/WiBU=;
	b=0O88Y5pVkMGlFsvB1AHD1NhbVX82CVithv51Tvtf723WvH7dknASTcaV9vlACvoJiU/B
	 Uh9Fzy3l7R1Sdp4vRPDTL0LHiyH5FAnQk8PJRyzxXOFJljwlshTAjGXN83ru6PNs2JOpr
	 8N5xU0Grg7plHd8wau2Cz7CwheGaygefeLp4euv076V99anMw7/f8bPfpUQ4FygwMbX14
	 24PXQv6iVVrz6ghYMwa0ZUAZ64CYytc6F1jqrgWK+aYR069H3Fk72NiXGzLEB/FkWEHqk
	 9iMAMGZqXi0Oguh62B0aPwy23VReDF9lRSEz1jNPQNKULV9J7PcUEzi2oMWeS3NxKww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LR+iWml1;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A73F606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A73F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LR+iWml1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:content-transfer-encoding
	:in-reply-to; s=k1; bh=4n+y+NRJa01eZTQznXJpw+NdSmqTJ84bDVoLt5/Wi
	BU=; b=LR+iWml1A8UPaQq77kXQMbMCiSNStyN2F5t2BUDVvvcUM2g1OyuXAozrr
	Gb0yv3omXKqhiiQ5IPNsaiTQYMyXRQGTCGuHaplddJ4bI2KuWNzdS2ZOyzeeFyrm
	yTeSiKSyFFyya/73st+ZH7UIjTE1LwoN4UPk1lW+BYBoQ1R2AHdC2MiaHwM6uwVx
	sZX+JAoUvJy1za84Q1zvfrFGi4tQUJKxPheELZGCI58+eyE07ae59GEMWVwXaf5Q
	2hFzn2HkTqrJ8SzMatiiZCcUmnMtdIzbhlB8hbEgNBLnALen/VBsUi46yzCLEdKq
	zAIBL1woA/s/tKmnOIqd/wATYzsuQ==
Received: (qmail 944136 invoked from network); 10 Dec 2026 23:51:25 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 10 Dec 2026 23:51:25 +0100
X-UD-Smtp-Session: l3s3148p1@W99Hak9i1pkujnuq
Date: Thu, 10 Dec 2026 23:51:25 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Benjamin =?utf-8?B?Q2Fiw6k=?= <kartben@gmail.com>
Cc: Till Harbaum <till@harbaum.org>, Andi Shyti <andi.shyti@kernel.org>,
	Fabio Baltieri <fabiobaltieri@chromium.org>,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] i2c: tiny-usb: add Zephyr Project VID/PID pair
Message-ID: <axss7cRmeGkEdtX5@shikoro>
References: <20261125195236.95816-1-kartben@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125195236.95816-1-kartben@gmail.com>

On Wed, Nov 25, 2026 at 08:52:35PM +0100, Benjamin Cabé wrote:
> The Zephyr Project ships an i2c-tiny-usb sample with its USB device
> stack, which turns any supported board into a USB-to-I2C bridge. The
> sample implements the same vendor request protocol as the original
> i2c-tiny-usb firmware, exposing a single vendor-specific interface
> with no endpoints, so it can be driven by this driver as-is.
> 
> Zephyr in-tree samples must use the project's own USB vendor ID
> (0x2fe3) rather than a donated or third-party one, and product ID
> 0x0013 is reserved for this sample in the project's VID/PID list.
> Without an entry here, users have to bind the device by hand through
> the driver's dynamic ID sysfs attribute.
> 
> Link: https://github.com/zephyrproject-rtos/zephyr/commit/281b5743d183
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Benjamin Cabé <kartben@gmail.com>
> Reviewed-by: Fabio Baltieri <fabiobaltieri@chromium.org>

Applied to my for-andi branch, thanks!

