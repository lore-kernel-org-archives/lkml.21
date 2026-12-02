Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249126;
	b=k4e3JjkrNoeSXaXQnqLezj7W5An8zUWv5QYw7vEZd/S4sKzmh1voDMKvHDpAqPmsXVR9
	 TkBY5h33ypDNvd6YuMa6ECV4do7bwGS/8IdqkHqNgHcM5VcnFsbMtC1JRX6mB640HoP4A
	 Je6F+KkmZwF+5KAdvQrodanpqnkfvJkaDE3I590hmRjOKDmSaLPujnm9ZtaPeqxabpG46
	 GJtepk0jPzz3+q18/qyk5xMRkn7XG9zw9Lo8/1Ok+i9A2AL/luUYHmDzRfA6UYZZRLTqm
	 v7/EwhfULH1dyQk/L2OMkPT3gCXEX5mgmlibS+0dcThruIjVxO1vOgOm+8xLrdcKq0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249126;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=7LjW2eNkJoGtO0loXeSE7x9hTDj60pirc4CXESs/ZUw=;
	b=Uxrf0sM1WLOOPCzu3TiKYL2INm3JUb/6iuVkRsASnCAUt/W8LkXeR98lZXARO8uh2xDb
	 rMmKnMnrbJBTVI4i9A8NpoNXl0kFVGP3OkFQ6YRwMQ9H5+R9POPv5ruB30JNiFkKP+SWD
	 ZscNv2Bu2CVGJ0kZujYRApE10lFO8di5vbOqCO4Yo6VNteP5HVMk3ZvmiE3ISlgifccDK
	 iWU22V6VGvKcDpCekVl90C8O/EaTZd8GcwX9V8G8crg5fus1Gjiq7FVUs9+24lT6tWhOj
	 CCB0id8Vux2dH/1TJoSt8+hNbaRDsc2fGkl4s9ja/twzxhXnhTHhJTmZrJSProQPpCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VAdbpB85;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5093C606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5093C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VAdbpB85
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 92E1C4E41850;
	Wed,  2 Dec 2026 22:05:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 475F06075F;
	Wed,  2 Dec 2026 22:05:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A3D211EA1DF4;
	Wed, 02 Dec 2026 23:05:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249119; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=7LjW2eNkJoGtO0loXeSE7x9hTDj60pirc4CXESs/ZUw=;
	b=VAdbpB85Ppl5vXUpd44YAcMO3gi+0wfdASpCm3xY7/DSLyOMkmRdFZDphOu0r8qVFufw1n
	FrMGCxCVCCKDQHArt4FWQR7y97qnHzrKO4KHQIB9VQ0o2X1Nd9IWYL8tQiKVnffD+vVzzh
	QyuehaqrL2wDwPwrAz2rBch784ey8L0CFmPUaVVU357GDVMmkXZ59nvPGbDxibHR7x4OHV
	knYTaQFbZTxvLFVI9KpDzVAvgPred7qQ8S5l6hbBNHQUAFru857QE8cTPF9tLTvjDZ7Sfp
	2SjujDgRfPqgmlRLhhTzko7vQLNsBDqC//HsQwY+o8hOy37ayxxEgVrPnqUxsA==
Date: Wed, 2 Dec 2026 23:05:17 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>,
	Shubham Patil <shubhamsanjay.patil@amd.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	linux-i3c@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, meaganlloyd@linux.microsoft.com,
	git@amd.com
Subject: Re: [PATCH v3 0/3] i3c: account for controller transfer limits
Message-ID: <179624910432.687852.5466388686639944728.b4-ty@b4>
References: <20261124060651.1987454-1-shubhamsanjay.patil@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124060651.1987454-1-shubhamsanjay.patil@amd.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 24 Nov 2026 11:36:48 +0530, Shubham Patil wrote:
> Targets advertise MRL and MWL, but these values do not account for smaller controller transmit and receive buffers. This can cause client drivers such as mctp-i3c to request transfers that the controller must reject.
> 
> Add controller transfer limits to the I3C core, publish the independent DesignWare transmit and receive buffer depths, and make mctp-i3c use the effective target/controller limits.
> 
>  Changes in v3:
>   - Rename controller limit fields to max_tx_bytes/max_rx_bytes.
>   - Use FIELD_GET() and a u32 variable for the RX capability register.
>   - Use sizeof(u32) to convert FIFO depths to bytes.
>   - Add the DesignWare databook reference for RX_BUF_SIZE.
>   - Shorten patch 1's commit message and update patch 3's subject prefix.
> 
> [...]

Applied, thanks!

[1/3] i3c: Add helpers to get the maximum transfer size for a device
      https://git.kernel.org/i3c/c/5d498156ba9d
[2/3] i3c: dw: Track the transmit and receive buffer depths separately
      https://git.kernel.org/i3c/c/7580c0588b4c
[3/3] net: mctp i3c: clamp transfer lengths to the controller limits
      https://git.kernel.org/i3c/c/12b01f08bfc4

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
