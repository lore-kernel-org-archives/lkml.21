Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736601;
	b=qI7xgNIJiAEIkh6LIpA8QT/029ijdPacPoaJic3bC1Fb9cX7YsBhWSznVRinID7sBtfh
	 Z2pjPcFwpBZEAsvLGkQOXNlAFKc0RJxw8hJUSeOgxl0c7UXe3qxdIhylw9Dt2IUWQWUqa
	 t+9jJboltDsZDgWnmo3yePDfP9bSFDjfpFE6Oey6SPxUn7ugknVxhZv4Nr+MwrjPdSxEh
	 c+FgO4UWJ0F8cKU64cZoCh0koD0ONBPoJFxj4Yv9JQVJbtLa7HAooYkU4aGt+QPbpuah+
	 YlHuh1CX+I9oy/6wPwMKEYYVTHf5nhsMYOhSBcz3eHVg+IRhBFLwGYlC1J1BlLNKTMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736601;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=d3SnnfUEuVknBZVI4dK4LMTzsqd3SmeK5kCWbFIqSCQ=;
	b=tZ0DYrkgMJvA06feuYtr19nR7V4rr27jqAMdbQTLU+L7P8N7jaGqgPT0OpbIlSBtTSsA
	 adyJP1W8FXcMfgmXl8dhD3jPZKb6Xv/HkrpuUsk+9nBdmTYbCWlIqIUoPfmhDdJTIgQ86
	 VuEflR7TS5+o6AAmPRVJRIGdKGtKjkG0s2glLv0AcCQJCUsBzt7HBnRDpkDnUFXi1U2Q4
	 4hgSrU/zKoAZSUqix46wYreCjX5WJqb3t9X8oe0jCbdcThxcl1VfCestllyGxEWQpPb4D
	 VTz+2K3ttfCoIU/2AWNYOjkdKGmg1XfKqfPO1/bQb+oCWCyQSYnWn3T2WnOG2o1Wf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=QBcAjPtE;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD96606A31D;
	Tue,  8 Dec 2026 13:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=QBcAjPtE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=d3SnnfUEuVknBZVI4dK4LMTzsqd3SmeK5kCWbFIqSCQ=; b=QBcAjPtETpuQ38GrYsz7hHagLe
	NVSwrszgbmRMREcdP6Y9qqiqw6neulZxhQobZDzK1DwmX+aoEg4Hkr5cJNuBYxXTVhGdkLssuvRlp
	+qkHlc/lfjL8bhSgYob99bjlOAcstBkzH4z3PB9P/IQEXCGJwp2ypAd/YIq4pos/G6vX4W3npU/Yu
	WWuGsNBEuWoy43CwyKJBVRf8PogRP1s80gr8/eU/xSWB7oQPwBSOXu0OhHON4T4EfFDJ9ExX4pBwH
	jWOsh94NbNuFAkoYG2lInr2dXlJOyrnbquWJ+ElpKrtoDf0oNEU9kn5hlReSV7+Lew0WYx8GQiJzT
	Gd29oFoA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: founder@crepuse.com
Cc: conor+dt@kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, robh@kernel.org
Subject:
 Re: [PATCH v2 RESEND 1/1] arm64: dts: rockchip: Enable I2C2 on UNIHIKER M10
 V1.2
Date: Tue, 08 Dec 2026 14:29:56 +0100
Message-ID: <HVay8IgeRRCIP6PwgxTrcQ@sntech.de>
In-Reply-To:
 <179439927406.86676.11920437995901310527.i2c2-v2-resend-1@crepuse.com>
References:
 <179439927405.86676.18160135777424812496.i2c2-v2-resend-0@crepuse.com>
 <179439927406.86676.11920437995901310527.i2c2-v2-resend-1@crepuse.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Mittwoch, 11. November 2026, 13:14:34 Mitteleurop=C3=A4ische Normalzeit =
schrieb Mizuno Miotsuki via B4 Relay:
> From: Mizuno Miotsuki <founder@crepuse.com>
>=20
> The onboard resistive touchscreen controller is connected to I2C2.
> Enable the controller at the tested 400 kHz bus frequency. Its GPIO2_A2
> and GPIO2_A3 pinmux is provided by rk3308.dtsi.
>=20
> Keep the bus enablement separate from the touchscreen device node so
> it can be reviewed without depending on the pending NS2009 binding
> and driver. The controller-only configuration was booted on M10 V1.2
> with no NS2009 device instantiated.
>=20
> Signed-off-by: Mizuno Miotsuki <founder@crepuse.com>

please combine that with the touchscreen addition itself once that
touchscreen is ready.

I don't see the value in adding an empty i2c bus.


Heiko


